// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.misc.Lib;
import shader.GlowKey;

class Earthquaker extends en.Mob {
    public static var FOOT_GROUND_F0: Int = 10;
    public static var FOOT_GROUND_F1: Int = 35;
    public static var __eclids: Array<Int> = [37815, 32068, 38538];

    @:s public var fallCxs: Array<Int>;
    @:s public var fallCy: Int;
    public var lastFrame: Int = -1;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Earthquaker", dmgTier, lifeTier);
        this.hei = 108.0;
        this.radius = 48.0;
        this.pfEndMinDist = 2;
        super.setAffectResist(8, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Earthquaker {
        var e: en.mob.Earthquaker = new en.mob.Earthquaker(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/earthquaker.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.earthquaker0_n));
        this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("delayedRocks");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = (this._level == null ? null : this._level.map);
                    flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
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
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", super.getOldSkillInfos("cc1").props.speed, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "idle", "atkCIdle", 1.5, null, null);
        this.spr.get_anim().registerTransition("*", "atkDLoad", "idleAtkDLoad", super.getOldSkillInfos("cc4").props.speed, null, null);
        this.spr.get_anim().registerTransition("atkD", "idle", "atkDIdle", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "spikeBlink") {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.has("spikeBlink")) {
                var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                nativeArray = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray[0] = cast { inner: 16777215, outer: (5359871 : Null<Int>) };
                var colorsData = hl.types.ArrayObj.alloc(nativeArray);
                ((cast this.spr.getShader(GlowKey) : GlowKey)).setGlowDatas((cast colorsData));
                this.cd.setS("spikeBlink", 0.06, false);
            }
            if (!this.cd.hasSetS("blockedBlink", 0.1, false)) {
                super.colorBlink(16777215, 0.45, 0.1);
            }
            if (a.source != null && Std.is(a.source, en.Hero)) {
                this._level.lAudio.playEventAt(hxd.Res.sfx.weapon.weapon_shield_block, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                var aSource: Entity;
                aSource = a.source;
                a.source.bump(((aSource == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aSource.cx + aSource.xr) * 24.0 ? -1 : 1))) * 0.09, 0.0, null);
                a.source.setAffectS(8, 0.15);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        };
        atk.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        var bump: Float = cast(inf.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value2 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = function(value3: Float): Void {
            atk.playHitSfx(null, null);
            this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf.radius * 0.5, (this.cy + this.yr) * 24.0, true);
            var oldSkill: OldSkill = this.getOldSkill("cc2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc2";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            this._level.viewport.shakeS(0.2, 0.5, 1.0);
        };
        atk.dynOnTouchEntity = (e) -> {
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n8: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n11: Int;
        var flag6: Bool;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var flag7: Bool;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var flag8: Bool;
        var n: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n24: Int;
        var wid4: Int;
        var n25: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n29: Int;
        var wid7: Int;
        var n30: Int;
        var flag14: Bool;
        var spotFlags4: SpotFlags;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var value5: ((Int, Int) -> Bool);
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var flag15: Bool;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var flag16: Bool;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr0_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr0_var615: Int;
        var tr0_rtFlag0:Bool = false;
        var tr0_rtLimit0:Null<Int> = null;
        var tr0_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr0_eCx: Int = e.cx;
            var tr0_eCy: Int = e.cy;
            hasColl = levelMap14.hasColl(tr0_eCx, tr0_eCy);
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
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr0_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr0_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr0_rtIndex = centerCy - 1;
                                    tr0_var37 = cx >= 0 && cx < levelMap16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr0_rtIndex) * levelMap16.wid] & 512 != 0;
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
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr0_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                    }
                } else {
                    tr0_var40 = true;
                }
                var tr0_var341: Bool;
                if (tr0_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr0_var44: Bool;
                    if (!(eCx >= 0 && eCx < levelMap18.wid && eCenterCy >= 0 && eCenterCy < levelMap18.hei) || levelMap18.hasColl(eCx, eCenterCy) && levelMap18.collisions[eCx + eCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (eCx >= 0 && eCx < levelMap19.wid && eCenterCy >= 0 && eCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[eCx + eCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(eCx, eCenterCy + 1)) {
                                        var tr0_rtIndex = eCenterCy - 1;
                                        tr0_var44 = eCx >= 0 && eCx < levelMap19.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap19.hei && levelMap19.collisions[eCx + (tr0_rtIndex) * levelMap19.wid] & 512 != 0;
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
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                        var cellIdx: Int = eCx + eCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr0_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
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
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var58: Bool;
                            if (!(tr0_var49 >= 0 && tr0_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr0_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr0_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var49 >= 0 && tr0_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr0_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr0_var49, i + 1)) {
                                                var tr0_rtIndex = i - 1;
                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap22.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap22.hei && levelMap22.collisions[tr0_var49 + (tr0_rtIndex) * levelMap22.wid] & 512 != 0;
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
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = tr0_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr0_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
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
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr0_var49 >= 0 && tr0_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr0_var49 >= 0 && tr0_var49 < levelMap24.hei ? levelMap24.collisions[i + tr0_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr0_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr0_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr0_var49 >= 0 && tr0_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr0_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr0_var49 + 1)) {
                                                var tr0_rtIndex = tr0_var49 - 1;
                                                tr0_var571 = i >= 0 && i < levelMap25.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr0_rtIndex) * levelMap25.wid] & 512 != 0;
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
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = i + tr0_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr0_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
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
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        }
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("cc2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 3.0, null, null, null);
        atk1.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkB/fxEarthQuakerAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        };
        atk1.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        var bump: Float = cast(inf1.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value2 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        atk1.playHitSfx(null, null);
        this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf1.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.2, 0.75, 1.0);
        this._level.viewport.bumpAng(1.57, cast 1);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n8: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n11: Int;
        var flag6: Bool;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var flag7: Bool;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var flag8: Bool;
        var n: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n24: Int;
        var wid4: Int;
        var n25: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n29: Int;
        var wid7: Int;
        var n30: Int;
        var flag14: Bool;
        var spotFlags4: SpotFlags;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var value5: ((Int, Int) -> Bool);
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var flag15: Bool;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var flag16: Bool;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr1_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr1_var615: Int;
        var tr1_rtFlag0:Bool = false;
        var tr1_rtLimit0:Null<Int> = null;
        var tr1_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr1_eCx: Int = inf.cx;
            var tr1_eCy: Int = inf.cy;
            hasColl = levelMap14.hasColl(tr1_eCx, tr1_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr1_rtLimit0 != null) {
                var tr1_var127: Int = cx;
                var tr1_var29: Int = centerCy;
                var tr1_var30: Int = infCx;
                var tr1_var31: Int = infCenterCy;
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr1_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr1_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr1_rtIndex = centerCy - 1;
                                    tr1_var37 = cx >= 0 && cx < levelMap16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr1_rtIndex) * levelMap16.wid] & 512 != 0;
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
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr1_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                    }
                } else {
                    tr1_var40 = true;
                }
                var tr1_var341: Bool;
                if (tr1_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr1_var44: Bool;
                    if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (infCx >= 0 && infCx < levelMap19.wid && infCenterCy >= 0 && infCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[infCx + infCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(infCx, infCenterCy + 1)) {
                                        var tr1_rtIndex = infCenterCy - 1;
                                        tr1_var44 = infCx >= 0 && infCx < levelMap19.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap19.hei && levelMap19.collisions[infCx + (tr1_rtIndex) * levelMap19.wid] & 512 != 0;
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
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                        var cellIdx: Int = infCx + infCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr1_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
                            if (fastSpot2 != null && (tr1_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                        }
                    } else {
                        tr1_var45 = true;
                    }
                    tr1_var341 = !tr1_var45;
                } else {
                    tr1_var341 = true;
                }
                if (tr1_var341) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr1_var350: Bool = absDiff > absDiff2;
                    if (tr1_var350) {
                        tr1_var127 = centerCy;
                        tr1_var29 = cx;
                        tr1_var30 = infCenterCy;
                        tr1_var31 = infCx;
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
                    var diff4: Int = tr1_var31 - tr1_var29;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr1_var360: Int = Math.floor(diff3 / 2.0);
                    var tr1_var49: Int = tr1_var29;
                    var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                    var tr1_var361: Bool = true;
                    if (tr1_var350) {
                        for (i in tr1_var127...(tr1_var30 + 1)) {
                            if (tr1_rtOwner0._level == null) {
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var58: Bool;
                            if (!(tr1_var49 >= 0 && tr1_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr1_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr1_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var49 >= 0 && tr1_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr1_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr1_var49, i + 1)) {
                                                var tr1_rtIndex = i - 1;
                                                tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap22.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap22.hei && levelMap22.collisions[tr1_var49 + (tr1_rtIndex) * levelMap22.wid] & 512 != 0;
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
                                if (tr1_rtOwner0._level == null) {
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = tr1_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr1_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (tr1_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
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
                            if (tr1_rtOwner0._level == null) {
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr1_var49 >= 0 && tr1_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr1_var49 >= 0 && tr1_var49 < levelMap24.hei ? levelMap24.collisions[i + tr1_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr1_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr1_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr1_var49 >= 0 && tr1_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr1_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr1_var49 + 1)) {
                                                var tr1_rtIndex = tr1_var49 - 1;
                                                tr1_var571 = i >= 0 && i < levelMap25.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr1_rtIndex) * levelMap25.wid] & 512 != 0;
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
                                if (tr1_rtOwner0._level == null) {
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = i + tr1_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr1_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (tr1_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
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
                    tr0_var361_2 = tr1_var361;
                }
            } else {
                var tr1_var598: Int = cx;
                var tr1_var599: Int = centerCy;
                var tr1_var600: Int = infCx;
                var tr1_var601: Int = infCenterCy;
                var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr1_var61(cx, centerCy) && tr1_var61(infCx, infCenterCy))) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr1_var611: Bool = absDiff > absDiff2;
                    if (tr1_var611) {
                        tr1_var598 = centerCy;
                        tr1_var599 = cx;
                        tr1_var600 = infCenterCy;
                        tr1_var601 = infCx;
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
                    tr0_var361_2 = tr1_var626;
                }
            }
        }
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("cc3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, null, null, null);
        atk2.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        };
        atk2.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        var bump: Float = cast(inf2.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value2 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        atk2.playHitSfx(null, null);
        this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf2.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc4");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc4";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.2, 0.75, 1.0);
        this._level.viewport.bumpAng(1.57, cast 1);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n8: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n11: Int;
        var flag6: Bool;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var flag7: Bool;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var flag8: Bool;
        var n: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n24: Int;
        var wid4: Int;
        var n25: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n29: Int;
        var wid7: Int;
        var n30: Int;
        var flag14: Bool;
        var spotFlags4: SpotFlags;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var value5: ((Int, Int) -> Bool);
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var flag15: Bool;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var flag16: Bool;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr2_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr2_var615: Int;
        var tr2_rtFlag0:Bool = false;
        var tr2_rtLimit0:Null<Int> = null;
        var tr2_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr2_eCx: Int = inf.cx;
            var tr2_eCy: Int = inf.cy;
            hasColl = levelMap14.hasColl(tr2_eCx, tr2_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr2_rtLimit0 != null) {
                var tr2_var127: Int = cx;
                var tr2_var29: Int = centerCy;
                var tr2_var30: Int = infCx;
                var tr2_var31: Int = infCenterCy;
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr2_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr2_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr2_rtIndex = centerCy - 1;
                                    tr2_var37 = cx >= 0 && cx < levelMap16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr2_rtIndex) * levelMap16.wid] & 512 != 0;
                                } else {
                                    tr2_var37 = true;
                                }
                            } else {
                                tr2_var37 = false;
                            }
                        } else {
                            tr2_var37 = false;
                        }
                    } else {
                        tr2_var37 = false;
                    }
                } else {
                    tr2_var37 = true;
                }
                var tr2_var40: Bool;
                if (!tr2_var37) {
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr2_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr2_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                    }
                } else {
                    tr2_var40 = true;
                }
                var tr2_var341: Bool;
                if (tr2_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr2_var44: Bool;
                    if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (infCx >= 0 && infCx < levelMap19.wid && infCenterCy >= 0 && infCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[infCx + infCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(infCx, infCenterCy + 1)) {
                                        var tr2_rtIndex = infCenterCy - 1;
                                        tr2_var44 = infCx >= 0 && infCx < levelMap19.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap19.hei && levelMap19.collisions[infCx + (tr2_rtIndex) * levelMap19.wid] & 512 != 0;
                                    } else {
                                        tr2_var44 = true;
                                    }
                                } else {
                                    tr2_var44 = false;
                                }
                            } else {
                                tr2_var44 = false;
                            }
                        } else {
                            tr2_var44 = false;
                        }
                    } else {
                        tr2_var44 = true;
                    }
                    var tr2_var45: Bool;
                    if (!tr2_var44) {
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                        var cellIdx: Int = infCx + infCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr2_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
                            if (fastSpot2 != null && (tr2_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                        }
                    } else {
                        tr2_var45 = true;
                    }
                    tr2_var341 = !tr2_var45;
                } else {
                    tr2_var341 = true;
                }
                if (tr2_var341) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr2_var350: Bool = absDiff > absDiff2;
                    if (tr2_var350) {
                        tr2_var127 = centerCy;
                        tr2_var29 = cx;
                        tr2_var30 = infCenterCy;
                        tr2_var31 = infCx;
                    }
                    if (tr2_var30 < tr2_var127) {
                        var tr2_var351: Int = tr2_var127;
                        tr2_var127 = tr2_var30;
                        tr2_var30 = tr2_var351;
                        var tr2_var352: Int = tr2_var29;
                        tr2_var29 = tr2_var31;
                        tr2_var31 = tr2_var352;
                    }
                    var diff3: Int = tr2_var30 - tr2_var127;
                    var diff4: Int = tr2_var31 - tr2_var29;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr2_var360: Int = Math.floor(diff3 / 2.0);
                    var tr2_var49: Int = tr2_var29;
                    var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                    var tr2_var361: Bool = true;
                    if (tr2_var350) {
                        for (i in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var58: Bool;
                            if (!(tr2_var49 >= 0 && tr2_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr2_var49 >= 0 && tr2_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr2_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr2_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var49 >= 0 && tr2_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr2_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr2_var49, i + 1)) {
                                                var tr2_rtIndex = i - 1;
                                                tr2_var58 = tr2_var49 >= 0 && tr2_var49 < levelMap22.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap22.hei && levelMap22.collisions[tr2_var49 + (tr2_rtIndex) * levelMap22.wid] & 512 != 0;
                                            } else {
                                                tr2_var58 = true;
                                            }
                                        } else {
                                            tr2_var58 = false;
                                        }
                                    } else {
                                        tr2_var58 = false;
                                    }
                                } else {
                                    tr2_var58 = false;
                                }
                            } else {
                                tr2_var58 = true;
                            }
                            var tr2_var60: Bool;
                            if (!tr2_var58) {
                                if (tr2_rtOwner0._level == null) {
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                var cellIdx: Int = tr2_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr2_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (tr2_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                }
                            } else {
                                tr2_var60 = true;
                            }
                            if (!tr2_var60) {
                                tr2_var361 = false;
                                break;
                            }
                            var diff: Int = tr2_var360 - absDiff4;
                            tr2_var360 = diff;
                            if (diff < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += diff3;
                            }
                        }
                    } else {
                        for (i in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr2_var49 >= 0 && tr2_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr2_var49 >= 0 && tr2_var49 < levelMap24.hei ? levelMap24.collisions[i + tr2_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr2_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr2_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr2_var49 >= 0 && tr2_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr2_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr2_var49 + 1)) {
                                                var tr2_rtIndex = tr2_var49 - 1;
                                                tr2_var571 = i >= 0 && i < levelMap25.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr2_rtIndex) * levelMap25.wid] & 512 != 0;
                                            } else {
                                                tr2_var571 = true;
                                            }
                                        } else {
                                            tr2_var571 = false;
                                        }
                                    } else {
                                        tr2_var571 = false;
                                    }
                                } else {
                                    tr2_var571 = false;
                                }
                            } else {
                                tr2_var571 = true;
                            }
                            var tr2_var581: Bool;
                            if (!tr2_var571) {
                                if (tr2_rtOwner0._level == null) {
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                var cellIdx: Int = i + tr2_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr2_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (tr2_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                }
                            } else {
                                tr2_var581 = true;
                            }
                            if (!tr2_var581) {
                                tr2_var361 = false;
                                break;
                            }
                            var diff: Int = tr2_var360 - absDiff4;
                            tr2_var360 = diff;
                            if (diff < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr2_var361;
                }
            } else {
                var tr2_var598: Int = cx;
                var tr2_var599: Int = centerCy;
                var tr2_var600: Int = infCx;
                var tr2_var601: Int = infCenterCy;
                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr2_var61(cx, centerCy) && tr2_var61(infCx, infCenterCy))) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr2_var611: Bool = absDiff > absDiff2;
                    if (tr2_var611) {
                        tr2_var598 = centerCy;
                        tr2_var599 = cx;
                        tr2_var600 = infCenterCy;
                        tr2_var601 = infCx;
                    }
                    if (tr2_var600 < tr2_var598) {
                        var tr2_var612: Int = tr2_var598;
                        tr2_var598 = tr2_var600;
                        tr2_var600 = tr2_var612;
                        var tr2_var613: Int = tr2_var599;
                        tr2_var599 = tr2_var601;
                        tr2_var601 = tr2_var613;
                    }
                    var diff3: Int = tr2_var600 - tr2_var598;
                    var diff4: Int = tr2_var601 - tr2_var599;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr2_var623: Int = Math.floor(diff3 / 2.0);
                    var tr2_var624: Int = tr2_var599;
                    var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                    var tr2_var626: Bool = true;
                    if (tr2_var611) {
                        for (i in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var624, i)) {
                                tr2_var626 = false;
                                break;
                            }
                            var diff: Int = tr2_var623 - absDiff4;
                            tr2_var623 = diff;
                            if (diff < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += diff3;
                            }
                        }
                    } else {
                        for (i in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(i, tr2_var624)) {
                                tr2_var626 = false;
                                break;
                            }
                            var diff: Int = tr2_var623 - absDiff4;
                            tr2_var623 = diff;
                            if (diff < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr2_var626;
                }
            }
        }
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        }
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("cc4");
        var bodyOff: Int = Std.int(cast(inf3.props.x, Float));
        var len: Float = cast(inf3.props.distance, Float) - bodyOff;
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var a: tool.Area = new tool.Area((len - 1.0) * 24.0, cast 48);
        a.setRelativePos(this, (len * 0.5 + bodyOff) * 24.0, 24.0);
        atk3.areas.push(a);
        atk3.dynOnChargeStart = () -> {
        var d: Int;
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        var loop: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var value2: Int = Std.int(len + 0.5);
            d = (value2 < len ? value2 + 1 : value2);
        } else {
            if (len < 0.0) {
                var n53: Int = Std.int(len - 0.5);
                d = (n53 < len ? n53 + 1 : n53);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (!(!((this._level == null ? null : this._level.map).hasColl(x, this.cy)) ? (this._level == null ? null : this._level.map).hasColl(x, this.cy + 1) : false)) {
                break;
            }
            var n54: Int = d;
            d--;
            if (n54 <= 0) {
                break;
            }
            this._level.fx.groundAreaAnnounce((x + 0.5) * 24.0, (this.cy + 1) * 24, 16724787, 0.0, inf3.charge);
            x += this.dir;
        }
        return;
    };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkC/fxEarthQuakerAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        };
        atk3.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        atk3.playReleaseSfx(null, null);
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var absDiff: Float;
        var left2: Int;
        var pf: Platform;
        var d: Int;
        atk3.playHitSfx(null, null);
        var bump: Float = cast(inf3.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var n: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left2 : Float));
            }
            if (n < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * 3, (this.cy + this.yr) * 24.0, true);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var n56: Int = Std.int(len + 0.5);
            d = (n56 < len ? n56 + 1 : n56);
        } else {
            if (len < 0.0) {
                var n57: Int = Std.int(len - 0.5);
                d = (n57 < len ? n57 + 1 : n57);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (!(!((this._level == null ? null : this._level.map).hasColl(x, this.cy)) ? (this._level == null ? null : this._level.map).hasColl(x, this.cy + 1) : false)) {
                break;
            }
            var n58: Int = d;
            d--;
            if (n58 <= 0) {
                break;
            }
            this._level.fx.groundExplosion((x + 0.5) * 24.0, (this.cy + 1) * 24, 15620369, Math.random() * 0.15);
            x += this.dir;
        }
        this._level.viewport.bumpAng(1.57, cast 2);
        this._level.viewport.shakeS(0.2, 1.0, 1.2);
        return;
    };
        atk3.dynOnTouchEntity = (inf) -> {
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag3: Bool;
        var spotFlags: SpotFlags;
        var n8: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag4: Bool;
        var levelMap7: LevelMap;
        var n9: Int;
        var n10: Int;
        var flag5: Bool;
        var spotFlags2: SpotFlags;
        var n11: Int;
        var flag6: Bool;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var flag7: Bool;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var flag8: Bool;
        var n: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag9: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var n24: Int;
        var wid4: Int;
        var n25: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag12: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var n29: Int;
        var wid7: Int;
        var n30: Int;
        var flag14: Bool;
        var spotFlags4: SpotFlags;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var value5: ((Int, Int) -> Bool);
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var flag15: Bool;
        var n41: Int;
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var flag16: Bool;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr3_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr3_var615: Int;
        var tr3_rtFlag0:Bool = false;
        var tr3_rtLimit0:Null<Int> = null;
        var tr3_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr3_eCx: Int = inf.cx;
            var tr3_eCy: Int = inf.cy;
            hasColl = levelMap14.hasColl(tr3_eCx, tr3_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr3_rtLimit0 != null) {
                var tr3_var127: Int = cx;
                var tr3_var29: Int = centerCy;
                var tr3_var30: Int = infCx;
                var tr3_var31: Int = infCenterCy;
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr3_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr3_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr3_rtIndex = centerCy - 1;
                                    tr3_var37 = cx >= 0 && cx < levelMap16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr3_rtIndex) * levelMap16.wid] & 512 != 0;
                                } else {
                                    tr3_var37 = true;
                                }
                            } else {
                                tr3_var37 = false;
                            }
                        } else {
                            tr3_var37 = false;
                        }
                    } else {
                        tr3_var37 = false;
                    }
                } else {
                    tr3_var37 = true;
                }
                var tr3_var40: Bool;
                if (!tr3_var37) {
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr3_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr3_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                    }
                } else {
                    tr3_var40 = true;
                }
                var tr3_var341: Bool;
                if (tr3_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr3_var44: Bool;
                    if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr3_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (infCx >= 0 && infCx < levelMap19.wid && infCenterCy >= 0 && infCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[infCx + infCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(infCx, infCenterCy + 1)) {
                                        var tr3_rtIndex = infCenterCy - 1;
                                        tr3_var44 = infCx >= 0 && infCx < levelMap19.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap19.hei && levelMap19.collisions[infCx + (tr3_rtIndex) * levelMap19.wid] & 512 != 0;
                                    } else {
                                        tr3_var44 = true;
                                    }
                                } else {
                                    tr3_var44 = false;
                                }
                            } else {
                                tr3_var44 = false;
                            }
                        } else {
                            tr3_var44 = false;
                        }
                    } else {
                        tr3_var44 = true;
                    }
                    var tr3_var45: Bool;
                    if (!tr3_var44) {
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                        var cellIdx: Int = infCx + infCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr3_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
                            if (fastSpot2 != null && (tr3_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
                        }
                    } else {
                        tr3_var45 = true;
                    }
                    tr3_var341 = !tr3_var45;
                } else {
                    tr3_var341 = true;
                }
                if (tr3_var341) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr3_var350: Bool = absDiff > absDiff2;
                    if (tr3_var350) {
                        tr3_var127 = centerCy;
                        tr3_var29 = cx;
                        tr3_var30 = infCenterCy;
                        tr3_var31 = infCx;
                    }
                    if (tr3_var30 < tr3_var127) {
                        var tr3_var351: Int = tr3_var127;
                        tr3_var127 = tr3_var30;
                        tr3_var30 = tr3_var351;
                        var tr3_var352: Int = tr3_var29;
                        tr3_var29 = tr3_var31;
                        tr3_var31 = tr3_var352;
                    }
                    var diff3: Int = tr3_var30 - tr3_var127;
                    var diff4: Int = tr3_var31 - tr3_var29;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr3_var360: Int = Math.floor(diff3 / 2.0);
                    var tr3_var49: Int = tr3_var29;
                    var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                    var tr3_var361: Bool = true;
                    if (tr3_var350) {
                        for (i in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var58: Bool;
                            if (!(tr3_var49 >= 0 && tr3_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr3_var49 >= 0 && tr3_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr3_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr3_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var49 >= 0 && tr3_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr3_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr3_var49, i + 1)) {
                                                var tr3_rtIndex = i - 1;
                                                tr3_var58 = tr3_var49 >= 0 && tr3_var49 < levelMap22.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap22.hei && levelMap22.collisions[tr3_var49 + (tr3_rtIndex) * levelMap22.wid] & 512 != 0;
                                            } else {
                                                tr3_var58 = true;
                                            }
                                        } else {
                                            tr3_var58 = false;
                                        }
                                    } else {
                                        tr3_var58 = false;
                                    }
                                } else {
                                    tr3_var58 = false;
                                }
                            } else {
                                tr3_var58 = true;
                            }
                            var tr3_var60: Bool;
                            if (!tr3_var58) {
                                if (tr3_rtOwner0._level == null) {
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                var cellIdx: Int = tr3_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr3_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (tr3_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                }
                            } else {
                                tr3_var60 = true;
                            }
                            if (!tr3_var60) {
                                tr3_var361 = false;
                                break;
                            }
                            var diff: Int = tr3_var360 - absDiff4;
                            tr3_var360 = diff;
                            if (diff < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += diff3;
                            }
                        }
                    } else {
                        for (i in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr3_var49 >= 0 && tr3_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr3_var49 >= 0 && tr3_var49 < levelMap24.hei ? levelMap24.collisions[i + tr3_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr3_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr3_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr3_var49 >= 0 && tr3_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr3_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr3_var49 + 1)) {
                                                var tr3_rtIndex = tr3_var49 - 1;
                                                tr3_var571 = i >= 0 && i < levelMap25.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr3_rtIndex) * levelMap25.wid] & 512 != 0;
                                            } else {
                                                tr3_var571 = true;
                                            }
                                        } else {
                                            tr3_var571 = false;
                                        }
                                    } else {
                                        tr3_var571 = false;
                                    }
                                } else {
                                    tr3_var571 = false;
                                }
                            } else {
                                tr3_var571 = true;
                            }
                            var tr3_var581: Bool;
                            if (!tr3_var571) {
                                if (tr3_rtOwner0._level == null) {
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                var cellIdx: Int = i + tr3_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr3_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (tr3_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                }
                            } else {
                                tr3_var581 = true;
                            }
                            if (!tr3_var581) {
                                tr3_var361 = false;
                                break;
                            }
                            var diff: Int = tr3_var360 - absDiff4;
                            tr3_var360 = diff;
                            if (diff < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr3_var361;
                }
            } else {
                var tr3_var598: Int = cx;
                var tr3_var599: Int = centerCy;
                var tr3_var600: Int = infCx;
                var tr3_var601: Int = infCenterCy;
                var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr3_var61(cx, centerCy) && tr3_var61(infCx, infCenterCy))) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr3_var611: Bool = absDiff > absDiff2;
                    if (tr3_var611) {
                        tr3_var598 = centerCy;
                        tr3_var599 = cx;
                        tr3_var600 = infCenterCy;
                        tr3_var601 = infCx;
                    }
                    if (tr3_var600 < tr3_var598) {
                        var tr3_var612: Int = tr3_var598;
                        tr3_var598 = tr3_var600;
                        tr3_var600 = tr3_var612;
                        var tr3_var613: Int = tr3_var599;
                        tr3_var599 = tr3_var601;
                        tr3_var601 = tr3_var613;
                    }
                    var diff3: Int = tr3_var600 - tr3_var598;
                    var diff4: Int = tr3_var601 - tr3_var599;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr3_var623: Int = Math.floor(diff3 / 2.0);
                    var tr3_var624: Int = tr3_var599;
                    var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                    var tr3_var626: Bool = true;
                    if (tr3_var611) {
                        for (i in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var624, i)) {
                                tr3_var626 = false;
                                break;
                            }
                            var diff: Int = tr3_var623 - absDiff4;
                            tr3_var623 = diff;
                            if (diff < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += diff3;
                            }
                        }
                    } else {
                        for (i in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(i, tr3_var624)) {
                                tr3_var626 = false;
                                break;
                            }
                            var diff: Int = tr3_var623 - absDiff4;
                            tr3_var623 = diff;
                            if (diff < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr3_var626;
                }
            }
        }
        if (tr0_var361_2) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            a.addTag(7);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, inf);
        }
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("earthquake");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        a = new tool.Area(inf4.radius * 2.0 * 24.0, cast 96);
        a.setRelativePos(this, 0.0, 0.0);
        atk4.areas.push(a);
        atk4.dynOnChargeStart = () -> {
        var flag2: Bool;
        var n59: Int;
        var loop: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        atk4.playChargeSfx(null, null);
        this.fallCxs = ([] : Array<Int>);
        this.fallCy = this.cy;
        var r: Int = Std.int(inf4.radius);
        for (x in this.cx - r...this.cx + r) {
            if (!((this._level == null ? null : this._level.map).hasColl(x, this.fallCy))) {
                var value7: Float = this.cy - (this._level == null ? null : this._level.map).getCeilY(x, this.fallCy, null, null);
                flag2 = (value7 < 0.0 ? -value7 : value7) <= 7.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.fallCxs.push(x);
            }
        }
        Lib.shuffleArray((cast this.fallCxs : Array<Dynamic>), Std.random);
        var fallCxs: Array<Int> = this.fallCxs;
        var value8: Float = this.fallCxs.length * cast(inf4.props.chance, Float);
        if (value8 > 0.0) {
            var n60: Int = Std.int(value8 + 0.5);
            n59 = (n60 < value8 ? n60 + 1 : n60);
        } else {
            if (value8 < 0.0) {
                var n57: Int = Std.int(value8 - 0.5);
                n59 = (n57 < value8 ? n57 + 1 : n57);
            } else {
                n59 = 0;
            }
        }
        this.fallCxs = (cast fallCxs.splice(0, n59) : Array<Int>);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        atk4.playReleaseSfx(null, null);
        return;
    };
        atk4.dynOnExecute = (inf) -> {
        var earthquaker2: en.mob.Earthquaker;
        var level2: pr.Level;
        var fx2: Fx;
        var value10: Float;
        var levelMap14: LevelMap;
        var earthquaker: en.mob.Earthquaker;
        var fallCy: Int;
        var value11: Float;
        var mobSkill: Rows.MobSkillRow;
        var props: Rows.MobSkillRowProps;
        this.legHitAt((this.cx + this.xr) * 24.0 + 60.0 * this.dir, (this.cy + this.yr) * 24.0, true);
        atk4.playHitSfx(null, null);
        this._level.viewport.bumpAng(0.0, cast 3);
        this._level.viewport.shakeS(1.0, 0.2, 1.0);
        for (x in this.fallCxs) {
            this._level.fx.wallFragmentAnnounce((x + 0.5) * 24.0, (this._level == null ? null : this._level.map).getCeilY(x, this.fallCy, null, null) * 24, cast(inf4.props.delay, Float), 4146016);
        }
        this._level.game.delayer.addS(null, this.fallRocks, cast(inf4.props.delay, Float));
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var flag: Bool;
        if (this.spr.groupName == "walk") {
            var diff: Int = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F0;
            if ((diff < 0 ? -diff : diff) > 1) {
                var diff: Int;
                diff = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F1;
                flag = (diff < 0 ? -diff : diff) <= 1;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        return moveSpeedMul * (flag ? 0.34 : 1.0);
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.03;
    }

    public function legHitAt(x: Float, y: Float, isHeavy: Bool): Void {
        var hcx: Int = Std.int(x / 24.0);
        var hcy: Int = Std.int((y - 5.0) / 24.0);
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var flag: Bool;
        if (levelMap.hasColl(hcx, hcy + 1)) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            flag = !(levelMap2.hasColl(hcx, hcy));
        } else {
            flag = false;
        }
        if (flag) {
            this._level.fx.earthquakerLeg(x, y, isHeavy, 1711940, 11376235);
        }
    }

    public function fallRocks(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("earthquake");
        for (x in this.fallCxs) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var b: en.bu.WallFragment;
            b = new en.bu.WallFragment(this, atk, 1.57, cast(inf.props.speed, Float) * (0.8 + Math.random() * 0.3999999999999999), 4146016);
            b.init();
            var x2: Float;
            x2 = (x + (0.3 + Math.random() * 0.5)) * 24.0;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            b.initOrigin(x2, levelMap.getCeilY(x, this.fallCy, null, null) * 24);
            var fx2: Fx;
            fx2 = this._level.fx;
            var bCx: Int;
            bCx = b.cx;
            var bCx2: Float;
            bCx2 = b.cx;
            var bXr: Float;
            bXr = b.xr;
            var value2: Float;
            value2 = bCx2 + b.xr;
            var bCy: Int;
            bCy = b.cy;
            var bCy2: Float;
            bCy2 = b.cy;
            var bYr: Float;
            bYr = b.yr;
            var value3: Float;
            value3 = (bCy2 + b.yr) * 24.0;
            var bHei: Float;
            bHei = b.hei;
            var y: Float;
            y = value3 - b.hei * 0.5;
            var bCy3: Int;
            bCy3 = b.cy;
            var bCy4: Float;
            bCy4 = b.cy;
            var bYr2: Float;
            bYr2 = b.yr;
            var value5: Float;
            value5 = bCy4 + b.yr;
            var bHei2: Float;
            bHei2 = b.hei;
            fx2.wallFragmentExplosion(value2 * 24.0, y, value5 * 24.0 - b.hei * 0.5 - 15.0, b.color);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 || this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F1)) {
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
            var value5: Float = 1.0 - dist / 20.0;
            var int: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
            this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 ? 2.1 : 1.1), (this.cy + this.yr) * 24.0, false);
            this._level.viewport.bumpAng(-1.57, int);
            this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_turret_heavy, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
        }
        this.lastFrame = this.spr.frame;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.setAffectS(97, 3.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Earthquaker.__eclids;
    }
}
