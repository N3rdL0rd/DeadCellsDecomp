// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12219;

class Archer extends en.Mob {
    public static var __eclids: Array<Int> = [57532, 32068, 38538];

    public var swap: OldSkill;
    public var dodge: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Archer {
        var e: en.mob.Archer = new en.mob.Archer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function getKind(): String {
        return "Archer";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/skeletonArcher.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/skeletonArcher_n.png", hxd.res.Image); }) : hxd.res.Image));
    }

    public function getPivotY(): Float {
        return 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, this.getPivotY(), null, true, null, this.getNormalMap());
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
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
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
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
        this.spr.get_anim().registerStateAnim("walk", 1, 1.75, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag3: Bool;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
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
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 48.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function initSkills(): Void {
    super.initSkills();
    var inf = super.getOldSkillInfos("shoot");
    var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
    atk.addFrontRect((11 : Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
    atk.dynOnAttackAnim = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play(inf.execAnim, null, null);
        this.lookAt(this.aTarget);
        return;
    };
    atk.dynOnExecute = function(value: Float): Void {
        atk.playReleaseSfx(null, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.onHit = function(e1: Entity, e2: Entity): Void {
            e2.cd._setF(1690304512 | (this.__uid & 2097151), e2.cd.baseFps, false);
        };
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        for (i in 0...(this.elite ? 2 : 1)) {
            var value2: Null<Float> = 0.5;
            if (value2 == null) value2 = 1.0;
            var b: en.Bullet = new en.Bullet(this, a, ang, value2, "smallArrow");
            b.init();
            var diffHeight: Float = i * 22 - (this.elite ? 8.0 * (1.0 + (this.sprScaleY - 1.0) * 4.0) : 0.0);
            b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.canHit = function(t: Entity): Bool {
                return !t.cd.fastCheck.exists(1690304512 | (this.__uid & 2097151));
            };
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
        }
        return;
    };
    var inf1 = super.getOldSkillInfos("swap");
    this.swap = new OldSkill(inf1.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.swap.data, Int), 7628951);
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 7628951, null, null);
        this.setPosCase(this.cx + (cast(this.swap.data, Int) : Int) * 3, this.cy, null, null);
        this.bump(cast(this.swap.data, Int) * 0.4, 0.0, null);
        this.swap.playReleaseSfx(null, null);
    });
    this.swap.useSoundsFromMob(inf1);
    this.swap.setTimers(inf1.charge, inf1.coolDown, null);
    this.swap.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 7628951); };
    var inf2 = super.getOldSkillInfos("dodge");
    this.dodge = new OldSkill(inf2.id, this, function(_arg: Float) {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        this.get_mvWalk().hJump((cast(this.dodge.data, Int) : Int) * 3, 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null);
    });
    this.dodge.useSoundsFromMob(inf2);
    this.dodge.setTimers(inf2.charge, inf2.coolDown, null);
}

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var flag: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= value) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            flag = !(levelMap.hasColl(eCx, eCy));
        } else {
            flag = false;
        }
        var hasColl: Bool;
        if (flag) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var this2: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap2.hasColl(eCx2, eCy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n4: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap3: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = (this : Entity)._level.map;
            }
            var levelMap4: LevelMap;
            var flag3: Bool;
            if (!(n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) || levelMap3.hasColl(n2, n3) && levelMap3.collisions[n2 + n3 * levelMap3.wid] & 4 == 0) {
                if (flag2) {
                    if ((this : Entity)._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = (this : Entity)._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap4.wid && n3 >= 0 && n3 < levelMap4.hei) {
                        if (levelMap4.collisions[n2 + n3 * levelMap4.wid] & 8 != 0) {
                            if (levelMap4.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag3 = n2 >= 0 && n2 < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[n2 + (rtIndex) * levelMap4.wid] & 512 != 0;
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
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var n11: Int;
                n11 = n2 + n3 * levelMap5.wid;
                if (n11 >= levelMap5.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[n11];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap6: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = (this : Entity)._level.map;
                }
                var levelMap7: LevelMap;
                var flag6: Bool;
                if (!(n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) || levelMap6.hasColl(n4, n5) && levelMap6.collisions[n4 + n5 * levelMap6.wid] & 4 == 0) {
                    if (flag2) {
                        if ((this : Entity)._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = (this : Entity)._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap7.wid && n5 >= 0 && n5 < levelMap7.hei) {
                            if (levelMap7.collisions[n4 + n5 * levelMap7.wid] & 8 != 0) {
                                if (levelMap7.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag6 = n4 >= 0 && n4 < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[n4 + (rtIndex) * levelMap7.wid] & 512 != 0;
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
                    var levelMap8: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var n13: Int;
                    n13 = n4 + n5 * levelMap8.wid;
                    if (n13 >= levelMap8.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[n13];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                flag5 = !flag7;
            } else {
                flag5 = true;
            }
            if (flag5) {
                return false;
            }
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag8: Bool = n16 > n17;
            if (flag8) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap9: LevelMap;
                    if (this2._level == null) {
                        levelMap9 = null;
                    } else {
                        levelMap9 = this2._level.map;
                    }
                    var levelMap10: LevelMap;
                    var flag9: Bool;
                    if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (this2._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = this2._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                if (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0) {
                                    if (levelMap10.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag9 = n25 >= 0 && n25 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n25 + (rtIndex) * levelMap10.wid] & 512 != 0;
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
                        var levelMap11: LevelMap;
                        if (this2._level == null) {
                            levelMap11 = null;
                        } else {
                            levelMap11 = this2._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap11.wid;
                        if (n29 >= levelMap11.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap12: LevelMap;
                    if (this2._level == null) {
                        levelMap12 = null;
                    } else {
                        levelMap12 = this2._level.map;
                    }
                    var levelMap13: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                        if (flag2) {
                            if (this2._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = this2._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei) {
                                if (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0) {
                                    if (levelMap13.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag11 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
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
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap14: LevelMap;
                        if (this2._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = this2._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap14.wid;
                        if (n33 >= levelMap14.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag2) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag13: Bool = n40 > n42;
        if (flag13) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var d: Float = (cast 11) * 0.75;
            var aTarget3: Entity = this.aTarget;
            var value: Float;
            if (aTarget3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if ((cast 11) * 0.75 >= value) {
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var dir: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                    var value5: Float;
                    if (super.get_pf() == null) {
                        value5 = 0.0;
                    } else {
                        var value6: Float;
                        value6 = this.cx + this.xr;
                        var left: Int;
                        if (-dir == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            left = pf2.left + pf2.wid - 1 + 1;
                        }
                        var value7: Float;
                        value7 = value6 - left;
                        value5 = (value7 < 0.0 ? -value7 : value7);
                    }
                    if (value5 >= 2.0 && !this.cd._hasSetF(-2120220672, 0.6 * this.cd.baseFps, false)) {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        var dodge: OldSkill;
                        dodge = this.dodge;
                        dodge.prepare(-(aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
                    } else {
                        var flag2: Bool;
                        if (this.swap.isReady() && super.get_pf() != null && super.get_pf().wid >= 6) {
                            var aTarget5: Entity;
                            aTarget5 = this.aTarget;
                            var dir2: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                            var value8: Float;
                            if (super.get_pf() == null) {
                                value8 = 0.0;
                            } else {
                                var value9: Float;
                                value9 = this.cx + this.xr;
                                var left2: Int;
                                if (-dir2 == -1) {
                                    left2 = super.get_pf().left;
                                } else {
                                    var pf3: Platform;
                                    pf3 = super.get_pf();
                                    left2 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var value10: Float;
                                value10 = value9 - left2;
                                value8 = (value10 < 0.0 ? -value10 : value10);
                            }
                            flag2 = value8 < 2.0;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var aTarget6: Entity;
                            aTarget6 = this.aTarget;
                            var value11: Float;
                            if (aTarget6 == null) {
                                value11 = 99999.0;
                            } else {
                                var value12: Float;
                                if (aTarget6 == null) {
                                    value12 = 99999.0;
                                } else {
                                    var roundtripScale:Float = 0.020833333333333332;
                                    var value13: Float;
                                    value13 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                    var value14: Float;
                                    value14 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                                    value12 = value13 * value13 + value14 * value14;
                                }
                                value11 = Math.sqrt(value12);
                            }
                            flag3 = value11 <= 3.0;
                        } else {
                            flag3 = false;
                        }
                        if (flag3 && !this.cd._hasSetF(-2118123520, 3.5 * this.cd.baseFps, false) && !super.moveBlocked()) {
                            var aTarget7: Entity;
                            aTarget7 = this.aTarget;
                            var swap: OldSkill;
                            swap = this.swap;
                            swap.prepare(((aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1)) : Int));
                        } else {
                            this.move.stop();
                        }
                    }
                }
            } else {
                var aTarget8: Entity;
                aTarget8 = this.aTarget;
                var value15: Float;
                if (aTarget8 == null) {
                    value15 = 99999.0;
                } else {
                    var value16: Float;
                    if (aTarget8 == null) {
                        value16 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value17: Float;
                        value17 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                        var value18: Float;
                        value18 = this.cy + this.yr - roundtripScale * this.hei - (aTarget8.cy + aTarget8.yr - roundtripScale * aTarget8.hei);
                        value16 = value17 * value17 + value18 * value18;
                    }
                    value15 = Math.sqrt(value16);
                }
                if ((cast 11) < value15) {
                    var aTarget9: Entity;
                    aTarget9 = this.aTarget;
                    var dir3: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                    var value19: Float;
                    if (super.get_pf() == null) {
                        value19 = 0.0;
                    } else {
                        var value20: Float;
                        value20 = this.cx + this.xr;
                        var left3: Int;
                        if (dir3 == -1) {
                            left3 = super.get_pf().left;
                        } else {
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            left3 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var value21: Float;
                        value21 = value20 - left3;
                        value19 = (value21 < 0.0 ? -value21 : value21);
                    }
                    if (value19 <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        var move: tool.AutoMove;
                        move = this.move;
                        var pf5: Platform;
                        pf5 = super.get_pf();
                        var aTarget10: Entity;
                        aTarget10 = this.aTarget;
                        move.goto(((aTarget10 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget10.cx + aTarget10.xr) * 24.0 ? -1 : 1)) == -1 ? pf5.left : pf5.left + pf5.wid - 1), super.get_pf().walkY);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Archer.__eclids;
    }
}
