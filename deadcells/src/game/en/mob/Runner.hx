// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;

class Runner extends en.Mob {
    public static var __eclids: Array<Int> = [42414, 32068, 38538];

    @:s public var tcx: Int;
    @:s public var tcy: Int;
    public var pfHistory: Array<Platform>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Runner", dmgTier, lifeTier);
        this.tcx = this.tcy = -1;
        this.radius = 15.600000000000001;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Runner {
        var e: en.mob.Runner = new en.mob.Runner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        var pfHistory: Array<Platform> = ([] : Array<Platform>);
        pfHistory[2] = cast null;
        this.pfHistory = pfHistory;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/heroTracker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/heroTracker_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag3: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        return flag3 && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked() && this.aTarget != null;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 0.6, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag3: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle", "walk"];
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 1.0;
        }
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", value2, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var value3 = ["stun"];
        var list2: Array<String> = ["idle", "run"];
        for (item3 in value3) {
            for (item4 in list2) {
                anim2.registerTransition(item3, item4, "stunIdle", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(3.5, 2.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atk", null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        this.delayer.addS(null, () -> {
        this._level.fx.playEnmAnim("fxAtkTracker/fxAtkTracker", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, 0.66 * atk.getCastSpeed(), null);
        return;
    }, 0.03);
        return;
    };
        atk.dynOnTouchEntity = (e) -> {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
            return;
        };
        var inf1 = super.getOldSkillInfos("teleport");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius);
        atk1.canUse = () -> !this.moveBlocked();
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16745984); };
        atk1.dynOnChargeComplete = () -> {
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
        var dir:Int = (this.cx < this.tcx ? 1 : (this.tcx < this.cx ? -1 : this.dir)) >= 0 ? 1 : -1;
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.setPosCase(this.tcx, this.tcy, null, null);
        this.interruptRunningEliteSkills();
        atk1.playReleaseSfx(null, null);
        return;
    };
    }

    public function teleportTo(x: Int, y: Int): Bool {
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (!s.isReady() || super.aiLocked() || super.isUnconscious()) {
            return false;
        }
        this.tcx = x;
        this.tcy = y;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
        if (source == this.aTarget) {
            loss *= 0.15;
        }
        super.reduceThreat(source, loss);
    }

    public function getPlatformAge(x: Int, y: Int): Int {
        var pfHistoryLength: Int = this.pfHistory.length;
        for (i in 0...pfHistoryLength) {
            var flag: Bool;
            if (this.pfHistory[i] != null) {
                var pfHistory: Platform;
                pfHistory = this.pfHistory[i];
                flag = x >= pfHistory.left && pfHistory.left + pfHistory.wid - 1 >= x && y >= pfHistory.walkY && pfHistory.collY >= y;
            } else {
                flag = false;
            }
            if (flag) {
                return i;
            }
        }
        return this.pfHistory.length;
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget == null ? 0.5 : 1.0);
    }

    public override function behaviourAi(): Void {
        var isReady: Bool;
        var canUse: Bool;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var hasColl: Bool;
        var levelMap3: LevelMap;
        var flag: Bool;
        var n: Int;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var flag3: Bool;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        if (this.aTarget != null && this.aTarget.get_pf() != null) {
            if (this.pfHistory[0] != this.aTarget.get_pf()) {
                var i: Int = this.pfHistory.length - 1;
                while (i > 0) {
                    this.pfHistory[i] = this.pfHistory[i - 1];
                    i--;
                }
                this.pfHistory[0] = this.aTarget.get_pf();
            }
        }
        if (super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
            if (super.canTeleportNow()) {
                var oldSkill: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                isReady = Std.downcast(oldSkill, tool.skill.OldMobSkill).isReady();
            } else {
                isReady = false;
            }
            if (isReady) {
                var oldSkill2: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                canUse = Std.downcast(oldSkill2, tool.skill.OldMobSkill).canUse();
            } else {
                canUse = false;
            }
            if (canUse) {
                var self = this;
                var infRadius: Float = inf.radius;
                var pts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                for (item in Bresenham.getDisc(this.cx, this.cy, Std.int(infRadius))) {
                    if (self._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = self._level.map;
                    }
                    var x2: Int = item.x;
                    var y2: Int = item.y;
                    if (!(levelMap.hasColl(x2, y2))) {
                        if (self._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = self._level.map;
                        }
                        var x3: Int = item.x;
                        var n2: Int = item.y + 1;
                        hasColl = levelMap2.hasColl(x3, n2);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        if (self._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = self._level.map;
                        }
                        var n3: Int = item.x + item.y * levelMap3.wid;
                        if (n3 >= levelMap3.fastSpots.length) {
                            flag = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap3.fastSpots[n3];
                            var spotK: Int = 17;
                            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
                        }
                        flag2 = !flag;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        if (self._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = self._level.map;
                        }
                        flag3 = levelMap4.platformGrid[item.x + (item.y + 1) * levelMap4.wid] != null;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        if (self._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = self._level.map;
                        }
                        var roomAt: Room = levelMap5.getRoomAt(item.x, item.y);
                        if (roomAt != null) {
                            if (self._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = self._level.map;
                            }
                            var rType: String = levelMap6.getRoomAt(item.x, item.y).rType;
                            if (rType != "SpecialPauseGameTime") {
                                pts.push(item);
                            }
                        }
                    }
                }
                var h: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
                h.score(function(element1) {
                    var aTarget: Entity = this.aTarget;
                    var value: Float = aTarget.cx + aTarget.xr;
                    var value2: Float = aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei;
                    var value3: Float = element1.x + 0.5;
                    var value4: Float = element1.y + 0.5;
                    var value5: Float = 1.0 - Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) / 10.0;
                    return 4.0 * (value5 < 0.0 ? 0.0 : value5);
                });
                h.score(function(element2) {
                    var value6: Float = this.cx + this.xr;
                    var value7: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var value8: Float = element2.x + 0.5;
                    var value9: Float = element2.y + 0.5;
                    var value10: Float = 1.0 - Math.sqrt((value6 - value8) * (value6 - value8) + (value7 - value9) * (value7 - value9)) / 10.0;
                    return value10 < 0.0 ? 0.0 : value10;
                });
                h.score(function(element3) {
                    var value11: Float = element3.x - this.aTarget.cx;
                    return (value11 < 0.0 ? -value11 : value11) == 1.0 && element3.y == this.aTarget.cy ? 5.0 : 0.0;
                });
                h.score(function(element4) return 1.0 - this.getPlatformAge(element4.x, element4.y) / (this.pfHistory.length - 1));
                h.score(function(element5) {
                    var pf2: Platform = this.get_pf();
                    var x4: Int = element5.x;
                    return x4 >= pf2.left && pf2.left + pf2.wid - 1 >= x4 && element5.y >= pf2.walkY && pf2.collY >= element5.y ? 0.0 : 0.25;
                });
                h.score(function(element6) {
                    if (this.aTarget.get_pf() != null) {
                        var pf3: Platform = this.aTarget.get_pf();
                        var x5: Int = element6.x;
                        var y3: Int = element6.y;
                        flag4 = x5 >= pf3.left && pf3.left + pf3.wid - 1 >= x5 && y3 >= pf3.walkY && pf3.collY >= y3;
                    } else {
                        flag4 = false;
                    }
                    return flag4 ? 1.0 : 0.0;
                });
                h.score(function(element7) return element7.y >= this.aTarget.cy && element7.y < this.cy ? 1.0 : 0.0);
                h.score(function(element8) return this.aTarget.cy >= element8.y && this.cy < element8.y ? 1.0 : 0.0);
                var best: h2d.col.IPoint = h.getBest();
                if (best != null) {
                    var pf4: Platform = super.get_pf();
                    var bestX: Int = best.x;
                    if (bestX >= pf4.left && pf4.left + pf4.wid - 1 >= bestX && best.y >= pf4.walkY && pf4.collY >= best.y && super.sightCheckCase(best.x, best.y, (null : Null<Int>))) {
                        this.walkToTarget();
                    } else {
                        this.teleportTo(best.x, best.y);
                    }
                }
            } else {
                this.walkToTarget();
            }
        }
    }

    public function walkToTarget(): Void {
        if (super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dir: Int = this.dir;
            var dir3: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
            if (dir != dir3) {
                super.lookAtDelayed(this.aTarget);
            } else {
                var dist: Float;
                var aTarget2: Entity = this.aTarget;
                if (aTarget2 == null) {
                    dist = 99999.0;
                } else {
                    var value: Float;
                    if (aTarget2 == null) {
                        value = 99999.0;
                    } else {
                        var k: Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var dy: Float = this.cy + this.yr - k * this.hei - (aTarget2.cy + aTarget2.yr - k * aTarget2.hei);
                        value = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(value);
                }
                if (dist > 2.0) {
                    var aTarget4: Entity = this.aTarget;
                    this.move.goto(this.aTarget.cx - (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)) * 2, super.get_pf().walkY);
                } else {
                    this.move.stop();
                }
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked() && !super.hasSkillCharging() && this.spr.groupName == "atkLoad") {
            this.spr.get_anim().stopWithStateAnims();
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Runner.__eclids;
    }
}
