// This file has been completely decompiled.
package en.gr;

import level.LevelAudio.Event;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Bresenham;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import tool.Weapon;
import en.Active;
import libs.heaps.slib.SpriteLib.LibGroup;

class HolyRain extends Entity {
    @:generated public static var __eclids: Array<Int> = [47622, 38538];

    @:s public var item: tool.InventItem;
    public var tickRate: Float;
    public var sbRain: HSpriteBatch;

    public function new(parent: Entity, item: tool.InventItem, lvl: pr.Level) {
        super(lvl, parent.cx, parent.cy);
        this.item = item;
        this.parent = parent;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("destroy", cast(itemInf.props.duration, Float) * this.cd.baseFps, false);
        super.disableAllPhysics();
        var value: Null<Float> = 0.5;
        var value2: Null<Float> = cast 3;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(472931, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbRain = new HSpriteBatch(assetsFx.pages[0], null);
        this.sbRain.blendMode = h2d.BlendMode.Add;
        this.sbRain.hasRotationScale = true;
        this._level.scroller.addChildAt(this.sbRain, Const.DP_ROOM_WALLS_BG);
    }

    public override function init(): Void {

        super.init();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        this.tickRate = cast(itemInf.props.tick, Float) * cast((cast Data.affix.byId.get("ItemCrash") : Rows.AffixRow).props.multiplier, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
        if (this._level.map.infos.props.biomeType == 1) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 - 192.0);

            this._level.tw.createMs(this._level.scroller.lightningAmount, 1>0.0, TType.TEaseIn, 1000.0);
        }
        var thunderSoundsDeck: Array<hxd.res.Sound> = [hxd.Res.sfx.env.cliff_thunder1, hxd.Res.sfx.env.cliff_thunder2, hxd.Res.sfx.env.cliff_thunder3, hxd.Res.sfx.env.cliff_thunder4];
        var sound: hxd.res.Sound = thunderSoundsDeck[Std.random(thunderSoundsDeck.length - 1 + 1)];
        var event: Event = this._level.lAudio.playEvent(sound, cast 1, null, null);
        var lowPassGain: Float = 0.4;
        event.lowPass = lowPassGain;
        Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(itemInf.props.distance, Float) * 7.2), (x2, y) -> {
        if (this.sightCheckCase(x2, y, false, null)) {
            this._level.addAreaAffectS(x2, y, cast(itemInf.props.duration, Float), 88, cast(itemInf.props.duration, Float), 0.0, null);
        }
        return;
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "destroy") {
            this.destroy();
        }
    }

    public override function destroy(): Void {
        super.destroy();
        var sbRain: HSpriteBatch = this.sbRain;
        if (sbRain != null && sbRain.parent != null) {
            sbRain.parent.removeChild(sbRain);
        }
    }

    public override function fixedUpdate(): Void {
        var eCd: tool.Cooldown;
        var frames: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var flag: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        if (this.sbRain == null) {
            return;
        }
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        this._level.fx.holyRain(this.sbRain, 742292);
        var area: tool.Area = new tool.Area(720.0, cast 480);
        area.setRelativePos(this, 0.0, 0.0);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(area, null);
        }
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterByArea(area);
        th.filterBySight(null, (null : Null<Int>));
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            eCd = e.cd;
            frames = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck = eCd.fastCheck;
            if (eCd.has("holyDot")) {
                flag = true;
            } else {
                eCd.setF("holyDot", frames, false);
                flag = false;
            }
            if (!flag) {
                dotDmg = (cast this.parent : en.Hero).getDoTValue(this.item, itemInf.props.dps, e, null);
                e.setAffectS(88, cast(itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyWater.HolyRain.__eclids;
    }
}

class HolyWater extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [32917, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        if (this.item.hasAffix("ItemCrash")) {
            this.explodeSound = hxd.Res.sfx.weapon.purpleDLC_HolyWater_legendary;
            this.throwOnCreate = false;
            this.visible = false;
            (cast this.parent : en.Hero).lockControlsS(0.8);
            this.parent.setAffectS(28, 1.0);
            var play: AnimManager = this.parent.spr.get_anim().play("carryItem", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 1.0;
            }
            this.cd.setS("prepare", 0.4, true);
        } else {
            this.explodeSound = hxd.Res.sfx.weapon.purpleDLC_HolyWater;
            (cast this.parent : en.Hero).tryToPlayAtkSound();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "holyWater", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            this.cd.setF("tailLock", 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.has("tailLock")) {
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var rtCaptured:en.Grenade = this;
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare" && this.canTrigger() && !this.destroyed && !this.cd.has("triggerOnce")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("triggerOnce", 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var inf2: Rows.AffixRow;
                inf2 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(inf2.props.aoeDuration, Float), 94, cast(inf2.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var inf2: Rows.AffixRow;
                inf2 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var level2: pr.Level = rtCaptured._level;
            var rand: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, rand * cast(inf2.props.aoeDuration, Float), 90, cast(inf2.props.duration, Float), Const.scaleHeroValueToTier(inf2.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var mobData: Rows.MobRow;
                mobData = Data.mob.byId.get("S_HeroChicken");
                var affixData: Rows.AffixRow;
                affixData = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = affixData.props.power;
                var propsPower2: Float;
                var rand: libs.Rand;
                rand = null;
                var flag: Bool;
                flag = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPower3: Array<Float>;
                            propsPower3 = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsPower2 = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value3: Float;
                                    if (rand == null) {
                                        value3 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value4: Float = propsPower4 * value3;
                                    propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                }
                            } else {
                                if (flag) {
                                    propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n: Int;
                n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var i: Int;
                i = 0;
                var rtBound:Int = n;
                while (i < rtBound) {
                    i++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(mobData.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(affixData.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyWater.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var propsPower2: Float;
        var str: String;
        var value: Float;
        var propsPower5: Float;
        var flag: Bool;
        var dist: Float;
        var distSq: Float;
        if (this.item.hasAffix("ItemCrash")) {
            (new en.gr.HolyWater.HolyRain(this.parent, this.item, this._level)).init();
            return;
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item4.kind;
            switch (kind5) {
                case Weapon(id):
                    enumParam = id;
                case Active(id):
                    enumParam = id;
                case Talisman(id):
                    enumParam = id;
                case BagItem(id):
                    enumParam = id;
                case __D_Passive:
                    enumParam = null;
                case Consumable(id):
                    enumParam = id;
                case PreciousLoot(id):
                    enumParam = id;
                case Meta(id):
                    enumParam = id;
                case Perk(id):
                    enumParam = id;
                case Skin(id):
                    enumParam = id;
                case Head(id):
                    enumParam = id;
                case Aspect(id):
                    enumParam = id;
                case BossRushStatueUnlock(id):
                    enumParam = id;
            }
            item4._itemData = dataItem4.byId.get(enumParam);
        }
        var range: Null<Float> = item4._itemData.commonProps.explosionRange;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(range, Float), null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item3.kind;
                switch (kind6) {
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item3._itemData = dataItem5.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, item3._itemData.props.power);
            tool.atk.AttackUtils.hit(a, e);
        }
        var range2: Float = cast(range, Float);
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item5.kind;
            switch (kind7) {
                case Weapon(id):
                    enumParam = id;
                case Active(id):
                    enumParam = id;
                case Talisman(id):
                    enumParam = id;
                case BagItem(id):
                    enumParam = id;
                case __D_Passive:
                    enumParam = null;
                case Consumable(id):
                    enumParam = id;
                case PreciousLoot(id):
                    enumParam = id;
                case Meta(id):
                    enumParam = id;
                case Perk(id):
                    enumParam = id;
                case Skin(id):
                    enumParam = id;
                case Head(id):
                    enumParam = id;
                case Aspect(id):
                    enumParam = id;
                case BossRushStatueUnlock(id):
                    enumParam = id;
            }
            item5._itemData = dataItem6.byId.get(enumParam);
        }
        var propsPower: Dynamic = item5._itemData.props.power;
        var valueRnd: libs.Rand = null;
        var valueAvg: Bool = false;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var propsPower3: Array<Float> = propsPower;
                        if (propsPower3.length == 1) {
                            if (valueAvg || Cdb.NO_RANDOM) {
                                propsPower2 = propsPower3[0];
                            } else {
                                var propsPower4: Float = propsPower3[0];
                                if (valueRnd == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + valueRnd.rand() * 0.20000000000000007;
                                }
                                var value5: Float = propsPower4 * value;
                                propsPower5 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                propsPower2 = propsPower5;
                            }
                        } else {
                            if (valueAvg) {
                                propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                            } else {
                                if (valueRnd == null) {
                                    var propsPower5: Float = propsPower3[0];
                                    var propsPower6: Float = propsPower3[1];
                                    propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                } else {
                                    var propsPower7: Float = propsPower3[0];
                                    propsPower2 = propsPower7 + valueRnd.rand() * (propsPower3[1] - propsPower7);
                                }
                            }
                        }
                case TClass(String):
                    enumParam = (propsPower == null ? null : Std.string(propsPower)).substr(1, 999);
                    propsPower2 = cast(Std.parseInt("0x" + enumParam), Int);
                default:
                    propsPower2 = 0.0;
            }
        }
        if (!(0.0 >= propsPower2) && this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            flag = (genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
            if (flag) {
                for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                    if (listCurrentQuadElement == null) {
                        dist = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (dist < range2 && !(0.0 >= propsPower2)) {
                        var is2: Bool = true;
                        if (this.parent != null) {
                            is2 = Std.is(this.parent, en.Hero);
                        }
                        if (is2) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, propsPower2, null, listCurrentQuadElement);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, propsPower2, null, listCurrentQuadElement);
                        }
                    }
                }
            }
        }
        this._level.viewport.shakeS(0.2, 0.2, 0.5);
        var holyWaterY: Float = (this.cy + this.yr) * 24.0;
        var levelMap: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var groundY: Int = levelMap.getGroundY(cx2, this.cy);
        var pf: Platform = levelMap.platformGrid[cx2 + groundY * levelMap.wid];
        if (pf != null && Math.abs(pf.collY - this.cy) <= 6.0) {
            holyWaterY = pf.collY * 24 - 2;
        }
        (new en.gr.HolyWater.HolyFire(this.parent, this.item, this._level, (this.cx + this.xr) * 24.0, holyWaterY)).init();
        var cx3: Int = this.cx;
        var cy2: Int = this.cy;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item6.kind;
            switch (kind8) {
                case Weapon(id):
                    enumParam = id;
                case Active(id):
                    enumParam = id;
                case Talisman(id):
                    enumParam = id;
                case BagItem(id):
                    enumParam = id;
                case __D_Passive:
                    enumParam = null;
                case Consumable(id):
                    enumParam = id;
                case PreciousLoot(id):
                    enumParam = id;
                case Meta(id):
                    enumParam = id;
                case Perk(id):
                    enumParam = id;
                case Skin(id):
                    enumParam = id;
                case Head(id):
                    enumParam = id;
                case Aspect(id):
                    enumParam = id;
                case BossRushStatueUnlock(id):
                    enumParam = id;
            }
            item6._itemData = dataItem7.byId.get(enumParam);
        }
        Bresenham.iterateDisc(cx3, cy2, Std.int(cast(item6._itemData.props.distance, Float)), function(x: Int, y: Int) {
        var kindId: String;
        if (this.sightCheckCase(x, y, (null : Null<Int>))) {
            var level2: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = arg0Item.kind;
                switch (kind2) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                arg0Item._itemData = dataItem.byId.get(kindId);
            }
            var propsDuration: Null<Float> = arg0Item._itemData.props.duration;
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                arg0Item2._itemData = dataItem2.byId.get(kindId);
            }
            var propsDuration2: Null<Float> = arg0Item2._itemData.props.duration;
            var arg0Item3: tool.InventItem = this.item;
            if (arg0Item3._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = arg0Item3.kind;
                switch (kind4) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                arg0Item3._itemData = dataItem3.byId.get(kindId);
            }
            level2.addAreaAffectS(x, y, cast(propsDuration, Float), 88, cast(propsDuration2, Float), Const.scaleHeroValueToTier(arg0Item3._itemData.props.dps, this.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
    }
}

class HolyFire extends Entity {
    @:generated public static var __eclids: Array<Int> = [50492, 38538];

    @:s public var item: tool.InventItem;
    public var tickRate: Float;

    public function new(parent: Entity, item: tool.InventItem, lvl: pr.Level, px: Float, py: Float) {
        super(lvl, Std.int(px * 0.041666666666666664), Std.int(py * 0.041666666666666664));
        this.item = item;
        this.parent = parent;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        this.hei = cast(itemInf.props.height, Float) * 24.0;
        this.radius = cast(itemInf.props.width, Float) * 24.0;
        super.setPosPixel(px, py);
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("destroy", cast(itemInf.props.duration, Float) * this.cd.baseFps, false);
        this._level.lAudio.playEventAt(hxd.Res.sfx.weapon.purpleDLC_HolyWater_Loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null).holdWhile(() -> this.destroyed == false, true, (null : Null<(hxd.snd.Channel) -> Void>));
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        this.tickRate = cast(itemInf.props.tick, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        super.initSprite(Assets.fx, "fxHolyWaterFireStart", 0.5, 0.75, null, null, null, null);
        this.spr.get_anim().play("fxHolyWaterFireStart", null, null).play("fxHolyWaterFireLoop", 99999, true);
        this.spr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.5);
        var endDuration: Float = (this.spr.lib.groups.get("fxHolyWaterFireEnd") : LibGroup).anim.length / 30.0;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("endAnim", (cast(itemInf.props.duration, Float) - endDuration) * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "endAnim") {
            this.spr.get_anim().play("fxHolyWaterFireEnd", null, null);
            this.tickRate = 99999.0;
        } else {
            if (k == "destroy") {
                super.destroy();
            }
        }
    }

    public override function fixedUpdate(): Void {
        var eCd: tool.Cooldown;
        var frames: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var flag: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        var item: tool.InventItem = this.item;
        var itemInf: Rows.ItemRow2 = (cast item.getItemData());
        var area: tool.Area = new tool.Area(this.radius, this.hei);
        area.setRelativePos(this, 0.0, 0.0);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(area, null);
        }
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterByArea(area);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        for (e in targets) {
            eCd = e.cd;
            frames = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck = eCd.fastCheck;
            if (eCd.has("holyDot")) {
                flag = true;
            } else {
                eCd.setF("holyDot", frames, false);
                flag = false;
            }
            if (!flag) {
                dotDmg = (cast this.parent : en.Hero).getDoTValue(this.item, itemInf.props.dps2, e, null);
                e.setAffectS(88, cast(itemInf.props.duration2, Float), dotDmg, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.hasSetF("fxHolyFire", this.tickRate * this.cd.baseFps, false)) {
            this._level.fx.holyFire((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.hei);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyWater.HolyFire.__eclids;
    }
}
