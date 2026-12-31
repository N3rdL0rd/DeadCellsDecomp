// This file has been completely decompiled.
package en;

import libs.heaps.slib.SpriteLib;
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
        var kindId: String;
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
        g.explodeSound = hxd.Res.sfx.active.barrel_break1;
        kindId = ii.getKindId();
        if (kindId == null) {
            e = null;
        } else {
            switch (kindId) {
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
        var itemData: Rows.ItemRow2;
        var item4: tool.InventItem;
        var targetable: Bool;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var item6: tool.InventItem;
        var flag: Bool;
        var itemData4: Rows.ItemRow2;
        var item7: tool.InventItem;
        var scaleHeroLifeToTier: Float;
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
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData5 = (cast item3.getItemData());
        }
        if (itemData5 != null) {
            if (this.item == null) {
                itemData = null;
            } else {
                item4 = this.item;
                itemData = (cast item4.getItemData());
            }
            targetable = cast(itemData.commonProps.targetable, Bool);
        } else {
            targetable = false;
        }
        super.set_targetable(targetable);
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData2 = (cast item5.getItemData());
        }
        if (itemData2 != null) {
            if (this.item == null) {
                itemData3 = null;
            } else {
                item6 = this.item;
                itemData3 = (cast item6.getItemData());
            }
            flag = itemData3.props.life != null;
        } else {
            flag = false;
        }
        if (flag) {
            if (this.item == null) {
                itemData4 = null;
            } else {
                item7 = this.item;
                itemData4 = (cast item7.getItemData());
            }
            scaleHeroLifeToTier = Const.scaleHeroLifeToTier(cast(itemData4.props.life, Int), null, h.brutalityTier, h.tacticTier, h.survivalTier);
        } else {
            scaleHeroLifeToTier = 1.0;
        }
        super.initLife(scaleHeroLifeToTier, null);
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
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_depop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275, 8672070, 0.7);
    }

    public function triggerOnDestroyAffixes(): Void {
        if (this.item == null) {
            return;
        }
        if (this.item.hasAffix("GrenadeOnDestroy")) {
            var x2: Rows.AffixRow = Data.affix.byId.get("GrenadeOnDestroy");
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.parent, this.item, x2.props.power);
            a.dmgType = DamageType.ExtraDamage;
            a.breachBonus = -1.0;
            a.addTag(12);
            var g: en.Grenade = new en.Grenade(this, 3.0);
            g.init();
            g.color = 13674063;
            var gSpr: HSprite = g.spr;
            gSpr.set(null, "alchemyGrenade");
            g.isMinorGrenade = true;
            g.cd.setF("gTimer", cast(x2.props.duration, Float)*g.cd.baseFps, false);
            g.triggerOnTouchOpponent = true;
            g.throwFree(0.0, -0.5);
            g.onTrigger = () -> {
                var e: tool.Team.TeamIterator;
                this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(x2.props.radius, Float) * 24.0, cast(g.color, Int), 0.3);
                var parent2: Entity = this.parent;
                if (parent2._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = parent2._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e: Entity = e.next();
                    var flag: Bool;
                    if (e.canBeHitBy(g)) {
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var rpHalf228 = 0.020833333333333332;
                                var dx228 = g.cx + g.xr - (e.cx + e.xr);
                                var dy228 = g.cy + g.yr - rpHalf228 * g.hei - (e.cy + e.yr - rpHalf228 * e.hei);
                                distSq = dx228 * dx228 + dy228 * dy228;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        var inf5: Rows.AffixRow = x2;
                        flag = dist <= cast(inf5.props.radius, Float);
                    } else {
                        flag = false;
                    }
                    var tr0_var361_2: Bool;
                    if (flag) {
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = g;
                        var hasColl: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            var levelMap: level.LevelMap;
                            if (g._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = g._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            tr0_var361_2 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var gCx: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                            var gCenterCy: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                            var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = gCx;
                                var tr0_var29: Int = gCenterCy;
                                var tr0_var30: Int = eCx;
                                var tr0_var31: Int = eCenterCy;
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(gCx >= 0 && gCx < levelMap.wid && gCenterCy >= 0 && gCenterCy < levelMap.hei) || levelMap.hasColl(gCx, gCenterCy) && levelMap.collisions[gCx + gCenterCy * levelMap.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        if (gCx >= 0 && gCx < levelMap.wid && gCenterCy >= 0 && gCenterCy < levelMap.hei) {
                                            if (levelMap.collisions[gCx + gCenterCy * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(gCx, gCenterCy + 1)) {
                                                    var tr0_rtIndex = gCenterCy - 1;
                                                    tr0_var37 = gCx >= 0 && gCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[gCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = gCx + gCenterCy * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                                if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                        var tr0_rtIndex = eCenterCy - 1;
                                                        tr0_var44 = eCx >= 0 && eCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    tr0_var361_2 = false;
                                } else {
                                    var diff: Int = eCenterCy - gCenterCy;
                                    var diff2: Int = eCx - gCx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var tr0_var350: Bool = absDiff > absDiff2;
                                    if (tr0_var350) {
                                        tr0_var127 = gCenterCy;
                                        tr0_var29 = gCx;
                                        tr0_var30 = eCenterCy;
                                        tr0_var31 = eCx;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var diff3: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int;
                                    var diff4: Int = tr0_var31 - tr0_var29;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    var absDiff4: Int = Math.floor(absDiff3);
                                    var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (i in tr0_var127...(tr0_var30 + 1)) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var levelMap: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                        if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                            if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                                var tr0_rtIndex = i - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                var levelMap: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                                if (cellIdx >= levelMap.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                    if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var360 - absDiff4;
                                            tr0_var360 = diff;
                                            if (diff < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += diff3;
                                            }
                                        }
                                    } else {
                                        for (i in tr0_var127...(tr0_var30 + 1)) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var levelMap: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap = null;
                                                    } else {
                                                        levelMap = tr0_rtOwner0._level.map;
                                                    }
                                                    if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                        if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                            if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                                var levelMap: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                                if (cellIdx >= levelMap.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                    if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var360 - absDiff4;
                                            tr0_var360 = diff;
                                            if (diff < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += diff3;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = gCx;
                                var tr0_var599: Int = gCenterCy;
                                var tr0_var600: Int = eCx;
                                var tr0_var601: Int = eCenterCy;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                                if (!(tr0_var61(gCx, gCenterCy) && tr0_var61(eCx, eCenterCy))) {
                                    tr0_var361_2 = false;
                                } else {
                                    var diff: Int = eCenterCy - gCenterCy;
                                    var diff2: Int = eCx - gCx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var tr0_var611: Bool = absDiff > absDiff2;
                                    if (tr0_var611) {
                                        tr0_var598 = gCenterCy;
                                        tr0_var599 = gCx;
                                        tr0_var600 = eCenterCy;
                                        tr0_var601 = eCx;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var diff3: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int;
                                    var diff4: Int = tr0_var601 - tr0_var599;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    var absDiff4: Int = Math.floor(absDiff3);
                                    var tr0_var623: Int = Math.floor(diff3 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (i in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, i)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var623 - absDiff4;
                                            tr0_var623 = diff;
                                            if (diff < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += diff3;
                                            }
                                        }
                                    } else {
                                        for (i in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(i, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var623 - absDiff4;
                                            tr0_var623 = diff;
                                            if (diff < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += diff3;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
                        tool.atk.AttackUtils.hit(a, e);
                    }
                }
                var propsRadius: Float = cast(x2.props.radius, Float);
                var propsPower: Dynamic = x2.props.power;
                var trR1_var2: libs.Rand = null;
                var trR1_var3: Bool = false;
                var propsPower2: Float;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var trR1_typeof2: Type.ValueType = Type.typeof(propsPower);
                    switch (trR1_typeof2) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR1_var15: Array<Float> = propsPower;
                            if (trR1_var15.length == 1) {
                                if (trR1_var3 || Cdb.NO_RANDOM) {
                                    propsPower2 = trR1_var15[0];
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
                                    propsPower2 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                }
                            } else {
                                if (trR1_var3) {
                                    propsPower2 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                } else {
                                    if (trR1_var2 == null) {
                                        var trR1_var94: Float = trR1_var15[0];
                                        var trR1_var100: Float = trR1_var15[1];
                                        propsPower2 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                    } else {
                                        var trR1_var110: Float = trR1_var15[0];
                                        var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var118;
                                        propsPower2 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                if (!(0.0 >= propsPower2) && g._level != null) {
                    var rpGen:Null<Int>=null;var rpLoot:Null<Int>=null;
                    var n2: Null<Int> = 5;
                    var rpMeta:Null<Int>=null;var rpVisual:Null<Int>=null;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
                    var hasFlag: Bool;
                    if (rpGen != null) {
                        hasFlag = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
                    } else {
                        if (rpLoot != null) {
                            hasFlag = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                        } else {
                            if (n2 != null) {
                                hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                            } else {
                                if (rpMeta != null) {
                                    hasFlag = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                                } else {
                                    hasFlag = rpVisual == null || infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                                }
                            }
                        }
                    }
                    if (hasFlag) {
                        var dist: Float;
                        for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                            if (listCurrentQuadElement == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (listCurrentQuadElement == null) {
                                    distSq = 99999.0;
                                } else {
                                    var rpHalf752 = 0.020833333333333332;
                                    var dx752 = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                                    var dy752 = g.cy + g.yr - rpHalf752 * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - rpHalf752 * listCurrentQuadElement.hei);
                                    distSq = dx752 * dx752 + dy752 * dy752;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            if (dist < propsRadius) {
                                var intensityFromDist: Float = g.getIntensityFromDist(listCurrentQuadElement, propsRadius);
                                var baseDmg: Float = propsPower2 * intensityFromDist;
                                if (baseDmg <= 0.0) {
                                    continue;
                                }
                                var is2: Bool = true;
                                if (g.parent != null) {
                                    var grenade: en.Grenade = g;
                                    var parent3: Entity = grenade.parent;
                                    is2 = Std.is(parent3, en.Hero);
                                }
                                if (is2) {
                                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                                } else {
                                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                                }
                            }
                        }
                    }
                }
                return;
            };
        }
        if (this.item.hasAffix("ArrowsOnDestroy")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("ArrowsOnDestroy");
            var h: Int = 20;
            var n: Null<Int> = inf.props.count;
            var n3: Int = 0;
            while (true) {
                if (n3 >= cast(n, Int)) {
                    break;
                }
                var i: Int = n3;
                n3++;
                var curAng: Float = -(Math.PI / (cast(n, Int) - 1)) * i;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.parent, this.item, inf.props.power);
                a.breachBonus = -1.0;
                a.addTag(12);
                var rand: Null<Float> = 1.2 + Math.random() * 0.30000000000000004;
                if (rand == null) {
                    rand = 1.0;
                }
                var b: en.Bullet = new en.Bullet(this, a, curAng, rand, "smallArrow");
                b.init();
                var bSpr: HSprite = b.spr;
                bSpr.set(null, "magicArrow");
                b.offsetOrigin(Math.random()*8.0*(Std.random(2)*2-1),h*(Math.random()*0.5)*(i%2==0?-1:1));
                var line: en.BulletTail = en.BulletTail.Line(33023, 0.7, null);
                b.tail = line;
                var random: Float = Math.random();
                var value3: Float = random * 0.02;
                b.bulletDelayF = (value3 <= 0.0 ? 0.0 : 60.0 * value3);
            }
        }
        if (this.item.hasAffix("FireOnDestroy")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("FireOnDestroy");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.radius, Float)), (x2, y) -> {
                if (this.sightCheckCase(x2, y, false, null)) {
                    var dmg: Float = Const.scaleHeroValueToTier(inf.props.dps, this.parent.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
                    this._level.addAreaAffectS(x2, y, cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), dmg, null);
                }
                return;
            });
        }
        if (this.item.hasAffix("OilAndFireOnDestroy")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("OilAndFireOnDestroy");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.radius, Float)), (x2, y) -> this._level.addAreaAffectS(x2, y, cast(inf.props.aoeDuration, Float), 94, cast(inf.props.aoeDuration, Float), 0.0, null));
            var dmg: Float = Const.scaleHeroValueToTier(inf.props.dps, this.parent.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            this._level.addTickAreaAffectS(this.cx,(this._level==null?null:this._level.map).getGroundY(this.cx,this.cy),88,cast(inf.props.duration,Float),dmg);
        }
        if (this.item.hasAffix("IceOnStop")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("IceOnStop");
            this._level.fx.frostNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0, null);
            var e:tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team2: tool.Team = this._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                var             e = e.next();
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var rpHalf885 = 0.020833333333333332;
                        var dx885 = this.cx + this.xr - (e.cx + e.xr);
                        var dy885 = this.cy + this.yr - rpHalf885 * this.hei - (e.cy + e.yr - rpHalf885 * e.hei);
                        distSq = dx885 * dx885 + dy885 * dy885;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr1_var361_2: Bool;
                if (cast(inf.props.radius, Float) >= dist) {
                    var tr1_rtFlag0:Bool = false;
                    var tr1_rtLimit0:Null<Int> = null;
                    var tr1_rtOwner0:Entity = this;
                    var hasColl: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var levelMap: level.LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var tr1_eCx: Int = e.cx;
                        var tr1_eCy: Int = e.cy;
                        hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr1_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr1_rtLimit0 != null) {
                            var tr1_var127: Int = cx;
                            var tr1_var29: Int = centerCy;
                            var tr1_var30: Int = eCx;
                            var tr1_var31: Int = eCenterCy;
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr1_var37: Bool;
                            if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                        if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(cx, centerCy + 1)) {
                                                var tr1_rtIndex = centerCy - 1;
                                                tr1_var37 = cx >= 0 && cx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = cx + centerCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr1_var40 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                }
                            } else {
                                tr1_var40 = true;
                            }
                            var tr1_var341: Bool;
                            if (tr1_var40) {
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr1_var44: Bool;
                                if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if ((this : Entity)._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = (this : Entity)._level.map;
                                        }
                                        if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                            if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                    var tr1_rtIndex = eCenterCy - 1;
                                                    tr1_var44 = eCx >= 0 && eCx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                    var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr1_var45 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr1_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                    }
                                } else {
                                    tr1_var45 = true;
                                }
                                tr1_var341 = !tr1_var45;
                            } else {
                                tr1_var341 = true;
                            }
                            if (tr1_var341) {
                                tr1_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr1_var350: Bool = absDiff > absDiff2;
                                if (tr1_var350) {
                                    tr1_var127 = centerCy;
                                    tr1_var29 = cx;
                                    tr1_var30 = eCenterCy;
                                    tr1_var31 = eCx;
                                }
                                if (tr1_var30 < tr1_var127) {
                                    var tr1_var351: Int = tr1_var127;
                                    tr1_var127 = tr1_var30;
                                    tr1_var30 = tr1_var351;
                                    var tr1_var352: Int = tr1_var29;
                                    tr1_var29 = tr1_var31;
                                    tr1_var31 = tr1_var352;
                                }
                                var diff3: Int = tr1_var30 - tr1_var127;
                                var tr1_var354: Int;
                                var diff4: Int = tr1_var31 - tr1_var29;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr1_var360: Int = Math.floor(diff3 / 2.0);
                                var tr1_var49: Int = tr1_var29;
                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                var tr1_var361: Bool = true;
                                if (tr1_var350) {
                                    for (i in tr1_var127...(tr1_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var58: Bool;
                                        if (!(tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr1_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr1_var49 + i * levelMap.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                    if (levelMap.collisions[tr1_var49 + i * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(tr1_var49, i + 1)) {
                                                            var tr1_rtIndex = i - 1;
                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[tr1_var49 + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                            var cellIdx: Int = tr1_var49 + i * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr1_var60 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr1_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                            }
                                        } else {
                                            tr1_var60 = true;
                                        }
                                        if (!tr1_var60) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var360 - absDiff4;
                                        tr1_var360 = diff;
                                        if (diff < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr1_var127...(tr1_var30 + 1)) {
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var571: Bool;
                                        if (!(i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei ? levelMap.collisions[i + tr1_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr1_var49 * levelMap.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var levelMap: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    levelMap = null;
                                                } else {
                                                    levelMap = tr1_rtOwner0._level.map;
                                                }
                                                if (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) {
                                                    if (levelMap.collisions[i + tr1_var49 * levelMap.wid] & 8 != 0) {
                                                        if (levelMap.hasColl(i, tr1_var49 + 1)) {
                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                            tr1_var571 = i >= 0 && i < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[i + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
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
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                            var cellIdx: Int = i + tr1_var49 * levelMap.wid;
                                            if (cellIdx >= levelMap.fastSpots.length) {
                                                tr1_var581 = false;
                                            } else {
                                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                                if (fastSpot != null && (tr1_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                            }
                                        } else {
                                            tr1_var581 = true;
                                        }
                                        if (!tr1_var581) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var360 - absDiff4;
                                        tr1_var360 = diff;
                                        if (diff < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += diff3;
                                        }
                                    }
                                }
                                tr1_var361_2 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = cx;
                            var tr1_var599: Int = centerCy;
                            var tr1_var600: Int = eCx;
                            var tr1_var601: Int = eCenterCy;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr1_var61(cx, centerCy) && tr1_var61(eCx, eCenterCy))) {
                                tr1_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - centerCy;
                                var diff2: Int = eCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr1_var611: Bool = absDiff > absDiff2;
                                if (tr1_var611) {
                                    tr1_var598 = centerCy;
                                    tr1_var599 = cx;
                                    tr1_var600 = eCenterCy;
                                    tr1_var601 = eCx;
                                }
                                if (tr1_var600 < tr1_var598) {
                                    var tr1_var612: Int = tr1_var598;
                                    tr1_var598 = tr1_var600;
                                    tr1_var600 = tr1_var612;
                                    var tr1_var613: Int = tr1_var599;
                                    tr1_var599 = tr1_var601;
                                    tr1_var601 = tr1_var613;
                                }
                                var diff3: Int = tr1_var600 - tr1_var598;
                                var tr1_var615: Int;
                                var diff4: Int = tr1_var601 - tr1_var599;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr1_var623: Int = Math.floor(diff3 / 2.0);
                                var tr1_var624: Int = tr1_var599;
                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                var tr1_var626: Bool = true;
                                if (tr1_var611) {
                                    for (i in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var624, i)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var623 - absDiff4;
                                        tr1_var623 = diff;
                                        if (diff < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(i, tr1_var624)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr1_var623 - absDiff4;
                                        tr1_var623 = diff;
                                        if (diff < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += diff3;
                                        }
                                    }
                                }
                                tr1_var361_2 = tr1_var626;
                            }
                        }
                    }
                } else {
                    tr1_var361_2 = false;
                }
                if (tr1_var361_2 && e.canBeHitBy(this)) {
                    e.setAffectS(23, cast(inf.props.duration, Float));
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
                var c2: en.Active.DeltaCell;
                c2 = c.next();
                this._level.fx.markerCase(c2.dx + c2.e.cx, c2.dy + c2.e.cy, 65535, 0.03);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Active.__eclids;
    }
}
