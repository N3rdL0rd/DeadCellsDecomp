// This file has been completely decompiled.
package en.active;

import level.LevelAudio;
import libs.heaps.slib.SpriteLib;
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
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("alive"));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            if (frames / this.cd.baseFps <= 2.0 && !this.cd.hasSetS("blink", 0.2, false)) {
                super.colorBlink(16711680, 0.5, 0.1);
            }
            if (!this.cd.hasSetS("shakeX", Math.random() * 0.2, false)) {
                var spr2: HSprite;
                spr2 = this.spr;
                var x: Float;
                x = spr2.x + Math.random() * (Std.random(2) * 2 - 1);
                spr2.x = x;
            }
            if (!this.cd.hasSetS("shakeY", Math.random() * 0.2, false)) {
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
                var dist: Float;
                if (victim6 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (victim6 == null) {
                        distSq = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (victim6.cx + victim6.xr);
                        var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (victim6.cy + victim6.yr - ctlHalf * victim6.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist >= 3.0;
            } else {
                flag = false;
            }
            if (flag) {
                this.remove();
            } else {
                if (!this.cd.has("alive")) {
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
                        var levelMap: level.LevelMap;
                        var levelMap2: level.LevelMap;
                        var levelMap3: level.LevelMap;
                        var levelMap4: level.LevelMap;
                        var fastSpot: level.LevelTypes.SpotFlags;
                        var levelMap5: level.LevelMap;
                        var levelMap6: level.LevelMap;
                        var levelMap7: level.LevelMap;
                        var fastSpot2: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var levelMap8: level.LevelMap;
                        var levelMap9: level.LevelMap;
                        var levelMap10: level.LevelMap;
                        var fastSpot3: level.LevelTypes.SpotFlags;
                        var levelMap11: level.LevelMap;
                        var levelMap12: level.LevelMap;
                        var levelMap13: level.LevelMap;
                        var fastSpot4: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var hasColl: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = cx;
                                var tr0_var29: Int = centerCy;
                                var tr0_var30: Int = eCx;
                                var tr0_var31: Int = eCenterCy;
                                if ((this : Entity)._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = (this : Entity)._level.map;
                                        }
                                        if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                            if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                                if (levelMap3.hasColl(cx, centerCy + 1)) {
                                                    var tr0_rtIndex = centerCy - 1;
                                                    tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                                        levelMap4 = null;
                                    } else {
                                        levelMap4 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = cx + centerCy * levelMap4.wid;
                                    if (cellIdx >= levelMap4.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        fastSpot = levelMap4.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        levelMap5 = null;
                                    } else {
                                        levelMap5 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = (this : Entity)._level.map;
                                            }
                                            if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                                if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                                    if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                        var tr0_rtIndex = eCenterCy - 1;
                                                        tr0_var44 = eCx >= 0 && eCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                            levelMap7 = null;
                                        } else {
                                            levelMap7 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            fastSpot2 = levelMap7.fastSpots[cellIdx];
                                            if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                                    var diff: Int = eCenterCy - centerCy;
                                    var diff2: Int = eCx - cx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var tr0_var350: Bool = absDiff > absDiff2;
                                    if (tr0_var350) {
                                        tr0_var127 = centerCy;
                                        tr0_var29 = cx;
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
                                    var diff4: Int = tr0_var31 - tr0_var29;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    var absDiff4: Int = Math.floor(absDiff3);
                                    var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (i in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap8 = null;
                                            } else {
                                                levelMap8 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                            if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                                var tr0_rtIndex = i - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                                    levelMap10 = null;
                                                } else {
                                                    levelMap10 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                                if (cellIdx >= levelMap10.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                    if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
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
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap11 = null;
                                            } else {
                                                levelMap11 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                        if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                            if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                                    levelMap13 = null;
                                                } else {
                                                    levelMap13 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                                if (cellIdx >= levelMap13.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                    if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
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
                                var tr0_var598: Int = cx;
                                var tr0_var599: Int = centerCy;
                                var tr0_var600: Int = eCx;
                                var tr0_var601: Int = eCenterCy;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(cx, centerCy) && tr0_var61(eCx, eCenterCy))) {
                                    tr0_var361_2 = false;
                                } else {
                                    var diff: Int = eCenterCy - centerCy;
                                    var diff2: Int = eCx - cx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var tr0_var611: Bool = absDiff > absDiff2;
                                    if (tr0_var611) {
                                        tr0_var598 = centerCy;
                                        tr0_var599 = cx;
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

                        var toolCdInst: Dynamic = cd3.fastCheck.get(cd3.key("alive"));
                        var toolCdInst2: tool.Cooldown.ToolCdInst = toolCdInst;
                        if (toolCdInst2 == null || !(frames < toolCdInst2.frames) || !false) {
                            if (frames <= 0.0 && toolCdInst2 != null) {
                                if (toolCdInst2 != null) {
                                    cd3.cdList.remove(toolCdInst2);
                                    toolCdInst2.frames = 0.0;
                                    cd3.fastCheck.remove(toolCdInst2.k);
                                }
                            } else {
                                if (toolCdInst2 != null) {
                                    toolCdInst2.frames = frames;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(132120576, frames);
                                    cd3.fastCheck.set(cd3.key("alive"), cdInst);
                                    cd3.cdList.push(cdInst);
                                }
                            }
                        }

                        var lAudio: LevelAudio = this._level.lAudio;
                        lAudio.playEventAt(hxd.Res.sfx.active.active_trap_root, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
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
            var dx: Float = (this.cx + this.xr) * 24.0 - (victim12.cx + victim12.xr) * 24.0;
            if ((dx < 0.0 ? -dx : dx) >= 2.0) {
                var victim13: en.Mob = this.victim;
                var victim2: en.Mob = this.victim;
                var dx: Float = (this.cx + this.xr) * 24.0 - (victim2.cx + victim2.xr) * 24.0;
                var victim3: en.Mob = this.victim;
                victim3.dx += ((this.cx + this.xr) * 24.0 < (victim13.cx + victim13.xr) * 24.0 ? -1 : 1) * (dx < 0.0 ? -dx : dx) / 24.0 * 0.4;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.RootTrap.__eclids;
    }
}
