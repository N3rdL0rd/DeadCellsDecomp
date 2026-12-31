// This file has been completely decompiled.
package en.gr;

import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Bresenham;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;

class HolyRain extends Entity {
    @:generated public static var __eclids: Array<Int> = [47622, 38538];

    @:s public var item: tool.InventItem;
    public var tickRate: Float;
    public var sbRain: HSpriteBatch;

    public function new(parent: Entity, item: tool.InventItem, lvl: pr.Level) {
        var enumParam: String;
        super(lvl, parent.cx, parent.cy);
        this.item = item;
        this.parent = parent;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam107):
                    enumParam = enumParam107;
                case Active(enumParam108):
                    enumParam = enumParam108;
                case Talisman(enumParam109):
                    enumParam = enumParam109;
                case BagItem(enumParam110):
                    enumParam = enumParam110;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam111):
                    enumParam = enumParam111;
                case PreciousLoot(enumParam112):
                    enumParam = enumParam112;
                case Meta(enumParam113):
                    enumParam = enumParam113;
                case Perk(enumParam114):
                    enumParam = enumParam114;
                case Skin(enumParam115):
                    enumParam = enumParam115;
                case Head(enumParam116):
                    enumParam = enumParam116;
                case Aspect(enumParam117):
                    enumParam = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    enumParam = enumParam118;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemInf: Rows.ItemRow2 = (cast item._itemData);
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(52428800, cast(itemInf.props.duration, Float) * this.cd.baseFps, false);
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
        var enumParam: String;

        var fn: ((Float) -> Void);
        super.init();
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam156):
                    enumParam = enumParam156;
                case Active(enumParam157):
                    enumParam = enumParam157;
                case Talisman(enumParam158):
                    enumParam = enumParam158;
                case BagItem(enumParam159):
                    enumParam = enumParam159;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam160):
                    enumParam = enumParam160;
                case PreciousLoot(enumParam161):
                    enumParam = enumParam161;
                case Meta(enumParam162):
                    enumParam = enumParam162;
                case Perk(enumParam163):
                    enumParam = enumParam163;
                case Skin(enumParam164):
                    enumParam = enumParam164;
                case Head(enumParam165):
                    enumParam = enumParam165;
                case Aspect(enumParam166):
                    enumParam = enumParam166;
                case BossRushStatueUnlock(enumParam167):
                    enumParam = enumParam167;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemInf: Rows.ItemRow2 = (cast item._itemData);
        this.tickRate = cast(itemInf.props.tick, Float) * cast((cast Data.affix.byId.get("ItemCrash") : Rows.AffixRow).props.multiplier, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
        if (this._level.map.infos.props.biomeType == 1) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 - 192.0);
            var tw2: Tweenie = this._level.tw;

            var _tween: Tween = tw2.create_(function(): Dynamic { return this._level.scroller.lightningAmount; }, function(_setV: Dynamic): Void { this._level.scroller.lightningAmount = cast(_setV, Float); }, cast 1, 0.0, TType.TEaseIn, 1000.0);
        }
        var thunderSoundsDeck: Array<hxd.res.Sound> = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        var sound: hxd.res.Sound = thunderSoundsDeck[Std.random(thunderSoundsDeck.length - 1 + 1)];
        var event: Event = this._level.lAudio.playEvent(sound, cast 1, null, null);
        var lowPassGain: Float = 0.4;
        event.lowPass = lowPassGain;
        Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(itemInf.props.distance, Float) * 7.2), (this_, x) -> {
        if (this.sightCheckCase(this_, x, false, null)) {
            this._level.addAreaAffectS(this_, x, cast(itemInf.props.duration, Float), 88, cast(itemInf.props.duration, Float), 0.0, null);
        }
        return;
    });
    }

    public override function initGfx(): Void {
        var enumParam: String;
        super.initGfx();
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam27):
                    enumParam = enumParam27;
                case Active(enumParam28):
                    enumParam = enumParam28;
                case Talisman(enumParam29):
                    enumParam = enumParam29;
                case BagItem(enumParam30):
                    enumParam = enumParam30;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam31):
                    enumParam = enumParam31;
                case PreciousLoot(enumParam32):
                    enumParam = enumParam32;
                case Meta(enumParam33):
                    enumParam = enumParam33;
                case Perk(enumParam34):
                    enumParam = enumParam34;
                case Skin(enumParam35):
                    enumParam = enumParam35;
                case Head(enumParam36):
                    enumParam = enumParam36;
                case Aspect(enumParam37):
                    enumParam = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    enumParam = enumParam38;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemInf: Rows.ItemRow2 = (cast item._itemData);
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
        var enumParam: String;
        var eCd: tool.Cooldown;
        var value: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var flag: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        if (this.sbRain == null) {
            return;
        }
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam119):
                    enumParam = enumParam119;
                case Active(enumParam120):
                    enumParam = enumParam120;
                case Talisman(enumParam121):
                    enumParam = enumParam121;
                case BagItem(enumParam122):
                    enumParam = enumParam122;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam123):
                    enumParam = enumParam123;
                case PreciousLoot(enumParam124):
                    enumParam = enumParam124;
                case Meta(enumParam125):
                    enumParam = enumParam125;
                case Perk(enumParam126):
                    enumParam = enumParam126;
                case Skin(enumParam127):
                    enumParam = enumParam127;
                case Head(enumParam128):
                    enumParam = enumParam128;
                case Aspect(enumParam129):
                    enumParam = enumParam129;
                case BossRushStatueUnlock(enumParam130):
                    enumParam = enumParam130;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemInf: Rows.ItemRow2 = (cast item._itemData);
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
            value = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck = eCd.fastCheck;
            if (eCd.fastCheck.exists(-1870659584)) {
                flag = true;
            } else {
                eCd._setF(-1870659584, value, false);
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
            this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_HolyWater_legendary.wav", hxd.res.Sound); }) : hxd.res.Sound);
            this.throwOnCreate = false;
            this.visible = false;
            (cast this.parent : en.Hero).lockControlsS(0.8);
            this.parent.setAffectS(28, 1.0);
            var play: AnimManager = this.parent.spr.get_anim().play("carryItem", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 1.0;
            }
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-2017460224);
            if (get2 == null || !(frames < get2.frames)) {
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
                        cdInst = new tool.Cooldown.ToolCdInst(-2017460224, frames);
                        cd2.fastCheck.set(-2017460224, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_HolyWater.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
            this.cd._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16593201, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var rtCaptured:en.Grenade = this;
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare" && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: Rows.AffixRow;
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: Rows.AffixRow;
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var level2: pr.Level = rtCaptured._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow;
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: Rows.AffixRow;
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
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
                var n2: Int;
                n2 = 0;
                var rtBound:Int = n;
                while (n2 < rtBound) {
                    n2++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var value2: Float;
        var flag: Bool;
        var value3: Float;
        var value4: Float;
        if (this.item.hasAffix("ItemCrash")) {
            (new en.gr.HolyWater.HolyRain(this.parent, this.item, this._level)).init();
            return;
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item4.kind;
            switch (kind5) {
                case Weapon(enumParam432):
                    enumParam = enumParam432;
                case Active(enumParam433):
                    enumParam = enumParam433;
                case Talisman(enumParam434):
                    enumParam = enumParam434;
                case BagItem(enumParam435):
                    enumParam = enumParam435;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam436):
                    enumParam = enumParam436;
                case PreciousLoot(enumParam437):
                    enumParam = enumParam437;
                case Meta(enumParam438):
                    enumParam = enumParam438;
                case Perk(enumParam439):
                    enumParam = enumParam439;
                case Skin(enumParam440):
                    enumParam = enumParam440;
                case Head(enumParam441):
                    enumParam = enumParam441;
                case Aspect(enumParam442):
                    enumParam = enumParam442;
                case BossRushStatueUnlock(enumParam443):
                    enumParam = enumParam443;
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
                    case Weapon(enumParam444):
                        enumParam = enumParam444;
                    case Active(enumParam445):
                        enumParam = enumParam445;
                    case Talisman(enumParam446):
                        enumParam = enumParam446;
                    case BagItem(enumParam447):
                        enumParam = enumParam447;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam448):
                        enumParam = enumParam448;
                    case PreciousLoot(enumParam449):
                        enumParam = enumParam449;
                    case Meta(enumParam450):
                        enumParam = enumParam450;
                    case Perk(enumParam451):
                        enumParam = enumParam451;
                    case Skin(enumParam452):
                        enumParam = enumParam452;
                    case Head(enumParam453):
                        enumParam = enumParam453;
                    case Aspect(enumParam454):
                        enumParam = enumParam454;
                    case BossRushStatueUnlock(enumParam455):
                        enumParam = enumParam455;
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
                case Weapon(enumParam456):
                    enumParam = enumParam456;
                case Active(enumParam457):
                    enumParam = enumParam457;
                case Talisman(enumParam458):
                    enumParam = enumParam458;
                case BagItem(enumParam459):
                    enumParam = enumParam459;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam460):
                    enumParam = enumParam460;
                case PreciousLoot(enumParam461):
                    enumParam = enumParam461;
                case Meta(enumParam462):
                    enumParam = enumParam462;
                case Perk(enumParam463):
                    enumParam = enumParam463;
                case Skin(enumParam464):
                    enumParam = enumParam464;
                case Head(enumParam465):
                    enumParam = enumParam465;
                case Aspect(enumParam466):
                    enumParam = enumParam466;
                case BossRushStatueUnlock(enumParam467):
                    enumParam = enumParam467;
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
                                value2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                propsPower2 = value2;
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
                        value3 = 99999.0;
                    } else {
                        if (listCurrentQuadElement == null) {
                            value4 = 99999.0;
                        } else {
                            var value6: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                            var value7: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                            value4 = value6 * value6 + value7 * value7;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    if (value3 < range2 && !(0.0 >= propsPower2)) {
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
        var map: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var groundY: Int = map.getGroundY(cx2, this.cy);
        var pf: Platform = map.platformGrid[cx2 + groundY * map.wid];
        if (pf != null && Math.abs(pf.collY - this.cy) <= 6.0) {
            holyWaterY = pf.collY * 24 - 2;
        }
        (new en.gr.HolyFire(this.parent, this.item, this._level, (this.cx + this.xr) * 24.0, holyWaterY)).init();
        var cx3: Int = this.cx;
        var cy2: Int = this.cy;
        var item6: tool.InventItem = this.item;
        if (item6._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item6.kind;
            switch (kind8) {
                case Weapon(enumParam468):
                    enumParam = enumParam468;
                case Active(enumParam469):
                    enumParam = enumParam469;
                case Talisman(enumParam470):
                    enumParam = enumParam470;
                case BagItem(enumParam471):
                    enumParam = enumParam471;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam472):
                    enumParam = enumParam472;
                case PreciousLoot(enumParam473):
                    enumParam = enumParam473;
                case Meta(enumParam474):
                    enumParam = enumParam474;
                case Perk(enumParam475):
                    enumParam = enumParam475;
                case Skin(enumParam476):
                    enumParam = enumParam476;
                case Head(enumParam477):
                    enumParam = enumParam477;
                case Aspect(enumParam478):
                    enumParam = enumParam478;
                case BossRushStatueUnlock(enumParam479):
                    enumParam = enumParam479;
            }
            item6._itemData = dataItem7.byId.get(enumParam);
        }
        Bresenham.iterateDisc(cx3, cy2, Std.int(cast(item6._itemData.props.distance, Float)), function(x: Int, y: Int) {
        var enumParam: String;
        if (this.sightCheckCase(x, y, (null : Null<Int>))) {
            var level2: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam98):
                        enumParam = enumParam98;
                    case Active(enumParam99):
                        enumParam = enumParam99;
                    case Talisman(enumParam100):
                        enumParam = enumParam100;
                    case BagItem(enumParam101):
                        enumParam = enumParam101;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam102):
                        enumParam = enumParam102;
                    case PreciousLoot(enumParam103):
                        enumParam = enumParam103;
                    case Meta(enumParam104):
                        enumParam = enumParam104;
                    case Perk(enumParam105):
                        enumParam = enumParam105;
                    case Skin(enumParam106):
                        enumParam = enumParam106;
                    case Head(enumParam107):
                        enumParam = enumParam107;
                    case Aspect(enumParam108):
                        enumParam = enumParam108;
                    case BossRushStatueUnlock(enumParam109):
                        enumParam = enumParam109;
                }
                arg0Item._itemData = dataItem.byId.get(enumParam);
            }
            var propsDuration: Null<Float> = arg0Item._itemData.props.duration;
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(enumParam110):
                        enumParam = enumParam110;
                    case Active(enumParam111):
                        enumParam = enumParam111;
                    case Talisman(enumParam112):
                        enumParam = enumParam112;
                    case BagItem(enumParam113):
                        enumParam = enumParam113;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam114):
                        enumParam = enumParam114;
                    case PreciousLoot(enumParam115):
                        enumParam = enumParam115;
                    case Meta(enumParam116):
                        enumParam = enumParam116;
                    case Perk(enumParam117):
                        enumParam = enumParam117;
                    case Skin(enumParam118):
                        enumParam = enumParam118;
                    case Head(enumParam119):
                        enumParam = enumParam119;
                    case Aspect(enumParam120):
                        enumParam = enumParam120;
                    case BossRushStatueUnlock(enumParam121):
                        enumParam = enumParam121;
                }
                arg0Item2._itemData = dataItem2.byId.get(enumParam);
            }
            var propsDuration2: Null<Float> = arg0Item2._itemData.props.duration;
            var arg0Item3: tool.InventItem = this.item;
            if (arg0Item3._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = arg0Item3.kind;
                switch (kind4) {
                    case Weapon(enumParam122):
                        enumParam = enumParam122;
                    case Active(enumParam123):
                        enumParam = enumParam123;
                    case Talisman(enumParam124):
                        enumParam = enumParam124;
                    case BagItem(enumParam125):
                        enumParam = enumParam125;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam126):
                        enumParam = enumParam126;
                    case PreciousLoot(enumParam127):
                        enumParam = enumParam127;
                    case Meta(enumParam128):
                        enumParam = enumParam128;
                    case Perk(enumParam129):
                        enumParam = enumParam129;
                    case Skin(enumParam130):
                        enumParam = enumParam130;
                    case Head(enumParam131):
                        enumParam = enumParam131;
                    case Aspect(enumParam132):
                        enumParam = enumParam132;
                    case BossRushStatueUnlock(enumParam133):
                        enumParam = enumParam133;
                }
                arg0Item3._itemData = dataItem3.byId.get(enumParam);
            }
            level2.addAreaAffectS(x, y, cast(propsDuration, Float), 88, cast(propsDuration2, Float), Const.scaleHeroValueToTier(arg0Item3._itemData.props.dps, this.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
    }
}
