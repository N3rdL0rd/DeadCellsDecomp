// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class PirateChief extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.PirateChief {
        var e: en.mob.PirateChief = new en.mob.PirateChief(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [59545, 32068, 38538];

    public var hitArea: tool.Area;
    @:s public var maxHitCounts: Int = 0;
    @:s public var hitCounts: Null<Int>;
    public var bashAtk: OldSkill;
    public var bombAtk: tool.skill.OldMobSkill;
    public var animPlayed: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "PirateChief", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 16.32;
    }

    public override function get_shootY(): Float {
        return super.get_shootY() + 10.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/pirate.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.pirate_n));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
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
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag3: Bool;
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
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "bashLoad", "idleBashLoad", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 133 && this.cd.has("slashHit")) {
            if (isActive) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("slashHit"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd3.setF("slashHit", frames / this.cd.baseFps / super.get_slowFactor() * cd2.baseFps, false);
            } else {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                var cd5: tool.Cooldown;
                cd5 = this.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("slashHit"));
                var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd4.setF("slashHit", frames2 / this.cd.baseFps * super.get_slowFactor() * cd5.baseFps, false);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hitArea = new tool.Area(72.0, this.hei + 24.0);
        this.hitArea.setRelativePos(this, 48.0, -24.0);
        {
            var announced = false;
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("slash");
            this.maxHitCounts = cast(inf.props.count, Int);
            this.bashAtk = super.createOldSkill("slash", null);
            this.bashAtk.setTimers(inf.charge, inf.coolDown, null);
            this.bashAtk.hitFrame = inf.hitFrame;
            this.bashAtk.useSoundsFromMob(inf);
            this.bashAtk.dynOnChargeStart = () -> {
            announced = false;
            if (this.hitCounts == null) {
                this.spr.get_anim().play("bashLoad", null, null).loop(null);
                this.bashAtk.playChargeSfx(null, null);
                this.hitCounts = 0;
            }
            if (this.aTarget != null) {
                this.lookAt(this.aTarget);
            }
            return;
        };
            this.bashAtk.dynOnCharging = (r) -> {
            var ready = if (!announced) {
                var attack = this.bashAtk;
                (attack.chargeF > 0.0 ? attack.framesToSec(attack.chargeF) : 0.0) <= 0.32;
            } else false;
            if (ready) {
                announced = true;
                this._level.fx.attackAnnounce(this);
            }
        };
            this.bashAtk.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("bash", null, null).stopOnLastFrame();
            };
            this.bashAtk.dynOnExecute = (r) -> {
            this.hitCounts++;
            this.doSlash();
            if (this.hitCounts != null && cast(this.hitCounts, Int) < this.maxHitCounts) {
                this.bashAtk.resetCoolDown();
                this.bashAtk.prepare(null);
                var attack = this.bashAtk;
                if (attack.chargeF > 0.0) {
                    var remaining = attack.chargeF - attack.secToFrames(0.45);
                    attack.chargeF = remaining > 1.0 ? remaining : 1.0;
                }
            } else {
                this.hitCounts = null;
                this.lockAiS(inf.lockAiAfter);
                this.spr.get_anim().stopWithStateAnims();
            }
        };
            this.bashAtk.dynOnInterrupt = function(r: Float) {
            this.hitCounts = null;
            this.spr.get_anim().stopWithStateAnims();
        };
        }
        {
            var inf2: Rows.MobSkillRow = super.getOldSkillInfos("bomb");
            this.bombAtk = super.createOldMobSkill(inf2);
            var a: tool.Area = new tool.Area(cast(inf2.props.distance, Float) * 24.0, cast 240);
            a.setRelativePos(this, a.widPx * 0.5 + 96.0, a.heiPx * 0.5 - 72.0);
            this.bombAtk.areas.push(a);
            this.bombAtk.dynOnChargeStart = function() {
            var arg0Cd: tool.Cooldown = this.cd;
            var timer = this.cd;
            arg0Cd.setF("freeBomb", (5.0 + Math.random() * 5.0) * timer.baseFps, false);
            this.spr.get_anim().play("atkLoad", null, null).loop(null);
            this.bombAtk.playChargeSfx(null, null);
        };
            this.bombAtk.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("atk", null, null);
            };
            this.bombAtk.dynOnExecute = (inf) -> {
            this.bump(-this.dir * 0.2, 0.0, null);
            this._level.viewport.shakeS(0.4, 0.0, 0.25);
            this._level.fx.bombPirateShot(this.get_shootX(), this.get_shootY() - 8.0, this.dir);
            var b: en.gr.RollingBomb = new en.gr.RollingBomb(this, cast(inf2.props.triggerDelay, Float), false, 0.25, cast 1);
            b.init();
            b.onTrigger = () -> this.explosion(inf2, b);
            this.bombAtk.playReleaseSfx(null, null);
            return;
        };
        }
    }

    public override function reduceThreat(source: Entity, loss: Float): Void {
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
        var n4: Int;
        var n5: Int;
        var n6: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag2: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n7: Int;
        var n8: Int;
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
        if (this.bombAtk != null && this.bombAtk.getTouchingAreaFor(source) != null) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            var hasColl: Bool;
            if (Std.is(source, en.inter.Door) || Std.is(source, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var sourceCx: Int = source.cx;
                var sourceCy: Int = source.cy;
                hasColl = levelMap.hasColl(sourceCx, sourceCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(source.cx - 1, source.cy, (null : Null<Int>)) || super.sightCheckCase(source.cx + 1, source.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var sourceCx: Int = Std.int((source.cx + source.xr) * 24.0 / 24.0);
                var sourceCenterCy: Int = Std.int(((source.cy + source.yr) * 24.0 - source.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n17: Int = cx;
                    var n2: Int = centerCy;
                    var n3: Int = sourceCx;
                    var n18: Int = sourceCenterCy;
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
                    var flag8: Bool;
                    if (!flag3) {
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var cellIdx: Int = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag8 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (flag8) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var flag10: Bool;
                        if (!(sourceCx >= 0 && sourceCx < levelMap5.wid && sourceCenterCy >= 0 && sourceCenterCy < levelMap5.hei) || levelMap5.hasColl(sourceCx, sourceCenterCy) && levelMap5.collisions[sourceCx + sourceCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (sourceCx >= 0 && sourceCx < levelMap6.wid && sourceCenterCy >= 0 && sourceCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[sourceCx + sourceCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(sourceCx, sourceCenterCy + 1)) {
                                            var rtIndex = sourceCenterCy - 1;
                                            flag10 = sourceCx >= 0 && sourceCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[sourceCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = true;
                        }
                        var flag4: Bool;
                        if (!flag10) {
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = sourceCx + sourceCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag4 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        flag9 = !flag4;
                    } else {
                        flag9 = true;
                    }
                    if (flag9) {
                        flag = false;
                    } else {
                        var diff: Int = sourceCenterCy - centerCy;
                        var diff2: Int = sourceCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag11: Bool = absDiff > absDiff2;
                        if (flag11) {
                            n17 = centerCy;
                            n2 = cx;
                            n3 = sourceCenterCy;
                            n18 = sourceCx;
                        }
                        if (n3 < n17) {
                            var n25: Int = n17;
                            n17 = n3;
                            n3 = n25;
                            var n26: Int = n2;
                            n2 = n18;
                            n18 = n26;
                        }
                        var diff3: Int = n3 - n17;
                        var diff4: Int = n18 - n2;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n30: Int = Math.floor(diff3 / 2.0);
                        var n31: Int = n2;
                        var n32: Int = (n2 < n18 ? 1 : -1);
                        var flag12: Bool = true;
                        if (flag11) {
                            for (i in n17...(n3 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag6: Bool;
                                if (!(n31 >= 0 && n31 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n31 >= 0 && n31 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n31 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n31 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n31 >= 0 && n31 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n31 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n31, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag6 = n31 >= 0 && n31 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n31 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                    var cellIdx: Int = n31 + i * levelMap10.wid;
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
                                var diff: Int = n30 - absDiff4;
                                n30 = diff;
                                if (diff < 0) {
                                    n31 += n32;
                                    n30 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n17...(n3 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n31 >= 0 && n31 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n31 >= 0 && n31 < levelMap11.hei ? levelMap11.collisions[i2 + n31 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n31 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n31 >= 0 && n31 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n31 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n31 + 1)) {
                                                    var rtIndex = n31 - 1;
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
                                    var cellIdx: Int = i2 + n31 * levelMap13.wid;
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
                                var diff: Int = n30 - absDiff4;
                                n30 = diff;
                                if (diff < 0) {
                                    n31 += n32;
                                    n30 += diff3;
                                }
                            }
                        }
                        flag = flag12;
                    }
                } else {
                    var n37: Int = cx;
                    var n38: Int = centerCy;
                    var n39: Int = sourceCx;
                    var n40: Int = sourceCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(sourceCx, sourceCenterCy))) {
                        flag = false;
                    } else {
                        var diff: Int = sourceCenterCy - centerCy;
                        var diff2: Int = sourceCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n37 = centerCy;
                            n38 = cx;
                            n39 = sourceCenterCy;
                            n40 = sourceCx;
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
        if (flag) {
            return;
        }
        super.reduceThreat(source, loss);
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        var distSq: Float;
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
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag3: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n5: Int;
        var n6: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag5: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var levelMap14: LevelMap;
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var roundtripScale:Float = 0.020833333333333332;
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if ((cast 15) >= dist) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            var hasColl: Bool;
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
                    var n16: Int = cx;
                    var n17: Int = centerCy;
                    var n18: Int = eCx;
                    var n19: Int = eCenterCy;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var flag2: Bool;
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
                    var flag4: Bool;
                    if (!flag2) {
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
                    var flag7: Bool;
                    if (flag4) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var flag8: Bool;
                        if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                            var rtIndex = eCenterCy - 1;
                                            flag8 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                        var flag9: Bool;
                        if (!flag8) {
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag9 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                            }
                        } else {
                            flag9 = true;
                        }
                        flag7 = !flag9;
                    } else {
                        flag7 = true;
                    }
                    if (flag7) {
                        flag = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag10: Bool = absDiff > absDiff2;
                        if (flag10) {
                            n16 = centerCy;
                            n17 = cx;
                            n18 = eCenterCy;
                            n19 = eCx;
                        }
                        if (n18 < n16) {
                            var n26: Int = n16;
                            n16 = n18;
                            n18 = n26;
                            var n27: Int = n17;
                            n17 = n19;
                            n19 = n27;
                        }
                        var diff3: Int = n18 - n16;
                        var diff4: Int = n19 - n17;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n31: Int = Math.floor(diff3 / 2.0);
                        var n32: Int = n17;
                        var n7: Int = (n17 < n19 ? 1 : -1);
                        var flag11: Bool = true;
                        if (flag10) {
                            for (i in n16...(n18 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag12: Bool;
                                if (!(n32 >= 0 && n32 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n32 >= 0 && n32 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n32 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n32 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n32 >= 0 && n32 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n32 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n32, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag12 = n32 >= 0 && n32 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n32 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag6: Bool;
                                if (!flag12) {
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = n32 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag6 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag6 = true; } else { flag6 = false; }
                                    }
                                } else {
                                    flag6 = true;
                                }
                                if (!flag6) {
                                    flag11 = false;
                                    break;
                                }
                                var diff: Int = n31 - absDiff4;
                                n31 = diff;
                                if (diff < 0) {
                                    n32 += n7;
                                    n31 += diff3;
                                }
                            }
                        } else {
                            for (i2 in n16...(n18 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n32 >= 0 && n32 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n32 >= 0 && n32 < levelMap11.hei ? levelMap11.collisions[i2 + n32 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n32 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n32 >= 0 && n32 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n32 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n32 + 1)) {
                                                    var rtIndex = n32 - 1;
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
                                    var cellIdx: Int = i2 + n32 * levelMap13.wid;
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
                                    flag11 = false;
                                    break;
                                }
                                var diff: Int = n31 - absDiff4;
                                n31 = diff;
                                if (diff < 0) {
                                    n32 += n7;
                                    n31 += diff3;
                                }
                            }
                        }
                        flag = flag11;
                    }
                } else {
                    var n37: Int = cx;
                    var n38: Int = centerCy;
                    var n39: Int = eCx;
                    var n40: Int = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n37 = centerCy;
                            n38 = cx;
                            n39 = eCenterCy;
                            n40 = eCx;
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
        if (flag) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(levelMap14.hasColl(eCx2, eCy2));
    }

    public function explosion(inf: Rows.MobSkillRow, g: en.gr.RollingBomb): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var r: Float = inf.radius * 24.0;
        if (this.elite) {
            r *= 1.5;
        }
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(1.0, 1.0, 0.5);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            var dist: Float;
            if (e2 == null) {
                dist = 99999.0;
            } else {
                var gX: Float = (g.cx + g.xr) * 24.0;
                var gCenterY: Float = ((g.cy + g.yr) * 24.0) - g.hei * 0.5;
                var eX: Float = (e2.cx + e2.xr) * 24.0;
                var eY: Float = (e2.cy + e2.yr) * 24.0;
                var value6: Float = e2.hei * 0.5;
                dist = Math.sqrt((gX - eX) * (gX - eX) + (gCenterY - (eY - value6)) * (gCenterY - (eY - value6)));
            }
            var flag: Bool;
            if (r >= dist) {
                var flag2: Bool;
                if (!Std.is(e2, en.inter.Door) && !Std.is(e2, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    var levelMap: LevelMap = (g._level == null ? null : g._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e2.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e2.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        var wid2: Int;
                        flag2 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    flag = g.sightCheckCase((e2.cx - 1), e2.cy, (null : Null<Int>)) || g.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var gCx: Int;
                    gCx = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                    var gCenterCy: Int;
                    gCenterCy = Std.int((((g.cy + g.yr) * 24.0) - g.hei * 0.5) / 24.0);
                    var eCx: Int;
                    eCx = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var eCenterCy: Int;
                    eCenterCy = Std.int((((e2.cy + e2.yr) * 24.0) - e2.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int;
                        n5 = gCx;
                        var n6: Int;
                        n6 = gCenterCy;
                        var n7: Int;
                        n7 = eCx;
                        var n8: Int;
                        n8 = eCenterCy;
                        var levelMap2: LevelMap = (g._level == null ? null : g._level.map);
                        var levelMap3: LevelMap;
                        var flag3: Bool;
                        if (!(gCx >= 0 && gCx < levelMap2.wid && gCenterCy >= 0 && gCenterCy < levelMap2.hei) || (gCx >= 0 && gCx < levelMap2.wid && gCenterCy >= 0 && gCenterCy < levelMap2.hei ? levelMap2.collisions[gCx + gCenterCy * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[gCx + gCenterCy * levelMap2.wid] & 4 == 0) {
                            if (pickFlag) {
                                if (g._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = g._level.map;
                                }
                                if (gCx >= 0 && gCx < levelMap3.wid && gCenterCy >= 0 && gCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[gCx + gCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(gCx, gCenterCy + 1)) {
                                            var rtIndex = gCenterCy - 1;
                                            flag3 = gCx >= 0 && gCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[gCx + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                            var levelMap4: LevelMap = (g._level == null ? null : g._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            var cellIdx: Int;
                            cellIdx = gCx + gCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var levelMap5: LevelMap = (g._level == null ? null : g._level.map);
                            var levelMap6: LevelMap;
                            var flag6: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || (eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei ? levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (pickFlag) {
                                    if (g._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = g._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag6 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                                var levelMap7: LevelMap = (g._level == null ? null : g._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                var cellIdx: Int;
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            flag5 = !flag7;
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            flag = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - gCenterCy;
                            var diff2: Int;
                            diff2 = eCx - gCx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag8: Bool;
                            flag8 = absDiff > absDiff2;
                            if (flag8) {
                                n5 = gCenterCy;
                                n6 = gCx;
                                n7 = eCenterCy;
                                n8 = eCx;
                            }
                            if (n7 < n5) {
                                var swapA: Int = n5;
                                n5 = n7;
                                n7 = swapA;
                                var swapB: Int = n6;
                                n6 = n8;
                                n8 = swapB;
                            }
                            var diff3: Int;
                            diff3 = n7 - n5;
                            var diff4: Int;
                            diff4 = n8 - n6;
                            var absDiff3: Int;
                            absDiff3 = Math.floor((((diff4 < 0 ? -diff4 : diff4) : Int)));
                            var n18: Int;
                            n18 = Math.floor(diff3 / 2.0);
                            var n19: Int;
                            n19 = n6;
                            var n20: Int;
                            n20 = (n6 < n8 ? 1 : -1);
                            var flag9: Bool;
                            flag9 = true;
                            if (flag8) {
                                for (i in n5...n7 + 1) {
                                    var levelMap8: LevelMap = (g._level == null ? null : g._level.map);
                                    var levelMap9: LevelMap;
                                    var flag10: Bool;
                                    if (!(n19 >= 0 && n19 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n19 >= 0 && n19 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n19 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n19 + i * levelMap8.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (g._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = g._level.map;
                                            }
                                            if (n19 >= 0 && n19 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n19 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n19, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag10 = n19 >= 0 && n19 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n19 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                    var flag11: Bool;
                                    if (!flag10) {
                                        var levelMap10: LevelMap = (g._level == null ? null : g._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var cellIdx: Int;
                                        cellIdx = n19 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        flag9 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n18 - absDiff3;
                                    n18 = diff;
                                    if (diff < 0) {
                                        n19 += n20;
                                        n18 += diff3;
                                    }
                                }
                            } else {
                                for (i2 in n5...n7 + 1) {
                                    var levelMap11: LevelMap = (g._level == null ? null : g._level.map);
                                    var levelMap12: LevelMap;
                                    var flag12: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n19 >= 0 && n19 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n19 >= 0 && n19 < levelMap11.hei ? levelMap11.collisions[i2 + n19 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n19 * levelMap11.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (g._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = g._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n19 >= 0 && n19 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n19 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n19 + 1)) {
                                                        var rtIndex = n19 - 1;
                                                        flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag12 = true;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    var flag13: Bool;
                                    if (!flag12) {
                                        var levelMap13: LevelMap = (g._level == null ? null : g._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n19 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag9 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n18 - absDiff3;
                                    n18 = diff;
                                    if (diff < 0) {
                                        n19 += n20;
                                        n18 += diff3;
                                    }
                                }
                            }
                            flag = flag9;
                        }
                    } else {
                        var n25: Int;
                        n25 = gCx;
                        var n26: Int;
                        n26 = gCenterCy;
                        var n27: Int;
                        n27 = eCx;
                        var n28: Int;
                        n28 = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(gCx, gCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - gCenterCy;
                            var diff2: Int;
                            diff2 = eCx - gCx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag14: Bool;
                            flag14 = absDiff > absDiff2;
                            if (flag14) {
                                n25 = gCenterCy;
                                n26 = gCx;
                                n27 = eCenterCy;
                                n28 = eCx;
                            }
                            if (n27 < n25) {
                                var swapA: Int = n25;
                                n25 = n27;
                                n27 = swapA;
                                var swapB: Int = n26;
                                n26 = n28;
                                n28 = swapB;
                            }
                            var diff3: Int;
                            diff3 = n27 - n25;
                            var diff4: Int;
                            diff4 = n28 - n26;
                            var absDiff3: Int;
                            absDiff3 = Math.floor((((diff4 < 0 ? -diff4 : diff4) : Int)));
                            var n36: Int;
                            n36 = Math.floor(diff3 / 2.0);
                            var n37: Int;
                            n37 = n26;
                            var n38: Int;
                            n38 = (n26 < n28 ? 1 : -1);
                            var flag15: Bool;
                            flag15 = true;
                            if (flag14) {
                                for (i3 in n25...n27 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n37, i3)) {
                                        flag15 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n36 - absDiff3;
                                    n36 = diff;
                                    if (diff < 0) {
                                        n37 += n38;
                                        n36 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n25...n27 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n37)) {
                                        flag15 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n36 - absDiff3;
                                    n36 = diff;
                                    if (diff < 0) {
                                        n37 += n38;
                                        n36 += diff3;
                                    }
                                }
                            }
                            flag = flag15;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && e2.canBeHitBy(g)) {
                var dir: Int;
                if (e2 == null) {
                    dir = g.dir;
                } else {
                    if ((g.cx + g.xr) * 24.0 > (e2.cx + e2.xr) * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                e2.bump(dir * 0.3, -0.2, null);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e2);
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        var infPower3: Float;
        if (infPower == null) {
            infPower3 = 0.0;
        } else {
            switch (Type.typeof(infPower)) {
                case TInt, TFloat:
                    infPower3 = cast(infPower, Float);
                case TBool:
                    infPower3 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var80):
                    if (var80 != hl.types.ArrayBase) {
                        if (var80 != String) {
                            infPower3 = 0.0;
                        } else {
                            infPower3 = cast(Std.parseInt("0x" + ((infPower == null ? null : Std.string(infPower))).substr(1, 999)), Int);
                        }
                    } else {
                        var infPower4: Array<Float>;
                        infPower4 = infPower;
                        infPower3 = Cdb.rollTier(infPower4);
                    }
                default:
                    infPower3 = 0.0;
            }
        }
        if (!(0.0 >= infPower3) && g._level != null) {
            for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                var dist: Float;
                if (listCurrentQuadElement == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (listCurrentQuadElement == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = (g.cx + g.xr) - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var gCenterY: Float;
                        var footOffset: Float = 0.020833333333333332;
                        gCenterY = (g.cy + g.yr) - footOffset * g.hei;
                        var listCurrentQuadElementCenterY: Float;
                        listCurrentQuadElementCenterY = (listCurrentQuadElement.cy + listCurrentQuadElement.yr) - footOffset * listCurrentQuadElement.hei;
                        var deltaY: Float = gCenterY - listCurrentQuadElementCenterY;
                        distSq = dx * dx + deltaY * deltaY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (dist < infRadius) {
                    var intensityFromDist: Float;
                    intensityFromDist = g.getIntensityFromDist(listCurrentQuadElement, infRadius);
                    var baseDmg: Float;
                    baseDmg = infPower3 * intensityFromDist;
                    if (infPower3 * intensityFromDist <= 0.0) {
                        continue;
                    }
                    var is2: Bool;
                    is2 = true;
                    if (g.parent != null) {
                        is2 = Std.is(g.parent, en.Hero);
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

    public function doSlash(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("slash");
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 40, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, (this.affects[133].length > 0 ? super.get_slowFactor() : cast 1), null);
        this.bashAtk.playReleaseSfx(null, null);
        var dir3: Int = this.dir;
        var absDiff: Float;
        if (super.get_pf() == null) {
            absDiff = 0.0;
        } else {
            var cellX: Float = this.cx + this.xr;
            var left: Int;
            if (dir3 == -1) {
                left = super.get_pf().left;
            } else {
                var pf: Platform;
                pf = super.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var diff: Float = cellX - left;
            absDiff = (diff < 0.0 ? -diff : diff);
        }
        if (absDiff > 1.6) {
            this.bdx = this.dx = 0.0;
            this.dx = this.dir;
        }
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(this.hitArea, null);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var e1CanBeHitBy: Bool = e.canBeHitBy(this);
            var flag: Bool;
            if (e1CanBeHitBy) {
                var hitArea: tool.Area = this.hitArea;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (hitArea.isCircle) {
                            var value4: Float;
                            if (hitArea.relativeTo == null) {
                                value4 = hitArea.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = hitArea.relativeTo;
                                var cx2: Int;
                                cx2 = relativeTo3.cx;
                                var cx3: Float;
                                cx3 = relativeTo3.cx;
                                var xr2: Float;
                                xr2 = relativeTo3.xr;
                                var value5: Float;
                                value5 = (cx3 + relativeTo3.xr) * 24.0;
                                var relativeTo2: Entity;
                                relativeTo2 = hitArea.relativeTo;
                                value4 = value5 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx: Int;
                            e1Cx = e.cx;
                            var e1Cx2: Float;
                            e1Cx2 = e.cx;
                            var e1Xr: Float;
                            e1Xr = e.xr;
                            var value6: Float;
                            value6 = (e1Cx2 + e.xr) * 24.0;
                            var e1Radius: Float;
                            e1Radius = e.radius;
                            var diff: Float;
                            diff = value6 - e.radius;
                            var widPx2: Float;
                            widPx2 = hitArea.widPx;
                            var flag2: Bool;
                            if (value4 >= diff - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value8: Float;
                                if (hitArea.relativeTo == null) {
                                    value8 = hitArea.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = hitArea.relativeTo;
                                    var cx4: Int;
                                    cx4 = relativeTo4.cx;
                                    var cx5: Float;
                                    cx5 = relativeTo4.cx;
                                    var xr3: Float;
                                    xr3 = relativeTo4.xr;
                                    var value9: Float;
                                    value9 = (cx5 + relativeTo4.xr) * 24.0;
                                    var relativeTo5: Entity;
                                    relativeTo5 = hitArea.relativeTo;
                                    value8 = value9 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx3: Int;
                                e1Cx3 = e.cx;
                                var e1Cx4: Float;
                                e1Cx4 = e.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e.xr;
                                var value10: Float;
                                value10 = (e1Cx4 + e.xr) * 24.0;
                                var e1Radius2: Float;
                                e1Radius2 = e.radius;
                                var value11: Float;
                                value11 = value10 + e.radius;
                                var widPx3: Float;
                                widPx3 = hitArea.widPx;
                                flag2 = value8 < value11 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value12: Float;
                                if (hitArea.relativeTo == null) {
                                    value12 = hitArea.y;
                                } else {
                                    var relativeTo6: Entity;
                                    relativeTo6 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo7: Entity;
                                        relativeTo7 = hitArea.relativeTo;
                                        var cy2: Int;
                                        cy2 = relativeTo7.cy;
                                        var cy3: Float;
                                        cy3 = relativeTo7.cy;
                                        var yr2: Float;
                                        yr2 = relativeTo7.yr;
                                        var value13: Float;
                                        value13 = (cy3 + relativeTo7.yr) * 24.0;
                                        var relativeTo8: Entity;
                                        relativeTo8 = hitArea.relativeTo;
                                        value12 = value13 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = hitArea.relativeTo;
                                        var cy4: Int;
                                        cy4 = relativeTo9.cy;
                                        var cy5: Float;
                                        cy5 = relativeTo9.cy;
                                        var yr3: Float;
                                        yr3 = relativeTo9.yr;
                                        var value14: Float;
                                        value14 = (cy5 + relativeTo9.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = relativeTo9.hei;
                                        value12 = value14 - relativeTo9.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy: Int;
                                e1Cy = e.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e.cy;
                                var e1Yr: Float;
                                e1Yr = e.yr;
                                var value15: Float;
                                value15 = (e1Cy2 + e.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e.hei;
                                var value16: Float;
                                value16 = value15 - e.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e.hei;
                                var value17: Float;
                                value17 = value16 - e.hei * 0.5;
                                var widPx4: Float;
                                widPx4 = hitArea.widPx;
                                flag3 = value12 >= value17 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value18: Float;
                                if (hitArea.relativeTo == null) {
                                    value18 = hitArea.y;
                                } else {
                                    var relativeTo10: Entity;
                                    relativeTo10 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo11: Entity;
                                        relativeTo11 = hitArea.relativeTo;
                                        var cy6: Int;
                                        cy6 = relativeTo11.cy;
                                        var cy7: Float;
                                        cy7 = relativeTo11.cy;
                                        var yr4: Float;
                                        yr4 = relativeTo11.yr;
                                        var value19: Float;
                                        value19 = (cy7 + relativeTo11.yr) * 24.0;
                                        var relativeTo12: Entity;
                                        relativeTo12 = hitArea.relativeTo;
                                        value18 = value19 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = hitArea.relativeTo;
                                        var cy8: Int;
                                        cy8 = relativeTo13.cy;
                                        var cy9: Float;
                                        cy9 = relativeTo13.cy;
                                        var yr5: Float;
                                        yr5 = relativeTo13.yr;
                                        var value20: Float;
                                        value20 = (cy9 + relativeTo13.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = relativeTo13.hei;
                                        value18 = value20 - relativeTo13.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy3: Int;
                                e1Cy3 = e.cy;
                                var e1Cy4: Float;
                                e1Cy4 = e.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e.yr;
                                var value21: Float;
                                value21 = (e1Cy4 + e.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e.hei;
                                var value22: Float;
                                value22 = value21 - e.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e.hei;
                                var value23: Float;
                                value23 = value22 + e.hei * 0.5;
                                var widPx5: Float;
                                widPx5 = hitArea.widPx;
                                flag = value18 < value23 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value24: Float;
                            if (hitArea.relativeTo == null) {
                                value24 = hitArea.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = hitArea.relativeTo;
                                var cx6: Int;
                                cx6 = relativeTo14.cx;
                                var cx7: Float;
                                cx7 = relativeTo14.cx;
                                var xr4: Float;
                                xr4 = relativeTo14.xr;
                                var value25: Float;
                                value25 = (cx7 + relativeTo14.xr) * 24.0;
                                var relativeTo15: Entity;
                                relativeTo15 = hitArea.relativeTo;
                                value24 = value25 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e.xr;
                            var value26: Float;
                            value26 = (e1Cx6 + e.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e.radius;
                            var diff: Float;
                            diff = value26 - e.radius;
                            var widPx6: Float;
                            widPx6 = hitArea.widPx;
                            var flag4: Bool;
                            if (value24 >= diff - hitArea.widPx * 0.5) {
                                var value28: Float;
                                if (hitArea.relativeTo == null) {
                                    value28 = hitArea.x;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = hitArea.relativeTo;
                                    var cx8: Int;
                                    cx8 = relativeTo16.cx;
                                    var cx9: Float;
                                    cx9 = relativeTo16.cx;
                                    var xr5: Float;
                                    xr5 = relativeTo16.xr;
                                    var value29: Float;
                                    value29 = (cx9 + relativeTo16.xr) * 24.0;
                                    var relativeTo17: Entity;
                                    relativeTo17 = hitArea.relativeTo;
                                    value28 = value29 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e.xr;
                                var value30: Float;
                                value30 = (e1Cx8 + e.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e.radius;
                                var value31: Float;
                                value31 = value30 + e.radius;
                                var widPx7: Float;
                                widPx7 = hitArea.widPx;
                                flag4 = value28 < value31 + hitArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value32: Float;
                                if (hitArea.relativeTo == null) {
                                    value32 = hitArea.y;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = hitArea.relativeTo;
                                        var cy10: Int;
                                        cy10 = relativeTo19.cy;
                                        var cy11: Float;
                                        cy11 = relativeTo19.cy;
                                        var yr6: Float;
                                        yr6 = relativeTo19.yr;
                                        var value33: Float;
                                        value33 = (cy11 + relativeTo19.yr) * 24.0;
                                        var relativeTo20: Entity;
                                        relativeTo20 = hitArea.relativeTo;
                                        value32 = value33 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo21: Entity;
                                        relativeTo21 = hitArea.relativeTo;
                                        var cy12: Int;
                                        cy12 = relativeTo21.cy;
                                        var cy13: Float;
                                        cy13 = relativeTo21.cy;
                                        var yr7: Float;
                                        yr7 = relativeTo21.yr;
                                        var value34: Float;
                                        value34 = (cy13 + relativeTo21.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = relativeTo21.hei;
                                        value32 = value34 - relativeTo21.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e.yr;
                                var value35: Float;
                                value35 = (e1Cy6 + e.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e.hei;
                                var value36: Float;
                                value36 = value35 - e.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e.hei;
                                var value37: Float;
                                value37 = value36 - e.hei * 0.5;
                                var heiPx2: Float;
                                heiPx2 = hitArea.heiPx;
                                flag5 = value32 >= value37 - hitArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value38: Float;
                                if (hitArea.relativeTo == null) {
                                    value38 = hitArea.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo23: Entity;
                                        relativeTo23 = hitArea.relativeTo;
                                        var cy14: Int;
                                        cy14 = relativeTo23.cy;
                                        var cy15: Float;
                                        cy15 = relativeTo23.cy;
                                        var yr8: Float;
                                        yr8 = relativeTo23.yr;
                                        var value39: Float;
                                        value39 = (cy15 + relativeTo23.yr) * 24.0;
                                        var relativeTo24: Entity;
                                        relativeTo24 = hitArea.relativeTo;
                                        value38 = value39 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo25: Entity;
                                        relativeTo25 = hitArea.relativeTo;
                                        var cy16: Int;
                                        cy16 = relativeTo25.cy;
                                        var cy17: Float;
                                        cy17 = relativeTo25.cy;
                                        var yr9: Float;
                                        yr9 = relativeTo25.yr;
                                        var value40: Float;
                                        value40 = (cy17 + relativeTo25.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = relativeTo25.hei;
                                        value38 = value40 - relativeTo25.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e.yr;
                                var value41: Float;
                                value41 = (e1Cy8 + e.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e.hei;
                                var value42: Float;
                                value42 = value41 - e.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e.hei;
                                var value43: Float;
                                value43 = value42 + e.hei * 0.5;
                                var heiPx3: Float;
                                heiPx3 = hitArea.heiPx;
                                flag = value38 < value43 + hitArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (hitArea.isCircle) {
                            var value44: Float;
                            if (hitArea.relativeTo == null) {
                                value44 = hitArea.x;
                            } else {
                                var relativeTo26: Entity;
                                relativeTo26 = hitArea.relativeTo;
                                var cx10: Int;
                                cx10 = relativeTo26.cx;
                                var cx11: Float;
                                cx11 = relativeTo26.cx;
                                var xr6: Float;
                                xr6 = relativeTo26.xr;
                                var value45: Float;
                                value45 = cx11 + relativeTo26.xr;
                                var relativeTo27: Entity;
                                relativeTo27 = hitArea.relativeTo;
                                value44 = value45 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var value46: Float;
                            if (hitArea.relativeTo == null) {
                                value46 = hitArea.y;
                            } else {
                                var relativeTo28: Entity;
                                relativeTo28 = hitArea.relativeTo;
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo29: Entity;
                                    relativeTo29 = hitArea.relativeTo;
                                    var cy18: Int;
                                    cy18 = relativeTo29.cy;
                                    var cy19: Float;
                                    cy19 = relativeTo29.cy;
                                    var yr10: Float;
                                    yr10 = relativeTo29.yr;
                                    var value47: Float;
                                    value47 = cy19 + relativeTo29.yr;
                                    var relativeTo30: Entity;
                                    relativeTo30 = hitArea.relativeTo;
                                    value46 = value47 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo31: Entity;
                                    relativeTo31 = hitArea.relativeTo;
                                    var cy20: Int;
                                    cy20 = relativeTo31.cy;
                                    var cy21: Float;
                                    cy21 = relativeTo31.cy;
                                    var yr11: Float;
                                    yr11 = relativeTo31.yr;
                                    var value48: Float;
                                    value48 = cy21 + relativeTo31.yr;
                                    var hei6: Float;
                                    hei6 = relativeTo31.hei;
                                    value46 = value48 * 24.0 - relativeTo31.hei * 0.5 + hitArea.y;
                                }
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e.xr;
                            var value49: Float;
                            value49 = (e1Cx10 + e.xr) * 24.0;
                            var e1Cy9: Int;
                            e1Cy9 = e.cy;
                            var e1Cy10: Float;
                            e1Cy10 = e.cy;
                            var e1Yr5: Float;
                            e1Yr5 = e.yr;
                            var value50: Float;
                            value50 = (e1Cy10 + e.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e.hei;
                            var value51: Float;
                            value51 = value50 - e.hei * 0.5;
                            var widPx8: Float;
                            widPx8 = hitArea.widPx;
                            var value52: Float;
                            value52 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float;
                            e1Radius5 = e.radius;
                            var value53: Float;
                            value53 = value52 + e.radius;
                            var widPx9: Float;
                            widPx9 = hitArea.widPx;
                            var wid: Float;
                            wid = hitArea.widPx / 24.0;
                            var e1Radius6: Float;
                            e1Radius6 = e.radius;
                            flag = (value44 - value49) * (value44 - value49) + (value46 - value51) * (value46 - value51) <= value53 * (wid * 24.0 * 0.5 + e.radius);
                        } else {
                            var value55: Float;
                            if (hitArea.relativeTo == null) {
                                value55 = hitArea.x;
                            } else {
                                var relativeTo32: Entity;
                                relativeTo32 = hitArea.relativeTo;
                                var cx12: Int;
                                cx12 = relativeTo32.cx;
                                var cx13: Float;
                                cx13 = relativeTo32.cx;
                                var xr7: Float;
                                xr7 = relativeTo32.xr;
                                var value56: Float;
                                value56 = cx13 + relativeTo32.xr;
                                var relativeTo33: Entity;
                                relativeTo33 = hitArea.relativeTo;
                                value55 = value56 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx11: Int;
                            e1Cx11 = e.cx;
                            var e1Cx12: Float;
                            e1Cx12 = e.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e.xr;
                            var value57: Float;
                            value57 = (e1Cx12 + e.xr) * 24.0;
                            var widPx10: Float;
                            widPx10 = hitArea.widPx;
                            var value58: Float;
                            value58 = value55 - hitArea.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e.radius;
                            var flag6: Bool;
                            if (value57 >= value58 - e.radius * 0.75) {
                                var value59: Float;
                                if (hitArea.relativeTo == null) {
                                    value59 = hitArea.x;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = hitArea.relativeTo;
                                    var cx14: Int;
                                    cx14 = relativeTo34.cx;
                                    var cx15: Float;
                                    cx15 = relativeTo34.cx;
                                    var xr8: Float;
                                    xr8 = relativeTo34.xr;
                                    var value60: Float;
                                    value60 = cx15 + relativeTo34.xr;
                                    var relativeTo35: Entity;
                                    relativeTo35 = hitArea.relativeTo;
                                    value59 = value60 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx13: Int;
                                e1Cx13 = e.cx;
                                var e1Cx14: Float;
                                e1Cx14 = e.cx;
                                var e1Xr7: Float;
                                e1Xr7 = e.xr;
                                var value61: Float;
                                value61 = e1Cx14 + e.xr;
                                var widPx11: Float;
                                widPx11 = hitArea.widPx;
                                var value62: Float;
                                value62 = value59 + hitArea.widPx * 0.5;
                                var e1Radius8: Float;
                                e1Radius8 = e.radius;
                                flag6 = value61 * 24.0 < value62 + e.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag8: Bool;
                            if (flag6) {
                                var value63: Float;
                                if (hitArea.relativeTo == null) {
                                    value63 = hitArea.y;
                                } else {
                                    var relativeTo36: Entity;
                                    relativeTo36 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo37: Entity;
                                        relativeTo37 = hitArea.relativeTo;
                                        var cy22: Int;
                                        cy22 = relativeTo37.cy;
                                        var cy23: Float;
                                        cy23 = relativeTo37.cy;
                                        var yr12: Float;
                                        yr12 = relativeTo37.yr;
                                        var value64: Float;
                                        value64 = cy23 + relativeTo37.yr;
                                        var relativeTo38: Entity;
                                        relativeTo38 = hitArea.relativeTo;
                                        value63 = value64 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo39: Entity;
                                        relativeTo39 = hitArea.relativeTo;
                                        var cy24: Int;
                                        cy24 = relativeTo39.cy;
                                        var cy25: Float;
                                        cy25 = relativeTo39.cy;
                                        var yr13: Float;
                                        yr13 = relativeTo39.yr;
                                        var value65: Float;
                                        value65 = cy25 + relativeTo39.yr;
                                        var hei7: Float;
                                        hei7 = relativeTo39.hei;
                                        value63 = value65 * 24.0 - relativeTo39.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e.yr;
                                var value66: Float;
                                value66 = (e1Cy12 + e.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e.hei;
                                var value67: Float;
                                value67 = value66 - e.hei * 0.5;
                                var heiPx4: Float;
                                heiPx4 = hitArea.heiPx;
                                var value68: Float;
                                value68 = value63 - hitArea.heiPx * 0.5;
                                var e1Radius9: Float;
                                e1Radius9 = e.radius;
                                flag8 = value67 >= value68 - e.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value69: Float;
                                if (hitArea.relativeTo == null) {
                                    value69 = hitArea.y;
                                } else {
                                    var relativeTo40: Entity;
                                    relativeTo40 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo41: Entity;
                                        relativeTo41 = hitArea.relativeTo;
                                        var cy26: Int;
                                        cy26 = relativeTo41.cy;
                                        var cy27: Float;
                                        cy27 = relativeTo41.cy;
                                        var yr14: Float;
                                        yr14 = relativeTo41.yr;
                                        var value70: Float;
                                        value70 = cy27 + relativeTo41.yr;
                                        var relativeTo42: Entity;
                                        relativeTo42 = hitArea.relativeTo;
                                        value69 = value70 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo43: Entity;
                                        relativeTo43 = hitArea.relativeTo;
                                        var cy28: Int;
                                        cy28 = relativeTo43.cy;
                                        var cy29: Float;
                                        cy29 = relativeTo43.cy;
                                        var yr15: Float;
                                        yr15 = relativeTo43.yr;
                                        var value71: Float;
                                        value71 = cy29 + relativeTo43.yr;
                                        var hei8: Float;
                                        hei8 = relativeTo43.hei;
                                        value69 = value71 * 24.0 - relativeTo43.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy13: Int;
                                e1Cy13 = e.cy;
                                var e1Cy14: Float;
                                e1Cy14 = e.cy;
                                var e1Yr7: Float;
                                e1Yr7 = e.yr;
                                var value72: Float;
                                value72 = (e1Cy14 + e.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e.hei;
                                var value73: Float;
                                value73 = value72 - e.hei * 0.5;
                                var heiPx5: Float;
                                heiPx5 = hitArea.heiPx;
                                var value74: Float;
                                value74 = value69 + hitArea.heiPx * 0.5;
                                var e1Radius10: Float;
                                e1Radius10 = e.radius;
                                flag = value73 < value74 + e.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag12: Bool;
            if (flag) {
                var is2: Bool = Std.is(e, en.inter.Door);
                var flag13: Bool;
                if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag13 = false;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var e1Cx15: Int;
                    e1Cx15 = e.cx;
                    var e1Cy15: Int;
                    e1Cy15 = e.cy;
                    if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag13 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                    } else {
                        flag13 = true;
                    }
                }
                if (flag13) {
                    var e1Cx16: Int;
                    e1Cx16 = e.cx;
                    var leftECx: Int;
                    leftECx = e.cx - 1;
                    var e1Cy16: Int;
                    e1Cy16 = e.cy;
                    flag12 = super.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx16: Int;
                    cx16 = this.cx;
                    var cx17: Float;
                    cx17 = this.cx;
                    var xr9: Float;
                    xr9 = this.xr;
                    var n7: Int;
                    n7 = Std.int((cx17 + this.xr) * 24.0 / 24.0);
                    var cy30: Int;
                    cy30 = this.cy;
                    var cy31: Float;
                    cy31 = this.cy;
                    var yr16: Float;
                    yr16 = this.yr;
                    var value75: Float;
                    value75 = (cy31 + this.yr) * 24.0;
                    var hei9: Float;
                    hei9 = this.hei;
                    var y: Int;
                    y = Std.int((value75 - this.hei * 0.5) / 24.0);
                    var e1Cx17: Int;
                    e1Cx17 = e.cx;
                    var e1Cx18: Float;
                    e1Cx18 = e.cx;
                    var e1Xr8: Float;
                    e1Xr8 = e.xr;
                    var n9: Int;
                    n9 = Std.int((e1Cx18 + e.xr) * 24.0 / 24.0);
                    var e1Cy17: Int;
                    e1Cy17 = e.cy;
                    var e1Cy18: Float;
                    e1Cy18 = e.cy;
                    var e1Yr8: Float;
                    e1Yr8 = e.yr;
                    var value76: Float;
                    value76 = (e1Cy18 + e.yr) * 24.0;
                    var e1Hei12: Float;
                    e1Hei12 = e.hei;
                    var y2: Int;
                    y2 = Std.int((value76 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n11: Int;
                        n11 = n7;
                        var n: Int;
                        n = y;
                        var n2: Int;
                        n2 = n9;
                        var n3: Int;
                        n3 = y2;
                        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap2: LevelMap;
                        var collisions: Array<Int>;
                        var wid: Int;
                        var n12: Int;
                        var collision: Int;
                        var flag7: Bool;
                        if (n7 >= 0 && n7 < levelMap4.wid && y >= 0 && y < levelMap4.hei) {
                            var flag16: Bool;
                            if (n7 >= 0 && n7 < levelMap4.wid && y >= 0 && y < levelMap4.hei) {
                                var wid3: Int;
                                wid3 = levelMap4.wid;
                                flag16 = levelMap4.collisions[n7 + y * levelMap4.wid] & 1 != 0;
                            } else {
                                flag16 = true;
                            }
                            if (flag16) {
                                var wid5: Int;
                                wid5 = levelMap4.wid;
                                if (levelMap4.collisions[n7 + y * levelMap4.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (this._level == null) {
                                            levelMap2 = null;
                                        } else {
                                            levelMap2 = this._level.map;
                                        }
                                        if (n7 >= 0 && n7 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                            collisions = cast levelMap2.collisions;
                                            wid = levelMap2.wid;
                                            n12 = n7 + y * wid;
                                            collision = collisions[n12];
                                            if (collision & 8 != 0) {
                                                if (levelMap2.hasColl(n7, y + 1)) {
                                                    flag7 = ({ var probeY: Int = y - 1; n7 >= 0 && n7 < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[n7 + probeY * levelMap2.wid] & 512 != 0; });
                                                } else {
                                                    flag7 = true;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = true;
                                }
                            } else {
                                flag7 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (this._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = this._level.map;
                                }
                                if (n7 >= 0 && n7 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                    collisions = cast levelMap2.collisions;
                                    wid = levelMap2.wid;
                                    n12 = n7 + y * wid;
                                    collision = collisions[n12];
                                    if (collision & 8 != 0) {
                                        if (levelMap2.hasColl(n7, y + 1)) {
                                            flag7 = ({ var probeY: Int = y - 1; n7 >= 0 && n7 < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[n7 + probeY * levelMap2.wid] & 512 != 0; });
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        }
                        var flag9: Bool;
                        if (!flag7) {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap5.wid;
                            var cellIdx: Int;
                            cellIdx = n7 + y * levelMap5.wid;
                            if (cellIdx >= levelMap5.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast levelMap5.fastSpots;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap5.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag9 = true; } else { flag9 = false; }
                            }
                        } else {
                            flag9 = true;
                        }
                        var flag17: Bool;
                        if (flag9) {
                            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap3: LevelMap;
                            var collisions2: Array<Int>;
                            var wid15: Int;
                            var n14: Int;
                            var collision2: Int;
                            var flag10: Bool;
                            if (n9 >= 0 && n9 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                var flag18: Bool;
                                if (n9 >= 0 && n9 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap6.wid;
                                    flag18 = levelMap6.collisions[n9 + y2 * levelMap6.wid] & 1 != 0;
                                } else {
                                    flag18 = true;
                                }
                                if (flag18) {
                                    var wid8: Int;
                                    wid8 = levelMap6.wid;
                                    if (levelMap6.collisions[n9 + y2 * levelMap6.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = this._level.map;
                                            }
                                            if (n9 >= 0 && n9 < levelMap3.wid && y2 >= 0 && y2 < levelMap3.hei) {
                                                collisions2 = cast levelMap3.collisions;
                                                wid15 = levelMap3.wid;
                                                n14 = n9 + y2 * wid15;
                                                collision2 = collisions2[n14];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap3.hasColl(n9, y2 + 1)) {
                                                        flag10 = ({ var probeY: Int = y2 - 1; n9 >= 0 && n9 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n9 + probeY * levelMap3.wid] & 512 != 0; });
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (this._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = this._level.map;
                                    }
                                    if (n9 >= 0 && n9 < levelMap3.wid && y2 >= 0 && y2 < levelMap3.hei) {
                                        collisions2 = cast levelMap3.collisions;
                                        wid15 = levelMap3.wid;
                                        n14 = n9 + y2 * wid15;
                                        collision2 = collisions2[n14];
                                        if (collision2 & 8 != 0) {
                                            if (levelMap3.hasColl(n9, y2 + 1)) {
                                                flag10 = ({ var probeY: Int = y2 - 1; n9 >= 0 && n9 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n9 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            }
                            var flag11: Bool;
                            if (!flag10) {
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var cellIdx: Int;
                                cellIdx = n9 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            flag17 = !flag11;
                        } else {
                            flag17 = true;
                        }
                        if (flag17) {
                            flag12 = false;
                        } else {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n9 - n7;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag19: Bool;
                            flag19 = absDy > absDiff;
                            if (flag19) {
                                n11 = y;
                                n = n7;
                                n2 = y2;
                                n3 = n9;
                            }
                            if (n2 < n11) {
                                var n20: Int;
                                n20 = n11;
                                n11 = n2;
                                n2 = n20;
                                var n21: Int;
                                n21 = n;
                                n = n3;
                                n3 = n21;
                            }
                            var diff2: Int;
                            diff2 = n2 - n11;
                            var diff3: Int;
                            diff3 = n3 - n;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n26: Int;
                            n26 = Math.floor(diff2 / 2.0);
                            var n27: Int;
                            n27 = n;
                            var n4: Int;
                            n4 = (n < n3 ? 1 : -1);
                            var flag20: Bool;
                            flag20 = true;
                            if (flag19) {
                                var n5: Int;
                                n5 = n2 + 1;
                                for (i in n11...n5) {
                                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap9: LevelMap;
                                    var collisions3: Array<Int>;
                                    var wid16: Int;
                                    var n28: Int;
                                    var collision3: Int;
                                    var flag14: Bool;
                                    if (n27 >= 0 && n27 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag21: Bool;
                                        if (n27 >= 0 && n27 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag21 = levelMap8.collisions[n27 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag21 = true;
                                        }
                                        if (flag21) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n27 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
                                                    if (n27 >= 0 && n27 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        collisions3 = cast levelMap9.collisions;
                                                        wid16 = levelMap9.wid;
                                                        n28 = n27 + i * wid16;
                                                        collision3 = collisions3[n28];
                                                        if (collision3 & 8 != 0) {
                                                            if (levelMap9.hasColl(n27, i + 1)) {
                                                                flag14 = ({ var probeY: Int = i - 1; n27 >= 0 && n27 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n27 + probeY * levelMap9.wid] & 512 != 0; });
                                                            } else {
                                                                flag14 = true;
                                                            }
                                                        } else {
                                                            flag14 = false;
                                                        }
                                                    } else {
                                                        flag14 = false;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = true;
                                            }
                                        } else {
                                            flag14 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = this._level.map;
                                            }
                                            if (n27 >= 0 && n27 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collisions3 = cast levelMap9.collisions;
                                                wid16 = levelMap9.wid;
                                                n28 = n27 + i * wid16;
                                                collision3 = collisions3[n28];
                                                if (collision3 & 8 != 0) {
                                                    if (levelMap9.hasColl(n27, i + 1)) {
                                                        flag14 = ({ var probeY: Int = i - 1; n27 >= 0 && n27 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n27 + probeY * levelMap9.wid] & 512 != 0; });
                                                    } else {
                                                        flag14 = true;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    }
                                    var flag15: Bool;
                                    if (!flag14) {
                                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var cellIdx: Int;
                                        cellIdx = n27 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag20 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n26 - absDiff3;
                                    n26 = diff;
                                    if (diff < 0) {
                                        n27 += n4;
                                        n26 += diff2;
                                    }
                                }
                            } else {
                                var n31: Int;
                                n31 = n2 + 1;
                                for (i2 in n11...n31) {
                                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap12: LevelMap;
                                    var collisions4: Array<Int>;
                                    var wid17: Int;
                                    var n32: Int;
                                    var collision4: Int;
                                    var flag22: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n27 >= 0 && n27 < levelMap11.hei) {
                                        var flag23: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n27 >= 0 && n27 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag23 = levelMap11.collisions[i2 + n27 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag23 = true;
                                        }
                                        if (flag23) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n27 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n27 >= 0 && n27 < levelMap12.hei) {
                                                        collisions4 = cast levelMap12.collisions;
                                                        wid17 = levelMap12.wid;
                                                        n32 = i2 + n27 * wid17;
                                                        collision4 = collisions4[n32];
                                                        if (collision4 & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n27 + 1)) {
                                                                flag22 = ({ var probeY: Int = n27 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                            } else {
                                                                flag22 = true;
                                                            }
                                                        } else {
                                                            flag22 = false;
                                                        }
                                                    } else {
                                                        flag22 = false;
                                                    }
                                                } else {
                                                    flag22 = false;
                                                }
                                            } else {
                                                flag22 = true;
                                            }
                                        } else {
                                            flag22 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = this._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n27 >= 0 && n27 < levelMap12.hei) {
                                                collisions4 = cast levelMap12.collisions;
                                                wid17 = levelMap12.wid;
                                                n32 = i2 + n27 * wid17;
                                                collision4 = collisions4[n32];
                                                if (collision4 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n27 + 1)) {
                                                        flag22 = ({ var probeY: Int = n27 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                    } else {
                                                        flag22 = true;
                                                    }
                                                } else {
                                                    flag22 = false;
                                                }
                                            } else {
                                                flag22 = false;
                                            }
                                        } else {
                                            flag22 = false;
                                        }
                                    }
                                    var flag24: Bool;
                                    if (!flag22) {
                                        var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n27 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag24 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag24 = true; } else { flag24 = false; }
                                        }
                                    } else {
                                        flag24 = true;
                                    }
                                    if (!flag24) {
                                        flag20 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n26 - absDiff3;
                                    n26 = diff;
                                    if (diff < 0) {
                                        n27 += n4;
                                        n26 += diff2;
                                    }
                                }
                            }
                            flag12 = flag20;
                        }
                    } else {
                        var n35: Int;
                        n35 = n7;
                        var n36: Int;
                        n36 = y;
                        var n37: Int;
                        n37 = n9;
                        var n38: Int;
                        n38 = y2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n7, y) && isPositionEmptyWithoutOneWay(n9, y2)) {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n9 - n7;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag25: Bool;
                            flag25 = absDy > absDiff;
                            if (flag25) {
                                n35 = y;
                                n36 = n7;
                                n37 = y2;
                                n38 = n9;
                            }
                            if (n37 < n35) {
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                                var n44: Int;
                                n44 = n36;
                                n36 = n38;
                                n38 = n44;
                            }
                            var diff2: Int;
                            diff2 = n37 - n35;
                            var diff3: Int;
                            diff3 = n38 - n36;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n49: Int;
                            n49 = Math.floor(diff2 / 2.0);
                            var n50: Int;
                            n50 = n36;
                            var n51: Int;
                            n51 = (n36 < n38 ? 1 : -1);
                            var flag26: Bool;
                            flag26 = true;
                            if (flag25) {
                                var n52: Int;
                                n52 = n37 + 1;
                                for (i3 in n35...n52) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n50, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag26 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n49 - absDiff3;
                                    n49 = diff;
                                    if (diff < 0) {
                                        n50 += n51;
                                        n49 += diff2;
                                    }
                                }
                            } else {
                                var n54: Int;
                                n54 = n37 + 1;
                                for (i4 in n35...n54) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n50);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag26 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n49 - absDiff3;
                                    n49 = diff;
                                    if (diff < 0) {
                                        n50 += n51;
                                        n49 += diff2;
                                    }
                                }
                            }
                            flag12 = flag26;
                        } else {
                            flag12 = false;
                        }
                    }
                }
            } else {
                flag12 = false;
            }
            if (flag12) {
                tool.atk.AttackUtils.hit(atk, e);
                if (atk.isSuccess()) {
                    var infProps: Rows.MobSkillRowProps;
                    infProps = inf.props;
                    e.setAffectS(8, cast(inf.props.stunTime, Float));
                    var dir4: Int;
                    dir4 = this.dir;
                    e.bump(this.dir * 0.03, 0.0, null);
                } else {
                    if (atk.hitResult == HitResult.Block) {
                        this.hitCounts = null;
                        var dir5: Int;
                        dir5 = this.dir;
                        super.bump(-this.dir * 0.03, 0.0, null);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            return;
        }
        {
            var value: Float;
            if (this.aTarget == null) {
                super.behaviour_platformPatrol();
            } else {
                var range: Null<Float> = super.getOldSkillInfos("bomb").props.distance;
                var aTarget3: Entity = this.aTarget;
                var value2: Float;
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        value = 99999.0;
                    } else {
                        var dx: Float;
                        dx = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        value = dx * dx + centerY * centerY;
                    }
                    value2 = Math.sqrt(value);
                }
                var tr0_var361_2: Bool;
                if (cast(range, Float) * 0.5 >= value2) {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var flag2: Bool;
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
                    if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var tr0_eCx: Int = aTarget2.cx;
                        var tr0_eCy: Int = aTarget2.cy;
                        hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr0_var361_2 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var aTargetCx: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                        var aTargetCenterCy: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = cx;
                            var tr0_var29: Int = centerCy;
                            var tr0_var30: Int = aTargetCx;
                            var tr0_var31: Int = aTargetCenterCy;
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
                                if (!(aTargetCx >= 0 && aTargetCx < levelMap5.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap5.hei) || levelMap5.hasColl(aTargetCx, aTargetCenterCy) && levelMap5.collisions[aTargetCx + aTargetCenterCy * levelMap5.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            levelMap6 = null;
                                        } else {
                                            levelMap6 = (this : Entity)._level.map;
                                        }
                                        if (aTargetCx >= 0 && aTargetCx < levelMap6.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap6.hei) {
                                            if (levelMap6.collisions[aTargetCx + aTargetCenterCy * levelMap6.wid] & 8 != 0) {
                                                if (levelMap6.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                                    var tr0_rtIndex = aTargetCenterCy - 1;
                                                    tr0_var44 = aTargetCx >= 0 && aTargetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[aTargetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                    var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap7.wid;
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
                                var diff: Int = aTargetCenterCy - centerCy;
                                var diff2: Int = aTargetCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var350: Bool = absDiff > absDiff2;
                                if (tr0_var350) {
                                    tr0_var127 = centerCy;
                                    tr0_var29 = cx;
                                    tr0_var30 = aTargetCenterCy;
                                    tr0_var31 = aTargetCx;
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
                            var tr0_var600: Int = aTargetCx;
                            var tr0_var601: Int = aTargetCenterCy;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0_var61(cx, centerCy) && tr0_var61(aTargetCx, aTargetCenterCy))) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = aTargetCenterCy - centerCy;
                                var diff2: Int = aTargetCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var611: Bool = absDiff > absDiff2;
                                if (tr0_var611) {
                                    tr0_var598 = centerCy;
                                    tr0_var599 = cx;
                                    tr0_var600 = aTargetCenterCy;
                                    tr0_var601 = aTargetCx;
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
                    if (super.lookAtDelayed(this.aTarget)) {
                        this.move.stop();
                    }
                } else {
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        value = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget4 == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float;
                            dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var centerY: Float;
                            centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        value = Math.sqrt(distSq);
                    }
                    if (cast(range, Float) < value) {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        var dir: Int = (aTarget5 == null ? this.dir : ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float;
                            cellX = this.cx + this.xr;
                            var left: Int;
                            if (dir == -1) {
                                left = super.get_pf().left;
                            } else {
                                var pf2: Platform;
                                pf2 = super.get_pf();
                                left = pf2.left + pf2.wid - 1 + 1;
                            }
                            var diff: Float;
                            diff = cellX - left;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (absDiff <= 1.0) {
                            super.lookAtDelayed(this.aTarget);
                            this.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            var move: tool.AutoMove;
                            move = this.move;
                            var pf3: Platform;
                            pf3 = super.get_pf();
                            var aTarget6: Entity;
                            aTarget6 = this.aTarget;
                            move.goto(((aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) == -1 ? pf3.left : pf3.left + pf3.wid - 1), super.get_pf().walkY);
                        }
                    }
                }
            }
        }
        var flag3: Bool;
        if (!super.hasSkillCharging()) {
            flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3 && !super.aiLocked()) {
            if (this.affects[23].length <= 0 && this.aTarget != null) {
                var hitArea: tool.Area;
                hitArea = this.hitArea;
                var aTarget7: Entity;
                aTarget7 = this.aTarget;
                if (aTarget7.life > 0 && !aTarget7.destroyed) {
                    if (aTarget7.useRectHitbox) {
                        if (hitArea.isCircle) {
                            var value11: Float;
                            if (hitArea.relativeTo == null) {
                                value11 = hitArea.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = hitArea.relativeTo;
                                value11 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var flag5: Bool;
                            if (value11 >= (aTarget7.cx + aTarget7.xr) * 24.0 - aTarget7.radius - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value12: Float;
                                if (hitArea.relativeTo == null) {
                                    value12 = hitArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = hitArea.relativeTo;
                                    value12 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                flag5 = value12 < (aTarget7.cx + aTarget7.xr) * 24.0 + aTarget7.radius + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag5 = false;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var value13: Float;
                                if (hitArea.relativeTo == null) {
                                    value13 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = hitArea.relativeTo;
                                        value13 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = hitArea.relativeTo;
                                        value13 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea.y;
                                    }
                                }
                                flag6 = value13 >= (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - aTarget7.hei * 0.5 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag6 = false;
                            }
                            if (flag6) {
                                var value14: Float;
                                if (hitArea.relativeTo == null) {
                                    value14 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = hitArea.relativeTo;
                                        value14 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = hitArea.relativeTo;
                                        value14 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea.y;
                                    }
                                }
                                flag4 = value14 < (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 + aTarget7.hei * 0.5 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag4 = false;
                            }
                        } else {
                            var value15: Float;
                            if (hitArea.relativeTo == null) {
                                value15 = hitArea.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = hitArea.relativeTo;
                                value15 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if (value15 >= (aTarget7.cx + aTarget7.xr) * 24.0 - aTarget7.radius - hitArea.widPx * 0.5) {
                                var value16: Float;
                                if (hitArea.relativeTo == null) {
                                    value16 = hitArea.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = hitArea.relativeTo;
                                    value16 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                flag7 = value16 < (aTarget7.cx + aTarget7.xr) * 24.0 + aTarget7.radius + hitArea.widPx * 0.5;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value17: Float;
                                if (hitArea.relativeTo == null) {
                                    value17 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = hitArea.relativeTo;
                                        value17 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = hitArea.relativeTo;
                                        value17 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea.y;
                                    }
                                }
                                flag8 = value17 >= (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 - aTarget7.hei * 0.5 - hitArea.heiPx * 0.5;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value18: Float;
                                if (hitArea.relativeTo == null) {
                                    value18 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = hitArea.relativeTo;
                                        value18 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = hitArea.relativeTo;
                                        value18 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitArea.y;
                                    }
                                }
                                flag4 = value18 < (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 + aTarget7.hei * 0.5 + hitArea.heiPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                        }
                    } else {
                        if (hitArea.isCircle) {
                            var value19: Float;
                            if (hitArea.relativeTo == null) {
                                value19 = hitArea.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = hitArea.relativeTo;
                                value19 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var value20: Float;
                            if (hitArea.relativeTo == null) {
                                value20 = hitArea.y;
                            } else {
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = hitArea.relativeTo;
                                    value20 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = hitArea.relativeTo;
                                    value20 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea.y;
                                }
                            }
                            var aTargetX: Float;
                            aTargetX = (aTarget7.cx + aTarget7.xr) * 24.0;
                            var aTargetCenterY: Float;
                            aTargetCenterY = (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5;
                            flag4 = (value19 - aTargetX) * (value19 - aTargetX) + (value20 - aTargetCenterY) * (value20 - aTargetCenterY) <= (hitArea.widPx / 24.0 * 24.0 * 0.5 + aTarget7.radius) * (hitArea.widPx / 24.0 * 24.0 * 0.5 + aTarget7.radius);
                        } else {
                            var value23: Float;
                            if (hitArea.relativeTo == null) {
                                value23 = hitArea.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = hitArea.relativeTo;
                                value23 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var flag9: Bool;
                            if ((aTarget7.cx + aTarget7.xr) * 24.0 >= value23 - hitArea.widPx * 0.5 - aTarget7.radius * 0.75) {
                                var value24: Float;
                                if (hitArea.relativeTo == null) {
                                    value24 = hitArea.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = hitArea.relativeTo;
                                    value24 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                flag9 = (aTarget7.cx + aTarget7.xr) * 24.0 < value24 + hitArea.widPx * 0.5 + aTarget7.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                            var flag10: Bool;
                            if (flag9) {
                                var value25: Float;
                                if (hitArea.relativeTo == null) {
                                    value25 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = hitArea.relativeTo;
                                        value25 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = hitArea.relativeTo;
                                        value25 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea.y;
                                    }
                                }
                                flag10 = (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 >= value25 - hitArea.heiPx * 0.5 - aTarget7.radius * 0.75;
                            } else {
                                flag10 = false;
                            }
                            if (flag10) {
                                var value26: Float;
                                if (hitArea.relativeTo == null) {
                                    value26 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = hitArea.relativeTo;
                                        value26 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = hitArea.relativeTo;
                                        value26 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitArea.y;
                                    }
                                }
                                flag4 = (aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5 < value26 + hitArea.heiPx * 0.5 + aTarget7.radius * 0.75;
                            } else {
                                flag4 = false;
                            }
                        }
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
        if (flag4 && this.aTarget.canBeDetected() && this.bashAtk.isReady()) {
            this.bashAtk.prepare(null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        if (a.source != null && Std.is(a.source, en.active.Cannon)) {
            Achievements.setAchievement(EAchievement.FEAT_KILL_PIRATE_CANNON);
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.PirateChief.__eclids;
    }
}
