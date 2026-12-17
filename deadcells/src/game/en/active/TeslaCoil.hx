// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class TeslaCoil extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.TeslaCoil);
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.TeslaCoil {
        var e: en.active.TeslaCoil = new en.active.TeslaCoil(h, cx, cy, i);
        e.init();
        return e;
    }

    public var rangeCase: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 33.599999999999994;
        this.radius = 28.799999999999997;
    }

    public static var __eclids: Array<Int> = [58319, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretCoil", 0.5, 0.5, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventAt((cast loader.loadCache("sfx/active/active_teslaCoil_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
        super.setGlowColor(47871, null, null, null);
    }

    public override function initStats(): Void {
        var var3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String = "";
        super.initStats();
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam48):
                        var9 = enumParam48;
                    case Active(enumParam49):
                        var9 = enumParam49;
                    case Talisman(enumParam50):
                        var9 = enumParam50;
                    case BagItem(enumParam51):
                        var9 = enumParam51;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam52):
                        var9 = enumParam52;
                    case PreciousLoot(enumParam53):
                        var9 = enumParam53;
                    case Meta(enumParam54):
                        var9 = enumParam54;
                    case Perk(enumParam55):
                        var9 = enumParam55;
                    case Skin(enumParam56):
                        var9 = enumParam56;
                    case Head(enumParam57):
                        var9 = enumParam57;
                    case Aspect(enumParam58):
                        var9 = enumParam58;
                    case BossRushStatueUnlock(enumParam59):
                        var9 = enumParam59;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = item3._itemData;
        }
        this.rangeCase = Std.int(cast(var3.props.range, Float));
        super.clearActiveCells();
        for (tile in Bresenham.getDisc(this.cx, this.cy, this.rangeCase)) {
            super.addActiveCell(tile.x - this.cx, tile.y - this.cy);
        }
    }

    public override function getAttackTarget(): Entity {
        var var8: tool.Team.TeamMobIterator;
        var e: en.Mob;
        var exists2: Bool;
        var var20: Bool;
        var var18: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var wid2: Int;
        var eCx2: Int;
        var var124: Int;
        var eCy2: Int;
        var var134: Bool;
        var cx4: Int;
        var cx2: Float;
        var xr2: Float;
        var var141: Int;
        var cy3: Int;
        var cy4: Float;
        var yr2: Float;
        var var146: Float;
        var hei2: Float;
        var var152: Int;
        var eCx3: Int;
        var eCx4: Float;
        var eXr: Float;
        var var161: Int;
        var eCy3: Int;
        var eCy4: Float;
        var eYr: Float;
        var var166: Float;
        var eHei: Float;
        var var172: Int;
        var var173: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var175: LevelMap;
        var wid3: Int;
        var var194: Bool;
        var wid5: Int;
        var var22: LevelMap;
        var var43: Bool;
        var var261: LevelMap;
        var var263: Int;
        var wid6: Int;
        var var266: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var274: Int;
        var var280: LevelMap;
        var wid7: Int;
        var var302: Bool;
        var wid8: Int;
        var var41: LevelMap;
        var var47: Bool;
        var var371: LevelMap;
        var var373: Int;
        var wid9: Int;
        var var376: Int;
        var var48: Bool;
        var var381: SpotFlags;
        var var385: Int;
        var var390: Bool;
        var var393: Int;
        var var394: Int;
        var var396: Int;
        var var398: Int;
        var var399: Bool;
        var var400: Int;
        var var401: Int;
        var var402: Int;
        var var403: Int;
        var var405: Int;
        var var409: Int;
        var var52: Int;
        var var53: Int;
        var var410: Bool;
        var var55: Int;
        var var413: LevelMap;
        var wid4: Int;
        var var432: Bool;
        var wid10: Int;
        var var446: LevelMap;
        var var61: Bool;
        var var500: LevelMap;
        var var502: Int;
        var wid11: Int;
        var var505: Int;
        var var63: Bool;
        var var510: SpotFlags;
        var var514: Int;
        var var520: Int;
        var var526: Int;
        var var529: LevelMap;
        var wid12: Int;
        var var551: Bool;
        var wid13: Int;
        var var565: LevelMap;
        var var620: Bool;
        var var622: LevelMap;
        var var624: Int;
        var wid14: Int;
        var var627: Int;
        var var630: Bool;
        var var633: SpotFlags;
        var var637: Int;
        var var643: Int;
        var var647: Int;
        var var648: Int;
        var var649: Int;
        var var650: Int;
        var var64: ((Int, Int) -> Bool);
        var var654: Int;
        var var655: Int;
        var var657: Int;
        var var659: Int;
        var var660: Bool;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var664: Int;
        var var668: Int;
        var var672: Int;
        var var673: Int;
        var var674: Int;
        var var675: Bool;
        var var678: Int;
        var var682: Int;
        var var688: Int;
        var var692: Int;
        if (this.affects[37].length > 0) {
            return null;
        }
        if (this._team == null) {
            var8 = null;
        } else {
            var var68: tool.Team = this._team;
            var8 = var68.opponentMobsIterator.reset(var68);
        }
        while (true) {
            var team2: tool.Team = var8.team;
            if (var8.team.opposingTeams == null) {
                break;
            }
            var team3: tool.Team = var8.team;
            if (var8.teamIdx >= var8.team.opposingTeams.length) {
                break;
            }
            var team4: tool.Team = var8.team;
            if (var8.team.opposingTeams[var8.teamIdx] == null) {
                break;
            }
            var team5: tool.Team = var8.team;
            if (var8.memberIdx >= var8.team.opposingTeams[var8.teamIdx].asMobs.length) {
                break;
            }
            e = var8.next();
            var cx3: Int = this.cx;
            var var95: Int = e.cx - this.cx;
            var cy2: Int = this.cy;
            exists2 = this.activeCells.exists(Const.coordId(var95, e.cy - this.cy));
            if (exists2 && e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var20 = false;
                } else {
                    if (this._level == null) {
                        var18 = null;
                    } else {
                        var18 = this._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var18.wid && eCy >= 0 && eCy < var18.hei) {
                        wid2 = var18.wid;
                        var20 = var18.collisions[eCx + eCy * var18.wid] & 1 != 0;
                    } else {
                        var20 = true;
                    }
                }
                if (var20) {
                    eCx2 = e.cx;
                    var124 = e.cx - 1;
                    eCy2 = e.cy;
                    var134 = super.sightCheckCase(var124, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    cx4 = this.cx;
                    cx2 = this.cx;
                    xr2 = this.xr;
                    var141 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    cy3 = this.cy;
                    cy4 = this.cy;
                    yr2 = this.yr;
                    var146 = (cy4 + this.yr) * 24.0;
                    hei2 = this.hei;
                    var152 = Std.int((var146 - this.hei * 0.5) / 24.0);
                    eCx3 = e.cx;
                    eCx4 = e.cx;
                    eXr = e.xr;
                    var161 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                    eCy3 = e.cy;
                    eCy4 = e.cy;
                    eYr = e.yr;
                    var166 = (eCy4 + e.yr) * 24.0;
                    eHei = e.hei;
                    var172 = Std.int((var166 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var173 = var141;
                        var35 = var152;
                        var36 = var161;
                        var37 = var172;
                        if (this._level == null) {
                            var175 = null;
                        } else {
                            var175 = this._level.map;
                        }
                        if (var141 >= 0 && var141 < var175.wid && var152 >= 0 && var152 < var175.hei) {
                            if (var141 >= 0 && var141 < var175.wid && var152 >= 0 && var152 < var175.hei) {
                                wid3 = var175.wid;
                                var194 = var175.collisions[var141 + var152 * var175.wid] & 1 != 0;
                            } else {
                                var194 = true;
                            }
                            if (var194) {
                                wid5 = var175.wid;
                                if (var175.collisions[var141 + var152 * var175.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var22 = null;
                                        } else {
                                            var22 = this._level.map;
                                        }
                                        if (var141 >= 0 && var141 < var22.wid && var152 >= 0 && var152 < var22.hei) {
                                            if (var22.collisions[var141 + var152 * var22.wid] & 8 != 0) {
                                                if (var141 < 0 || var141 >= var22.wid || var152 + 1 < 0 || var152 + 1 >= var22.hei || var22.collisions[var141 + (var152 + 1) * var22.wid] & 1 != 0) {
                                                    var43 = var141 >= 0 && var141 < var22.wid && var152 - 1 >= 0 && var152 - 1 < var22.hei && var22.collisions[var141 + (var152 - 1) * var22.wid] & 512 != 0;
                                                } else {
                                                    var43 = true;
                                                }
                                            } else {
                                                var43 = false;
                                            }
                                        } else {
                                            var43 = false;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = true;
                                }
                            } else {
                                var43 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = this._level.map;
                                }
                                if (var141 >= 0 && var141 < var22.wid && var152 >= 0 && var152 < var22.hei) {
                                    if (var22.collisions[var141 + var152 * var22.wid] & 8 != 0) {
                                        if (var141 < 0 || var141 >= var22.wid || var152 + 1 < 0 || var152 + 1 >= var22.hei || var22.collisions[var141 + (var152 + 1) * var22.wid] & 1 != 0) {
                                            var43 = var141 >= 0 && var141 < var22.wid && var152 - 1 >= 0 && var152 - 1 < var22.hei && var22.collisions[var141 + (var152 - 1) * var22.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        }
                        if (!var43) {
                            if (this._level == null) {
                                var261 = null;
                            } else {
                                var261 = this._level.map;
                            }
                            var263 = cast(null, Int);
                            wid6 = var261.wid;
                            var266 = var141 + var152 * var261.wid;
                            if (var266 >= var261.fastSpots.length) {
                                var45 = false;
                            } else {
                                var46 = var261.fastSpots[var266];
                                if (var46 != null) {
                                    if (var263 > 31) {
                                        var274 = var46.high;
                                    } else {
                                        var274 = var46.low;
                                    }
                                    var45 = var274 & 1 << var263 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        if (var45) {
                            if (this._level == null) {
                                var280 = null;
                            } else {
                                var280 = this._level.map;
                            }
                            if (var161 >= 0 && var161 < var280.wid && var172 >= 0 && var172 < var280.hei) {
                                if (var161 >= 0 && var161 < var280.wid && var172 >= 0 && var172 < var280.hei) {
                                    wid7 = var280.wid;
                                    var302 = var280.collisions[var161 + var172 * var280.wid] & 1 != 0;
                                } else {
                                    var302 = true;
                                }
                                if (var302) {
                                    wid8 = var280.wid;
                                    if (var280.collisions[var161 + var172 * var280.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var41 = null;
                                            } else {
                                                var41 = this._level.map;
                                            }
                                            if (var161 >= 0 && var161 < var41.wid && var172 >= 0 && var172 < var41.hei) {
                                                if (var41.collisions[var161 + var172 * var41.wid] & 8 != 0) {
                                                    if (var161 < 0 || var161 >= var41.wid || var172 + 1 < 0 || var172 + 1 >= var41.hei || var41.collisions[var161 + (var172 + 1) * var41.wid] & 1 != 0) {
                                                        var47 = var161 >= 0 && var161 < var41.wid && var172 - 1 >= 0 && var172 - 1 < var41.hei && var41.collisions[var161 + (var172 - 1) * var41.wid] & 512 != 0;
                                                    } else {
                                                        var47 = true;
                                                    }
                                                } else {
                                                    var47 = false;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = this._level.map;
                                    }
                                    if (var161 >= 0 && var161 < var41.wid && var172 >= 0 && var172 < var41.hei) {
                                        if (var41.collisions[var161 + var172 * var41.wid] & 8 != 0) {
                                            if (var161 < 0 || var161 >= var41.wid || var172 + 1 < 0 || var172 + 1 >= var41.hei || var41.collisions[var161 + (var172 + 1) * var41.wid] & 1 != 0) {
                                                var47 = var161 >= 0 && var161 < var41.wid && var172 - 1 >= 0 && var172 - 1 < var41.hei && var41.collisions[var161 + (var172 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            }
                            if (!var47) {
                                if (this._level == null) {
                                    var371 = null;
                                } else {
                                    var371 = this._level.map;
                                }
                                var373 = cast(null, Int);
                                wid9 = var371.wid;
                                var376 = var161 + var172 * var371.wid;
                                if (var376 >= var371.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    var381 = var371.fastSpots[var376];
                                    if (var381 != null) {
                                        if (var373 > 31) {
                                            var385 = var381.high;
                                        } else {
                                            var385 = var381.low;
                                        }
                                        var48 = var385 & 1 << var373 != 0;
                                    } else {
                                        var48 = false;
                                    }
                                }
                            } else {
                                var48 = true;
                            }
                            var390 = !var48;
                        } else {
                            var390 = true;
                        }
                        if (var390) {
                            var134 = false;
                        } else {
                            var393 = var172 - var152;
                            var394 = var161 - var141;
                            var396 = (var393 < 0 ? -var393 : var393);
                            var398 = (var394 < 0 ? -var394 : var394);
                            var399 = var396 > var398;
                            if (var396 > var398) {
                                var173 = var152;
                                var35 = var141;
                                var36 = var172;
                                var37 = var161;
                            }
                            if (var36 < var173) {
                                var400 = var173;
                                var173 = var36;
                                var36 = var400;
                                var401 = var35;
                                var35 = var37;
                                var37 = var401;
                            }
                            var402 = var36 - var173;
                            var403 = var37 - var35;
                            var405 = Math.floor((var37 - var35 < 0 ? -var403 : var403));
                            var409 = Math.floor(var402 / 2.0);
                            var52 = var35;
                            var53 = (var35 < var37 ? 1 : -1);
                            var410 = true;
                            if (var399) {
                                var55 = var36 + 1;
                                for (var411 in var173...var55) {
                                    if (this._level == null) {
                                        var413 = null;
                                    } else {
                                        var413 = this._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var413.wid && var411 >= 0 && var411 < var413.hei) {
                                        if (var52 >= 0 && var52 < var413.wid && var411 >= 0 && var411 < var413.hei) {
                                            wid4 = var413.wid;
                                            var432 = var413.collisions[var52 + var411 * var413.wid] & 1 != 0;
                                        } else {
                                            var432 = true;
                                        }
                                        if (var432) {
                                            wid10 = var413.wid;
                                            if (var413.collisions[var52 + var411 * var413.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var446 = null;
                                                    } else {
                                                        var446 = this._level.map;
                                                    }
                                                    if (var52 >= 0 && var52 < var446.wid && var411 >= 0 && var411 < var446.hei) {
                                                        if (var446.collisions[var52 + var411 * var446.wid] & 8 != 0) {
                                                            if (var52 < 0 || var52 >= var446.wid || var411 + 1 < 0 || var411 + 1 >= var446.hei || var446.collisions[var52 + (var411 + 1) * var446.wid] & 1 != 0) {
                                                                var61 = var52 >= 0 && var52 < var446.wid && var411 - 1 >= 0 && var411 - 1 < var446.hei && var446.collisions[var52 + (var411 - 1) * var446.wid] & 512 != 0;
                                                            } else {
                                                                var61 = true;
                                                            }
                                                        } else {
                                                            var61 = false;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var446 = null;
                                            } else {
                                                var446 = this._level.map;
                                            }
                                            if (var52 >= 0 && var52 < var446.wid && var411 >= 0 && var411 < var446.hei) {
                                                if (var446.collisions[var52 + var411 * var446.wid] & 8 != 0) {
                                                    if (var52 < 0 || var52 >= var446.wid || var411 + 1 < 0 || var411 + 1 >= var446.hei || var446.collisions[var52 + (var411 + 1) * var446.wid] & 1 != 0) {
                                                        var61 = var52 >= 0 && var52 < var446.wid && var411 - 1 >= 0 && var411 - 1 < var446.hei && var446.collisions[var52 + (var411 - 1) * var446.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                    if (!var61) {
                                        if (this._level == null) {
                                            var500 = null;
                                        } else {
                                            var500 = this._level.map;
                                        }
                                        var502 = cast(null, Int);
                                        wid11 = var500.wid;
                                        var505 = var52 + var411 * var500.wid;
                                        if (var505 >= var500.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            var510 = var500.fastSpots[var505];
                                            if (var510 != null) {
                                                if (var502 > 31) {
                                                    var514 = var510.high;
                                                } else {
                                                    var514 = var510.low;
                                                }
                                                var63 = var514 & 1 << var502 != 0;
                                            } else {
                                                var63 = false;
                                            }
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                    if (!var63) {
                                        var410 = false;
                                        break;
                                    }
                                    var520 = var409 - var405;
                                    var409 = var520;
                                    if (var520 < 0) {
                                        var52 += var53;
                                        var409 += var402;
                                    }
                                }
                            } else {
                                var526 = var36 + 1;
                                for (var527 in var173...var526) {
                                    if (this._level == null) {
                                        var529 = null;
                                    } else {
                                        var529 = this._level.map;
                                    }
                                    if (var527 >= 0 && var527 < var529.wid && var52 >= 0 && var52 < var529.hei) {
                                        if (var527 >= 0 && var527 < var529.wid && var52 >= 0 && var52 < var529.hei) {
                                            wid12 = var529.wid;
                                            var551 = var529.collisions[var527 + var52 * var529.wid] & 1 != 0;
                                        } else {
                                            var551 = true;
                                        }
                                        if (var551) {
                                            wid13 = var529.wid;
                                            if (var529.collisions[var527 + var52 * var529.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var565 = null;
                                                    } else {
                                                        var565 = this._level.map;
                                                    }
                                                    if (var527 >= 0 && var527 < var565.wid && var52 >= 0 && var52 < var565.hei) {
                                                        if (var565.collisions[var527 + var52 * var565.wid] & 8 != 0) {
                                                            if (var527 < 0 || var527 >= var565.wid || var52 + 1 < 0 || var52 + 1 >= var565.hei || var565.collisions[var527 + (var52 + 1) * var565.wid] & 1 != 0) {
                                                                var620 = var527 >= 0 && var527 < var565.wid && var52 - 1 >= 0 && var52 - 1 < var565.hei && var565.collisions[var527 + (var52 - 1) * var565.wid] & 512 != 0;
                                                            } else {
                                                                var620 = true;
                                                            }
                                                        } else {
                                                            var620 = false;
                                                        }
                                                    } else {
                                                        var620 = false;
                                                    }
                                                } else {
                                                    var620 = false;
                                                }
                                            } else {
                                                var620 = true;
                                            }
                                        } else {
                                            var620 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var565 = null;
                                            } else {
                                                var565 = this._level.map;
                                            }
                                            if (var527 >= 0 && var527 < var565.wid && var52 >= 0 && var52 < var565.hei) {
                                                if (var565.collisions[var527 + var52 * var565.wid] & 8 != 0) {
                                                    if (var527 < 0 || var527 >= var565.wid || var52 + 1 < 0 || var52 + 1 >= var565.hei || var565.collisions[var527 + (var52 + 1) * var565.wid] & 1 != 0) {
                                                        var620 = var527 >= 0 && var527 < var565.wid && var52 - 1 >= 0 && var52 - 1 < var565.hei && var565.collisions[var527 + (var52 - 1) * var565.wid] & 512 != 0;
                                                    } else {
                                                        var620 = true;
                                                    }
                                                } else {
                                                    var620 = false;
                                                }
                                            } else {
                                                var620 = false;
                                            }
                                        } else {
                                            var620 = false;
                                        }
                                    }
                                    if (!var620) {
                                        if (this._level == null) {
                                            var622 = null;
                                        } else {
                                            var622 = this._level.map;
                                        }
                                        var624 = cast(null, Int);
                                        wid14 = var622.wid;
                                        var627 = var527 + var52 * var622.wid;
                                        if (var627 >= var622.fastSpots.length) {
                                            var630 = false;
                                        } else {
                                            var633 = var622.fastSpots[var627];
                                            if (var633 != null) {
                                                if (var624 > 31) {
                                                    var637 = var633.high;
                                                } else {
                                                    var637 = var633.low;
                                                }
                                                var630 = var637 & 1 << var624 != 0;
                                            } else {
                                                var630 = false;
                                            }
                                        }
                                    } else {
                                        var630 = true;
                                    }
                                    if (!var630) {
                                        var410 = false;
                                        break;
                                    }
                                    var643 = var409 - var405;
                                    var409 = var643;
                                    if (var643 < 0) {
                                        var52 += var53;
                                        var409 += var402;
                                    }
                                }
                            }
                            var134 = var410;
                        }
                    } else {
                        var647 = var141;
                        var648 = var152;
                        var649 = var161;
                        var650 = var172;
                        if (false) {
                            var64 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var64 = this.isPositionEmpty;
                        }
                        if (var64(var141, var152) && var64(var161, var172)) {
                            var654 = var172 - var152;
                            var655 = var161 - var141;
                            var657 = (var654 < 0 ? -var654 : var654);
                            var659 = (var655 < 0 ? -var655 : var655);
                            var660 = var657 > var659;
                            if (var657 > var659) {
                                var647 = var152;
                                var648 = var141;
                                var649 = var172;
                                var650 = var161;
                            }
                            if (var649 < var647) {
                                var661 = var647;
                                var647 = var649;
                                var649 = var661;
                                var662 = var648;
                                var648 = var650;
                                var650 = var662;
                            }
                            var663 = var649 - var647;
                            var664 = var650 - var648;
                            var668 = Math.floor((var650 - var648 < 0 ? -var664 : var664));
                            var672 = Math.floor(var663 / 2.0);
                            var673 = var648;
                            var674 = (var648 < var650 ? 1 : -1);
                            var675 = true;
                            if (var660) {
                                var678 = var649 + 1;
                                for (var679 in var647...var678) {
                                    if (!var64(var673, var679)) {
                                        var675 = false;
                                        break;
                                    }
                                    var682 = var672 - var668;
                                    var672 = var682;
                                    if (var682 < 0) {
                                        var673 += var674;
                                        var672 += var663;
                                    }
                                }
                            } else {
                                var688 = var649 + 1;
                                for (var689 in var647...var688) {
                                    if (!var64(var689, var673)) {
                                        var675 = false;
                                        break;
                                    }
                                    var692 = var672 - var668;
                                    var672 = var692;
                                    if (var692 < 0) {
                                        var673 += var674;
                                        var672 += var663;
                                    }
                                }
                            }
                            var134 = var675;
                        } else {
                            var134 = false;
                        }
                    }
                }
            } else {
                var134 = false;
            }
            if (var134) {
                return e;
            }
        }
        return null;
    }

    public function getVictims(): Array<Entity> {
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterUntargetables();
        t.filterByDeltaCells(this.activeCells);
        var src: Entity = null;
        var oneWay: Null<Bool> = null;
        var spot: Null<Int> = null;
        t.filterBySight(src, oneWay, spot);
        t.filterByClass(en.Mob);
        var var9: Array<Entity> = ([] : Array<Entity>);
        for (var16 in t.currents) {
            if (!var16.out) {
                var9.push(var16.e);
            }
        }
        return var9;
    }

    public override function shoot(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.shoot(e);
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1900019712);
        if (get2 == null || !(var19 < get2.frames) || !false) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1900019712, var19);
                    cd2.fastCheck.set(-1900019712, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var85: Int;
        var var14: pr.Level;
        var var86: Int;
        var cy2: Int;
        var var88: Float;
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String = "";
        var var106: Float;
        var var29: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var propsDuration: Null<Float>;
        var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var eCd: tool.Cooldown;
        var var177: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var43: Bool;
        var var185: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var fx2: Fx;
        var headX: Float;
        var headY: Float;
        var var208: Float;
        var var220: Float;
        var var222: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var propsColor2: Null<Int>;
        var var247: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var291: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var propsDps: Dynamic;
        var var318: Float;
        var typeof2: Type.ValueType;
        var var433: String;
        var var67: Array<Float>;
        var var334: Float;
        var var342: Float;
        var var347: Float;
        var var359: Float;
        var var372: Float;
        var var390: Float;
        var var406: Float;
        var var414: Float;
        var var73: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var atk: tool.atk.AttackData;
        var var76: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1900019712)) {
            if (this.affects[37].length <= 0) {
                var85 = Std.int(this.rangeCase + 1);
                for (d in 2...var85) {
                    var14 = this._level;
                    var86 = this.cx - d;
                    cy2 = this.cy;
                    var88 = 0.8 + Math.random() * 0.30000000000000004;
                    if (this.item == null) {
                        var19 = null;
                    } else {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam501):
                                    var25 = enumParam501;
                                case Active(enumParam502):
                                    var25 = enumParam502;
                                case Talisman(enumParam503):
                                    var25 = enumParam503;
                                case BagItem(enumParam504):
                                    var25 = enumParam504;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam505):
                                    var25 = enumParam505;
                                case PreciousLoot(enumParam506):
                                    var25 = enumParam506;
                                case Meta(enumParam507):
                                    var25 = enumParam507;
                                case Perk(enumParam508):
                                    var25 = enumParam508;
                                case Skin(enumParam509):
                                    var25 = enumParam509;
                                case Head(enumParam510):
                                    var25 = enumParam510;
                                case Aspect(enumParam511):
                                    var25 = enumParam511;
                                case BossRushStatueUnlock(enumParam512):
                                    var25 = enumParam512;
                            }
                            item3._itemData = dataItem.byId.get(var25);
                        }
                        var19 = item3._itemData;
                    }
                    var106 = var88 * cast(var19.props.aoeDuration, Float);
                    if (this.item == null) {
                        var29 = null;
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam513):
                                    var25 = enumParam513;
                                case Active(enumParam514):
                                    var25 = enumParam514;
                                case Talisman(enumParam515):
                                    var25 = enumParam515;
                                case BagItem(enumParam516):
                                    var25 = enumParam516;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam517):
                                    var25 = enumParam517;
                                case PreciousLoot(enumParam518):
                                    var25 = enumParam518;
                                case Meta(enumParam519):
                                    var25 = enumParam519;
                                case Perk(enumParam520):
                                    var25 = enumParam520;
                                case Skin(enumParam521):
                                    var25 = enumParam521;
                                case Head(enumParam522):
                                    var25 = enumParam522;
                                case Aspect(enumParam523):
                                    var25 = enumParam523;
                                case BossRushStatueUnlock(enumParam524):
                                    var25 = enumParam524;
                            }
                            item4._itemData = dataItem2.byId.get(var25);
                        }
                        var29 = item4._itemData;
                    }
                    propsDuration = var29.props.duration;
                    if (this.item == null) {
                        var30 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam525):
                                    var25 = enumParam525;
                                case Active(enumParam526):
                                    var25 = enumParam526;
                                case Talisman(enumParam527):
                                    var25 = enumParam527;
                                case BagItem(enumParam528):
                                    var25 = enumParam528;
                                case __D_Passive:
                                    var25 = null;
                                case Consumable(enumParam529):
                                    var25 = enumParam529;
                                case PreciousLoot(enumParam530):
                                    var25 = enumParam530;
                                case Meta(enumParam531):
                                    var25 = enumParam531;
                                case Perk(enumParam532):
                                    var25 = enumParam532;
                                case Skin(enumParam533):
                                    var25 = enumParam533;
                                case Head(enumParam534):
                                    var25 = enumParam534;
                                case Aspect(enumParam535):
                                    var25 = enumParam535;
                                case BossRushStatueUnlock(enumParam536):
                                    var25 = enumParam536;
                            }
                            item5._itemData = dataItem3.byId.get(var25);
                        }
                        var30 = item5._itemData;
                    }
                    var14.addAreaAffectS(var86, cy2, var106, 93, cast(propsDuration, Float), Const.scaleHeroValueToTier(var30.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
                for (e in this.getVictims()) {
                    eCd = e.cd;
                    var177 = 0.2 * e.cd.baseFps;
                    fastCheck2 = eCd.fastCheck;
                    if (eCd.fastCheck.exists(-1897922560)) {
                        var43 = true;
                    } else {
                        var185 = Math.ffloor(var177 * 1000.0) / 1000.0;
                        get2 = eCd.fastCheck.get(-1897922560);
                        if (get2 == null || !(var185 < get2.frames) || !false) {
                            if (var185 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    eCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    eCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var185;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-1897922560, var185);
                                    eCd.fastCheck.set(-1897922560, cdInst);
                                    eCd.cdList.push(cdInst);
                                }
                            }
                        }
                        var43 = false;
                    }
                    if (!var43) {
                        fx2 = this._level.fx;
                        headX = super.get_headX();
                        headY = super.get_headY();
                        var208 = e.cx + e.xr;
                        var220 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        if (this.item == null) {
                            var222 = null;
                        } else {
                            item6 = this.item;
                            if (item6._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = item6.kind;
                                switch (kind5) {
                                    case Weapon(enumParam537):
                                        var25 = enumParam537;
                                    case Active(enumParam538):
                                        var25 = enumParam538;
                                    case Talisman(enumParam539):
                                        var25 = enumParam539;
                                    case BagItem(enumParam540):
                                        var25 = enumParam540;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam541):
                                        var25 = enumParam541;
                                    case PreciousLoot(enumParam542):
                                        var25 = enumParam542;
                                    case Meta(enumParam543):
                                        var25 = enumParam543;
                                    case Perk(enumParam544):
                                        var25 = enumParam544;
                                    case Skin(enumParam545):
                                        var25 = enumParam545;
                                    case Head(enumParam546):
                                        var25 = enumParam546;
                                    case Aspect(enumParam547):
                                        var25 = enumParam547;
                                    case BossRushStatueUnlock(enumParam548):
                                        var25 = enumParam548;
                                }
                                item6._itemData = dataItem4.byId.get(var25);
                            }
                            var222 = item6._itemData;
                        }
                        propsColor2 = var222.props.color2;
                        if (this.item == null) {
                            var247 = null;
                        } else {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item7.kind;
                                switch (kind6) {
                                    case Weapon(enumParam549):
                                        var25 = enumParam549;
                                    case Active(enumParam550):
                                        var25 = enumParam550;
                                    case Talisman(enumParam551):
                                        var25 = enumParam551;
                                    case BagItem(enumParam552):
                                        var25 = enumParam552;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam553):
                                        var25 = enumParam553;
                                    case PreciousLoot(enumParam554):
                                        var25 = enumParam554;
                                    case Meta(enumParam555):
                                        var25 = enumParam555;
                                    case Perk(enumParam556):
                                        var25 = enumParam556;
                                    case Skin(enumParam557):
                                        var25 = enumParam557;
                                    case Head(enumParam558):
                                        var25 = enumParam558;
                                    case Aspect(enumParam559):
                                        var25 = enumParam559;
                                    case BossRushStatueUnlock(enumParam560):
                                        var25 = enumParam560;
                                }
                                item7._itemData = dataItem5.byId.get(var25);
                            }
                            var247 = item7._itemData;
                        }
                        fx2.lightningBolt(headX, headY, var208 * 24.0, var220, 0.2, cast(propsColor2, Int), cast(var247.props.color, Int), null, null, null);
                        var audioRecv = this._level.lAudio;
                        var loader: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_teslaCoil_release.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                        if (this.item == null) {
                            var291 = null;
                        } else {
                            item8 = this.item;
                            if (item8._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item8.kind;
                                switch (kind7) {
                                    case Weapon(enumParam561):
                                        var25 = enumParam561;
                                    case Active(enumParam562):
                                        var25 = enumParam562;
                                    case Talisman(enumParam563):
                                        var25 = enumParam563;
                                    case BagItem(enumParam564):
                                        var25 = enumParam564;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam565):
                                        var25 = enumParam565;
                                    case PreciousLoot(enumParam566):
                                        var25 = enumParam566;
                                    case Meta(enumParam567):
                                        var25 = enumParam567;
                                    case Perk(enumParam568):
                                        var25 = enumParam568;
                                    case Skin(enumParam569):
                                        var25 = enumParam569;
                                    case Head(enumParam570):
                                        var25 = enumParam570;
                                    case Aspect(enumParam571):
                                        var25 = enumParam571;
                                    case BossRushStatueUnlock(enumParam572):
                                        var25 = enumParam572;
                                }
                                item8._itemData = dataItem6.byId.get(var25);
                            }
                            var291 = item8._itemData;
                        }
                        propsDps = var291.props.dps;
                        if (propsDps == null) {
                            var318 = 0.0;
                        } else {
                            typeof2 = Type.typeof(propsDps);
                            switch (typeof2) {
                                case TInt, TFloat:
                                    var318 = cast(propsDps, Float);
                                case TBool:
                                    var318 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                case TClass(var64):
                                    if (var64 != hl.types.ArrayBase) {
                                        if (var64 != String) {
                                            var318 = 0.0;
                                        } else {
                                            if (propsDps == null) {
                                                var433 = null;
                                            } else {
                                                var433 = Std.string(propsDps);
                                            }
                                            var25 = var433.substr(1, 999);
                                            var318 = cast(Std.parseInt("0x" + var25), Int);
                                        }
                                    } else {
                                        var67 = propsDps;
                                        if (var67.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var334 = var67[0];
                                                if (null == null) {
                                                    var342 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var347 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var347;
                                                    var342 = 0.9 + ((Std.int(var347) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var359 = var334 * var342;
                                                if (Type.typeof(var67[0]) == Type.ValueType.TInt) {
                                                    var372 = Std.int((var359 > 0.0 ? var359 + 0.5 : (var359 < 0.0 ? var359 - 0.5 : 0.0)));
                                                } else {
                                                    var372 = var359;
                                                }
                                                var318 = var372;
                                            } else {
                                                var318 = var67[0];
                                            }
                                        } else {
                                            if (false) {
                                                var318 = (var67[0] + var67[1]) * 0.5;
                                            } else {
                                                if (null == null) {
                                                    var390 = var67[0];
                                                    var318 = var390 + Math.random() * (var67[1] - var390);
                                                } else {
                                                    var406 = var67[0];
                                                    var414 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var414;
                                                    var318 = var406 + ((Std.int(var414) & 1073741823) : Int) % 10007 / 10007.0 * (var67[1] - var406);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var318 = 0.0;
                            }
                        }
                        if (this.item == null) {
                            var73 = null;
                        } else {
                            item9 = this.item;
                            if (item9._itemData == null) {
                                dataItem7 = Data.item;
                                kind8 = item9.kind;
                                switch (kind8) {
                                    case Weapon(enumParam573):
                                        var25 = enumParam573;
                                    case Active(enumParam574):
                                        var25 = enumParam574;
                                    case Talisman(enumParam575):
                                        var25 = enumParam575;
                                    case BagItem(enumParam576):
                                        var25 = enumParam576;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam577):
                                        var25 = enumParam577;
                                    case PreciousLoot(enumParam578):
                                        var25 = enumParam578;
                                    case Meta(enumParam579):
                                        var25 = enumParam579;
                                    case Perk(enumParam580):
                                        var25 = enumParam580;
                                    case Skin(enumParam581):
                                        var25 = enumParam581;
                                    case Head(enumParam582):
                                        var25 = enumParam582;
                                    case Aspect(enumParam583):
                                        var25 = enumParam583;
                                    case BossRushStatueUnlock(enumParam584):
                                        var25 = enumParam584;
                                }
                                item9._itemData = dataItem7.byId.get(var25);
                            }
                            var73 = item9._itemData;
                        }
                        atk = tool.atk.AttackUtils.createFromHeroActive(this, var318 * cast(var73.props.effectCD, Float));
                        atk.dmgType = DamageType.Electricity;
                        tool.atk.AttackUtils.hit(atk, e);
                        if (atk.isSuccess()) {
                            if (this.item == null) {
                                var76 = null;
                            } else {
                                item10 = this.item;
                                if (item10._itemData == null) {
                                    dataItem8 = Data.item;
                                    kind9 = item10.kind;
                                    switch (kind9) {
                                        case Weapon(enumParam585):
                                            var25 = enumParam585;
                                        case Active(enumParam586):
                                            var25 = enumParam586;
                                        case Talisman(enumParam587):
                                            var25 = enumParam587;
                                        case BagItem(enumParam588):
                                            var25 = enumParam588;
                                        case __D_Passive:
                                            var25 = null;
                                        case Consumable(enumParam589):
                                            var25 = enumParam589;
                                        case PreciousLoot(enumParam590):
                                            var25 = enumParam590;
                                        case Meta(enumParam591):
                                            var25 = enumParam591;
                                        case Perk(enumParam592):
                                            var25 = enumParam592;
                                        case Skin(enumParam593):
                                            var25 = enumParam593;
                                        case Head(enumParam594):
                                            var25 = enumParam594;
                                        case Aspect(enumParam595):
                                            var25 = enumParam595;
                                        case BossRushStatueUnlock(enumParam596):
                                            var25 = enumParam596;
                                    }
                                    item10._itemData = dataItem8.byId.get(var25);
                                }
                                var76 = item10._itemData;
                            }
                            e.setAffectS(91, cast 3, var76.props.dps2, null);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var spr2: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var19: LibGroup;
        var lib2: SpriteLib;
        var var93: LibGroup;
        var var24: FrameData;
        var var33: pr.Level;
        var var132: Float;
        var var142: Float;
        var var38: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var propsColor: Null<Int>;
        var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var54: Bool;
        var var215: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var232: Int;
        var randomX: Float;
        var var249: Int;
        var randomY: Float;
        var fx2: Fx;
        var headX: Float;
        var headY: Float;
        var var278: Float;
        var var284: Float;
        var var289: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var propsColor2: Null<Int>;
        var var315: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var70: Bool;
        var var353: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var fx3: Fx;
        var var377: Int;
        var var379: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var spr4: HSprite;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName3: String;
        var var441: LibGroup;
        var lib5: SpriteLib;
        var groupName4: String;
        var var446: LibGroup;
        var var449: FrameData;
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1900019712)) {
            var sprGroupName: String = this.spr.groupName;
            var var9: String = "turretCoil";
            if (sprGroupName == "turretCoil") {
                spr2 = this.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = null;
                    if (spr2.allocated) {
                        spr2.lib.addChild(spr2);
                    }
                    if (spr2.pivot.isUndefined) {
                        pivot2 = spr2.pivot;
                        pivot2.centerFactorX = spr2.lib.defaultCenterX;
                        pivot2.centerFactorY = spr2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                var9 = spr2.groupName;
                if (var9 != "turretCoilOn") {
                    spr2.groupName = "turretCoilOn";
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    lib3 = spr2.lib;
                    groupName2 = spr2.groupName;
                    if (groupName2 == null) {
                        var19 = lib3.currentGroup;
                    } else {
                        var19 = lib3.groups.get(groupName2);
                    }
                    spr2.group = var19;
                    lib2 = spr2.lib;
                    var9 = spr2.groupName;
                    if (var9 == null) {
                        var93 = lib2.currentGroup;
                    } else {
                        var93 = lib2.groups.get(var9);
                    }
                    if (var93 == null) {
                        var24 = null;
                    } else {
                        var24 = var93.frames[0];
                    }
                    spr2.frameData = var24;
                    if (spr2.frameData == null) {
                        throw 'Unknown frame: ${spr2.groupName}(${0})';
                    }
                    if (spr2.rawTile == null) {
                        spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                    } else {
                        spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                    }
                    if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                        spr2.onPageChange();
                    }
                    spr2.lastPage = spr2.frameData.page;
                    spr2.setFrame(0);
                } else {
                    spr2.setEmptyTexture();
                }
                var33 = this._level;
                var132 = this.cx + this.xr;
                var142 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (this.item == null) {
                    var38 = null;
                } else {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam497):
                                var9 = enumParam497;
                            case Active(enumParam498):
                                var9 = enumParam498;
                            case Talisman(enumParam499):
                                var9 = enumParam499;
                            case BagItem(enumParam500):
                                var9 = enumParam500;
                            case __D_Passive:
                                var9 = null;
                            case Consumable(enumParam501):
                                var9 = enumParam501;
                            case PreciousLoot(enumParam502):
                                var9 = enumParam502;
                            case Meta(enumParam503):
                                var9 = enumParam503;
                            case Perk(enumParam504):
                                var9 = enumParam504;
                            case Skin(enumParam505):
                                var9 = enumParam505;
                            case Head(enumParam506):
                                var9 = enumParam506;
                            case Aspect(enumParam507):
                                var9 = enumParam507;
                            case BossRushStatueUnlock(enumParam508):
                                var9 = enumParam508;
                        }
                        item3._itemData = dataItem.byId.get(var9);
                    }
                    var38 = item3._itemData;
                }
                propsColor = var38.props.color;
                if (this.item == null) {
                    var44 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam509):
                                var9 = enumParam509;
                            case Active(enumParam510):
                                var9 = enumParam510;
                            case Talisman(enumParam511):
                                var9 = enumParam511;
                            case BagItem(enumParam512):
                                var9 = enumParam512;
                            case __D_Passive:
                                var9 = null;
                            case Consumable(enumParam513):
                                var9 = enumParam513;
                            case PreciousLoot(enumParam514):
                                var9 = enumParam514;
                            case Meta(enumParam515):
                                var9 = enumParam515;
                            case Perk(enumParam516):
                                var9 = enumParam516;
                            case Skin(enumParam517):
                                var9 = enumParam517;
                            case Head(enumParam518):
                                var9 = enumParam518;
                            case Aspect(enumParam519):
                                var9 = enumParam519;
                            case BossRushStatueUnlock(enumParam520):
                                var9 = enumParam520;
                        }
                        item4._itemData = dataItem2.byId.get(var9);
                    }
                    var44 = item4._itemData;
                }
                FlashLight.create(var33, var132 * 24.0, var142, cast(propsColor, Int), 120.0, cast 2, var44.props.effectCD, null);
            }
            var spr3: HSprite = this.spr;
            var var200: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.posChanged = true;
            spr3.x = var200;
            var cd3: tool.Cooldown = this.cd;
            var var207: Float = Math.random() * 0.2 * this.cd.baseFps;
            if (cd3.fastCheck.exists(-1895825408)) {
                var54 = true;
            } else {
                var215 = Math.ffloor(var207 * 1000.0) / 1000.0;
                get2 = cd3.fastCheck.get(-1895825408);
                if (get2 == null || !(var215 < get2.frames) || !false) {
                    if (var215 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var215;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1895825408, var215);
                            cd3.fastCheck.set(-1895825408, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                var54 = false;
            }
            if (!var54) {
                var232 = this.rangeCase * 24;
                randomX = (24.0 + Math.random() * (var232 - 24.0)) * (Std.random(2) * 2 - 1);
                var249 = this.rangeCase * 24;
                randomY = 24.0 + Math.random() * (var249 - 24.0);
                if (super.sightCheckCase(Std.int(((this.cx + this.xr) * 24.0 + randomX) / 24.0), Std.int(((this.cy + this.yr) * 24.0 - randomY) / 24.0), false, null)) {
                    fx2 = this._level.fx;
                    headX = super.get_headX();
                    headY = super.get_headY();
                    var278 = this.cx + this.xr;
                    var284 = this.cy + this.yr;
                    if (this.item == null) {
                        var289 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(enumParam521):
                                    var9 = enumParam521;
                                case Active(enumParam522):
                                    var9 = enumParam522;
                                case Talisman(enumParam523):
                                    var9 = enumParam523;
                                case BagItem(enumParam524):
                                    var9 = enumParam524;
                                case __D_Passive:
                                    var9 = null;
                                case Consumable(enumParam525):
                                    var9 = enumParam525;
                                case PreciousLoot(enumParam526):
                                    var9 = enumParam526;
                                case Meta(enumParam527):
                                    var9 = enumParam527;
                                case Perk(enumParam528):
                                    var9 = enumParam528;
                                case Skin(enumParam529):
                                    var9 = enumParam529;
                                case Head(enumParam530):
                                    var9 = enumParam530;
                                case Aspect(enumParam531):
                                    var9 = enumParam531;
                                case BossRushStatueUnlock(enumParam532):
                                    var9 = enumParam532;
                            }
                            item5._itemData = dataItem3.byId.get(var9);
                        }
                        var289 = item5._itemData;
                    }
                    propsColor2 = var289.props.color2;
                    if (this.item == null) {
                        var315 = null;
                    } else {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item6.kind;
                            switch (kind5) {
                                case Weapon(enumParam533):
                                    var9 = enumParam533;
                                case Active(enumParam534):
                                    var9 = enumParam534;
                                case Talisman(enumParam535):
                                    var9 = enumParam535;
                                case BagItem(enumParam536):
                                    var9 = enumParam536;
                                case __D_Passive:
                                    var9 = null;
                                case Consumable(enumParam537):
                                    var9 = enumParam537;
                                case PreciousLoot(enumParam538):
                                    var9 = enumParam538;
                                case Meta(enumParam539):
                                    var9 = enumParam539;
                                case Perk(enumParam540):
                                    var9 = enumParam540;
                                case Skin(enumParam541):
                                    var9 = enumParam541;
                                case Head(enumParam542):
                                    var9 = enumParam542;
                                case Aspect(enumParam543):
                                    var9 = enumParam543;
                                case BossRushStatueUnlock(enumParam544):
                                    var9 = enumParam544;
                            }
                            item6._itemData = dataItem4.byId.get(var9);
                        }
                        var315 = item6._itemData;
                    }
                    fx2.lightningBolt(headX, headY, var278 * 24.0 + randomX, var284 * 24.0 - randomY, 0.2, cast(propsColor2, Int), cast(var315.props.color, Int), null, false, false);
                }
            }
            var cd2: tool.Cooldown = this.cd;
            var var345: Float = 0.4 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1893728256)) {
                var70 = true;
            } else {
                var353 = Math.ffloor(var345 * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(-1893728256);
                if (get3 == null || !(var353 < get3.frames) || !false) {
                    if (var353 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var353;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1893728256, var353);
                            cd2.fastCheck.set(-1893728256, cdInst2);
                            cd2.cdList.push(cdInst2);
                        }
                    }
                }
                var70 = false;
            }
            if (!var70) {
                fx3 = this._level.fx;
                var377 = this.rangeCase * 24;
                if (this.item == null) {
                    var379 = null;
                } else {
                    item7 = this.item;
                    if (item7._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item7.kind;
                        switch (kind6) {
                            case Weapon(enumParam545):
                                var9 = enumParam545;
                            case Active(enumParam546):
                                var9 = enumParam546;
                            case Talisman(enumParam547):
                                var9 = enumParam547;
                            case BagItem(enumParam548):
                                var9 = enumParam548;
                            case __D_Passive:
                                var9 = null;
                            case Consumable(enumParam549):
                                var9 = enumParam549;
                            case PreciousLoot(enumParam550):
                                var9 = enumParam550;
                            case Meta(enumParam551):
                                var9 = enumParam551;
                            case Perk(enumParam552):
                                var9 = enumParam552;
                            case Skin(enumParam553):
                                var9 = enumParam553;
                            case Head(enumParam554):
                                var9 = enumParam554;
                            case Aspect(enumParam555):
                                var9 = enumParam555;
                            case BossRushStatueUnlock(enumParam556):
                                var9 = enumParam556;
                        }
                        item7._itemData = dataItem5.byId.get(var9);
                    }
                    var379 = item7._itemData;
                }
                fx3.teslaCoilElectricArea(this, var377, cast(var379.props.color, Int));
            }
        } else {
            if (this.spr.groupName == "turretCoilOn") {
                spr4 = this.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr4.allocated && spr4.lib != null) {
                        spr4.lib.removeChild(spr4);
                    }
                    spr4.lib = null;
                    if (spr4.allocated) {
                        spr4.lib.addChild(spr4);
                    }
                    if (spr4.pivot.isUndefined) {
                        pivot3 = spr4.pivot;
                        pivot3.centerFactorX = spr4.lib.defaultCenterX;
                        pivot3.centerFactorY = spr4.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (spr4.groupName != "turretCoil") {
                    spr4.groupName = "turretCoil";
                }
                if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null) {
                    lib4 = spr4.lib;
                    groupName3 = spr4.groupName;
                    if (groupName3 == null) {
                        var441 = lib4.currentGroup;
                    } else {
                        var441 = lib4.groups.get(groupName3);
                    }
                    spr4.group = var441;
                    lib5 = spr4.lib;
                    groupName4 = spr4.groupName;
                    if (groupName4 == null) {
                        var446 = lib5.currentGroup;
                    } else {
                        var446 = lib5.groups.get(groupName4);
                    }
                    if (var446 == null) {
                        var449 = null;
                    } else {
                        var449 = var446.frames[0];
                    }
                    spr4.frameData = var449;
                    if (spr4.frameData == null) {
                        throw 'Unknown frame: ${spr4.groupName}(${0})';
                    }
                    if (spr4.rawTile == null) {
                        spr4.rawTile = spr4.lib.pages[spr4.frameData.page].clone();
                    } else {
                        spr4.rawTile.setTexture(spr4.lib.pages[spr4.frameData.page].innerTex);
                    }
                    if (spr4.lastPage != spr4.frameData.page && spr4.onPageChange != null) {
                        spr4.onPageChange();
                    }
                    spr4.lastPage = spr4.frameData.page;
                    spr4.setFrame(0);
                } else {
                    spr4.setEmptyTexture();
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.active.TeslaCoil.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.TeslaCoil.__eclids;
    }
}
