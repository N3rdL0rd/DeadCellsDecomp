// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.Weapon;
import en.Active;

class EtheralDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [19859, 30924, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var socleRight: en.active.EtheralDoorSocle;
    @:s public var socleLeft: en.active.EtheralDoorSocle;
    public var elapsedTime: Float = 0.0;
    public var opacity: Float = 1.0;

    public function new(lvl: pr.Level, x: Int, y: Int, xr: Float, ii: tool.InventItem) {
        var enumParam: String;
        var scaleHeroLifeToTier: Float;
        super(lvl, x, y);
        if (!Math.isNaN(xr)) {
            this.xr = xr;
        }
        this.hei = 72.0;
        this.radius = 24.0;
        super.set_closed(true);
        super.set_breakable(true);
        this.item = ii;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam148):
                    enumParam = enumParam148;
                case Active(enumParam149):
                    enumParam = enumParam149;
                case Talisman(enumParam150):
                    enumParam = enumParam150;
                case BagItem(enumParam151):
                    enumParam = enumParam151;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam152):
                    enumParam = enumParam152;
                case PreciousLoot(enumParam153):
                    enumParam = enumParam153;
                case Meta(enumParam154):
                    enumParam = enumParam154;
                case Perk(enumParam155):
                    enumParam = enumParam155;
                case Skin(enumParam156):
                    enumParam = enumParam156;
                case Head(enumParam157):
                    enumParam = enumParam157;
                case Aspect(enumParam158):
                    enumParam = enumParam158;
                case BossRushStatueUnlock(enumParam159):
                    enumParam = enumParam159;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var infos: Rows.ItemRow2 = (cast item._itemData);
        var h: en.Hero = pr.Game.ME.hero;
        if (infos != null && infos.props.life != null) {
            scaleHeroLifeToTier = Const.scaleHeroLifeToTier(cast(infos.props.life, Int), null, h.brutalityTier, h.tacticTier, h.survivalTier);
        } else {
            scaleHeroLifeToTier = 1.0;
        }
        super.initLife(scaleHeroLifeToTier, null);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19859) : Array<en.inter.door.EtheralDoor>)) {
            if (d != this && d.item == this.item) {
                d.lastHitDir = -((this.cx + this.xr) * 24.0 < (d.cx + d.xr) * 24.0 ? -1 : 1);
                d.onDie();
            }
        }
        var map2: LevelMap = this._level.map;
        var n: Int = this.cx + 1;
        var cy2: Int = this.cy;
        if (!(map2.hasColl(n, cy2))) {
            var etheralDoorSocle: en.active.EtheralDoorSocle = new en.active.EtheralDoorSocle(pr.Game.ME.hero, this.cx + 1, this.cy, this.item, this);
            etheralDoorSocle.init();
            this.socleRight = etheralDoorSocle;
        }
        var map3: LevelMap = this._level.map;
        var n2: Int = this.cx - 1;
        var cy3: Int = this.cy;
        if (!(map3.hasColl(n2, cy3))) {
            var etheralDoorSocle2: en.active.EtheralDoorSocle = new en.active.EtheralDoorSocle(pr.Game.ME.hero, this.cx - 1, this.cy, this.item, this);
            etheralDoorSocle2.init();
            this.socleLeft = etheralDoorSocle2;
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_etheral_door_open.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var mobs: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
        this.cancelMobsPlannedMove(mobs);
        this.bumpOutOfTheDoor(cast mobs);
        this.bumpOutOfTheDoor(pr.Level.inlineL41(this._level.entitiesByClass, 30318));
        this.bumpOutOfTheDoor(pr.Level.inlineL41(this._level.entitiesByClass, 60929));
        this.bumpOutOfTheDoor(pr.Level.inlineL41(this._level.entitiesByClass, 27931));
        for (queen in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53828) : Array<en.mob.boss.Queen>)) {
            var cd2: tool.Cooldown;
            cd2 = this.cd;
            var cd3: tool.Cooldown;
            cd3 = this.cd;
            var value: Float;
            value = 1.0 + Math.random() * 2.0;
            var baseFps: Float;
            baseFps = cd3.baseFps;
            var frames: Float;
            frames = Math.ffloor(value * cd3.baseFps * 1000.0) / 1000.0;
            var fastCheck: haxe.ds.IntMap<Dynamic>;
            fastCheck = cd2.fastCheck;
            var get2: tool.Cooldown.ToolCdInst;
            get2 = cd2.fastCheck.get(-1983905792);
            if (get2 != null && frames < get2.frames && false) {
                continue;
            }
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(-1983905792, frames);
                    cd2.fastCheck.set(-1983905792, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "destructionByQueen") {
            for (queen in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53828) : Array<en.mob.boss.Queen>)) {
                if (queen.combatStarted() && !queen.get_isInCutScreenPhase() && !queen.hasSkillCharging()) {
                    queen.move.stop();
                    if (queen.get_isInTutorialPhase()) {
                        queen.chainComboAttack(true);
                    } else {
                        var random: Int;
                        random = Std.random(4);
                        switch (random) {
                            case 0:
                                queen.fallTpSkill.prepare(null);
                            case 1:
                                queen.firewaveAtk.prepare(null);
                            case 2:
                                queen.chainComboAttack(true);
                            case 3:
                                queen.destroyTurretAttack.prepare(null);
                        }
                    }
                }
            }
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(-1983905792, (1.0 + Math.random()) * cd3.baseFps, false);
        }
    }

    public function cancelMobsPlannedMove(mobs: Array<en.Mob>): Void {
        var map2: LevelMap = this._level.map;
        var pfRight: Platform = map2.platformGrid[this.cx + 1 + this.cy * map2.wid];
        var map3: LevelMap = this._level.map;
        var pfLeft: Platform = map3.platformGrid[this.cx - 1 + this.cy * map3.wid];
        for (e in mobs) {
            var mpf: Platform;
            mpf = e.get_pf();
            if (e.life > 0 && !e.destroyed && e.move != null && e.move.hasTarget() && e.get_pf() != null && (e.get_pf() == pfRight || e.get_pf() == pfLeft) && !Std.is(e, en.mob.boss.Queen)) {
                if (e.dir == ((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1)) {
                    e.move.stop();
                }
            }
        }
    }

    public override function doorExplosionFx(): Void {
        this._level.fx.etheralDoorExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.lastHitDir, 8323801, 360.0, 0.9);
        this._level.viewport.bumpAng((this.dir == 1 ? 0.0 : 3.14), null);
        Boot.ME.slowMo(0.2, 0.75, true, null);
    }

    @:overload(function<T:Entity>(all: Array<T>): Void {}) public override function bumpOutOfTheDoor(all: Array<Entity>): Void {
        var chei: Int = Std.int(this.hei / 24.0);
        for (e in all) {
            if (e.cx != this.cx || e.cy < this.cy - chei || this.cy < e.cy) {
                continue;
            }
            if (Std.is(e, en.mob.Boss)) {
                var dir: Int;
                if (e == null) {
                    dir = this.dir;
                } else {
                    dir = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                this.lastHitDir = -dir;
                this.onDie();
                return;
            }
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var n: Int;
            n = e.cx + e.dir;
            var eCy: Int;
            eCy = e.cy;
            if (!(levelMap.hasColl(n, eCy))) {
                e.cx += e.dir;
                e.xr = (e.dir == 1 ? 0.1 : 0.9);
            } else {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var n2: Int;
                n2 = (e.cx : Int) - (e.dir : Int);
                var eCy2: Int;
                eCy2 = e.cy;
                if (!(levelMap2.hasColl(n2, eCy2))) {
                    e.cx -= e.dir;
                    e.xr = (e.dir == 1 ? 0.9 : 0.1);
                } else {
                    var dir2: Int;
                    if (e == null) {
                        dir2 = this.dir;
                    } else {
                        dir2 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    this.lastHitDir = -dir2;
                    this.onDie();
                    return;
                }
            }
        }
    }

    public override function updateDoorSkin(): Void {
        super.updateDoorSkin();
        this.side.set_visible(this.spr.visible && this.life > 0);
        var face: HSprite = this.face;
        face.set(null, this.life <= 0 ? "grenadeDoorBroken" : "grenadeDoor");
   }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("grenadeDoor", "grenadeDoorSide", "grenadeDoorHinge", null, null, Assets.gameElements);
        var occlusion: HSprite = this.occlusion;
        if (occlusion != null && occlusion.parent != null) {
            occlusion.parent.removeChild(occlusion);
        }
        this.gradient.alpha = 0.5;
        this.face.blendMode = h2d.BlendMode.Add;
        this.side.blendMode = h2d.BlendMode.Add;
        super.removeAllLights(false);
        super.createConfLight("EtheralDoor");
        super.enableBar(16763904, false);
    }

    public override function updateLightBlocking(): Void {
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public function shouldOneShot(a: tool.atk.AttackData): Bool {
        var carrier: Entity;
        var carrier2: Entity;
        var carrier3: en.Bullet;
        var trueSource: Entity;
        var carrier4: Entity = (a.carrier != null ? a.carrier : a.source);
        if (carrier4 != null) {
            if (a.carrier != null) {
                carrier = a.carrier;
            } else {
                carrier = a.source;
            }
            var is2: Bool = Std.is(carrier, en.Bullet);
            if (is2) {
                if (a.carrier != null) {
                    carrier2 = a.carrier;
                } else {
                    carrier2 = a.source;
                }
                carrier3 = (cast carrier2 : en.Bullet);
                trueSource = carrier3.parent;
            } else {
                trueSource = a.source;
            }
        } else {
            trueSource = a.source;
        }
        if (trueSource != null) {
            if (trueSource._team != this._level.teamHero) {
                return Std.is(trueSource, en.mob.Boss);
            }
            return true;
        }
        return false;
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        if (this.shouldOneShot(a)) {
            return false;
        }
        return super.tryToPreventDeath(a, prevLife);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var dir: Int;
        var carrier: Entity;
        if (this.shouldOneShot(a)) {
            super.disableBar();
            if (a.carrier != null) {
                carrier = (a.carrier != null ? a.carrier : a.source);
                dir = carrier.dir;
            } else {
                dir = a.dirSourceToTarget();
            }
            this.lastHitDir = dir;
            this.onDie();
        } else {
            if (this._closed && !this.cd._hasSetF(-1535115264, 1.0, false)) {
                if (this.item.hasAffix("ArmoredDoor")) {
                    var cd3: tool.Cooldown = this.cd;
                    var cd4: tool.Cooldown = this.cd;
                    cd3._setF(413138944, (0.06 + Math.random() * 0.06) * cd4.baseFps, false);
                    this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.lastHitDir, 9220541, null);
                    if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                        a.source.bump(this.lastHitDir * 0.03, 0.0, null);
                    }
                } else {
                    super.applyAttackResult(a);
                }
            }
        }
    }

    public override function onDie(): Void {
        var enumParam: String;
        var a: tool.atk.AttackData;
        var hero: en.Hero;
        var item4: tool.InventItem;
        var item2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;

        this.broken = true;
        super.set_closed(false);
        this._level.viewport.bumpAng((this.dir == 1 ? 0.0 : 3.14), null);
        this.doorExplosionFx();
        var active: en.active.EtheralDoorSocle;
        if (this.socleRight != null && this.socleLeft != null) {
            if (this.lastHitDir == 1) {
                active = this.socleRight;
                this.socleLeft.destroy();
            } else {
                active = this.socleLeft;
                this.socleRight.destroy();
            }
        } else {
            if (this.socleRight != null) {
                active = this.socleRight;
            } else {
                if (this.socleLeft != null) {
                    active = this.socleLeft;
                } else {
                    var etheralDoorSocle: en.active.EtheralDoorSocle;
                    etheralDoorSocle = new en.active.EtheralDoorSocle(pr.Game.ME.hero, this.cx, this.cy, this.item, this);
                    etheralDoorSocle.init();
                    active = etheralDoorSocle;
                }
            }
        }
        active.setPosCase(this.cx, this.cy, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var flag: Bool;
            if (dir == this.lastHitDir) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr - (e.cx + e.xr);
                    var value3: Float;
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag = value <= 49.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var value4: Float;
                value4 = this.cy - e.cy;
                flag2 = (value4 < 0.0 ? -value4 : value4) <= 2.0;
            } else {
                flag2 = false;
            }
            if (flag2 && e.canBeHitBy(this) && e._team == this._level.teamMob) {
                e.bump(this.lastHitDir * 0.4, 0.0, null);
                e.setAffectS(8, 3.0);
                if (active != null && this.item != null && active.item != null) {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam267):
                                enumParam = enumParam267;
                            case Active(enumParam268):
                                enumParam = enumParam268;
                            case Talisman(enumParam269):
                                enumParam = enumParam269;
                            case BagItem(enumParam270):
                                enumParam = enumParam270;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam271):
                                enumParam = enumParam271;
                            case PreciousLoot(enumParam272):
                                enumParam = enumParam272;
                            case Meta(enumParam273):
                                enumParam = enumParam273;
                            case Perk(enumParam274):
                                enumParam = enumParam274;
                            case Skin(enumParam275):
                                enumParam = enumParam275;
                            case Head(enumParam276):
                                enumParam = enumParam276;
                            case Aspect(enumParam277):
                                enumParam = enumParam277;
                            case BossRushStatueUnlock(enumParam278):
                                enumParam = enumParam278;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    a = tool.atk.AttackUtils.createFromHeroActive(active, item3._itemData.props.power);
                } else {
                    if (this.item != null) {
                        hero = pr.Game.ME.hero;
                        item4 = this.item;
                        item2 = this.item;
                        if (item2._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item2.kind;
                            switch (kind3) {
                                case Weapon(enumParam279):
                                    enumParam = enumParam279;
                                case Active(enumParam280):
                                    enumParam = enumParam280;
                                case Talisman(enumParam281):
                                    enumParam = enumParam281;
                                case BagItem(enumParam282):
                                    enumParam = enumParam282;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam283):
                                    enumParam = enumParam283;
                                case PreciousLoot(enumParam284):
                                    enumParam = enumParam284;
                                case Meta(enumParam285):
                                    enumParam = enumParam285;
                                case Perk(enumParam286):
                                    enumParam = enumParam286;
                                case Skin(enumParam287):
                                    enumParam = enumParam287;
                                case Head(enumParam288):
                                    enumParam = enumParam288;
                                case Aspect(enumParam289):
                                    enumParam = enumParam289;
                                case BossRushStatueUnlock(enumParam290):
                                    enumParam = enumParam290;
                            }
                            item2._itemData = dataItem2.byId.get(enumParam);
                        }
                        a = tool.atk.AttackUtils.createFromHeroItem(hero, item4, item2._itemData.props.power);
                    } else {
                        a = tool.atk.AttackUtils.createFromHero(pr.Game.ME.hero, 1, null);
                    }
                }
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, cast 0, 1.0, TType.TBurnIn, cast 150);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(0.7, TType.TEaseOut, cast 1500);
        super.applyPermanentlyOpen();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_etheral_door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.updateDoorSkin();
        var dir2: Int = (this.lastHitDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var tw3: Tweenie = this.tw;

        _tween = tw3.create_(function(): Dynamic { return this.opacity; }, function(_setV: Dynamic): Void { this.opacity = cast(_setV, Float); }, null, 0.0, TType.TEase, 250.0);
        this.delayer.addS(null, this.destroy, 0.3);
        active.onDie();
        for (queen in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53828) : Array<en.mob.boss.Queen>)) {
            queen.setNemesisTarget(this._level.game.hero);
        }
    }

    public override function applyCollisions(): Void {
        var levelMap: LevelMap;
        var c: Int;
        var c1: Int;
        var levelMap2: LevelMap;
        var flag: Bool;
        var map3: LevelMap;
        var n: Int;
        var flag2: Bool;
        var fastSpot: SpotFlags;
        var n2: Int;
        var flag3: Bool;
        var map4: LevelMap;
        var n3: Int;
        var flag4: Bool;
        var fastSpot2: SpotFlags;
        var n4: Int;
        var map5: LevelMap;
        var n5: Int;
        var flag5: Bool;
        var fastSpot3: SpotFlags;
        var n6: Int;
        var flag6: Bool;
        var map6: LevelMap;
        var n7: Int;
        var flag7: Bool;
        var fastSpot4: SpotFlags;
        var n8: Int;
        var map7: LevelMap;
        var n9: Int;
        var flag8: Bool;
        var fastSpot5: SpotFlags;
        var n10: Int;
        var flag9: Bool;
        var map8: LevelMap;
        var n11: Int;
        var flag10: Bool;
        var fastSpot6: SpotFlags;
        var n12: Int;
        var n13: Int = Std.int(this.hei / 24.0);
        for (d in 0...n13) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            c = levelMap.collisions[this.cx + (this.cy - d) * levelMap.wid];
            c1 = c & -3;
            c1 = (this._closed ? c1 | 1 : c1 & -2);
            c1 = c1 & -5;
            c1 = c1 | 32;
            c = c1;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            levelMap2.collisions[this.cx + (this.cy - d) * levelMap2.wid] = c1;
        }
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var n14: Int = this.cy - Std.int(this.hei / 24.0);
        if (cx2 >= 0 && cx2 < map2.wid && n14 >= 0 && n14 < map2.hei) {
            flag = map2.collisions[cx2 + n14 * map2.wid] & 1 != 0;
        } else {
            flag = true;
        }
        if (flag) {
            if (this._closed) {
                map3 = this._level.map;
                n = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map3.wid;
                if (n >= map3.fastSpots.length) {
                    flag2 = false;
                } else {
                    fastSpot = map3.fastSpots[n];
                    var spotK: Int = 19;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
                }
                flag3 = !flag2;
            } else {
                flag3 = false;
            }
            if (flag3) {
                this._level.map.addSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
            } else {
                if (!this._closed) {
                    map4 = this._level.map;
                    n3 = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map4.wid;
                    if (n3 >= map4.fastSpots.length) {
                        flag4 = false;
                    } else {
                        fastSpot2 = map4.fastSpots[n3];
                        var spotK2: Int = 19;
                        if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
                    }
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    this._level.map.removeSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
                }
            }
            if (this._closed) {
                map5 = this._level.map;
                n5 = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map5.wid;
                if (n5 >= map5.fastSpots.length) {
                    flag5 = false;
                } else {
                    fastSpot3 = map5.fastSpots[n5];
                    var spotK3: Int = 20;
                    if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag5 = true; } else { flag5 = false; }
                }
                flag6 = !flag5;
            } else {
                flag6 = false;
            }
            if (flag6) {
                this._level.map.addSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
            } else {
                if (!this._closed) {
                    map6 = this._level.map;
                    n7 = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map6.wid;
                    if (n7 >= map6.fastSpots.length) {
                        flag7 = false;
                    } else {
                        fastSpot4 = map6.fastSpots[n7];
                        var spotK4: Int = 20;
                        if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    this._level.map.removeSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
                }
            }
        }
        var n15: Int = Std.int(this.hei / 24.0);
        for (d in 0...n15) {
            if (this._closed) {
                map7 = this._level.map;
                n9 = this.cx + (this.cy - d) * map7.wid;
                if (n9 >= map7.fastSpots.length) {
                    flag8 = false;
                } else {
                    fastSpot5 = map7.fastSpots[n9];
                    var spotK5: Int = 23;
                    if (fastSpot5 != null && (spotK5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK5 != 0) { flag8 = true; } else { flag8 = false; }
                }
                flag9 = !flag8;
            } else {
                flag9 = false;
            }
            if (flag9) {
                this._level.map.addSpot(23, this.cx, this.cy - d);
            } else {
                if (!this._closed) {
                    map8 = this._level.map;
                    n11 = this.cx + (this.cy - d) * map8.wid;
                    if (n11 >= map8.fastSpots.length) {
                        flag10 = false;
                    } else {
                        fastSpot6 = map8.fastSpots[n11];
                        var spotK6: Int = 23;
                        if (fastSpot6 != null && (spotK6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK6 != 0) { flag10 = true; } else { flag10 = false; }
                    }
                } else {
                    flag10 = false;
                }
                if (flag10) {
                    this._level.map.removeSpot(23, this.cx, this.cy - d);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._closed || this.broken) {
            return;
        }
        var chei: Int = Std.int(this.hei / 24.0);
        var entities: Array<Entity> = cast this._level.entities;
        for (e in entities) {
            if (e != this && !e.destroyed && e.hasEntityTouchChecks && e.cx == this.cx && (Std.is(e, en.Hero) || Std.is(e, en.Mob) || Std.is(e, en.Grenade) || Std.is(e, en.Active)) && e.cy > this.cy - chei && this.cy >= e.cy) {
                if (Std.is(e, en.mob.Boss)) {
                    var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    this.lastHitDir = -dir;
                    this.onDie();
                    return;
                }
                var tDir: Int;
                tDir = (e.dx == 0.0 ? (e.xr >= 0.5 ? 1 : -1) : (e.dx > 0.0 ? 1 : -1));
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var n: Int;
                n = e.cx + tDir;
                var eCy: Int;
                eCy = e.cy;
                if (!(levelMap.hasColl(n, eCy))) {
                    e.cx += tDir;
                    e.xr = (tDir == 1 ? 0.1 : 0.9);
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var n2: Int;
                    n2 = e.cx - tDir;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    if (!(levelMap2.hasColl(n2, eCy2))) {
                        e.cx -= tDir;
                        e.xr = (tDir == 1 ? 0.9 : 0.1);
                    } else {
                        var dir2: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        this.lastHitDir = -dir2;
                        this.onDie();
                        return;
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var itime: Float = Std.int(pr.Game.ME.ftime) / 60.0;
        this.elapsedTime += pr.Game.ME.tmod / 60.0;
        var face: HSprite = this.face;
        var side: HSprite = this.side;
        var gradient: HSprite = this.gradient;
        gradient.posChanged = true;
        side.posChanged = true;
        face.posChanged = true;
        @:bypassAccessor face.y = @:bypassAccessor side.y = @:bypassAccessor gradient.y = this.spr.y - 5.0;
        var ratioAlpha: Float = Math.sin(itime * Math.PI * 0.8);
        var otherAlpha: Float = 0.8 + 0.19999999999999996 * ratioAlpha;
        var finalAlpha: Float = Math.min(this.opacity, otherAlpha);
        if (this.opacity < 1.0) {
            this.hinge.blendMode = h2d.BlendMode.Add;
        }
        this.hinge.alpha = this.opacity;
        this.face.alpha = this.side.alpha = finalAlpha;
        this.gradient.alpha = finalAlpha * 0.5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.EtheralDoor.__eclids;
    }
}
