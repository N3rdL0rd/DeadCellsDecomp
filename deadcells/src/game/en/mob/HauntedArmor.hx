// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;

class HauntedArmor extends en.Mob {
    public static var __eclids: Array<Int> = [62075, 32068, 38538];

    public var canWakeUp: Bool;
    public var awaken: Bool;
    public var throwInf: Rows.MobSkillRow;
    public var throwAtk: tool.skill.OldMobSkill;
    public var fakeStatue: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, canWakeUp: Bool) {
        super(lvl, x, y, "HauntedArmor", dmgTier, lifeTier);
        this.canWakeUp = canWakeUp;
        this.awaken = false;
        super.set_targetable(false);
        super.setAffectS(5, 99999.0);
        this.hei = 72.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, canWakeUp: Bool): en.mob.HauntedArmor {
        var e: en.mob.HauntedArmor = new en.mob.HauntedArmor(lvl, x, y, dmgTier, lifeTier, canWakeUp);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        var fakeStatue: HSprite = this.fakeStatue;
        fakeStatue.x = this.spr.x;
        fakeStatue.y = this.spr.y;
    }

    public function shouldRun(): Bool {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dx: Float = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = (dx < 0.0 ? -dx : dx) > cast(this._infos.props.far, Float);
        } else {
            flag = false;
        }
        var dir: Int;
        var dir3: Int;
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            dir = this.dir;
            dir3 = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        } else {
            return false;
        }
        return dir == dir3;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.shouldRun()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speed = this._infos.props.speed;
        } else {
            speed = cast 1;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/HauntedArmor.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.HauntedArmor0_n));
        this.spr.get_anim().registerStateAnim("statuePose", 6, null, () -> !this.awaken);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
        return !flag;
    });
        this.spr.get_anim().registerStateAnim("stun", 3, null, () -> this.affects[8].length > 0);
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap4: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap5: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                if (levelMap4.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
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
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 1, null, function(): Bool {
        if (this.shouldRun()) {
            return this.isWalking();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("statuePose", "idle", "statueToIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunToIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "idleToWalk", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkToIdle", null, null, null);
        this.spr.color.w = 0.0;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 1.0;
        var smoothSprite = null;
        var parentSprite: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "hauntedArmorStatue", n);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.fakeStatue = hSprite;
        var fakeStatue: HSprite = this.fakeStatue;
        fakeStatue.x = (this.cx + this.xr) * 24.0;
        fakeStatue.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.scroller.addChildAt(this.fakeStatue, Const.DP_ROOM_WALLS);
        this._level.lDisp.applyLayerConf(this.fakeStatue, "MainBackWalls");
        super.disableOutline();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        var fakeStatue: HSprite = this.fakeStatue;
        if (fakeStatue != null && fakeStatue.parent != null) {
            fakeStatue.parent.removeChild(fakeStatue);
        }
        this.fakeStatue = null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccInf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var ccAtk: tool.skill.OldMobSkill = super.createOldMobSkill(ccInf);
        ccAtk.addFrontRect(ccInf.radius, cast(ccInf.props.height, Float), null, null, null);
        ccAtk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("idleToAtk", null, null).play(ccInf.chargeAnim, 99999, true);
        ccAtk.playChargeSfx(null, null);
        return;
    };
        ccAtk.dynOnExecute = function(ratio: Float): Void {
            this.spr.get_anim().play(ccInf.execAnim, null, null);
            ccAtk.playReleaseSfx(null, null);
        };
        ccAtk.dynOnTouchEntity = function(e): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, ccInf.power, null, e);
        };
        this.throwInf = super.getOldSkillInfos("throw");
        this.throwAtk = super.createOldMobSkill(this.throwInf);
        this.throwAtk.dynOnChargeStart = function() {
        this.throwAtk.playChargeSfx(null, null);
        this.spr.get_anim().play(this.throwInf.chargeAnim, null, null);
    };
        this.throwAtk.dynOnExecute = function(ratio: Float) {
        this.throwAxe();
        this.throwAtk.playReleaseSfx(null, null);
    };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.awaken && this._level.game.hero.get_pf() != null && this._level.game.hero.get_pf() == super.get_pf()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            if (dist < cast(this._infos.props.near, Float) && this._level.game.hero.canBeDetected()) {
                this.awake();
            }
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        var distSq: Float;
        var hasColl: Bool;
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var flag3: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var flag5: Bool;
        var n2: Int;
        var flag6: Bool;
        var levelMap8: LevelMap;
        var flag7: Bool;
        var levelMap9: LevelMap;
        var flag8: Bool;
        var levelMap10: LevelMap;
        var flag9: Bool;
        var n3: Int;
        var levelMap11: LevelMap;
        var flag10: Bool;
        var levelMap12: LevelMap;
        var flag11: Bool;
        var levelMap13: LevelMap;
        var flag12: Bool;
        var n5: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var levelMap14: LevelMap;
        var noColl: Bool;
        var absDx: Float;
        var d: Float = (super.isFacing(e) ? cast 15 : cast 7);
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if (d >= dist) {
            var seeThroughOneWays: Bool = super.seeThroughOneWays(e);
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n10: Int = cx;
                    var n11: Int = centerCy;
                    var n12: Int = eCx;
                    var n13: Int = eCenterCy;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (seeThroughOneWays) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag2 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    if (!flag2) {
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var cellIdx: Int = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    if (flag3) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                            if (seeThroughOneWays) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                            var rtIndex = eCenterCy - 1;
                                            flag4 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag4 = true;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                        if (!flag4) {
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        flag6 = !flag5;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag14: Bool = absDiff > absDiff2;
                        if (flag14) {
                            n10 = centerCy;
                            n11 = cx;
                            n12 = eCenterCy;
                            n13 = eCx;
                        }
                        if (n12 < n10) {
                            var n20: Int = n10;
                            n10 = n12;
                            n12 = n20;
                            var n21: Int = n11;
                            n11 = n13;
                            n13 = n21;
                        }
                        var diff3: Int = n12 - n10;
                        var diff4: Int = n13 - n11;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n26: Int = Math.floor(diff3 / 2.0);
                        var n4: Int = n11;
                        var n27: Int = (n11 < n13 ? 1 : -1);
                        var flag15: Bool = true;
                        if (flag14) {
                            for (i in n10...n12 + 1) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                if (!(n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n4 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n4 + i * levelMap8.wid] & 4 == 0) {
                                    if (seeThroughOneWays) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n4 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n4, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag8 = n4 >= 0 && n4 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n4 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag8 = true;
                                                }
                                            } else {
                                                flag8 = false;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = true;
                                }
                                if (!flag8) {
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var wid4: Int = levelMap10.wid;
                                    var cellIdx: Int = n4 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag9 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag9 = true; } else { flag9 = false; }
                                    }
                                } else {
                                    flag9 = true;
                                }
                                if (!flag9) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int = n26 - absDiff4;
                                n26 = diff;
                                if (diff < 0) {
                                    n4 += n27;
                                    n26 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n10...n12 + 1) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei ? levelMap11.collisions[i2 + n4 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n4 * levelMap11.wid] & 4 == 0) {
                                    if (seeThroughOneWays) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n4 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n4 + 1)) {
                                                    var rtIndex = n4 - 1;
                                                    flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var wid7: Int = levelMap13.wid;
                                    var cellIdx: Int = i2 + n4 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int = n26 - absDiff4;
                                n26 = diff;
                                if (diff < 0) {
                                    n4 += n27;
                                    n26 += diff3;
                                }
                            }
                        }
                        flag = flag15;
                    }
                } else {
                    var n32: Int = cx;
                    var n33: Int = centerCy;
                    var n34: Int = eCx;
                    var n35: Int = eCenterCy;
                    if (seeThroughOneWays) {
                        isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                    } else {
                        isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                    }
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag16: Bool = absDiff > absDiff2;
                        if (flag16) {
                            n32 = centerCy;
                            n33 = cx;
                            n34 = eCenterCy;
                            n35 = eCx;
                        }
                        if (n34 < n32) {
                            var n40: Int = n32;
                            n32 = n34;
                            n34 = n40;
                            var n41: Int = n33;
                            n33 = n35;
                            n35 = n41;
                        }
                        var diff3: Int = n34 - n32;
                        var diff4: Int = n35 - n33;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n46: Int = Math.floor(diff3 / 2.0);
                        var n47: Int = n33;
                        var n48: Int = (n33 < n35 ? 1 : -1);
                        var flag17: Bool = true;
                        if (flag16) {
                            for (i3 in n32...n34 + 1) {
                                if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                    flag17 = false;
                                    break;
                                }
                                var diff: Int = n46 - absDiff4;
                                n46 = diff;
                                if (diff < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n32...n34 + 1) {
                                if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                    flag17 = false;
                                    break;
                                }
                                var diff: Int = n46 - absDiff4;
                                n46 = diff;
                                if (diff < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        }
                        flag = flag17;
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            noColl = !(levelMap14.hasColl(eCx2, eCy2));
        } else {
            noColl = false;
        }
        if (noColl) {
            var dx: Float = e.cx + e.xr - (this.cx + this.xr);
            absDx = (dx < 0.0 ? -dx : dx);
        } else {
            return false;
        }
        return absDx < cast(this.throwInf.props.triggerDistance, Float);
    }

    public override function getAltEliteForm(): String {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return this._infos.id;
    }

    public override function onEliteWakeUp(): Void {
        this.endAwake();
        this.spr.color.w = 1.0;
        this.fakeStatue.color.w = 0.0;
    }

    public override function behaviourAi(): Void {
        var aTarget2: Entity;
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var fastSpot: SpotFlags;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var fastSpot2: SpotFlags;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag2: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n6: Int;
        var n7: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag5: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var aTarget3: Entity;
        var aTarget4: Entity;
        var dir: Int;
        if (super.moveBlocked()) {
            return;
        }
        if (this.aTarget != null && this.threatList.length != 0 && this.isOnScreen) {
            if (this.aTarget.canBeDetected()) {
                aTarget2 = this.aTarget;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = this;
                var hasColl: Bool;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var cx2: Int = aTarget2.cx;
                    var cy2: Int = aTarget2.cy;
                    hasColl = levelMap.hasColl(cx2, cy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var aTargetCx: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var aTargetCenterCy: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n17: Int = cx;
                        var n18: Int = centerCy;
                        var n19: Int = aTargetCx;
                        var n2: Int = aTargetCenterCy;
                        if ((this : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (this : Entity)._level.map;
                        }
                        var flag3: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (this : Entity)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag3 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (!flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (this : Entity)._level.map;
                            }
                            var rtLimit2: Int = cast(rtLimit, Int);
                            var cellIdx: Int = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag8: Bool;
                        if (flag4) {
                            if ((this : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (this : Entity)._level.map;
                            }
                            var flag9: Bool;
                            if (!(aTargetCx >= 0 && aTargetCx < levelMap5.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap5.hei) || levelMap5.hasColl(aTargetCx, aTargetCenterCy) && levelMap5.collisions[aTargetCx + aTargetCenterCy * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if ((this : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (this : Entity)._level.map;
                                    }
                                    if (aTargetCx >= 0 && aTargetCx < levelMap6.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[aTargetCx + aTargetCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                                var rtIndex = aTargetCenterCy - 1;
                                                flag9 = aTargetCx >= 0 && aTargetCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[aTargetCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag9 = true;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = true;
                            }
                            var flag10: Bool;
                            if (!flag9) {
                                if ((this : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : Entity)._level.map;
                                }
                                var rtLimit3: Int = cast(rtLimit, Int);
                                var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag8 = !flag10;
                        } else {
                            flag8 = true;
                        }
                        if (flag8) {
                            flag = false;
                        } else {
                            var diff: Int = aTargetCenterCy - centerCy;
                            var diff2: Int = aTargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag11: Bool = absDiff > absDiff2;
                            if (flag11) {
                                n17 = centerCy;
                                n18 = cx;
                                n19 = aTargetCenterCy;
                                n2 = aTargetCx;
                            }
                            if (n19 < n17) {
                                var n26: Int = n17;
                                n17 = n19;
                                n19 = n26;
                                var n27: Int = n18;
                                n18 = n2;
                                n2 = n27;
                            }
                            var diff3: Int = n19 - n17;
                            var diff4: Int = n2 - n18;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var n31: Int = Math.floor(diff3 / 2.0);
                            var n8: Int = n18;
                            var n32: Int = (n18 < n2 ? 1 : -1);
                            var flag12: Bool = true;
                            if (flag11) {
                                for (i in n17...(n19 + 1)) {
                                    if (rtOwner._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = rtOwner._level.map;
                                    }
                                    var flag6: Bool;
                                    if (!(n8 >= 0 && n8 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n8 >= 0 && n8 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n8 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n8 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = rtOwner._level.map;
                                            }
                                            if (n8 >= 0 && n8 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n8 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n8, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag6 = n8 >= 0 && n8 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n8 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag6 = true;
                                                    }
                                                } else {
                                                    flag6 = false;
                                                }
                                            } else {
                                                flag6 = false;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = true;
                                    }
                                    var flag7: Bool;
                                    if (!flag6) {
                                        if (rtOwner._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = rtOwner._level.map;
                                        }
                                        var rtLimit4: Int = cast(rtLimit, Int);
                                        var cellIdx: Int = n8 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag7 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                    if (!flag7) {
                                        flag12 = false;
                                        break;
                                    }
                                    var diff: Int = n31 - absDiff4;
                                    n31 = diff;
                                    if (diff < 0) {
                                        n8 += n32;
                                        n31 += diff3;
                                    }
                                }
                            } else {
                                for (i2 in n17...(n19 + 1)) {
                                    if (rtOwner._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = rtOwner._level.map;
                                    }
                                    var flag13: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n8 >= 0 && n8 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n8 >= 0 && n8 < levelMap11.hei ? levelMap11.collisions[i2 + n8 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n8 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n8 >= 0 && n8 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n8 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n8 + 1)) {
                                                        var rtIndex = n8 - 1;
                                                        flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag13 = true;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    var flag14: Bool;
                                    if (!flag13) {
                                        if (rtOwner._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = rtOwner._level.map;
                                        }
                                        var rtLimit5: Int = cast(rtLimit, Int);
                                        var cellIdx: Int = i2 + n8 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag12 = false;
                                        break;
                                    }
                                    var diff: Int = n31 - absDiff4;
                                    n31 = diff;
                                    if (diff < 0) {
                                        n8 += n32;
                                        n31 += diff3;
                                    }
                                }
                            }
                            flag = flag12;
                        }
                    } else {
                        var n37: Int = cx;
                        var n38: Int = centerCy;
                        var n39: Int = aTargetCx;
                        var n40: Int = aTargetCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(aTargetCx, aTargetCenterCy))) {
                            flag = false;
                        } else {
                            var diff: Int = aTargetCenterCy - centerCy;
                            var diff2: Int = aTargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag15: Bool = absDiff > absDiff2;
                            if (flag15) {
                                n37 = centerCy;
                                n38 = cx;
                                n39 = aTargetCenterCy;
                                n40 = aTargetCx;
                            }
                            if (n39 < n37) {
                                var n45: Int = n37;
                                n37 = n39;
                                n39 = n45;
                                var n46: Int = n38;
                                n38 = n40;
                                n40 = n46;
                            }
                            var diff3: Int = n39 - n37;
                            var diff4: Int = n40 - n38;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var n50: Int = Math.floor(diff3 / 2.0);
                            var n51: Int = n38;
                            var n52: Int = (n38 < n40 ? 1 : -1);
                            var flag16: Bool = true;
                            if (flag15) {
                                for (i3 in n37...(n39 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int = n50 - absDiff4;
                                    n50 = diff;
                                    if (diff < 0) {
                                        n51 += n52;
                                        n50 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n37...(n39 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int = n50 - absDiff4;
                                    n50 = diff;
                                    if (diff < 0) {
                                        n51 += n52;
                                        n50 += diff3;
                                    }
                                }
                            }
                            flag = flag16;
                        }
                    }
                }
            } else {
                flag = false;
            }
        } else {
            super.behaviour_platformPatrol();
            return;
        }
        if (flag) {
            var flag17: Bool;
            if (this.throwAtk.isReady()) {
                aTarget3 = this.aTarget;
                var dx: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                flag17 = (dx < 0.0 ? -dx : dx) < cast(this.throwInf.props.triggerDistance, Float);
            } else {
                flag17 = false;
            }
            if (flag17) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    dir = this.dir;
                } else {
                    dir = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var dir2: Int = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
                this.throwAtk.prepare(null);
                return;
            }
            if (this.move.canGoto(this.aTarget.cx, this.aTarget.cy)) {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
                return;
            }
        }
        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
    }

    public override function canApplyRepelling(): Bool {
        if (super.canApplyRepelling()) {
            return this.awaken;
        }
        return false;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return !this.awaken;
        }
        return true;
    }

    public function awake(): Void {
        if (this.life <= 0) {
            return;
        }
        var fadeTime: Float = 0.1;
        this.tw.createS(this.spr.color.w, 1.0, TType.TLinear, fadeTime);
        this.tw.createS(this.fakeStatue.color.w, 0.0, TType.TLinear, fadeTime * 2.0);
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_HauntedArmor_Awake, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.delayer.addS(null, () -> this.endAwake(), fadeTime);
    }

    public function endAwake(): Void {
        this.awaken = true;
        super.set_targetable(true);
        super.removeAllAffects(5);
        super.lookAt(this._level.game.hero);
        if (Main.ME.options.outlineMobs) {
            super.enableOutline();
        }
        var animDuration: Int = (this.spr.lib.groups.get("statueToIdle") : LibGroup).anim.length;
        super.lockAiF(animDuration);
        super.setAffectS(120, animDuration / 30.0 / 2.0, 0.9, null);
    }

    public function throwAxe(): Void {
        var angle: Float = cast(this.throwInf.props.ang, Float);
        var aTarget: Entity = this.aTarget;
        var dist2: Float;
        if (aTarget == null) {
            dist2 = 99999.0;
        } else {
            var distSq: Float;
            if (aTarget == null) {
                distSq = 99999.0;
            } else {
                var value3: Float;
                value3 = 0.020833333333333332;
                var dx: Float;
                dx = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - value3 * this.hei - (aTarget.cy + aTarget.yr - value3 * aTarget.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist2 = Math.sqrt(distSq);
        }
        var dist: Float = dist2 + cast(this.throwInf.props.distance, Float);
        var speed: Float = Math.sqrt(this.gravity * dist / (2.0 * Math.cos(angle) * Math.sin(angle)));
        var throwInfPower: Dynamic = this.throwInf.power;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var throwInfPower2: Float;
        if (throwInfPower == null) {
            throwInfPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(throwInfPower);
            switch (typeof) {
                case TInt, TFloat:
                    throwInfPower2 = cast(throwInfPower, Float);
                case TBool:
                    throwInfPower2 = (cast(throwInfPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var throwInfPower3: Array<Float>;
                    throwInfPower3 = throwInfPower;
                    if (throwInfPower3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            throwInfPower2 = throwInfPower3[0];
                        } else {
                            var throwInfPower4: Float = throwInfPower3[0];
                            var value6: Float;
                            if (rand == null) {
                                value6 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value6 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value7: Float = throwInfPower4 * value6;
                            throwInfPower2 = (Type.typeof(throwInfPower3[0]) == Type.ValueType.TInt ? Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) : value7);
                        }
                    } else {
                        if (flag) {
                            throwInfPower2 = (throwInfPower3[0] + throwInfPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var throwInfPower5: Float = throwInfPower3[0];
                                var throwInfPower6: Float = throwInfPower3[1];
                                throwInfPower2 = throwInfPower5 + Math.random() * (throwInfPower6 - throwInfPower5);
                            } else {
                                var throwInfPower7: Float = throwInfPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                throwInfPower2 = throwInfPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (throwInfPower3[1] - throwInfPower7);
                            }
                        }
                    }
                case TClass(String):
                    throwInfPower2 = cast(Std.parseInt("0x" + (throwInfPower == null ? null : Std.string(throwInfPower)).substr(1, 999)), Int);
                default:
                    throwInfPower2 = 0.0;
            }
        }
        (new en.mob.HauntedArmor.HauntedArmorAxe(this, angle, speed, throwInfPower2, cast(this.throwInf.props.tick, Float), cast(this.throwInf.props.power2, Float))).init();
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        super.onBreach(a);
        this.spr.get_anim().play("hit", null, null);
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        bodyPartArray = en.BodyPart.fromEntity(this, [cast(flesh, Int), cast(this._infos.flesh2, Int)], (this.sprScaleX + this.sprScaleY) * 0.5, cast 1, false, null, false, "bodyPartHauntedArmor", null);
        return bodyPartArray;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fakeStatue != null) {
            var fakeStatue: HSprite = this.fakeStatue;
            fakeStatue.x = this.spr.x;
            fakeStatue.y = this.spr.y;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.HauntedArmor.__eclids;
    }
}

class HauntedArmorAxe extends Entity {
    @:generated public static var __eclids: Array<Int> = [34484, 38538];

    public var attackData: tool.atk.AttackData;
    public var tick: Float;
    public var rotationSpeed: Float;

    public function new(from: en.mob.HauntedArmor, angle: Float, speed: Float, baseDamage: Float, tick: Float, rotationSpeed: Float) {
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.radius = 12.0;
        this.hei = 24.0;
        super.setPosPixel(from.get_shootX(), from.get_shootY());
        var dir: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.dx = Math.cos(angle) * speed * this.dir;
        this.dy = -Math.sin(angle) * speed;
        this.frict = 1.0;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.None;
        this.tick = tick;
        this.rotationSpeed = rotationSpeed;
        this.attackData = tool.atk.AttackUtils.createFromMob(this.parent, baseDamage, null);
        this.attackData.carrier = this;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "throwingAxe", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = Math.PI;
        super.set_easeSpritePos(true);
        var mobParent: en.Mob = (cast this.parent : en.Mob);
        if (mobParent != null) {
            if (mobParent._infos == null) {
                mobParent._infos = Data.mob.byId.get(mobParent.type);
            }
            var glowInnerColor: Null<Int> = mobParent._infos.glowInnerColor;
            if (mobParent._infos == null) {
                mobParent._infos = Data.mob.byId.get(mobParent.type);
            }
            super.setGlowColor(cast(glowInnerColor, Int), mobParent._infos.glowOuterColor, null, null);
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable && !this.cd.hasSetF("ignore${e.id}", this.tick * this.cd.baseFps, false)) {
            tool.atk.AttackUtils.hit(this.attackData, e);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.rotation += this.rotationSpeed;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (!this.isOnScreen && this.isOutOfGame || this.parent.isOutOfGame) {
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.HauntedArmor.HauntedArmorAxe.__eclids;
    }
}
