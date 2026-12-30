// This file has been completely decompiled.
package en.gr;

import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Bresenham;
import libs.misc.TType;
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
        var var13: String;
        super(lvl, parent.cx, parent.cy);
        this.item = item;
        this.parent = parent;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam107):
                    var13 = enumParam107;
                case Active(enumParam108):
                    var13 = enumParam108;
                case Talisman(enumParam109):
                    var13 = enumParam109;
                case BagItem(enumParam110):
                    var13 = enumParam110;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam111):
                    var13 = enumParam111;
                case PreciousLoot(enumParam112):
                    var13 = enumParam112;
                case Meta(enumParam113):
                    var13 = enumParam113;
                case Perk(enumParam114):
                    var13 = enumParam114;
                case Skin(enumParam115):
                    var13 = enumParam115;
                case Head(enumParam116):
                    var13 = enumParam116;
                case Aspect(enumParam117):
                    var13 = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    var13 = enumParam118;
            }
            item._itemData = dataItem.byId.get(var13);
        }
        var itemInf: Rows.ItemRow2 = (cast item._itemData);
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(52428800, cast(itemInf.props.duration, Float) * this.cd.baseFps, false);
        super.disableAllPhysics();
        var var80: Null<Float> = 0.5;
        var var30: Null<Float> = cast 3;
        if (var30 == null) {
            var30 = 0.1;
        }
        if (var80 == null) {
            var80 = 0.35;
        }
        this._level.fx.customMask(472931, cast(var80, Float), 0.04, cast(var30, Float), cast(var30, Float) * 1.5, null);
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
        var var9: String;
        
        var var38: ((Float) -> Void);
        super.init();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam156):
                    var9 = enumParam156;
                case Active(enumParam157):
                    var9 = enumParam157;
                case Talisman(enumParam158):
                    var9 = enumParam158;
                case BagItem(enumParam159):
                    var9 = enumParam159;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam160):
                    var9 = enumParam160;
                case PreciousLoot(enumParam161):
                    var9 = enumParam161;
                case Meta(enumParam162):
                    var9 = enumParam162;
                case Perk(enumParam163):
                    var9 = enumParam163;
                case Skin(enumParam164):
                    var9 = enumParam164;
                case Head(enumParam165):
                    var9 = enumParam165;
                case Aspect(enumParam166):
                    var9 = enumParam166;
                case BossRushStatueUnlock(enumParam167):
                    var9 = enumParam167;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: Rows.ItemRow2 = (cast item3._itemData);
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
        var var9: String;
        super.initGfx();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam27):
                    var9 = enumParam27;
                case Active(enumParam28):
                    var9 = enumParam28;
                case Talisman(enumParam29):
                    var9 = enumParam29;
                case BagItem(enumParam30):
                    var9 = enumParam30;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam31):
                    var9 = enumParam31;
                case PreciousLoot(enumParam32):
                    var9 = enumParam32;
                case Meta(enumParam33):
                    var9 = enumParam33;
                case Perk(enumParam34):
                    var9 = enumParam34;
                case Skin(enumParam35):
                    var9 = enumParam35;
                case Head(enumParam36):
                    var9 = enumParam36;
                case Aspect(enumParam37):
                    var9 = enumParam37;
                case BossRushStatueUnlock(enumParam38):
                    var9 = enumParam38;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: Rows.ItemRow2 = (cast item3._itemData);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "destroy") {
            this.destroy();
        }
    }

    public override function destroy(): Void {
        super.destroy();
        var sbRain2: HSpriteBatch = this.sbRain;
        if (sbRain2 != null && sbRain2.parent != null) {
            sbRain2.parent.removeChild(sbRain2);
        }
    }

    public override function fixedUpdate(): Void {
        var var12: String;
        var eCd: tool.Cooldown;
        var var88: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var var41: Bool;
        var dotDmg: Float;
        super.fixedUpdate();
        if (this.sbRain == null) {
            return;
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam119):
                    var12 = enumParam119;
                case Active(enumParam120):
                    var12 = enumParam120;
                case Talisman(enumParam121):
                    var12 = enumParam121;
                case BagItem(enumParam122):
                    var12 = enumParam122;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam123):
                    var12 = enumParam123;
                case PreciousLoot(enumParam124):
                    var12 = enumParam124;
                case Meta(enumParam125):
                    var12 = enumParam125;
                case Perk(enumParam126):
                    var12 = enumParam126;
                case Skin(enumParam127):
                    var12 = enumParam127;
                case Head(enumParam128):
                    var12 = enumParam128;
                case Aspect(enumParam129):
                    var12 = enumParam129;
                case BossRushStatueUnlock(enumParam130):
                    var12 = enumParam130;
            }
            item3._itemData = dataItem.byId.get(var12);
        }
        var itemInf: Rows.ItemRow2 = (cast item3._itemData);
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
        var var28: Array<Entity> = ([] : Array<Entity>);
        for (var35 in th.currents) {
            if (!var35.out) {
                var28.push(var35.e);
            }
        }
        var targets: Array<Entity> = var28;
        for (e in targets) {
            eCd = e.cd;
            var88 = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck2 = eCd.fastCheck;
            if (eCd.fastCheck.exists(-1870659584)) {
                var41 = true;
            } else {
                eCd._setF(-1870659584, var88, false);
                var41 = false;
            }
            if (!var41) {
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
            var play2: AnimManager = this.parent.spr.get_anim().play("carryItem", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 1.0;
            }
            var cd2: tool.Cooldown = this.cd;
            var var54: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-2017460224);
            if (get2 == null || !(var54 < get2.frames)) {
                if (var54 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var54;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(-2017460224, var54);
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
            var var10: pr.Level = rtCaptured._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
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
                var var136: Float;
                var var31: libs.Rand;
                var31 = null;
                var var134: Bool;
                var134 = false;
                if (propsPower == null) {
                    var136 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var136 = cast(propsPower, Float);
                        case TBool:
                            var136 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var40: Array<Float>;
                            var40 = propsPower;
                            if (var40.length == 1) {
                                if (var134 || Cdb.NO_RANDOM) {
                                    var136 = var40[0];
                                } else {
                                    var var152: Float = var40[0];
                                    var var158: Float;
                                    if (var31 == null) {
                                        var158 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var163: Float = (var31.seed * 16807.0) % 2147483647.0;
                                        var31.seed = var163;
                                        var158 = 0.9 + ((Std.int(var163) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var175: Float = var152 * var158;
                                    var136 = (Type.typeof(var40[0]) == Type.ValueType.TInt ? Std.int((var175 > 0.0 ? var175 + 0.5 : (var175 < 0.0 ? var175 - 0.5 : 0.0))) : var175);
                                }
                            } else {
                                if (var134) {
                                    var136 = (var40[0] + var40[1]) * 0.5;
                                } else {
                                    if (var31 == null) {
                                        var var206: Float = var40[0];
                                        var var212: Float = var40[1];
                                        var136 = var206 + Math.random() * (var212 - var206);
                                    } else {
                                        var var222: Float = var40[0];
                                        var var230: Float = (var31.seed * 16807.0) % 2147483647.0;
                                        var31.seed = var230;
                                        var136 = var222 + ((Std.int(var230) & 1073741823) : Int) % 10007 / 10007.0 * (var40[1] - var222);
                                    }
                                }
                            }
                        case TClass(String):
                            var136 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var136 = 0.0;
                    }
                }
                var var262: Int;
                var262 = Std.int((var136 > 0.0 ? var136 + 0.5 : (var136 < 0.0 ? var136 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var263: Int;
                var263 = 0;
                var rtBound:Int = var262;
                while (var263 < rtBound) {
                    var263++;
                    var create2: en.mob.S_HeroChicken;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var var16: String;
        var var126: Rows.ItemRow2;
        var props2: Rows.ItemRowProps;
        var var39: Float;
        var var266: String;
        var var51: Float;
        var var205: Float;
        var var285: Bool;
        var var318: Float;
        var var320: Float;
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
                    var16 = enumParam432;
                case Active(enumParam433):
                    var16 = enumParam433;
                case Talisman(enumParam434):
                    var16 = enumParam434;
                case BagItem(enumParam435):
                    var16 = enumParam435;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam436):
                    var16 = enumParam436;
                case PreciousLoot(enumParam437):
                    var16 = enumParam437;
                case Meta(enumParam438):
                    var16 = enumParam438;
                case Perk(enumParam439):
                    var16 = enumParam439;
                case Skin(enumParam440):
                    var16 = enumParam440;
                case Head(enumParam441):
                    var16 = enumParam441;
                case Aspect(enumParam442):
                    var16 = enumParam442;
                case BossRushStatueUnlock(enumParam443):
                    var16 = enumParam443;
            }
            item4._itemData = dataItem4.byId.get(var16);
        }
        var range: Null<Float> = item4._itemData.commonProps.explosionRange;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(range, Float), null);
        var var26: Array<Entity> = ([] : Array<Entity>);
        for (var33 in th.currents) {
            if (!var33.out) {
                var26.push(var33.e);
            }
        }
        var targets: Array<Entity> = var26;
        for (e in targets) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item3.kind;
                switch (kind6) {
                    case Weapon(enumParam444):
                        var16 = enumParam444;
                    case Active(enumParam445):
                        var16 = enumParam445;
                    case Talisman(enumParam446):
                        var16 = enumParam446;
                    case BagItem(enumParam447):
                        var16 = enumParam447;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam448):
                        var16 = enumParam448;
                    case PreciousLoot(enumParam449):
                        var16 = enumParam449;
                    case Meta(enumParam450):
                        var16 = enumParam450;
                    case Perk(enumParam451):
                        var16 = enumParam451;
                    case Skin(enumParam452):
                        var16 = enumParam452;
                    case Head(enumParam453):
                        var16 = enumParam453;
                    case Aspect(enumParam454):
                        var16 = enumParam454;
                    case BossRushStatueUnlock(enumParam455):
                        var16 = enumParam455;
                }
                item3._itemData = dataItem5.byId.get(var16);
            }
            var126 = (cast item3._itemData);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, item3._itemData.props.power);
            tool.atk.AttackUtils.hit(a, e);
        }
        var var128: Float = cast(range, Float);
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item5.kind;
            switch (kind7) {
                case Weapon(enumParam456):
                    var16 = enumParam456;
                case Active(enumParam457):
                    var16 = enumParam457;
                case Talisman(enumParam458):
                    var16 = enumParam458;
                case BagItem(enumParam459):
                    var16 = enumParam459;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam460):
                    var16 = enumParam460;
                case PreciousLoot(enumParam461):
                    var16 = enumParam461;
                case Meta(enumParam462):
                    var16 = enumParam462;
                case Perk(enumParam463):
                    var16 = enumParam463;
                case Skin(enumParam464):
                    var16 = enumParam464;
                case Head(enumParam465):
                    var16 = enumParam465;
                case Aspect(enumParam466):
                    var16 = enumParam466;
                case BossRushStatueUnlock(enumParam467):
                    var16 = enumParam467;
            }
            item5._itemData = dataItem6.byId.get(var16);
        }
        var propsPower: Dynamic = item5._itemData.props.power;
        var valueRnd1: libs.Rand = null;
        var valueAvg1: Bool = false;
        if (propsPower == null) {
            var39 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var39 = cast(propsPower, Float);
                case TBool:
                    var39 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var var48: Array<Float> = propsPower;
                        if (var48.length == 1) {
                            if (valueAvg1 || Cdb.NO_RANDOM) {
                                var39 = var48[0];
                            } else {
                                var var170: Float = var48[0];
                                if (valueRnd1 == null) {
                                    var51 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var51 = 0.9 + valueRnd1.rand() * 0.20000000000000007;
                                }
                                var var192: Float = var170 * var51;
                                var205 = (Type.typeof(var48[0]) == Type.ValueType.TInt ? Std.int((var192 > 0.0 ? var192 + 0.5 : (var192 < 0.0 ? var192 - 0.5 : 0.0))) : var192);
                                var39 = var205;
                            }
                        } else {
                            if (valueAvg1) {
                                var39 = (var48[0] + var48[1]) * 0.5;
                            } else {
                                if (valueRnd1 == null) {
                                    var var223: Float = var48[0];
                                    var var229: Float = var48[1];
                                    var39 = var223 + Math.random() * (var229 - var223);
                                } else {
                                    var var239: Float = var48[0];
                                    var39 = var239 + valueRnd1.rand() * (var48[1] - var239);
                                }
                            }
                        }
                case TClass(String):
                    var16 = (propsPower == null ? null : Std.string(propsPower)).substr(1, 999);
                    var39 = cast(Std.parseInt("0x" + var16), Int);
                default:
                    var39 = 0.0;
            }
        }
        if (!(0.0 >= var39) && this._level != null) {
            var genBit1: Null<Int> = null;
            var lootBit1: Null<Int> = null;
            var var58: Null<Int> = 5;
            var metaBit1: Null<Int> = null;
            var visualBit1: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            var285 = (genBit1 != null ? infosFlagsProps.genFlags & 1 << cast(genBit1, Int) != 0 : (lootBit1 != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit1, Int) != 0 : (var58 != null ? infosFlagsProps.gameplayFlags & 1 << cast(var58, Int) != 0 : (metaBit1 != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit1, Int) != 0 : (visualBit1 != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit1, Int) != 0 : true)))));
            if (var285) {
                for (var314 in this._level.listCurrentQuadElements) {
                    if (var314 == null) {
                        var318 = 99999.0;
                    } else {
                        if (var314 == null) {
                            var320 = 99999.0;
                        } else {
                            var var330: Float = this.cx + this.xr - (var314.cx + var314.xr);
                            var var343: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (var314.cy + var314.yr - 0.020833333333333332 * var314.hei);
                            var320 = var330 * var330 + var343 * var343;
                        }
                        var318 = Math.sqrt(var320);
                    }
                    if (var318 < var128 && !(0.0 >= var39)) {
                        var var349: Bool = true;
                        if (this.parent != null) {
                            var349 = Std.is(this.parent, en.Hero);
                        }
                        if (var349) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var39, null, var314);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var39, null, var314);
                        }
                    }
                }
            }
        }
        this._level.viewport.shakeS(0.2, 0.2, 0.5);
        var holyWaterY: Float = (this.cy + this.yr) * 24.0;
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var groundY: Int = map2.getGroundY(cx2, this.cy);
        var pf: Platform = map2.platformGrid[cx2 + groundY * map2.wid];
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
                    var16 = enumParam468;
                case Active(enumParam469):
                    var16 = enumParam469;
                case Talisman(enumParam470):
                    var16 = enumParam470;
                case BagItem(enumParam471):
                    var16 = enumParam471;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam472):
                    var16 = enumParam472;
                case PreciousLoot(enumParam473):
                    var16 = enumParam473;
                case Meta(enumParam474):
                    var16 = enumParam474;
                case Perk(enumParam475):
                    var16 = enumParam475;
                case Skin(enumParam476):
                    var16 = enumParam476;
                case Head(enumParam477):
                    var16 = enumParam477;
                case Aspect(enumParam478):
                    var16 = enumParam478;
                case BossRushStatueUnlock(enumParam479):
                    var16 = enumParam479;
            }
            item6._itemData = dataItem7.byId.get(var16);
        }
        Bresenham.iterateDisc(cx3, cy2, Std.int(cast(item6._itemData.props.distance, Float)), function(x: Int, y: Int) {
        var var16: String;
        if (this.sightCheckCase(x, y, (null : Null<Int>))) {
            var var8: pr.Level = this._level;
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = arg0Item.kind;
                switch (kind2) {
                    case Weapon(enumParam98):
                        var16 = enumParam98;
                    case Active(enumParam99):
                        var16 = enumParam99;
                    case Talisman(enumParam100):
                        var16 = enumParam100;
                    case BagItem(enumParam101):
                        var16 = enumParam101;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam102):
                        var16 = enumParam102;
                    case PreciousLoot(enumParam103):
                        var16 = enumParam103;
                    case Meta(enumParam104):
                        var16 = enumParam104;
                    case Perk(enumParam105):
                        var16 = enumParam105;
                    case Skin(enumParam106):
                        var16 = enumParam106;
                    case Head(enumParam107):
                        var16 = enumParam107;
                    case Aspect(enumParam108):
                        var16 = enumParam108;
                    case BossRushStatueUnlock(enumParam109):
                        var16 = enumParam109;
                }
                arg0Item._itemData = dataItem.byId.get(var16);
            }
            var propsDuration: Null<Float> = arg0Item._itemData.props.duration;
            var arg0Item2: tool.InventItem = this.item;
            if (arg0Item2._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = arg0Item2.kind;
                switch (kind3) {
                    case Weapon(enumParam110):
                        var16 = enumParam110;
                    case Active(enumParam111):
                        var16 = enumParam111;
                    case Talisman(enumParam112):
                        var16 = enumParam112;
                    case BagItem(enumParam113):
                        var16 = enumParam113;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam114):
                        var16 = enumParam114;
                    case PreciousLoot(enumParam115):
                        var16 = enumParam115;
                    case Meta(enumParam116):
                        var16 = enumParam116;
                    case Perk(enumParam117):
                        var16 = enumParam117;
                    case Skin(enumParam118):
                        var16 = enumParam118;
                    case Head(enumParam119):
                        var16 = enumParam119;
                    case Aspect(enumParam120):
                        var16 = enumParam120;
                    case BossRushStatueUnlock(enumParam121):
                        var16 = enumParam121;
                }
                arg0Item2._itemData = dataItem2.byId.get(var16);
            }
            var propsDuration2: Null<Float> = arg0Item2._itemData.props.duration;
            var arg0Item3: tool.InventItem = this.item;
            if (arg0Item3._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = arg0Item3.kind;
                switch (kind4) {
                    case Weapon(enumParam122):
                        var16 = enumParam122;
                    case Active(enumParam123):
                        var16 = enumParam123;
                    case Talisman(enumParam124):
                        var16 = enumParam124;
                    case BagItem(enumParam125):
                        var16 = enumParam125;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam126):
                        var16 = enumParam126;
                    case PreciousLoot(enumParam127):
                        var16 = enumParam127;
                    case Meta(enumParam128):
                        var16 = enumParam128;
                    case Perk(enumParam129):
                        var16 = enumParam129;
                    case Skin(enumParam130):
                        var16 = enumParam130;
                    case Head(enumParam131):
                        var16 = enumParam131;
                    case Aspect(enumParam132):
                        var16 = enumParam132;
                    case BossRushStatueUnlock(enumParam133):
                        var16 = enumParam133;
                }
                arg0Item3._itemData = dataItem3.byId.get(var16);
            }
            var8.addAreaAffectS(x, y, cast(propsDuration, Float), 88, cast(propsDuration2, Float), Const.scaleHeroValueToTier(arg0Item3._itemData.props.dps, this.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
    });
    }

}
