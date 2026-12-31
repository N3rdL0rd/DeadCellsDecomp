// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Spiker extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spiker {
        var e: en.mob.Spiker = new en.mob.Spiker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [43653, 32068, 38538];

    @:s public var left: Int;
    @:s public var right: Int;
    @:s public var tcy: Int;
    public var skewTimer: Float;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var squash: Float;
    @:s public var spikePt: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spiker", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 19.200000000000003;
        super.setAffectResist(8, 1.0);
        super.setAffectResist(9, 1.0);
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.onScreenPadding = 550;
        this.spikePt = new tool.CPoint(0, 0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.spikes = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var lib: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");
        super.initSprite(lib, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.mushroom_n));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.createLight(cast(this._infos.glowInnerColor, Int), cast 2, cast 8, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.spikes) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.spikes = null;
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public function willSpikeAtPoint(pt: tool.CPoint): Bool {
        var oldSkill: OldSkill = super.getOldSkill("spikes");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spikes";
        }
        return Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0 && pt.cy == this.tcy && pt.cx >= this.left && pt.cy <= this.right;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccDist: Int = 7;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("spikes");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = (e) -> {
        var dist: Float;
        var this2: Float;
        var eFrame2: Bool;
        var n2: Int;
        var n3: Bool;
        var n4: Int;
        var n5: Int;
        var n6: Bool;
        var n7: Int;
        var n8: Int;
        var fn: ((Int, Int) -> Bool);
        if (this._level.game.hasCinematic()) {
            return false;
        }
        var diffLayer: Int = this.diffLayer;
        var flag: Bool;
        if (diffLayer >= 1) {
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    this2 = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - rpHalf * this.hei - (e.cy + e.yr - rpHalf * e.hei);
                    distSq = this2 * this2 + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (!(ccDist < dist)) {
                            var flag2: Bool;
                var tr0_var361_2: Bool;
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
                    tr0_var361_2 = this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                        if (tr0_rtOwner0._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = tr0_rtOwner0._level.map;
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
                            if (tr0_rtOwner0._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = tr0_rtOwner0._level.map;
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
                            if (tr0_rtOwner0._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = tr0_rtOwner0._level.map;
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
                                if (tr0_rtOwner0._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = tr0_rtOwner0._level.map;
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
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        if (e.distToGroundCase() > 3.0) {
            return false;
        }
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var this_Cx: Int = e.cx;
        var levelMap2: LevelMap;
        if (this._level == null) {
            levelMap2 = null;
        } else {
            levelMap2 = this._level.map;
        }
        var groundY: Int = levelMap2.getGroundY(e.cx, e.cy);
        var pf: Platform = levelMap.platformGrid[this_Cx + groundY * levelMap.wid];
        if (pf == null) {
            return false;
        }
        return pf.wid >= 3;
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = () -> {
        var levelMap3: LevelMap;
        var n5: LevelMap;
        var levelMap4: LevelMap;
        this.skewTimer = 0.0;
        var baseX = this.diffLayer == 0 ? this.aTarget.cx : this.cx;
            var baseY = this.diffLayer == 0 ? this.aTarget.cy : this.cy;
            this.tcy = (this._level == null ? null : this._level.map).getGroundY(baseX, baseY);
        this.left = baseX;
        while (true) {
            var diff: Float = this.left - baseX;
            var absDiff: Float = (diff < 0.0 ? -diff : diff);
            var propsDistance: Float = cast(inf.props.distance, Float);
            var hasColl: Bool;
            if (propsDistance >= absDiff) {
                if (this._level == null) {
                    n5 = null;
                } else {
                    n5 = this._level.map;
                }
                var n11: Int = this.left - 1;
                var n6: Int = this.tcy + 1;
                hasColl = n5.hasColl(n11, n6);
            } else {
                hasColl = false;
            }
            var flag3: Bool;
            if (hasColl) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                var n12: Int = this.left - 1;
                var tcy2: Int = this.tcy;
                flag3 = !(levelMap4.hasColl(n12, tcy2));
            } else {
                flag3 = false;
            }
            if (!flag3) {
                break;
            }
            var this3: en.mob.Spiker = this;
            this3.left--;
        }
        this.right = baseX;
        while (true) {
            var diff: Float = this.right - baseX;
            var absDiff: Float = (diff < 0.0 ? -diff : diff);
            var propsDistance2: Float = cast(inf.props.distance, Float);
            var hasColl2: Bool;
            if (propsDistance2 >= absDiff) {
                var levelMap5: LevelMap;
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                var n9: Int = this.right + 1;
                var n13: Int = this.tcy + 1;
                hasColl2 = levelMap5.hasColl(n9, n13);
            } else {
                hasColl2 = false;
            }
            var flag4: Bool;
            if (hasColl2) {
                var levelMap6: LevelMap;
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                var n14: Int = this.right + 1;
                var tcy3: Int = this.tcy;
                flag4 = !(levelMap6.hasColl(n14, tcy3));
            } else {
                flag4 = false;
            }
            if (!flag4) {
                break;
            }
            var this4: en.mob.Spiker = this;
            this4.right++;
        }
        atk.playChargeSfx(null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.left * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.right + 1) * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var value: Bool;
        var arg0Cd: tool.Cooldown = this.cd;
        var value2: Float = 0.06 * this.cd.baseFps;
        if (arg0Cd.has("landFx")) {
            value = true;
        } else {
            var frames: Float = Math.ffloor(value2 * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(arg0Cd.key("landFx"));
            if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        arg0Cd.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        arg0Cd.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(473956352, frames);
                        arg0Cd.fastCheck.set(arg0Cd.key("landFx"), cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            value = false;
        }
        if (!value) {
            var n3: Int = this.right + 1;
            for (tcx in this.left...n3) {
                var levelMap7: LevelMap;
                if (this._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = this._level.map;
                }
                var n10: Int = this.tcy + 1;
                if (levelMap7.hasColl(tcx, n10)) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, (this.tcy + 1) * 24, r);
                }
            }
        }
    };
        atk.dynOnChargeComplete = () -> {
        var levelMap3: LevelMap;
        var this2: en.mob.Spiker;
        var tcy2: Int;
        var levelMap4: Int;
        var group: LibGroup;
        var eFrame2: Null<Int>;
        var tcy3: Int;
        this.skewTimer = 0.0;
        this.squash = 1.0;

        for (tcx in this.left...this.right + 1) {
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            this2 = this;
            tcy2 = this2.tcy;

            if (levelMap3.hasColl(tcx, tcy2 + 1)) {
                var n: Int = 3 + Std.random(2);
                for (i in 0...n) {
                    var eName: String = "mushroomSpike";
                    var e: HSprite = null;
                    var assetsGameElements: SpriteLib = Assets.gameElements;
                    var rpRandom:Int->Int = null;
                        var rpFrame = 0;
                        if (eName == null || rpFrame < 0 || !assetsGameElements.groups.exists(eName) || (assetsGameElements.groups.get(eName) : LibGroup).frames.length <= rpFrame) {
                        throw "Unknown group " + eName;
                    }
                    var currentGroup: LibGroup;
                    if (eName == null) {
                        currentGroup = assetsGameElements.currentGroup;
                    } else {
                        currentGroup = assetsGameElements.groups.get(eName);
                    }
                    var eFrame: Int = (rpRandom == null ? Std.random : rpRandom)(currentGroup.frames.length);
                    var flag5: Bool;
                    if (Main.ME == null || Main.ME.options.noBlood != false) {
                            var lib = Assets.gameElements;
                            var id = eName + "_noblood";
                            if (id == null || eFrame < 0 || !lib.groups.exists(id)) {
                                flag5 = false;
                            } else {
                                group = lib.groups.get(id);
                                flag5 = group.frames.length > eFrame && group.frames[eFrame] != null;
                            }
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                        var eFrame2:Null<Int> = eFrame;
                        var rpSmooth:Null<Bool> = null;
                            var rpParent:h2d.Object = null;
                            if (eFrame2 == null) {
                            eFrame2 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName + "_noblood", eFrame2);
                        if (rpParent != null) {
                                rpParent.addChild(e);
                        }
                        var ePivot: SpritePivot = e.pivot;
                        ePivot.centerFactorX = 0.0;
                        ePivot.centerFactorY = 0.0;
                        ePivot.usingFactor = true;
                        ePivot.isUndefined = false;
                        if (rpSmooth != null) {
                                e.smooth = rpSmooth;
                        }
                    } else {
                        var eFrame3: Null<Int> = eFrame;
                        var rpSmooth:Null<Bool> = null;
                            var rpParent:h2d.Object = null;
                            if (eFrame3 == null) {
                            eFrame3 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName, eFrame3);
                        if (rpParent != null) {
                                rpParent.addChild(e);
                        }
                        var ePivot2: SpritePivot = e.pivot;
                        ePivot2.centerFactorX = 0.0;
                        ePivot2.centerFactorY = 0.0;
                        ePivot2.usingFactor = true;
                        ePivot2.isUndefined = false;
                        if (rpSmooth != null) {
                                e.smooth = rpSmooth;
                        }
                    }
                    var ePivot3: SpritePivot = e.pivot;
                    ePivot3.centerFactorX = 0.05;
                    ePivot3.centerFactorY = 0.5;
                    ePivot3.usingFactor = true;
                    ePivot3.isUndefined = false;
                    var this5: en.mob.Spiker = this;
                    var level2: pr.Level = this5._level;
                    level2.scroller.addChildAt(e, Const.DP_ROOM_FRONT);
                    e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
                    var this6: en.mob.Spiker = this;
                    tcy3 = this6.tcy;
                    var y: Float = (tcy3 + 1) * 24;
                    e.y = y;
                    var rpRot = -1.57 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    e.rotation = rpRot;
                    var s: Float = 0.5 + Math.random() * 0.5;
                    var scaleX: Float = s * 1.5;
                    e.scaleX = scaleX;
                    e.scaleY = scaleX;
                    this.spikes.push({ e: e, s: s, t: -0.2 + Math.random() * 0.2 });
                }
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        a.addTag(9);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e.cx >= this.left && e.cx <= this.right && (e.cy == this.tcy || e.cy == this.tcy - 1 && e.yr >= 0.33)) {
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        atk.playReleaseSfx(null, null);
        return;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.scaleX += ((e.s - e.e.scaleX) * 0.15);
                var eE2: HSprite;
                eE2 = e.e;
                eE2.scaleY += ((e.s - e.e.scaleY) * 0.15);
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.scaleX += (e.s * 1.5 - e.e.scaleX) * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.scaleY += (e.s * 1.5 - e.e.scaleY) * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.scaleX += ((0.0 - e.e.scaleX) * 0.25);
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.scaleY += ((0.0 - e.e.scaleY) * 0.25);
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.spikes.remove(e);
                    }
                }
            }
        }
        if (super.hasSkillCharging()) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            var r: Float;
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var value: Float;
                value = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            }
            this.skewTimer += super.get_tmod() * (0.1 + 0.3 * r);
            var spr2: HSprite = this.spr;
            var scaleX: Float = 1.0 + (0.1 - 0.05 * r) * Math.sin(this.skewTimer);
            spr2.scaleX = scaleX;
            var spr3: HSprite = this.spr;
            spr3.scaleY = 1.0 / this.spr.scaleX;
        }
        if (this.squash > 0.0) {
            this.skewTimer += super.get_tmod() * 0.5;
            var spr4: HSprite = this.spr;
            var scaleX2: Float = 1.0 + this.squash * 0.5 * Math.sin(this.skewTimer);
            spr4.scaleX = scaleX2;
            var spr5: HSprite = this.spr;
            spr5.scaleY = 1.0 / this.spr.scaleX;
            this.squash *= Math.pow(0.96, super.get_tmod());
            if (this.squash <= 0.03) {
                this.squash = 0.0;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spiker.__eclids;
    }
}
