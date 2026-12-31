// This file has been completely decompiled.
package en.active;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class RootTrap extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.RootTrap {
        var e: en.active.RootTrap = new en.active.RootTrap(h, cx, cy, i);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [37695, 30318, 38538];

    @:s public var victim: en.Mob;
    public var targetLoss: Float = 0.0;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.dy = -(0.1 + Math.random() * 0.24999999999999997);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "rootTrapOpen", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
    }

    public override function initStats(): Void {
        super.initStats();
        super.clearActiveCells();
        super.addActiveCell(-1, 0);
        super.addActiveCell(-1, -1);
        super.addActiveCell(0, 0);
        super.addActiveCell(0, -1);
        super.addActiveCell(1, 0);
        super.addActiveCell(1, -1);
    }

    public function remove(): Void {
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 7838143, 3362668, 0.5);
        super.triggerOnDestroyAffixes();
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.victim != null) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(132120576);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            if (frames / this.cd.baseFps <= 2.0 && !this.cd._hasSetS(1514143744, 0.2, false)) {
                super.colorBlink(16711680, 0.5, 0.1);
            }
            if (!this.cd._hasSetS(-1889533952, Math.random() * 0.2, false)) {
                var spr2: HSprite;
                spr2 = this.spr;
                var x: Float;
                x = spr2.x + Math.random() * (Std.random(2) * 2 - 1);
                spr2.x = x;
            }
            if (!this.cd._hasSetS(-1887436800, Math.random() * 0.2, false)) {
                var spr3: HSprite;
                spr3 = this.spr;
                var y: Float;
                y = spr3.y + Math.random() * (Std.random(2) * 2 - 1);
                spr3.y = y;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var lib6: SpriteLib;
        var groupName3: String;
        var libGroup: LibGroup;
        var groups2: haxe.ds.StringMap<Dynamic>;
        var lib2: SpriteLib;
        var libGroup2: LibGroup;
        var groups3: haxe.ds.StringMap<Dynamic>;
        var frameData: FrameData;
        var groupName2: String;
        var lib3: SpriteLib;
        var libPages: Array<h2d.Tile>;
        var frameData2: FrameData;
        var lib7: SpriteLib;
        var libPages2: Array<h2d.Tile>;
        var frameData3: FrameData;
        var frameData4: FrameData;
        var itemData: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        super.fixedUpdate();
        if (this.victim != null) {
            var victim4: en.Mob = this.victim;
            if (victim4.life <= 0 || victim4.destroyed || !this.victim.canBeHitBy(this)) {
                this.remove();
            }
            if (this.victim.getAffectResist(15) >= 1.0) {
                this.remove();
            }
            var victim5: en.Mob = this.victim;
            var exists2: Bool = this.activeCells.exists(Const.coordId(victim5.cx - this.cx, victim5.cy - this.cy));
            var flag: Bool;
            if (!exists2) {
                var victim6: en.Mob = this.victim;
                var value: Float;
                if (victim6 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (victim6 == null) {
                        value2 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var value3: Float = this.cx + this.xr - (victim6.cx + victim6.xr);
                        var value4: Float = this.cy + this.yr - ctlHalf * this.hei - (victim6.cy + victim6.yr - ctlHalf * victim6.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag = value >= 3.0;
            } else {
                flag = false;
            }
            if (flag) {
                this.remove();
            } else {
                if (!this.cd.fastCheck.exists(132120576)) {
                    this.remove();
                }
            }
            if (this.destroyed) {
                return;
            }
        }
        var enumParam: String;
        if (this.victim == null) {
            var reset: tool.Team.TeamMobIterator;
            if (this._team == null) {
                reset = null;
            } else {
                var team: tool.Team = this._team;
                reset = team.opponentMobsIterator.reset(team);
            }
            while (true) {
                if (reset.team.opposingTeams == null) {
                    break;
                }
                if (reset.teamIdx >= reset.team.opposingTeams.length) {
                    break;
                }
                var teamOpposingTeams: Array<tool.Team> = cast reset.team.opposingTeams;
                if (teamOpposingTeams[reset.teamIdx] != null) {
                    var teamOpposingTeams2: Array<tool.Team> = cast reset.team.opposingTeams;
                    if (reset.memberIdx >= teamOpposingTeams2[reset.teamIdx].asMobs.length) {
                        break;
                    }
                    var e: en.Mob = reset.next();
                    var exists3 = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
                    var tr0_var361_2: Bool;
                    if (exists3 && e.canBeHitBy(this)) {
                        var is2: Bool;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var tr0_var13: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = this._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((this : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (this : Entity)._level.map;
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
                                    if ((this : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (this : Entity)._level.map;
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
                                        if ((this : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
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
                                    tr0_var361_2 = false;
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
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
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
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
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
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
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
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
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
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
                        this.victim = e;
                        var spr: HSprite = this.spr;

                        spr.set(null, "rootTrapClosed");
                        var level2: pr.Level = this._level;
                        var fx2: Fx = level2.fx;
                        fx2.rootTrapClosed((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 8032689);
                        super.colorBlink(16777215, cast 1, 0.2);
                        var victim7: en.Mob = this.victim;
                        victim7.dx *= 0.5;
                        var victim8: en.Mob = this.victim;
                        victim8.dy *= 0.5;
                        super.cancelVelocities();
                        this.dy = -0.2;
                        this.hitDistort = 1.0;

                        var f: Float = this.victim.getDiminishingFactor(62, 4, 15, null);
                        var cd3: tool.Cooldown = this.cd;
                        var cd2: tool.Cooldown = this.cd;
                        if (this.item == null) {
                            itemData = null;
                        } else {
                            var item3: tool.InventItem = this.item;
                            if (item3._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind2: tool.InventItemKind = item3.kind;
                                switch (kind2) {
                                    case Weapon(enumParam1141):
                                        enumParam = enumParam1141;
                                    case Active(enumParam1142):
                                        enumParam = enumParam1142;
                                    case Talisman(enumParam1143):
                                        enumParam = enumParam1143;
                                    case BagItem(enumParam1144):
                                        enumParam = enumParam1144;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam1145):
                                        enumParam = enumParam1145;
                                    case PreciousLoot(enumParam1146):
                                        enumParam = enumParam1146;
                                    case Meta(enumParam1147):
                                        enumParam = enumParam1147;
                                    case Perk(enumParam1148):
                                        enumParam = enumParam1148;
                                    case Skin(enumParam1149):
                                        enumParam = enumParam1149;
                                    case Head(enumParam1150):
                                        enumParam = enumParam1150;
                                    case Aspect(enumParam1151):
                                        enumParam = enumParam1151;
                                    case BossRushStatueUnlock(enumParam1152):
                                        enumParam = enumParam1152;
                                }
                                item3._itemData = dataItem.byId.get(enumParam);
                            }
                            itemData = (cast item3._itemData);
                        }
                        props = itemData.props;
                        var propsDuration: Float = cast(itemData.props.duration, Float);
                        var affectResist: Float = this.victim.getAffectResist(15);
                        var value5: Float = propsDuration * (1.0 - affectResist) * f;

                        var ffloor: Float = Math.ffloor(value5 * cd2.baseFps * 1000.0);
                        var frames: Float = ffloor / 1000.0;

                        var get2: Dynamic = cd3.fastCheck.get(132120576);
                        var get3: tool.Cooldown.ToolCdInst = get2;
                        if (get3 == null || !(frames < get3.frames) || !false) {
                            if (frames <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = frames;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(132120576, frames);
                                    cd3.fastCheck.set(132120576, cdInst);
                                    cd3.cdList.push(cdInst);
                                }
                            }
                        }

                        var lAudio: LevelAudio = this._level.lAudio;
                        var loader: hxd.res.Loader = hxd.Res.get_loader();
                        lAudio.playEventAt((cast loader.loadCache("sfx/active/active_trap_root.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, 1);
                        tool.atk.AttackUtils.hit(a, this.victim);
                        break;
                    }
                } else {
                    break;
                }
            }
        }
        if (this.victim != null) {
            this.victim.setAffectS(15, 0.4);
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam1153):
                            enumParam = enumParam1153;
                        case Active(enumParam1154):
                            enumParam = enumParam1154;
                        case Talisman(enumParam1155):
                            enumParam = enumParam1155;
                        case BagItem(enumParam1156):
                            enumParam = enumParam1156;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1157):
                            enumParam = enumParam1157;
                        case PreciousLoot(enumParam1158):
                            enumParam = enumParam1158;
                        case Meta(enumParam1159):
                            enumParam = enumParam1159;
                        case Perk(enumParam1160):
                            enumParam = enumParam1160;
                        case Skin(enumParam1161):
                            enumParam = enumParam1161;
                        case Head(enumParam1162):
                            enumParam = enumParam1162;
                        case Aspect(enumParam1163):
                            enumParam = enumParam1163;
                        case BossRushStatueUnlock(enumParam1164):
                            enumParam = enumParam1164;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            var propsDps: Dynamic = itemData2.props.dps;
            var propsDps2: Float;
            if (propsDps == null) {
                propsDps2 = 0.0;
            } else {
                var typeof: Type.ValueType = Type.typeof(propsDps);
                switch (typeof) {
                    case TInt, TFloat:
                        propsDps2 = cast(propsDps, Float);
                    case TBool:
                        propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsDps3: Array<Float> = propsDps;
                        propsDps2 = (propsDps3.length == 1 ? propsDps3[0] : (propsDps3[0] + propsDps3[1]) * 0.5);
                    case TClass(String):
                        var propsDps4: String;
                        if (propsDps == null) {
                            propsDps4 = null;
                        } else {
                            propsDps4 = Std.string(propsDps);
                        }
                        enumParam = propsDps4.substr(1, 999);
                        propsDps2 = cast(Std.parseInt("0x" + enumParam), Int);
                    default:
                        propsDps2 = 0.0;
                }
            }
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam1165):
                            enumParam = enumParam1165;
                        case Active(enumParam1166):
                            enumParam = enumParam1166;
                        case Talisman(enumParam1167):
                            enumParam = enumParam1167;
                        case BagItem(enumParam1168):
                            enumParam = enumParam1168;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1169):
                            enumParam = enumParam1169;
                        case PreciousLoot(enumParam1170):
                            enumParam = enumParam1170;
                        case Meta(enumParam1171):
                            enumParam = enumParam1171;
                        case Perk(enumParam1172):
                            enumParam = enumParam1172;
                        case Skin(enumParam1173):
                            enumParam = enumParam1173;
                        case Head(enumParam1174):
                            enumParam = enumParam1174;
                        case Aspect(enumParam1175):
                            enumParam = enumParam1175;
                        case BossRushStatueUnlock(enumParam1176):
                            enumParam = enumParam1176;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            var dmg: Float = Const.scaleHeroValueToTier(propsDps2 * cast(itemData3.props.effectCD, Float), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus());
            this.victim.setAffectS(107, 0.4, dmg, null);
            if (Std.is(this.victim.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
                (cast this.victim.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(107, cast this.item.affixes);
            }
            var victim11: en.Mob = this.victim;
            victim11.bdx *= 0.4;
            var victim12: en.Mob = this.victim;
            var value6: Float = (this.cx + this.xr) * 24.0 - (victim12.cx + victim12.xr) * 24.0;
            if ((value6 < 0.0 ? -value6 : value6) >= 2.0) {
                var victim13: en.Mob = this.victim;
                var victim2: en.Mob = this.victim;
                var value7: Float = (this.cx + this.xr) * 24.0 - (victim2.cx + victim2.xr) * 24.0;
                var victim3: en.Mob = this.victim;
                victim3.dx += ((this.cx + this.xr) * 24.0 < (victim13.cx + victim13.xr) * 24.0 ? -1 : 1) * (value7 < 0.0 ? -value7 : value7) / 24.0 * 0.4;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.RootTrap.__eclids;
    }
}
