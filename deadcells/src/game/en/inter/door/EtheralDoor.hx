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
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.Weapon;
import en.Active;
class EtheralDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.EtheralDoor);
    public static var __eclids: Array<Int> = [19859, 30924, 47977, 38538];

    public var item: tool.InventItem;
    public var socleRight: en.active.EtheralDoorSocle;
    public var socleLeft: en.active.EtheralDoorSocle;
    public var elapsedTime: Float;
    public var opacity: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, xr: Float, ii: tool.InventItem) {
        var var19: String = "";
        var var72: Float;
        this.opacity = 1.0;
        this.elapsedTime = 0.0;
        super(lvl, x, y);
        if (!Math.isNaN(xr)) {
            this.xr = xr;
        }
        this.hei = 72.0;
        this.radius = 24.0;
        super.set_closed(true);
        super.set_breakable(true);
        this.item = ii;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam148):
                    var19 = enumParam148;
                case Active(enumParam149):
                    var19 = enumParam149;
                case Talisman(enumParam150):
                    var19 = enumParam150;
                case BagItem(enumParam151):
                    var19 = enumParam151;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam152):
                    var19 = enumParam152;
                case PreciousLoot(enumParam153):
                    var19 = enumParam153;
                case Meta(enumParam154):
                    var19 = enumParam154;
                case Perk(enumParam155):
                    var19 = enumParam155;
                case Skin(enumParam156):
                    var19 = enumParam156;
                case Head(enumParam157):
                    var19 = enumParam157;
                case Aspect(enumParam158):
                    var19 = enumParam158;
                case BossRushStatueUnlock(enumParam159):
                    var19 = enumParam159;
            }
            item3._itemData = dataItem.byId.get(var19);
        }
        var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        var h: en.Hero = pr.Game.ME.hero;
        if (infos != null && infos.props.life != null) {
            var72 = Const.scaleHeroLifeToTier(cast(infos.props.life, Int), null, h.brutalityTier, h.tacticTier, h.survivalTier);
        } else {
            var72 = 1.0;
        }
        super.initLife(var72, null);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19859) : Array<en.inter.door.EtheralDoor>)) {
            if (d != this && d.item == this.item) {
                d.lastHitDir = -((this.cx + this.xr) * 24.0 < (d.cx + d.xr) * 24.0 ? -1 : 1);
                d.onDie();
            }
        }
        var map2: LevelMap = this._level.map;
        var var95: Int = this.cx + 1;
        var cy2: Int = this.cy;
        if (!(var95 < 0 || var95 >= map2.wid || cy2 < 0 || cy2 >= map2.hei || map2.collisions[var95 + cy2 * map2.wid] & 1 != 0)) {
            var etheralDoorSocle: en.active.EtheralDoorSocle = new en.active.EtheralDoorSocle(pr.Game.ME.hero, this.cx + 1, this.cy, this.item, this);
            etheralDoorSocle.init();
            this.socleRight = etheralDoorSocle;
        }
        var map3: LevelMap = this._level.map;
        var var120: Int = this.cx - 1;
        var cy3: Int = this.cy;
        if (!(var120 < 0 || var120 >= map3.wid || cy3 < 0 || cy3 >= map3.hei || map3.collisions[var120 + cy3 * map3.wid] & 1 != 0)) {
            var etheralDoorSocle2: en.active.EtheralDoorSocle = new en.active.EtheralDoorSocle(pr.Game.ME.hero, this.cx - 1, this.cy, this.item, this);
            etheralDoorSocle2.init();
            this.socleLeft = etheralDoorSocle2;
        }
    }

    public override function init(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var48: Float;
        var baseFps2: Float;
        var var55: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/active/active_etheral_door_open.wav", hxd.res.Sound) : hxd.res.Sound);
        var mobs: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
        this.cancelMobsPlannedMove(mobs);
        this.bumpOutOfTheDoor(mobs);
        this.bumpOutOfTheDoor(pr.Level.inlineL41(this._level.entitiesByClass, 30318));
        this.bumpOutOfTheDoor(pr.Level.inlineL41(this._level.entitiesByClass, 60929));
        this.bumpOutOfTheDoor(pr.Level.inlineL41(this._level.entitiesByClass, 27931));
        for (queen in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53828) : Array<en.mob.boss.Queen>)) {
            cd2 = this.cd;
            cd3 = this.cd;
            var48 = 1.0 + Math.random() * 2.0;
            baseFps2 = cd3.baseFps;
            var55 = Math.ffloor(var48 * cd3.baseFps * 1000.0) / 1000.0;
            fastCheck2 = cd2.fastCheck;
            get2 = cd2.fastCheck.get(-1983905792);
            if (get2 != null && var55 < get2.frames && false) {
                continue;
            }
            if (var55 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var55;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1983905792, var55);
                    cd2.fastCheck.set(-1983905792, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var random2: Int;
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, idx);
        if (k == "destructionByQueen") {
            for (queen in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53828) : Array<en.mob.boss.Queen>)) {
                if (queen.combatStarted() && !queen.get_isInCutScreenPhase() && !queen.hasSkillCharging()) {
                    queen.move.stop();
                    if (queen.get_isInTutorialPhase()) {
                        queen.chainComboAttack(true);
                    } else {
                        random2 = Std.random(4);
                        switch (random2) {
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
            var var47: Float = Math.ffloor((1.0 + Math.random()) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1983905792);
            if (get2 == null || !(var47 < get2.frames) || !false) {
                if (var47 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var47;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1983905792, var47);
                        cd2.fastCheck.set(-1983905792, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function cancelMobsPlannedMove(mobs: Array<en.Mob>): Void {
        var mpf: Platform;
        var map2: LevelMap = this._level.map;
        var pfRight: Platform = map2.platformGrid[this.cx + 1 + this.cy * map2.wid];
        var map3: LevelMap = this._level.map;
        var pfLeft: Platform = map3.platformGrid[this.cx - 1 + this.cy * map3.wid];
        for (e in mobs) {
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

    public override function bumpOutOfTheDoor(all: Array<Dynamic>): Void {
        var var34: Int;
        var var17: LevelMap;
        var var49: Int;
        var eCy: Int;
        var var20: LevelMap;
        var var73: Int;
        var eCy2: Int;
        var var95: Float;
        var var96: Int;
        var chei: Int = Std.int(this.hei / 24.0);
        for (e in (cast all : Array<Entity>)) {
            if (e.cx == this.cx && e.cy >= this.cy - chei && this.cy >= e.cy) {
                if (Std.is(e, en.mob.Boss)) {
                    if (e == null) {
                        var34 = this.dir;
                    } else {
                        var34 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    this.lastHitDir = -var34;
                    this.onDie();
                    return;
                }
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var49 = e.cx + e.dir;
                eCy = e.cy;
                if (!(var49 < 0 || var49 >= var17.wid || eCy < 0 || eCy >= var17.hei || var17.collisions[var49 + eCy * var17.wid] & 1 != 0)) {
                    e.cx += e.dir;
                    e.xr = (e.dir == 1 ? 0.1 : 0.9);
                } else {
                    if (this._level == null) {
                        var20 = null;
                    } else {
                        var20 = this._level.map;
                    }
                    var73 = (e.cx : Int) - (e.dir : Int);
                    eCy2 = e.cy;
                    if (!(var73 < 0 || var73 >= var20.wid || eCy2 < 0 || eCy2 >= var20.hei || var20.collisions[var73 + eCy2 * var20.wid] & 1 != 0)) {
                        e.cx -= e.dir;
                        var95 = (e.dir == 1 ? 0.9 : 0.1);
                    } else {
                        if (e == null) {
                            var96 = this.dir;
                        } else {
                            var96 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        this.lastHitDir = -var96;
                        this.onDie();
                        return;
                    }
                    e.xr = var95;
                }
            }
        }
    }

    public override function updateDoorSkin(): Void {
        var pivot2: SpritePivot;
        var var58: LibGroup;
        var var60: LibGroup;
        var var63: FrameData;
        super.updateDoorSkin();
        this.side.set_visible(this.spr.visible && this.life > 0);
        var face2: HSprite = this.face;
        var var8: String = (this.life <= 0 ? "grenadeDoorBroken" : "grenadeDoor");
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var8 == null) {
                face2.groupName = null;
                face2.group = null;
                face2.frameData = null;
            }
            if (face2.allocated && face2.lib != null) {
                face2.lib.removeChild(face2);
            }
            face2.lib = null;
            if (face2.allocated) {
                face2.lib.addChild(face2);
            }
            if (face2.pivot.isUndefined) {
                pivot2 = face2.pivot;
                pivot2.centerFactorX = face2.lib.defaultCenterX;
                pivot2.centerFactorY = face2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var8 != null && var8 != face2.groupName) {
            face2.groupName = var8;
        }
        if (!face2.destroyed && face2.lib != null && face2.groupName != null) {
            var lib3: SpriteLib = face2.lib;
            var groupName2: String = face2.groupName;
            if (groupName2 == null) {
                var58 = lib3.currentGroup;
            } else {
                var58 = lib3.groups.get(groupName2);
            }
            face2.group = var58;
            var lib2: SpriteLib = face2.lib;
            var groupName3: String = face2.groupName;
            if (groupName3 == null) {
                var60 = lib2.currentGroup;
            } else {
                var60 = lib2.groups.get(groupName3);
            }
            if (var60 == null) {
                var63 = null;
            } else {
                var63 = var60.frames[0];
            }
            face2.frameData = var63;
            if (face2.frameData == null) {
                throw 'Unknown frame: ${face2.groupName}(${0})';
            }
            if (face2.rawTile == null) {
                face2.rawTile = face2.lib.pages[face2.frameData.page].clone();
            } else {
                face2.rawTile.setTexture(face2.lib.pages[face2.frameData.page].innerTex);
            }
            if (face2.lastPage != face2.frameData.page && face2.onPageChange != null) {
                face2.onPageChange();
            }
            face2.lastPage = face2.frameData.page;
            face2.setFrame(0);
        } else {
            face2.setEmptyTexture();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("grenadeDoor", "grenadeDoorSide", "grenadeDoorHinge", null, null, Assets.gameElements);
        var occlusion2: HSprite = this.occlusion;
        if (occlusion2 != null && occlusion2.parent != null) {
            occlusion2.parent.removeChild(occlusion2);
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
        var var10: Entity;
        var var12: Entity;
        var var14: Entity;
        var var5: en.Bullet;
        var trueSource: Entity;
        if (a.carrier != null) {
            var10 = a.carrier;
        } else {
            var10 = a.source;
        }
        if (var10 != null) {
            if (a.carrier != null) {
                var12 = a.carrier;
            } else {
                var12 = a.source;
            }
            var is2: Bool = Std.is(var12, en.Bullet);
            if (is2) {
                if (a.carrier != null) {
                    var14 = a.carrier;
                } else {
                    var14 = a.source;
                }
                var5 = (cast var14 : en.Bullet);
                trueSource = var5.parent;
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
        var var28: Entity;
        var var4: Int;
        var cd2: tool.Cooldown;
        var var9: Bool;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var50: Bool;
        var cd3: tool.Cooldown;
        var var65: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.shouldOneShot(a)) {
            super.disableBar();
            if (a.carrier != null) {
                if (a.carrier != null) {
                    var28 = a.carrier;
                } else {
                    var28 = a.source;
                }
                var4 = var28.dir;
            } else {
                var4 = a.dirSourceToTarget();
            }
            this.lastHitDir = var4;
            this.onDie();
        } else {
            if (this._closed) {
                cd2 = this.cd;
                if (cd2.fastCheck.exists(-1535115264)) {
                    var9 = true;
                } else {
                    var34 = Math.ffloor(1.0 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1535115264);
                    if (get2 == null || !(var34 < get2.frames) || !false) {
                        if (var34 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var34;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1535115264, var34);
                                cd2.fastCheck.set(-1535115264, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var9 = false;
                }
                var50 = !var9;
            } else {
                var50 = false;
            }
            if (var50) {
                if (this.item.hasAffix("ArmoredDoor")) {
                    cd3 = this.cd;
                    var65 = Math.ffloor((0.06 + Math.random() * 0.06) * this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(413138944);
                    if (get3 == null || !(var65 < get3.frames) || !false) {
                        if (var65 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var65;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(413138944, var65);
                                cd3.fastCheck.set(413138944, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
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
        var etheralDoorSocle: en.active.EtheralDoorSocle;
        var var89: Int;
        var var102: Float;
        var var110: Float;
        var var123: Float;
        var var29: Bool;
        var var131: Float;
        var var30: Bool;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var41: String = "";
        var a: tool.atk.AttackData;
        var hero2: en.Hero;
        var item4: tool.InventItem;
        var item2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var49: (Void -> Float);
        var var51: ((Float) -> Void);
        var var241: (Void -> Float);
        var var243: ((Float) -> Void);
        this.broken = true;
        super.set_closed(false);
        this._level.viewport.bumpAng((this.dir == 1 ? 0.0 : 3.14), null);
        this.doorExplosionFx();
        var active: en.active.EtheralDoorSocle = null;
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
                    etheralDoorSocle = new en.active.EtheralDoorSocle(pr.Game.ME.hero, this.cx, this.cy, this.item, this);
                    etheralDoorSocle.init();
                    active = etheralDoorSocle;
                }
            }
        }
        active.setPosCase(this.cx, this.cy, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e == null) {
                var89 = this.dir;
            } else {
                var89 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var89 == this.lastHitDir) {
                if (e == null) {
                    var102 = 99999.0;
                } else {
                    var110 = this.cx + this.xr - (e.cx + e.xr);
                    var123 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var102 = var110 * var110 + var123 * var123;
                }
                var29 = var102 <= 49.0;
            } else {
                var29 = false;
            }
            if (var29) {
                var131 = this.cy - e.cy;
                var30 = (var131 < 0.0 ? -var131 : var131) <= 2.0;
            } else {
                var30 = false;
            }
            if (var30 && e.canBeHitBy(this) && e._team == this._level.teamMob) {
                e.bump(this.lastHitDir * 0.4, 0.0, null);
                e.setAffectS(8, 3.0);
                if (active != null && this.item != null && active.item != null) {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam267):
                                var41 = enumParam267;
                            case Active(enumParam268):
                                var41 = enumParam268;
                            case Talisman(enumParam269):
                                var41 = enumParam269;
                            case BagItem(enumParam270):
                                var41 = enumParam270;
                            case __D_Passive:
                                var41 = null;
                            case Consumable(enumParam271):
                                var41 = enumParam271;
                            case PreciousLoot(enumParam272):
                                var41 = enumParam272;
                            case Meta(enumParam273):
                                var41 = enumParam273;
                            case Perk(enumParam274):
                                var41 = enumParam274;
                            case Skin(enumParam275):
                                var41 = enumParam275;
                            case Head(enumParam276):
                                var41 = enumParam276;
                            case Aspect(enumParam277):
                                var41 = enumParam277;
                            case BossRushStatueUnlock(enumParam278):
                                var41 = enumParam278;
                        }
                        item3._itemData = dataItem.byId.get(var41);
                    }
                    a = tool.atk.AttackUtils.createFromHeroActive(active, item3._itemData.props.power);
                } else {
                    if (this.item != null) {
                        hero2 = pr.Game.ME.hero;
                        item4 = this.item;
                        item2 = this.item;
                        if (item2._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item2.kind;
                            switch (kind3) {
                                case Weapon(enumParam279):
                                    var41 = enumParam279;
                                case Active(enumParam280):
                                    var41 = enumParam280;
                                case Talisman(enumParam281):
                                    var41 = enumParam281;
                                case BagItem(enumParam282):
                                    var41 = enumParam282;
                                case __D_Passive:
                                    var41 = null;
                                case Consumable(enumParam283):
                                    var41 = enumParam283;
                                case PreciousLoot(enumParam284):
                                    var41 = enumParam284;
                                case Meta(enumParam285):
                                    var41 = enumParam285;
                                case Perk(enumParam286):
                                    var41 = enumParam286;
                                case Skin(enumParam287):
                                    var41 = enumParam287;
                                case Head(enumParam288):
                                    var41 = enumParam288;
                                case Aspect(enumParam289):
                                    var41 = enumParam289;
                                case BossRushStatueUnlock(enumParam290):
                                    var41 = enumParam290;
                            }
                            item2._itemData = dataItem2.byId.get(var41);
                        }
                        a = tool.atk.AttackUtils.createFromHeroItem(hero2, item4, item2._itemData.props.power);
                    } else {
                        a = tool.atk.AttackUtils.createFromHero(pr.Game.ME.hero, 1, null);
                    }
                }
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        this.openFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var48: (Void -> Dynamic) = () -> this.fxOpenFactor;
        if (var48 == null) {
            var49 = null;
        } else {
            var49 = () -> cast(var48(), Float);
        }
        var var50: ((Dynamic) -> Void) = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
        var51 = var50;
        var _tween: Tween = tw2.create_(var49, var51, cast 0, 1.0, TType.TBurnIn, cast 150);
        _tween.end(() -> this._level.viewport.shakeS(0.7, 0.4, 1.5)).chainMs(0.7, TType.TEaseOut, cast 1500);
        super.applyPermanentlyOpen();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_etheral_door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.updateDoorSkin();
        var var236: Int = (this.lastHitDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var236) {
            this.onDirChange(var236);
        }
        this.dir = var236;
        var tw3: Tweenie = this.tw;
        var var240: (Void -> Dynamic) = () -> this.opacity;
        if (var240 == null) {
            var241 = null;
        } else {
            var241 = () -> cast(var240(), Float);
        }
        var var242: ((Dynamic) -> Void) = (_setV) -> this.opacity = cast(_setV, Float);
        var243 = var242;
        _tween = tw3.create_(var241, var243, null, 0.0, TType.TEase, 250.0);
        this.delayer.addS(null, this.destroy, 0.3);
        active.onDie();
        for (queen in (cast pr.Level.inlineL41(this._level.entitiesByClass, 53828) : Array<en.mob.boss.Queen>)) {
            queen.setNemesisTarget(this._level.game.hero);
        }
    }

    public override function applyCollisions(): Void {
        var var8: LevelMap;
        var c: Int;
        var c1: Int;
        var var11: LevelMap;
        var var77: Bool;
        var map3: LevelMap;
        var var94: Int;
        var var16: Bool;
        var var20: SpotFlags;
        var var99: Int;
        var var104: Bool;
        var map4: LevelMap;
        var var138: Int;
        var var141: Bool;
        var var144: SpotFlags;
        var var148: Int;
        var map5: LevelMap;
        var var184: Int;
        var var187: Bool;
        var var190: SpotFlags;
        var var194: Int;
        var var199: Bool;
        var map6: LevelMap;
        var var234: Int;
        var var237: Bool;
        var var240: SpotFlags;
        var var244: Int;
        var map7: LevelMap;
        var var275: Int;
        var var278: Bool;
        var var281: SpotFlags;
        var var285: Int;
        var var291: Bool;
        var map8: LevelMap;
        var var310: Int;
        var var313: Bool;
        var var316: SpotFlags;
        var var320: Int;
        var var5: Int = Std.int(this.hei / 24.0);
        for (d in 0...var5) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            c = var8.collisions[this.cx + (this.cy - d) * var8.wid];
            c1 = c & -3;
            c1 = (this._closed ? c1 | 1 : c1 & -2);
            c1 = c1 & -5;
            c1 = c1 | 32;
            c = c1;
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var11.collisions[this.cx + (this.cy - d) * var11.wid] = c1;
        }
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var var60: Int = this.cy - Std.int(this.hei / 24.0);
        if (cx2 >= 0 && cx2 < map2.wid && var60 >= 0 && var60 < map2.hei) {
            var77 = map2.collisions[cx2 + var60 * map2.wid] & 1 != 0;
        } else {
            var77 = true;
        }
        if (var77) {
            if (this._closed) {
                map3 = this._level.map;
                var94 = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map3.wid;
                if (var94 >= map3.fastSpots.length) {
                    var16 = false;
                } else {
                    var20 = map3.fastSpots[var94];
                    if (var20 != null) {
                        if (31 < 19) {
                            var99 = var20.high;
                        } else {
                            var99 = var20.low;
                        }
                        var16 = var99 & 1 << 19 != 0;
                    } else {
                        var16 = false;
                    }
                }
                var104 = !var16;
            } else {
                var104 = false;
            }
            if (var104) {
                this._level.map.addSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
            } else {
                if (!this._closed) {
                    map4 = this._level.map;
                    var138 = this.cx + 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map4.wid;
                    if (var138 >= map4.fastSpots.length) {
                        var141 = false;
                    } else {
                        var144 = map4.fastSpots[var138];
                        if (var144 != null) {
                            if (31 < 19) {
                                var148 = var144.high;
                            } else {
                                var148 = var144.low;
                            }
                            var141 = var148 & 1 << 19 != 0;
                        } else {
                            var141 = false;
                        }
                    }
                } else {
                    var141 = false;
                }
                if (var141) {
                    this._level.map.removeSpot(19, this.cx + 1, this.cy - Std.int(this.hei / 24.0) + 1);
                }
            }
            if (this._closed) {
                map5 = this._level.map;
                var184 = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map5.wid;
                if (var184 >= map5.fastSpots.length) {
                    var187 = false;
                } else {
                    var190 = map5.fastSpots[var184];
                    if (var190 != null) {
                        if (31 < 20) {
                            var194 = var190.high;
                        } else {
                            var194 = var190.low;
                        }
                        var187 = var194 & 1 << 20 != 0;
                    } else {
                        var187 = false;
                    }
                }
                var199 = !var187;
            } else {
                var199 = false;
            }
            if (var199) {
                this._level.map.addSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
            } else {
                if (!this._closed) {
                    map6 = this._level.map;
                    var234 = this.cx - 1 + (this.cy - Std.int(this.hei / 24.0) + 1) * map6.wid;
                    if (var234 >= map6.fastSpots.length) {
                        var237 = false;
                    } else {
                        var240 = map6.fastSpots[var234];
                        if (var240 != null) {
                            if (31 < 20) {
                                var244 = var240.high;
                            } else {
                                var244 = var240.low;
                            }
                            var237 = var244 & 1 << 20 != 0;
                        } else {
                            var237 = false;
                        }
                    }
                } else {
                    var237 = false;
                }
                if (var237) {
                    this._level.map.removeSpot(20, this.cx - 1, this.cy - Std.int(this.hei / 24.0) + 1);
                }
            }
        }
        var var267: Int = Std.int(this.hei / 24.0);
        for (d in 0...var267) {
            if (this._closed) {
                map7 = this._level.map;
                var275 = this.cx + (this.cy - d) * map7.wid;
                if (var275 >= map7.fastSpots.length) {
                    var278 = false;
                } else {
                    var281 = map7.fastSpots[var275];
                    if (var281 != null) {
                        if (31 < 23) {
                            var285 = var281.high;
                        } else {
                            var285 = var281.low;
                        }
                        var278 = var285 & 1 << 23 != 0;
                    } else {
                        var278 = false;
                    }
                }
                var291 = !var278;
            } else {
                var291 = false;
            }
            if (var291) {
                this._level.map.addSpot(23, this.cx, this.cy - d);
            } else {
                if (!this._closed) {
                    map8 = this._level.map;
                    var310 = this.cx + (this.cy - d) * map8.wid;
                    if (var310 >= map8.fastSpots.length) {
                        var313 = false;
                    } else {
                        var316 = map8.fastSpots[var310];
                        if (var316 != null) {
                            if (31 < 23) {
                                var320 = var316.high;
                            } else {
                                var320 = var316.low;
                            }
                            var313 = var320 & 1 << 23 != 0;
                        } else {
                            var313 = false;
                        }
                    }
                } else {
                    var313 = false;
                }
                if (var313) {
                    this._level.map.removeSpot(23, this.cx, this.cy - d);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var47: Int;
        var tDir: Int;
        var var22: LevelMap;
        var var68: Int;
        var eCy: Int;
        var var25: LevelMap;
        var var88: Int;
        var eCy2: Int;
        var var108: Float;
        var var109: Int;
        super.fixedUpdate();
        if (!this._closed || this.broken) {
            return;
        }
        var chei: Int = Std.int(this.hei / 24.0);
        var entities2: Array<Entity> = cast this._level.entities;
        for (e in entities2) {
            if (e != this && !e.destroyed && e.hasEntityTouchChecks && e.cx == this.cx && (Std.is(e, en.Hero) || Std.is(e, en.Mob) || Std.is(e, en.Grenade) || Std.is(e, en.Active)) && this.cy - chei < e.cy && this.cy >= e.cy) {
                if (Std.is(e, en.mob.Boss)) {
                    if (e == null) {
                        var47 = this.dir;
                    } else {
                        var47 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    this.lastHitDir = -var47;
                    this.onDie();
                    return;
                }
                tDir = (e.dx == 0.0 ? (e.xr >= 0.5 ? 1 : -1) : (e.dx > 0.0 ? 1 : -1));
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                var68 = e.cx + tDir;
                eCy = e.cy;
                if (!(var68 < 0 || var68 >= var22.wid || eCy < 0 || eCy >= var22.hei || var22.collisions[var68 + eCy * var22.wid] & 1 != 0)) {
                    e.cx += tDir;
                    e.xr = (tDir == 1 ? 0.1 : 0.9);
                } else {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var88 = e.cx - tDir;
                    eCy2 = e.cy;
                    if (!(var88 < 0 || var88 >= var25.wid || eCy2 < 0 || eCy2 >= var25.hei || var25.collisions[var88 + eCy2 * var25.wid] & 1 != 0)) {
                        e.cx -= tDir;
                        var108 = (tDir == 1 ? 0.9 : 0.1);
                    } else {
                        if (e == null) {
                            var109 = this.dir;
                        } else {
                            var109 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        this.lastHitDir = -var109;
                        this.onDie();
                        return;
                    }
                    e.xr = var108;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var itime2: Float = Std.int(pr.Game.ME.ftime) / 60.0;
        this.elapsedTime += pr.Game.ME.tmod / 60.0;
        var face2: HSprite = this.face;
        var side2: HSprite = this.side;
        var gradient2: HSprite = this.gradient;
        gradient2.posChanged = true;
        side2.posChanged = true;
        face2.posChanged = true;
        var sprY: Float = this.spr.y;
        face2.y = side2.y = gradient2.y = sprY - 5.0;
        var ratioAlpha: Float = Math.sin(itime2 * Math.PI * 0.8);
        var otherAlpha: Float = 0.8 + 0.19999999999999996 * ratioAlpha;
        var finalAlpha: Float = Math.min(this.opacity, otherAlpha);
        if (this.opacity < 1.0) {
            this.hinge.blendMode = h2d.BlendMode.Add;
        }
        this.hinge.alpha = this.opacity;
        var face3: HSprite = this.face;
        this.side.alpha = finalAlpha;
        face3.alpha = finalAlpha;
        this.gradient.alpha = finalAlpha * 0.5;
    }

    public override function getCLID(): Int {
        return en.inter.door.EtheralDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        __ctx.addKnownRef(this.socleRight);
        __ctx.addKnownRef(this.socleLeft);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("socleRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.active.EtheralDoorSocle"));
        schema.fieldsNames.push("socleLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.active.EtheralDoorSocle"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.EtheralDoor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.elapsedTime = 0.0;
        this.opacity = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.socleRight = (cast __ctx.getRef(en.active.EtheralDoorSocle, en.active.EtheralDoorSocle.__clid) : en.active.EtheralDoorSocle);
        this.socleLeft = (cast __ctx.getRef(en.active.EtheralDoorSocle, en.active.EtheralDoorSocle.__clid) : en.active.EtheralDoorSocle);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.EtheralDoor.__eclids;
    }
}
