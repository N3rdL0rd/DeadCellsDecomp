// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Lib;
import shader.GlowKey;
import tool.Cooldown.__ClosureCtx_12902;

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
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/earthquaker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/earthquaker0_n.png", hxd.res.Image) : hxd.res.Image)));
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
            return this.cd.fastCheck.exists(2086666240);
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
            return this.cd.fastCheck.exists(65011712);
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
            if (!this.cd.fastCheck.exists(2088763392)) {
                var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                nativeArray = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray[0] = cast { inner: 16777215, outer: (5359871 : Null<Int>) };
                var glowDatas = hl.types.ArrayObj.alloc(nativeArray);
                ((cast this.spr.getShader(GlowKey) : GlowKey)).setGlowDatas((cast glowDatas));
                this.cd._setF(2088763392, 0.06 * this.cd.baseFps, false);
            }
            if (!this.cd._hasSetF(2090860544, 0.1 * this.cd.baseFps, false)) {
                super.colorBlink(16777215, 0.45, 0.1);
            }
            if (a.source != null && Std.is(a.source, en.Hero)) {
                var rtMotion1412Target = this._level.lAudio;
                var rtMotion1412Loader = hxd.Res.get_loader();
                rtMotion1412Target.playEventAt(rtMotion1412Loader.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var value9: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        var value: Float = cast(inf.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (value < 0.0 ? -value : value)) * 5.0;
            if (this.get_pf() == null) {
                value9 = 0.0;
            } else {
                var value10: Float = this.cx + this.xr;
                if (n == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value9 = hxd.Math.abs((value10 - left : Float));
            }
            if (value2 < value9) {
                this.bump(value, 0.0, true);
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
        atk.dynOnTouchEntity = (this_) -> {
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
        if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr0_var9 = null;
            } else {
                tr0_var9 = this._level.map;
            }
            var tr0_eCx: Int = this_.cx;
            var tr0_eCy: Int = this_.cy;
            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
        } else {
            tr0_var13 = false;
        }
        if (tr0_var13) {
            tr0_var361_2 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
        } else {
            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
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
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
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
        var value9: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        var value: Float = cast(inf1.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (value < 0.0 ? -value : value)) * 5.0;
            if (this.get_pf() == null) {
                value9 = 0.0;
            } else {
                var value10: Float = this.cx + this.xr;
                if (n == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value9 = hxd.Math.abs((value10 - left : Float));
            }
            if (value2 < value9) {
                this.bump(value, 0.0, true);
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
        var tr1_var9: level.LevelMap;
        var tr1_var129: level.LevelMap;
        var tr1_var16: level.LevelMap;
        var tr1_var215: level.LevelMap;
        var tr1_var41: level.LevelTypes.SpotFlags;
        var tr1_var231: level.LevelMap;
        var tr1_var35: level.LevelMap;
        var tr1_var322: level.LevelMap;
        var tr1_var332: level.LevelTypes.SpotFlags;
        var tr1_var354: Int;
        var tr1_var364: level.LevelMap;
        var tr1_var397: level.LevelMap;
        var tr1_var451: level.LevelMap;
        var tr1_var461: level.LevelTypes.SpotFlags;
        var tr1_var480: level.LevelMap;
        var tr1_var516: level.LevelMap;
        var tr1_var573: level.LevelMap;
        var tr1_var584: level.LevelTypes.SpotFlags;
        var tr1_var615: Int;
        var tr1_rtFlag0:Bool = false;
        var tr1_rtLimit0:Null<Int> = null;
        var tr1_rtOwner0:Entity = this;
        var tr1_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr1_var9 = null;
            } else {
                tr1_var9 = this._level.map;
            }
            var tr1_eCx: Int = inf.cx;
            var tr1_eCy: Int = inf.cy;
            tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
        } else {
            tr1_var13 = false;
        }
        if (tr1_var13) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr1_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr1_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr1_rtLimit0 != null) {
                var tr1_var127: Int = tr1_var95;
                var tr1_var29: Int = tr1_var106;
                var tr1_var30: Int = tr1_var115;
                var tr1_var31: Int = tr1_var126;
                if ((this : Entity)._level == null) {
                    tr1_var129 = null;
                } else {
                    tr1_var129 = (this : Entity)._level.map;
                }
                var tr1_var37: Bool;
                if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                    if (tr1_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr1_var16 = null;
                        } else {
                            tr1_var16 = (this : Entity)._level.map;
                        }
                        if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                            if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                    var tr1_rtIndex = tr1_var106 - 1;
                                    tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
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
                        tr1_var215 = null;
                    } else {
                        tr1_var215 = (this : Entity)._level.map;
                    }
                    var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                    var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                    if (tr1_var220 >= tr1_var215.fastSpots.length) {
                        tr1_var40 = false;
                    } else {
                        tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                        if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                    }
                } else {
                    tr1_var40 = true;
                }
                var tr1_var341: Bool;
                if (tr1_var40) {
                    if ((this : Entity)._level == null) {
                        tr1_var231 = null;
                    } else {
                        tr1_var231 = (this : Entity)._level.map;
                    }
                    var tr1_var44: Bool;
                    if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr1_var35 = null;
                            } else {
                                tr1_var35 = (this : Entity)._level.map;
                            }
                            if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                    if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                        var tr1_rtIndex = tr1_var126 - 1;
                                        tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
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
                            tr1_var322 = null;
                        } else {
                            tr1_var322 = (this : Entity)._level.map;
                        }
                        var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                        var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                        if (tr1_var327 >= tr1_var322.fastSpots.length) {
                            tr1_var45 = false;
                        } else {
                            tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                            if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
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
                    var tr1_var344: Int = tr1_var126 - tr1_var106;
                    var tr1_var345: Int = tr1_var115 - tr1_var95;
                    var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                    var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                    var tr1_var350: Bool = tr1_var347 > tr1_var349;
                    if (tr1_var350) {
                        tr1_var127 = tr1_var106;
                        tr1_var29 = tr1_var95;
                        tr1_var30 = tr1_var126;
                        tr1_var31 = tr1_var115;
                    }
                    if (tr1_var30 < tr1_var127) {
                        var tr1_var351: Int = tr1_var127;
                        tr1_var127 = tr1_var30;
                        tr1_var30 = tr1_var351;
                        var tr1_var352: Int = tr1_var29;
                        tr1_var29 = tr1_var31;
                        tr1_var31 = tr1_var352;
                    }
                    var tr1_var353: Int = tr1_var30 - tr1_var127;
                    var tr1_var354: Int = tr1_var31 - tr1_var29;
                    var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                    var tr1_var356: Int = Math.floor(tr1_var356T);
                    var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                    var tr1_var49: Int = tr1_var29;
                    var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                    var tr1_var361: Bool = true;
                    if (tr1_var350) {
                        for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var364 = null;
                            } else {
                                tr1_var364 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var58: Bool;
                            if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var397 = null;
                                    } else {
                                        tr1_var397 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                        if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                            if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                var tr1_rtIndex = tr1_var362 - 1;
                                                tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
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
                                    tr1_var451 = null;
                                } else {
                                    tr1_var451 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                    tr1_var60 = false;
                                } else {
                                    tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                    if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                }
                            } else {
                                tr1_var60 = true;
                            }
                            if (!tr1_var60) {
                                tr1_var361 = false;
                                break;
                            }
                            var tr1_var471: Int = tr1_var360 - tr1_var356;
                            tr1_var360 = tr1_var471;
                            if (tr1_var471 < 0) {
                                tr1_var49 += tr1_var50;
                                tr1_var360 += tr1_var353;
                            }
                        }
                    } else {
                        for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var480 = null;
                            } else {
                                tr1_var480 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var571: Bool;
                            if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var516 = null;
                                    } else {
                                        tr1_var516 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                        if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                            if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                var tr1_rtIndex = tr1_var49 - 1;
                                                tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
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
                                    tr1_var573 = null;
                                } else {
                                    tr1_var573 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                    tr1_var581 = false;
                                } else {
                                    tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                    if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                }
                            } else {
                                tr1_var581 = true;
                            }
                            if (!tr1_var581) {
                                tr1_var361 = false;
                                break;
                            }
                            var tr1_var594: Int = tr1_var360 - tr1_var356;
                            tr1_var360 = tr1_var594;
                            if (tr1_var594 < 0) {
                                tr1_var49 += tr1_var50;
                                tr1_var360 += tr1_var353;
                            }
                        }
                    }
                    tr0_var361_2 = tr1_var361;
                }
            } else {
                var tr1_var598: Int = tr1_var95;
                var tr1_var599: Int = tr1_var106;
                var tr1_var600: Int = tr1_var115;
                var tr1_var601: Int = tr1_var126;
                var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                    tr0_var361_2 = false;
                } else {
                    var tr1_var605: Int = tr1_var126 - tr1_var106;
                    var tr1_var606: Int = tr1_var115 - tr1_var95;
                    var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                    var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                    var tr1_var611: Bool = tr1_var608 > tr1_var610;
                    if (tr1_var611) {
                        tr1_var598 = tr1_var106;
                        tr1_var599 = tr1_var95;
                        tr1_var600 = tr1_var126;
                        tr1_var601 = tr1_var115;
                    }
                    if (tr1_var600 < tr1_var598) {
                        var tr1_var612: Int = tr1_var598;
                        tr1_var598 = tr1_var600;
                        tr1_var600 = tr1_var612;
                        var tr1_var613: Int = tr1_var599;
                        tr1_var599 = tr1_var601;
                        tr1_var601 = tr1_var613;
                    }
                    var tr1_var614: Int = tr1_var600 - tr1_var598;
                    var tr1_var615: Int = tr1_var601 - tr1_var599;
                    var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                    var tr1_var619: Int = Math.floor(tr1_var619T);
                    var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                    var tr1_var624: Int = tr1_var599;
                    var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                    var tr1_var626: Bool = true;
                    if (tr1_var611) {
                        for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                            if (!tr1_var61(tr1_var624, tr1_var630)) {
                                tr1_var626 = false;
                                break;
                            }
                            var tr1_var633: Int = tr1_var623 - tr1_var619;
                            tr1_var623 = tr1_var633;
                            if (tr1_var633 < 0) {
                                tr1_var624 += tr1_var625;
                                tr1_var623 += tr1_var614;
                            }
                        }
                    } else {
                        for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                            if (!tr1_var61(tr1_var640, tr1_var624)) {
                                tr1_var626 = false;
                                break;
                            }
                            var tr1_var643: Int = tr1_var623 - tr1_var619;
                            tr1_var623 = tr1_var643;
                            if (tr1_var643 < 0) {
                                tr1_var624 += tr1_var625;
                                tr1_var623 += tr1_var614;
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
        var value9: Float;
        var left: Int;
        var pf: Platform;
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        var value: Float = cast(inf2.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (value < 0.0 ? -value : value)) * 5.0;
            if (this.get_pf() == null) {
                value9 = 0.0;
            } else {
                var value10: Float = this.cx + this.xr;
                if (n == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value9 = hxd.Math.abs((value10 - left : Float));
            }
            if (value2 < value9) {
                this.bump(value, 0.0, true);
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
        var tr2_var9: level.LevelMap;
        var tr2_var129: level.LevelMap;
        var tr2_var16: level.LevelMap;
        var tr2_var215: level.LevelMap;
        var tr2_var41: level.LevelTypes.SpotFlags;
        var tr2_var231: level.LevelMap;
        var tr2_var35: level.LevelMap;
        var tr2_var322: level.LevelMap;
        var tr2_var332: level.LevelTypes.SpotFlags;
        var tr2_var354: Int;
        var tr2_var364: level.LevelMap;
        var tr2_var397: level.LevelMap;
        var tr2_var451: level.LevelMap;
        var tr2_var461: level.LevelTypes.SpotFlags;
        var tr2_var480: level.LevelMap;
        var tr2_var516: level.LevelMap;
        var tr2_var573: level.LevelMap;
        var tr2_var584: level.LevelTypes.SpotFlags;
        var tr2_var615: Int;
        var tr2_rtFlag0:Bool = false;
        var tr2_rtLimit0:Null<Int> = null;
        var tr2_rtOwner0:Entity = this;
        var tr2_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr2_var9 = null;
            } else {
                tr2_var9 = this._level.map;
            }
            var tr2_eCx: Int = inf.cx;
            var tr2_eCy: Int = inf.cy;
            tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
        } else {
            tr2_var13 = false;
        }
        if (tr2_var13) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr2_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr2_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr2_rtLimit0 != null) {
                var tr2_var127: Int = tr2_var95;
                var tr2_var29: Int = tr2_var106;
                var tr2_var30: Int = tr2_var115;
                var tr2_var31: Int = tr2_var126;
                if ((this : Entity)._level == null) {
                    tr2_var129 = null;
                } else {
                    tr2_var129 = (this : Entity)._level.map;
                }
                var tr2_var37: Bool;
                if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                    if (tr2_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr2_var16 = null;
                        } else {
                            tr2_var16 = (this : Entity)._level.map;
                        }
                        if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                            if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                    var tr2_rtIndex = tr2_var106 - 1;
                                    tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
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
                        tr2_var215 = null;
                    } else {
                        tr2_var215 = (this : Entity)._level.map;
                    }
                    var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                    var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                    if (tr2_var220 >= tr2_var215.fastSpots.length) {
                        tr2_var40 = false;
                    } else {
                        tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                        if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                    }
                } else {
                    tr2_var40 = true;
                }
                var tr2_var341: Bool;
                if (tr2_var40) {
                    if ((this : Entity)._level == null) {
                        tr2_var231 = null;
                    } else {
                        tr2_var231 = (this : Entity)._level.map;
                    }
                    var tr2_var44: Bool;
                    if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr2_var35 = null;
                            } else {
                                tr2_var35 = (this : Entity)._level.map;
                            }
                            if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                    if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                        var tr2_rtIndex = tr2_var126 - 1;
                                        tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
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
                            tr2_var322 = null;
                        } else {
                            tr2_var322 = (this : Entity)._level.map;
                        }
                        var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                        var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                        if (tr2_var327 >= tr2_var322.fastSpots.length) {
                            tr2_var45 = false;
                        } else {
                            tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                            if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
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
                    var tr2_var344: Int = tr2_var126 - tr2_var106;
                    var tr2_var345: Int = tr2_var115 - tr2_var95;
                    var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                    var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                    var tr2_var350: Bool = tr2_var347 > tr2_var349;
                    if (tr2_var350) {
                        tr2_var127 = tr2_var106;
                        tr2_var29 = tr2_var95;
                        tr2_var30 = tr2_var126;
                        tr2_var31 = tr2_var115;
                    }
                    if (tr2_var30 < tr2_var127) {
                        var tr2_var351: Int = tr2_var127;
                        tr2_var127 = tr2_var30;
                        tr2_var30 = tr2_var351;
                        var tr2_var352: Int = tr2_var29;
                        tr2_var29 = tr2_var31;
                        tr2_var31 = tr2_var352;
                    }
                    var tr2_var353: Int = tr2_var30 - tr2_var127;
                    var tr2_var354: Int = tr2_var31 - tr2_var29;
                    var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                    var tr2_var356: Int = Math.floor(tr2_var356T);
                    var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                    var tr2_var49: Int = tr2_var29;
                    var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                    var tr2_var361: Bool = true;
                    if (tr2_var350) {
                        for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var364 = null;
                            } else {
                                tr2_var364 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var58: Bool;
                            if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var397 = null;
                                    } else {
                                        tr2_var397 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                        if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                            if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                var tr2_rtIndex = tr2_var362 - 1;
                                                tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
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
                                    tr2_var451 = null;
                                } else {
                                    tr2_var451 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                    tr2_var60 = false;
                                } else {
                                    tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                    if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                }
                            } else {
                                tr2_var60 = true;
                            }
                            if (!tr2_var60) {
                                tr2_var361 = false;
                                break;
                            }
                            var tr2_var471: Int = tr2_var360 - tr2_var356;
                            tr2_var360 = tr2_var471;
                            if (tr2_var471 < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += tr2_var353;
                            }
                        }
                    } else {
                        for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var480 = null;
                            } else {
                                tr2_var480 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var571: Bool;
                            if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        tr2_var516 = null;
                                    } else {
                                        tr2_var516 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                        if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                            if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                var tr2_rtIndex = tr2_var49 - 1;
                                                tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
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
                                    tr2_var573 = null;
                                } else {
                                    tr2_var573 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                    tr2_var581 = false;
                                } else {
                                    tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                    if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                }
                            } else {
                                tr2_var581 = true;
                            }
                            if (!tr2_var581) {
                                tr2_var361 = false;
                                break;
                            }
                            var tr2_var594: Int = tr2_var360 - tr2_var356;
                            tr2_var360 = tr2_var594;
                            if (tr2_var594 < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += tr2_var353;
                            }
                        }
                    }
                    tr0_var361_2 = tr2_var361;
                }
            } else {
                var tr2_var598: Int = tr2_var95;
                var tr2_var599: Int = tr2_var106;
                var tr2_var600: Int = tr2_var115;
                var tr2_var601: Int = tr2_var126;
                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                    tr0_var361_2 = false;
                } else {
                    var tr2_var605: Int = tr2_var126 - tr2_var106;
                    var tr2_var606: Int = tr2_var115 - tr2_var95;
                    var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                    var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                    var tr2_var611: Bool = tr2_var608 > tr2_var610;
                    if (tr2_var611) {
                        tr2_var598 = tr2_var106;
                        tr2_var599 = tr2_var95;
                        tr2_var600 = tr2_var126;
                        tr2_var601 = tr2_var115;
                    }
                    if (tr2_var600 < tr2_var598) {
                        var tr2_var612: Int = tr2_var598;
                        tr2_var598 = tr2_var600;
                        tr2_var600 = tr2_var612;
                        var tr2_var613: Int = tr2_var599;
                        tr2_var599 = tr2_var601;
                        tr2_var601 = tr2_var613;
                    }
                    var tr2_var614: Int = tr2_var600 - tr2_var598;
                    var tr2_var615: Int = tr2_var601 - tr2_var599;
                    var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                    var tr2_var619: Int = Math.floor(tr2_var619T);
                    var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                    var tr2_var624: Int = tr2_var599;
                    var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                    var tr2_var626: Bool = true;
                    if (tr2_var611) {
                        for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var624, tr2_var630)) {
                                tr2_var626 = false;
                                break;
                            }
                            var tr2_var633: Int = tr2_var623 - tr2_var619;
                            tr2_var623 = tr2_var633;
                            if (tr2_var633 < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += tr2_var614;
                            }
                        }
                    } else {
                        for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var640, tr2_var624)) {
                                tr2_var626 = false;
                                break;
                            }
                            var tr2_var643: Int = tr2_var623 - tr2_var619;
                            tr2_var623 = tr2_var643;
                            if (tr2_var643 < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += tr2_var614;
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
        var value6: Float;
        var left2: Int;
        var pf: Platform;
        var d: Int;
        atk3.playHitSfx(null, null);
        var value4: Float = cast(inf3.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var n55: Int = (value4 > 0.0 ? 1 : -1);
            var n: Float = 0.5 + (this.dx + this.bdx + (value4 < 0.0 ? -value4 : value4)) * 5.0;
            if (this.get_pf() == null) {
                value6 = 0.0;
            } else {
                var value5: Float = this.cx + this.xr;
                if (n55 == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                value6 = hxd.Math.abs((value5 - left2 : Float));
            }
            if (n < value6) {
                this.bump(value4, 0.0, true);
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
        var tr3_var9: level.LevelMap;
        var tr3_var129: level.LevelMap;
        var tr3_var16: level.LevelMap;
        var tr3_var215: level.LevelMap;
        var tr3_var41: level.LevelTypes.SpotFlags;
        var tr3_var231: level.LevelMap;
        var tr3_var35: level.LevelMap;
        var tr3_var322: level.LevelMap;
        var tr3_var332: level.LevelTypes.SpotFlags;
        var tr3_var354: Int;
        var tr3_var364: level.LevelMap;
        var tr3_var397: level.LevelMap;
        var tr3_var451: level.LevelMap;
        var tr3_var461: level.LevelTypes.SpotFlags;
        var tr3_var480: level.LevelMap;
        var tr3_var516: level.LevelMap;
        var tr3_var573: level.LevelMap;
        var tr3_var584: level.LevelTypes.SpotFlags;
        var tr3_var615: Int;
        var tr3_rtFlag0:Bool = false;
        var tr3_rtLimit0:Null<Int> = null;
        var tr3_rtOwner0:Entity = this;
        var tr3_var13: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                tr3_var9 = null;
            } else {
                tr3_var9 = this._level.map;
            }
            var tr3_eCx: Int = inf.cx;
            var tr3_eCy: Int = inf.cy;
            tr3_var13 = tr3_var9.hasColl(tr3_eCx, tr3_eCy);
        } else {
            tr3_var13 = false;
        }
        if (tr3_var13) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var tr3_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var tr3_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var tr3_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var tr3_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr3_rtLimit0 != null) {
                var tr3_var127: Int = tr3_var95;
                var tr3_var29: Int = tr3_var106;
                var tr3_var30: Int = tr3_var115;
                var tr3_var31: Int = tr3_var126;
                if ((this : Entity)._level == null) {
                    tr3_var129 = null;
                } else {
                    tr3_var129 = (this : Entity)._level.map;
                }
                var tr3_var37: Bool;
                if (!(tr3_var95 >= 0 && tr3_var95 < tr3_var129.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var129.hei) || tr3_var129.hasColl(tr3_var95, tr3_var106) && tr3_var129.collisions[tr3_var95 + tr3_var106 * tr3_var129.wid] & 4 == 0) {
                    if (tr3_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            tr3_var16 = null;
                        } else {
                            tr3_var16 = (this : Entity)._level.map;
                        }
                        if (tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var16.hei) {
                            if (tr3_var16.collisions[tr3_var95 + tr3_var106 * tr3_var16.wid] & 8 != 0) {
                                if (tr3_var16.hasColl(tr3_var95, tr3_var106 + 1)) {
                                    var tr3_rtIndex = tr3_var106 - 1;
                                    tr3_var37 = tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var16.hei && tr3_var16.collisions[tr3_var95 + (tr3_rtIndex) * tr3_var16.wid] & 512 != 0;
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
                        tr3_var215 = null;
                    } else {
                        tr3_var215 = (this : Entity)._level.map;
                    }
                    var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                    var tr3_var220: Int = tr3_var95 + tr3_var106 * tr3_var215.wid;
                    if (tr3_var220 >= tr3_var215.fastSpots.length) {
                        tr3_var40 = false;
                    } else {
                        tr3_var41 = tr3_var215.fastSpots[tr3_var220];
                        if (tr3_var41 != null && (tr3_var217 > 31 ? tr3_var41.high : tr3_var41.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                    }
                } else {
                    tr3_var40 = true;
                }
                var tr3_var341: Bool;
                if (tr3_var40) {
                    if ((this : Entity)._level == null) {
                        tr3_var231 = null;
                    } else {
                        tr3_var231 = (this : Entity)._level.map;
                    }
                    var tr3_var44: Bool;
                    if (!(tr3_var115 >= 0 && tr3_var115 < tr3_var231.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var231.hei) || tr3_var231.hasColl(tr3_var115, tr3_var126) && tr3_var231.collisions[tr3_var115 + tr3_var126 * tr3_var231.wid] & 4 == 0) {
                        if (tr3_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                tr3_var35 = null;
                            } else {
                                tr3_var35 = (this : Entity)._level.map;
                            }
                            if (tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var35.hei) {
                                if (tr3_var35.collisions[tr3_var115 + tr3_var126 * tr3_var35.wid] & 8 != 0) {
                                    if (tr3_var35.hasColl(tr3_var115, tr3_var126 + 1)) {
                                        var tr3_rtIndex = tr3_var126 - 1;
                                        tr3_var44 = tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var35.hei && tr3_var35.collisions[tr3_var115 + (tr3_rtIndex) * tr3_var35.wid] & 512 != 0;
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
                            tr3_var322 = null;
                        } else {
                            tr3_var322 = (this : Entity)._level.map;
                        }
                        var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                        var tr3_var327: Int = tr3_var115 + tr3_var126 * tr3_var322.wid;
                        if (tr3_var327 >= tr3_var322.fastSpots.length) {
                            tr3_var45 = false;
                        } else {
                            tr3_var332 = tr3_var322.fastSpots[tr3_var327];
                            if (tr3_var332 != null && (tr3_var324 > 31 ? tr3_var332.high : tr3_var332.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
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
                    var tr3_var344: Int = tr3_var126 - tr3_var106;
                    var tr3_var345: Int = tr3_var115 - tr3_var95;
                    var tr3_var347: Int = (tr3_var344 < 0 ? -tr3_var344 : tr3_var344);
                    var tr3_var349: Int = (tr3_var345 < 0 ? -tr3_var345 : tr3_var345);
                    var tr3_var350: Bool = tr3_var347 > tr3_var349;
                    if (tr3_var350) {
                        tr3_var127 = tr3_var106;
                        tr3_var29 = tr3_var95;
                        tr3_var30 = tr3_var126;
                        tr3_var31 = tr3_var115;
                    }
                    if (tr3_var30 < tr3_var127) {
                        var tr3_var351: Int = tr3_var127;
                        tr3_var127 = tr3_var30;
                        tr3_var30 = tr3_var351;
                        var tr3_var352: Int = tr3_var29;
                        tr3_var29 = tr3_var31;
                        tr3_var31 = tr3_var352;
                    }
                    var tr3_var353: Int = tr3_var30 - tr3_var127;
                    var tr3_var354: Int = tr3_var31 - tr3_var29;
                    var tr3_var356T: Int = (tr3_var354 < 0 ? -tr3_var354 : tr3_var354);
                    var tr3_var356: Int = Math.floor(tr3_var356T);
                    var tr3_var360: Int = Math.floor(tr3_var353 / 2.0);
                    var tr3_var49: Int = tr3_var29;
                    var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                    var tr3_var361: Bool = true;
                    if (tr3_var350) {
                        for (tr3_var362 in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                tr3_var364 = null;
                            } else {
                                tr3_var364 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var58: Bool;
                            if (!(tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei) || (tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei ? tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 1 != 0 : true) && tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        tr3_var397 = null;
                                    } else {
                                        tr3_var397 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var397.hei) {
                                        if (tr3_var397.collisions[tr3_var49 + tr3_var362 * tr3_var397.wid] & 8 != 0) {
                                            if (tr3_var397.hasColl(tr3_var49, tr3_var362 + 1)) {
                                                var tr3_rtIndex = tr3_var362 - 1;
                                                tr3_var58 = tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var397.hei && tr3_var397.collisions[tr3_var49 + (tr3_rtIndex) * tr3_var397.wid] & 512 != 0;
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
                                    tr3_var451 = null;
                                } else {
                                    tr3_var451 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                var tr3_var456: Int = tr3_var49 + tr3_var362 * tr3_var451.wid;
                                if (tr3_var456 >= tr3_var451.fastSpots.length) {
                                    tr3_var60 = false;
                                } else {
                                    tr3_var461 = tr3_var451.fastSpots[tr3_var456];
                                    if (tr3_var461 != null && (tr3_var453 > 31 ? tr3_var461.high : tr3_var461.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                }
                            } else {
                                tr3_var60 = true;
                            }
                            if (!tr3_var60) {
                                tr3_var361 = false;
                                break;
                            }
                            var tr3_var471: Int = tr3_var360 - tr3_var356;
                            tr3_var360 = tr3_var471;
                            if (tr3_var471 < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += tr3_var353;
                            }
                        }
                    } else {
                        for (tr3_var478 in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                tr3_var480 = null;
                            } else {
                                tr3_var480 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var571: Bool;
                            if (!(tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei) || (tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei ? tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 1 != 0 : true) && tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        tr3_var516 = null;
                                    } else {
                                        tr3_var516 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var516.hei) {
                                        if (tr3_var516.collisions[tr3_var478 + tr3_var49 * tr3_var516.wid] & 8 != 0) {
                                            if (tr3_var516.hasColl(tr3_var478, tr3_var49 + 1)) {
                                                var tr3_rtIndex = tr3_var49 - 1;
                                                tr3_var571 = tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var516.hei && tr3_var516.collisions[tr3_var478 + (tr3_rtIndex) * tr3_var516.wid] & 512 != 0;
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
                                    tr3_var573 = null;
                                } else {
                                    tr3_var573 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                var tr3_var578: Int = tr3_var478 + tr3_var49 * tr3_var573.wid;
                                if (tr3_var578 >= tr3_var573.fastSpots.length) {
                                    tr3_var581 = false;
                                } else {
                                    tr3_var584 = tr3_var573.fastSpots[tr3_var578];
                                    if (tr3_var584 != null && (tr3_var575 > 31 ? tr3_var584.high : tr3_var584.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                }
                            } else {
                                tr3_var581 = true;
                            }
                            if (!tr3_var581) {
                                tr3_var361 = false;
                                break;
                            }
                            var tr3_var594: Int = tr3_var360 - tr3_var356;
                            tr3_var360 = tr3_var594;
                            if (tr3_var594 < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += tr3_var353;
                            }
                        }
                    }
                    tr0_var361_2 = tr3_var361;
                }
            } else {
                var tr3_var598: Int = tr3_var95;
                var tr3_var599: Int = tr3_var106;
                var tr3_var600: Int = tr3_var115;
                var tr3_var601: Int = tr3_var126;
                var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                    tr0_var361_2 = false;
                } else {
                    var tr3_var605: Int = tr3_var126 - tr3_var106;
                    var tr3_var606: Int = tr3_var115 - tr3_var95;
                    var tr3_var608: Int = (tr3_var605 < 0 ? -tr3_var605 : tr3_var605);
                    var tr3_var610: Int = (tr3_var606 < 0 ? -tr3_var606 : tr3_var606);
                    var tr3_var611: Bool = tr3_var608 > tr3_var610;
                    if (tr3_var611) {
                        tr3_var598 = tr3_var106;
                        tr3_var599 = tr3_var95;
                        tr3_var600 = tr3_var126;
                        tr3_var601 = tr3_var115;
                    }
                    if (tr3_var600 < tr3_var598) {
                        var tr3_var612: Int = tr3_var598;
                        tr3_var598 = tr3_var600;
                        tr3_var600 = tr3_var612;
                        var tr3_var613: Int = tr3_var599;
                        tr3_var599 = tr3_var601;
                        tr3_var601 = tr3_var613;
                    }
                    var tr3_var614: Int = tr3_var600 - tr3_var598;
                    var tr3_var615: Int = tr3_var601 - tr3_var599;
                    var tr3_var619T: Int = (tr3_var615 < 0 ? -tr3_var615 : tr3_var615);
                    var tr3_var619: Int = Math.floor(tr3_var619T);
                    var tr3_var623: Int = Math.floor(tr3_var614 / 2.0);
                    var tr3_var624: Int = tr3_var599;
                    var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                    var tr3_var626: Bool = true;
                    if (tr3_var611) {
                        for (tr3_var630 in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var624, tr3_var630)) {
                                tr3_var626 = false;
                                break;
                            }
                            var tr3_var633: Int = tr3_var623 - tr3_var619;
                            tr3_var623 = tr3_var633;
                            if (tr3_var633 < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += tr3_var614;
                            }
                        }
                    } else {
                        for (tr3_var640 in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var640, tr3_var624)) {
                                tr3_var626 = false;
                                break;
                            }
                            var tr3_var643: Int = tr3_var623 - tr3_var619;
                            tr3_var623 = tr3_var643;
                            if (tr3_var643 < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += tr3_var614;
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
        var value9: en.mob.Earthquaker;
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
            var n: Int = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F0;
            if ((n < 0 ? -n : n) > 1) {
                var n2: Int;
                n2 = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F1;
                flag = (n2 < 0 ? -n2 : n2) <= 1;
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
            var value: Float;
            value = (x + (0.3 + Math.random() * 0.5)) * 24.0;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            b.initOrigin(value, levelMap.getCeilY(x, this.fallCy, null, null) * 24);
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
            var value4: Float;
            value4 = value3 - b.hei * 0.5;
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
            fx2.wallFragmentExplosion(value2 * 24.0, value4, value5 * 24.0 - b.hei * 0.5 - 15.0, b.color);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 || this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F1)) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            var value5: Float = 1.0 - value / 20.0;
            var int: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
            this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 ? 2.1 : 1.1), (this.cy + this.yr) * 24.0, false);
            this._level.viewport.bumpAng(-1.57, int);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_turret_heavy.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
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
