// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import tool.Cooldown.Weapon;

class DeltaCell implements hxbit.Serializable {
    @:s public var e: Entity;
    @:s public var dx: Int;
    @:s public var dy: Int;

    public function new(dx: Int, dy: Int, e: Entity) {
        this.e = e;
        this.dx = dx;
        this.dy = dy;
    }
}

class Active extends Entity {
    public static function create(from: en.Hero, g: en.Grenade, ii: tool.InventItem): en.Active {
        var var11: String;
        var e: en.Active;
        var cannon: en.active.Cannon;
        var ceilTurret: en.active.CeilTurret;
        var crusher: en.active.Crusher;
        var fireTurret: en.active.FireTurret;
        var groundSaw: en.active.GroundSaw;
        var heavyTurret: en.active.HeavyTurret;
        var horizontalTurret: en.active.HorizontalTurret;
        var rootTrap: en.active.RootTrap;
        var standardTurret: en.active.StandardTurret;
        var teslaCoil: en.active.TeslaCoil;
        g.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/barrel_break1.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var iiKind: tool.InventItemKind = ii.kind;
        switch (iiKind) {
            case Weapon(enumParam65):
                var11 = enumParam65;
            case Active(enumParam66):
                var11 = enumParam66;
            case Talisman(enumParam67):
                var11 = enumParam67;
            case BagItem(enumParam68):
                var11 = enumParam68;
            case __D_Passive:
                var11 = null;
            case Consumable(enumParam69):
                var11 = enumParam69;
            case PreciousLoot(enumParam70):
                var11 = enumParam70;
            case Meta(enumParam71):
                var11 = enumParam71;
            case Perk(enumParam72):
                var11 = enumParam72;
            case Skin(enumParam73):
                var11 = enumParam73;
            case Head(enumParam74):
                var11 = enumParam74;
            case Aspect(enumParam75):
                var11 = enumParam75;
            case BossRushStatueUnlock(enumParam76):
                var11 = enumParam76;
        }
        if (var11 == null) {
            e = null;
        } else {
            switch (var11) {
                case "Cannon":
                    cannon = new en.active.Cannon(from, g.cx, g.cy, ii);
                    cannon.init();
                    e = cannon;
                case "CeilTurret":
                    ceilTurret = new en.active.CeilTurret(from, g.cx, g.cy, ii);
                    ceilTurret.init();
                    e = ceilTurret;
                case "Crusher":
                    crusher = new en.active.Crusher(from, g.cx, g.cy, ii);
                    crusher.init();
                    e = crusher;
                case "FireTurret":
                    fireTurret = new en.active.FireTurret(from, g.cx, g.cy, ii);
                    fireTurret.init();
                    e = fireTurret;
                case "GroundSaw":
                    groundSaw = new en.active.GroundSaw(from, g.cx, g.cy, ii);
                    groundSaw.init();
                    e = groundSaw;
                case "HeavyTurret":
                    heavyTurret = new en.active.HeavyTurret(from, g.cx, g.cy, ii);
                    heavyTurret.init();
                    e = heavyTurret;
                case "HorizontalTurret":
                    horizontalTurret = new en.active.HorizontalTurret(from, g.cx, g.cy, ii);
                    horizontalTurret.init();
                    e = horizontalTurret;
                case "RootTrap":
                    rootTrap = new en.active.RootTrap(from, g.cx, g.cy, ii);
                    rootTrap.init();
                    e = rootTrap;
                case "StandardTurret":
                    standardTurret = new en.active.StandardTurret(from, g.cx, g.cy, ii);
                    standardTurret.init();
                    e = standardTurret;
                case "TeslaCoil":
                    teslaCoil = new en.active.TeslaCoil(from, g.cx, g.cy, ii);
                    teslaCoil.init();
                    e = teslaCoil;
                default:
                    e = null;
            }
        }
        if (e == null) {
            throw "Unknown active entity: " + Std.string(ii);
        }
        e.initStats();
        e.deploy();
        return e;
    }

    @:s public var item: tool.InventItem;
    @:s public var deployPoint: tool.CPoint;
    @:s public var activeCells: haxe.ds.IntMap<en.Active.DeltaCell>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var var19: String;
        var var22: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var25: Bool;
        var var79: Rows.ItemRow2;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var26: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var27: Bool;
        var var126: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var154: Float;
        super(h._level, cx, cy);
        this.parent = h;
        super.set_team(this.parent._team);
        this.item = i;
        var relevantTierFor: Int = h.getRelevantTierFor(this.item);
        super.setBrutalityTier(relevantTierFor);
        super.setSurvivalTier(relevantTierFor);
        super.setTacticTier(relevantTierFor);
        this.baseWeight = 0.0;
        this.isObstructingTrap = true;
        var var14: Rows.ItemRow2;
        if (this.item == null) {
            var14 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam164):
                        var19 = enumParam164;
                    case Active(enumParam165):
                        var19 = enumParam165;
                    case Talisman(enumParam166):
                        var19 = enumParam166;
                    case BagItem(enumParam167):
                        var19 = enumParam167;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam168):
                        var19 = enumParam168;
                    case PreciousLoot(enumParam169):
                        var19 = enumParam169;
                    case Meta(enumParam170):
                        var19 = enumParam170;
                    case Perk(enumParam171):
                        var19 = enumParam171;
                    case Skin(enumParam172):
                        var19 = enumParam172;
                    case Head(enumParam173):
                        var19 = enumParam173;
                    case Aspect(enumParam174):
                        var19 = enumParam174;
                    case BossRushStatueUnlock(enumParam175):
                        var19 = enumParam175;
                }
                item3._itemData = dataItem.byId.get(var19);
            }
            var14 = (cast item3._itemData);
        }
        if (var14 != null) {
            if (this.item == null) {
                var22 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam176):
                            var19 = enumParam176;
                        case Active(enumParam177):
                            var19 = enumParam177;
                        case Talisman(enumParam178):
                            var19 = enumParam178;
                        case BagItem(enumParam179):
                            var19 = enumParam179;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam180):
                            var19 = enumParam180;
                        case PreciousLoot(enumParam181):
                            var19 = enumParam181;
                        case Meta(enumParam182):
                            var19 = enumParam182;
                        case Perk(enumParam183):
                            var19 = enumParam183;
                        case Skin(enumParam184):
                            var19 = enumParam184;
                        case Head(enumParam185):
                            var19 = enumParam185;
                        case Aspect(enumParam186):
                            var19 = enumParam186;
                        case BossRushStatueUnlock(enumParam187):
                            var19 = enumParam187;
                    }
                    item4._itemData = dataItem2.byId.get(var19);
                }
                var22 = (cast item4._itemData);
            }
            var25 = cast(var22.commonProps.targetable, Bool);
        } else {
            var25 = false;
        }
        super.set_targetable(var25);
        if (this.item == null) {
            var79 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam188):
                        var19 = enumParam188;
                    case Active(enumParam189):
                        var19 = enumParam189;
                    case Talisman(enumParam190):
                        var19 = enumParam190;
                    case BagItem(enumParam191):
                        var19 = enumParam191;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam192):
                        var19 = enumParam192;
                    case PreciousLoot(enumParam193):
                        var19 = enumParam193;
                    case Meta(enumParam194):
                        var19 = enumParam194;
                    case Perk(enumParam195):
                        var19 = enumParam195;
                    case Skin(enumParam196):
                        var19 = enumParam196;
                    case Head(enumParam197):
                        var19 = enumParam197;
                    case Aspect(enumParam198):
                        var19 = enumParam198;
                    case BossRushStatueUnlock(enumParam199):
                        var19 = enumParam199;
                }
                item5._itemData = dataItem3.byId.get(var19);
            }
            var79 = (cast item5._itemData);
        }
        if (var79 != null) {
            if (this.item == null) {
                var26 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam200):
                            var19 = enumParam200;
                        case Active(enumParam201):
                            var19 = enumParam201;
                        case Talisman(enumParam202):
                            var19 = enumParam202;
                        case BagItem(enumParam203):
                            var19 = enumParam203;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam204):
                            var19 = enumParam204;
                        case PreciousLoot(enumParam205):
                            var19 = enumParam205;
                        case Meta(enumParam206):
                            var19 = enumParam206;
                        case Perk(enumParam207):
                            var19 = enumParam207;
                        case Skin(enumParam208):
                            var19 = enumParam208;
                        case Head(enumParam209):
                            var19 = enumParam209;
                        case Aspect(enumParam210):
                            var19 = enumParam210;
                        case BossRushStatueUnlock(enumParam211):
                            var19 = enumParam211;
                    }
                    item6._itemData = dataItem4.byId.get(var19);
                }
                var26 = (cast item6._itemData);
            }
            var27 = var26.props.life != null;
        } else {
            var27 = false;
        }
        if (var27) {
            if (this.item == null) {
                var126 = null;
            } else {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam212):
                            var19 = enumParam212;
                        case Active(enumParam213):
                            var19 = enumParam213;
                        case Talisman(enumParam214):
                            var19 = enumParam214;
                        case BagItem(enumParam215):
                            var19 = enumParam215;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam216):
                            var19 = enumParam216;
                        case PreciousLoot(enumParam217):
                            var19 = enumParam217;
                        case Meta(enumParam218):
                            var19 = enumParam218;
                        case Perk(enumParam219):
                            var19 = enumParam219;
                        case Skin(enumParam220):
                            var19 = enumParam220;
                        case Head(enumParam221):
                            var19 = enumParam221;
                        case Aspect(enumParam222):
                            var19 = enumParam222;
                        case BossRushStatueUnlock(enumParam223):
                            var19 = enumParam223;
                    }
                    item7._itemData = dataItem5.byId.get(var19);
                }
                var126 = (cast item7._itemData);
            }
            var154 = Const.scaleHeroLifeToTier(cast(var126.props.life, Int), null, h.brutalityTier, h.tacticTier, h.survivalTier);
        } else {
            var154 = 1.0;
        }
        super.initLife(var154, null);
        this.activeCells = new haxe.ds.IntMap<en.Active.DeltaCell>();
        if (this.item != null && this.item.hasTag("NeedPower")) {
            this.setAffectS(36, 99999.0);
        }
    }

    @:generated public static var __eclids: Array<Int> = [30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
        super.set_easeSpritePos(true);
        super.enableBar(16763904, false);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineActivesColor;
        if (Main.ME.options.outlineActives) {
            super.enableOutline();
        }
    }

    public override function onDie(): Void {
        super.onDie();
        this.triggerOnDestroyAffixes();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_depop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275, 8672070, 0.7);
    }

    public function triggerOnDestroyAffixes(): Void {
        if (this.item == null) {
            return;
        }
        if (this.item.hasAffix("GrenadeOnDestroy")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("GrenadeOnDestroy");
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.parent, this.item, inf.props.power);
            a.dmgType = DamageType.ExtraDamage;
            a.breachBonus = -1.0;
            a.addTag(12);
            var g: en.Grenade = new en.Grenade(this, 3.0);
            g.init();
            g.color = 13674063;
            var gSpr: HSprite = g.spr;
            gSpr.set(null, "alchemyGrenade");
            g.isMinorGrenade = true;
            g.cd._setF(369098752,cast(inf.props.duration, Float)*g.cd.baseFps,false);
            g.triggerOnTouchOpponent = true;
            g.throwFree(0.0, -0.5);
            g.onTrigger = () -> {
                var e: tool.Team.TeamIterator;
                this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(inf.props.radius, Float) * 24.0, cast(g.color, Int), 0.3);
                var parent2: Entity = this.parent;
                if (parent2._team == null) {
                    e = null;
                } else {
                    var var120: tool.Team = parent2._team;
                    e = var120.opponentsIterator.reset(var120);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var var26: Bool;
                    if (e1.canBeHitBy(g)) {
                        var var126: Float;
                        if (e1 == null) {
                            var126 = 99999.0;
                        } else {
                            var var128: Float;
                            if (e1 == null) {
                                var128 = 99999.0;
                            } else {
                                var rpHalf228 = 0.020833333333333332;
                                var dx228 = g.cx + g.xr - (e1.cx + e1.xr);
                                var dy228 = g.cy + g.yr - rpHalf228 * g.hei - (e1.cy + e1.yr - rpHalf228 * e1.hei);
                                var128 = dx228 * dx228 + dy228 * dy228;
                            }
                            var126 = Math.sqrt(var128);
                        }
                        var var159: Rows.AffixRow = inf;
                        var26 = var126 <= cast(var159.props.radius, Float);
                    } else {
                        var26 = false;
                    }
                    var var197: Bool;
                    if (var26) {
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = g;
                        var tr0_var13: Bool;
                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                            var tr0_var9: level.LevelMap;
                            if (g._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = g._level.map;
                            }
                            var tr0_eCx: Int = e1.cx;
                            var tr0_eCy: Int = e1.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            var197 = g.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                var tr0_var129: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var16: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    var tr0_var215: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    var tr0_var231: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var35: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        var tr0_var322: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    var197 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            var tr0_var364: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var tr0_var397: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                var tr0_var451: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            var tr0_var480: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var tr0_var516: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                var tr0_var573: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    var197 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var197 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    var197 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        var197 = false;
                    }
                    if (var197) {
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
                var propsRadius: Float = cast(inf.props.radius, Float);
                var propsPower: Dynamic = inf.props.power;
                var trR1_var2: libs.Rand = null;
                var trR1_var3: Bool = false;
                var var779: Float;
                if (propsPower == null) {
                    var779 = 0.0;
                } else {
                    var trR1_typeof2: Type.ValueType = Type.typeof(propsPower);
                    switch (trR1_typeof2) {
                        case TInt, TFloat:
                            var779 = cast(propsPower, Float);
                        case TBool:
                            var779 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR1_var15: Array<Float> = propsPower;
                            if (trR1_var15.length == 1) {
                                if (trR1_var3 || Cdb.NO_RANDOM) {
                                    var779 = trR1_var15[0];
                                } else {
                                    var trR1_var41: Float = trR1_var15[0];
                                    var trR1_var19: Float;
                                    if (trR1_var2 == null) {
                                        trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var51;
                                        trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR1_var63: Float = trR1_var41 * trR1_var19;
                                    var779 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                }
                            } else {
                                if (trR1_var3) {
                                    var779 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                } else {
                                    if (trR1_var2 == null) {
                                        var trR1_var94: Float = trR1_var15[0];
                                        var trR1_var100: Float = trR1_var15[1];
                                        var779 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                    } else {
                                        var trR1_var110: Float = trR1_var15[0];
                                        var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var118;
                                        var779 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var779 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var779 = 0.0;
                    }
                }
                if (!(0.0 >= var779) && g._level != null) {
                    var rpGen:Null<Int>=null;var rpLoot:Null<Int>=null;
                    var var88: Null<Int> = 5;
                    var rpMeta:Null<Int>=null;var rpVisual:Null<Int>=null;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
                    var var921: Bool;
                    if (rpGen != null) {
                        var921 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
                    } else {
                        if (rpLoot != null) {
                            var921 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                        } else {
                            if (var88 != null) {
                                var921 = infosFlagsProps.gameplayFlags & 1 << cast(var88, Int) != 0;
                            } else {
                                if (rpMeta != null) {
                                    var921 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                                } else {
                                    var921 = rpVisual == null || infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var921) {
                        var var956: Float;
                        for (var952 in g._level.listCurrentQuadElements) {
                            if (var952 == null) {
                                var956 = 99999.0;
                            } else {
                                var var958: Float;
                                if (var952 == null) {
                                    var958 = 99999.0;
                                } else {
                                    var rpHalf752 = 0.020833333333333332;
                                    var dx752 = g.cx + g.xr - (var952.cx + var952.xr);
                                    var dy752 = g.cy + g.yr - rpHalf752 * g.hei - (var952.cy + var952.yr - rpHalf752 * var952.hei);
                                    var958 = dx752 * dx752 + dy752 * dy752;
                                }
                                var956 = Math.sqrt(var958);
                            }
                            if (var956 < propsRadius) {
                                var intensityFromDist: Float = g.getIntensityFromDist(var952, propsRadius);
                                var var993: Float = var779 * intensityFromDist;
                                if (var993 <= 0.0) {
                                    continue;
                                }
                                var var995: Bool = true;
                                if (g.parent != null) {
                                    var var997: en.Grenade = g;
                                    var parent3: Entity = var997.parent;
                                    var995 = Std.is(parent3, en.Hero);
                                }
                                if (var995) {
                                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var993, null, var952);
                                } else {
                                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, var993, null, var952);
                                }
                            }
                        }
                    }
                }
                return;
            };
        }
        if (this.item.hasAffix("ArrowsOnDestroy")) {
            var inf1: Rows.AffixRow = Data.affix.byId.get("ArrowsOnDestroy");
            var h: Int = 20;
            var n: Null<Int> = inf1.props.count;
            var var219: Int = 0;
            while (true) {
                if (var219 >= cast(n, Int)) {
                    break;
                }
                var i: Int = var219;
                var219++;
                var curAng: Float = -(Math.PI / (cast(n, Int) - 1)) * i;
                var a1: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.parent, this.item, inf1.props.power);
                a1.breachBonus = -1.0;
                a1.addTag(12);
                var var237: Null<Float> = 1.2 + Math.random() * 0.30000000000000004;
                if (var237 == null) {
                    var237 = 1.0;
                }
                var b: en.Bullet = new en.Bullet(this, a1, curAng, var237, "smallArrow");
                b.init();
                var bSpr: HSprite = b.spr;
                bSpr.set(null, "magicArrow");
                b.offsetOrigin(Math.random()*8.0*(Std.random(2)*2-1),h*(Math.random()*0.5)*(i%2==0?-1:1));
                var var59: en.BulletTail = en.BulletTail.Line(33023, 0.7, null);
                b.tail = var59;
                var random6: Float = Math.random();
                var var350: Float = random6 * 0.02;
                b.bulletDelayF = (var350 <= 0.0 ? 0.0 : 60.0 * var350);
            }
        }
        if (this.item.hasAffix("FireOnDestroy")) {
            var inf2: Rows.AffixRow = Data.affix.byId.get("FireOnDestroy");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (inf, x) -> {
                if (this.sightCheckCase(inf, x, false, null)) {
                    var dmg: Float = Const.scaleHeroValueToTier(inf2.props.dps, this.parent.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
                    this._level.addAreaAffectS(inf, x, cast(inf2.props.aoeDuration, Float), 88, cast(inf2.props.duration, Float), dmg, null);
                }
                return;
            });
        }
        if (this.item.hasAffix("OilAndFireOnDestroy")) {
            var inf3: Rows.AffixRow = Data.affix.byId.get("OilAndFireOnDestroy");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf3.props.radius, Float)), (inf, x) -> this._level.addAreaAffectS(inf, x, cast(inf3.props.aoeDuration, Float), 94, cast(inf3.props.aoeDuration, Float), 0.0, null));
            var dmg: Float = Const.scaleHeroValueToTier(inf3.props.dps, this.parent.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            this._level.addTickAreaAffectS(this.cx,(this._level==null?null:this._level.map).getGroundY(this.cx,this.cy),88,cast(inf3.props.duration,Float),dmg);
        }
        if (this.item.hasAffix("IceOnStop")) {
            var inf4: Rows.AffixRow = Data.affix.byId.get("IceOnStop");
            this._level.fx.frostNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf4.props.radius, Float) * 24.0, null);
            var e:tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var434: tool.Team = this._team;
                e = var434.opponentsIterator.reset(var434);
            }
            while (e.hasNext()) {
                var             e1 = e.next();
                var var439: Float;
                if (e1 == null) {
                    var439 = 99999.0;
                } else {
                    var var441: Float;
                    if (e1 == null) {
                        var441 = 99999.0;
                    } else {
                        var rpHalf885 = 0.020833333333333332;
                        var dx885 = this.cx + this.xr - (e1.cx + e1.xr);
                        var dy885 = this.cy + this.yr - rpHalf885 * this.hei - (e1.cy + e1.yr - rpHalf885 * e1.hei);
                        var441 = dx885 * dx885 + dy885 * dy885;
                    }
                    var439 = Math.sqrt(var441);
                }
                var var507: Bool;
                if (cast(inf4.props.radius, Float) >= var439) {
                    var tr1_rtFlag0:Bool = false;
                    var tr1_rtLimit0:Null<Int> = null;
                    var tr1_rtOwner0:Entity = this;
                    var tr1_var13: Bool;
                    if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                        var tr1_var9: level.LevelMap;
                        if (this._level == null) {
                            tr1_var9 = null;
                        } else {
                            tr1_var9 = this._level.map;
                        }
                        var tr1_eCx: Int = e1.cx;
                        var tr1_eCy: Int = e1.cy;
                        tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                    } else {
                        tr1_var13 = false;
                    }
                    if (tr1_var13) {
                        var507 = super.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr1_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                        var tr1_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                        if (tr1_rtLimit0 != null) {
                            var tr1_var127: Int = tr1_var95;
                            var tr1_var29: Int = tr1_var106;
                            var tr1_var30: Int = tr1_var115;
                            var tr1_var31: Int = tr1_var126;
                            var tr1_var129: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr1_var129 = null;
                            } else {
                                tr1_var129 = (this : Entity)._level.map;
                            }
                            var tr1_var37: Bool;
                            if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var16: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr1_var16 = null;
                                    } else {
                                        tr1_var16 = (this : Entity)._level.map;
                                    }
                                    if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                        if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                            if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                var tr1_rtIndex = tr1_var106 - 1;
                                                tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                            } else {
                                                tr1_var37 = true;
                                            }
                                        } else {
                                            tr1_var37 = false;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = true;
                            }
                            var tr1_var40: Bool;
                            if (!tr1_var37) {
                                var tr1_var215: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var215 = null;
                                } else {
                                    tr1_var215 = (this : Entity)._level.map;
                                }
                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                    tr1_var40 = false;
                                } else {
                                    var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                    if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                }
                            } else {
                                tr1_var40 = true;
                            }
                            var tr1_var341: Bool;
                            if (tr1_var40) {
                                var tr1_var231: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var231 = null;
                                } else {
                                    tr1_var231 = (this : Entity)._level.map;
                                }
                                var tr1_var44: Bool;
                                if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        var tr1_var35: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            tr1_var35 = null;
                                        } else {
                                            tr1_var35 = (this : Entity)._level.map;
                                        }
                                        if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                            if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                    var tr1_rtIndex = tr1_var126 - 1;
                                                    tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                } else {
                                                    tr1_var44 = true;
                                                }
                                            } else {
                                                tr1_var44 = false;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = true;
                                }
                                var tr1_var45: Bool;
                                if (!tr1_var44) {
                                    var tr1_var322: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr1_var322 = null;
                                    } else {
                                        tr1_var322 = (this : Entity)._level.map;
                                    }
                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                    if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                        tr1_var45 = false;
                                    } else {
                                        var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                        if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                    }
                                } else {
                                    tr1_var45 = true;
                                }
                                tr1_var341 = !tr1_var45;
                            } else {
                                tr1_var341 = true;
                            }
                            if (tr1_var341) {
                                var507 = false;
                            } else {
                                var tr1_var344: Int = tr1_var126 - tr1_var106;
                                var tr1_var345: Int = tr1_var115 - tr1_var95;
                                var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                if (tr1_var350) {
                                    tr1_var127 = tr1_var106;
                                    tr1_var29 = tr1_var95;
                                    tr1_var30 = tr1_var126;
                                    tr1_var31 = tr1_var115;
                                }
                                if (tr1_var30 < tr1_var127) {
                                    var tr1_var351: Int = tr1_var127;
                                    tr1_var127 = tr1_var30;
                                    tr1_var30 = tr1_var351;
                                    var tr1_var352: Int = tr1_var29;
                                    tr1_var29 = tr1_var31;
                                    tr1_var31 = tr1_var352;
                                }
                                var tr1_var353: Int = tr1_var30 - tr1_var127;
                                var tr1_var354: Int;
                                var tr1_var354: Int = tr1_var31 - tr1_var29;
                                var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                var tr1_var356: Int = Math.floor(tr1_var356T);
                                var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                var tr1_var49: Int = tr1_var29;
                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                var tr1_var361: Bool = true;
                                if (tr1_var350) {
                                    for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                        var tr1_var364: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var364 = null;
                                        } else {
                                            tr1_var364 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var58: Bool;
                                        if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var tr1_var397: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var397 = null;
                                                } else {
                                                    tr1_var397 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                    if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                        if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                            var tr1_rtIndex = tr1_var362 - 1;
                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var58 = true;
                                                        }
                                                    } else {
                                                        tr1_var58 = false;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = true;
                                        }
                                        var tr1_var60: Bool;
                                        if (!tr1_var58) {
                                            var tr1_var451: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var451 = null;
                                            } else {
                                                tr1_var451 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                            if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                tr1_var60 = false;
                                            } else {
                                                var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                                if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                            }
                                        } else {
                                            tr1_var60 = true;
                                        }
                                        if (!tr1_var60) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var tr1_var471: Int = tr1_var360 - tr1_var356;
                                        tr1_var360 = tr1_var471;
                                        if (tr1_var471 < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += tr1_var353;
                                        }
                                    }
                                } else {
                                    for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                        var tr1_var480: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var480 = null;
                                        } else {
                                            tr1_var480 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var571: Bool;
                                        if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var tr1_var516: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var516 = null;
                                                } else {
                                                    tr1_var516 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                    if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                        if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                            tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var571 = true;
                                                        }
                                                    } else {
                                                        tr1_var571 = false;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = true;
                                        }
                                        var tr1_var581: Bool;
                                        if (!tr1_var571) {
                                            var tr1_var573: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var573 = null;
                                            } else {
                                                tr1_var573 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                            if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                tr1_var581 = false;
                                            } else {
                                                var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                                if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                            }
                                        } else {
                                            tr1_var581 = true;
                                        }
                                        if (!tr1_var581) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var tr1_var594: Int = tr1_var360 - tr1_var356;
                                        tr1_var360 = tr1_var594;
                                        if (tr1_var594 < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += tr1_var353;
                                        }
                                    }
                                }
                                var507 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = tr1_var95;
                            var tr1_var599: Int = tr1_var106;
                            var tr1_var600: Int = tr1_var115;
                            var tr1_var601: Int = tr1_var126;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                var507 = false;
                            } else {
                                var tr1_var605: Int = tr1_var126 - tr1_var106;
                                var tr1_var606: Int = tr1_var115 - tr1_var95;
                                var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                if (tr1_var611) {
                                    tr1_var598 = tr1_var106;
                                    tr1_var599 = tr1_var95;
                                    tr1_var600 = tr1_var126;
                                    tr1_var601 = tr1_var115;
                                }
                                if (tr1_var600 < tr1_var598) {
                                    var tr1_var612: Int = tr1_var598;
                                    tr1_var598 = tr1_var600;
                                    tr1_var600 = tr1_var612;
                                    var tr1_var613: Int = tr1_var599;
                                    tr1_var599 = tr1_var601;
                                    tr1_var601 = tr1_var613;
                                }
                                var tr1_var614: Int = tr1_var600 - tr1_var598;
                                var tr1_var615: Int;
                                var tr1_var615: Int = tr1_var601 - tr1_var599;
                                var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                var tr1_var619: Int = Math.floor(tr1_var619T);
                                var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                var tr1_var624: Int = tr1_var599;
                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                var tr1_var626: Bool = true;
                                if (tr1_var611) {
                                    for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var624, tr1_var630)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var tr1_var633: Int = tr1_var623 - tr1_var619;
                                        tr1_var623 = tr1_var633;
                                        if (tr1_var633 < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += tr1_var614;
                                        }
                                    }
                                } else {
                                    for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var640, tr1_var624)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var tr1_var643: Int = tr1_var623 - tr1_var619;
                                        tr1_var623 = tr1_var643;
                                        if (tr1_var643 < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += tr1_var614;
                                        }
                                    }
                                }
                                var507 = tr1_var626;
                            }
                        }
                    }
                } else {
                    var507 = false;
                }
                if (var507 && e1.canBeHitBy(this)) {
                    e1.setAffectS(23, cast(inf4.props.duration, Float));
                }
            }
        }
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, 0.5, yr);
    }

    public function clearActiveCells(): Void {
        this.activeCells = new haxe.ds.IntMap<en.Active.DeltaCell>();
    }

    public function addActiveCell(dx: Int, dy: Int): Void {
        this.activeCells.set(Const.coordId(dx, dy), new en.Active.DeltaCell(dx, dy, this));
    }

    public function deploy(): Void {
        this.deployPoint = new tool.CPoint(this.cx, this.cy);
        this.spr.alpha = 1.0;
        this.spr.set_visible(true);
        var sprColor: h3d.Vector = this.spr.color;
        sprColor.x = 1.0;
        sprColor.y = 1.0;
        sprColor.z = 1.0;
        sprColor.w = 1.0;
    }

    public override function dispose(): Void {
        super.dispose();
        this.item = null;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function onFatalFallDamage(): Void {
        super.onFatalFallDamage();
        super.kill();
    }

    public function initStats(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.updateDeployedBuffs();
        if (this.item != null) {
            if (this.affects[37].length <= 0) {
                if (this.item.hasAffix("DeployedDmg")) {
                    this.parent.setAffectS(52, 0.1);
                }
                if (this.item.hasAffix("DeployedResist")) {
                    this.parent.setAffectS(53, 0.1);
                }
            }
        }
        if (ui.Console.ME.flags.exists("active")) {
            var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; } = this.activeCells.iterator();
            while (c.hasNext()) {
                var c1: en.Active.DeltaCell;
                c1 = c.next();
                this._level.fx.markerCase(c1.dx + c1.e.cx, c1.dy + c1.e.cy, 65535, 0.03);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Active.__eclids;
    }
}
