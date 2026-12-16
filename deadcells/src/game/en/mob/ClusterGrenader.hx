// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_12687;
import tool.Cooldown.__ClosureCtx_12692;
class ClusterGrenader extends en.Mob {
    public static var __eclids: Array<Int> = [24300, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.ClusterGrenader);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "ClusterGrenader", dmgTier, lifeTier);
        this.radius = 19.200000000000003;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ClusterGrenader {
        var e: en.mob.ClusterGrenader = new en.mob.ClusterGrenader(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/grenadierCluster.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/grenadierCluster_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var33: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var33;
        spr2.posChanged = true;
        spr2.scaleY = var33;
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, cast 2, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var maxRange: Int = Std.int(cast 11);
        var var4: Array<Int> = ([] : Array<Int>);
        var var7: Array<Int> = ([] : Array<Int>);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var7[0] = -1;
        var4[0] = -1;
        var tLocked: Array<Bool> = [false];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("mainGrenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(maxRange, 3.0, null, null, null);
        atk.addAboveRect(12.0, 6.0, cast 7, true);
        atk.canUse = function(): Bool {
        var var2: LevelMap;
        var var23: LevelMap;
        var arg0Cx: Int;
        var var25: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var var48: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var59: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.map;
                }
                arg0Cx = this.cx;
                var25 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var23.wid || var25 < 0 || var25 >= var23.hei || var23.collisions[arg0Cx + var25 * var23.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    if (arg0Yr >= var8.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        return true;
                    }
                }
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                } else {
                    return false;
                }
                arg0Cx2 = this.cx;
                arg0Cy = this.cy;
                if (arg0Cx2 >= 0 && arg0Cx2 < var48.wid && arg0Cy >= 0 && arg0Cy < var48.hei) {
                    var59 = var48.collisions[arg0Cx2 + arg0Cy * var48.wid];
                } else {
                    return false;
                }
                return var59 & 512 != 0;
            }
        }
        return false;
    };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        var var7_: Array<Dynamic> = tLocked;
        var7_[0] = false;
        var aTargetCy: Int = this.aTarget.cy;
        var var15: Array<Int> = var7;
        var15[0] = this.aTarget.cx;
        var var35: Array<Int> = var4;
        var35[0] = aTargetCy;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = function(__lam0: Float): Void { __anon_27683(__ClosureCtx_12687.Ctx(tLocked, atk, this, var7, var4), __lam0); };
        atk.dynOnAnnounce = () -> {
        var var1: Array<Dynamic> = tLocked;
        var1[0] = true;
        var var31: Int = (((var7[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var31) {
            this.onDirChange(var31);
        }
        this.dir = var31;
        return;
    };
        atk.dynOnAttackAnim = function(): Void { __anon_27685(__ClosureCtx_12692.Ctx(atk, this)); };
        atk.dynOnExecute = (this_) -> {
        var var83: Float;
        var a: Float;
        var pivot2: SpritePivot;
        var var42: LibGroup;
        var var265: LibGroup;
        var var47: FrameData;
        var cdInst3: tool.Cooldown.CdInst;
        var cx4: Null<Float> = (this.cx : Float);
        var cy3: Null<Float> = (this.cy : Float);
        if (null != null) {
            var var69: Float = var7[0];
            var var12: Float = var4[0];
            var cx5: Float = null.cx;
            var cy4: Float = null.cy;
            var83 = Math.sqrt((var69 - cx5) * (var69 - cx5) + (var12 - cy4) * (var12 - cy4));
        } else {
            var var91: Float = var7[0];
            var var99: Float = var4[0];
            var var100: Float = cast(cx4, Float);
            var var101: Float = cast(cy3, Float);
            var83 = Math.sqrt((var91 - var100) * (var91 - var100) + (var99 - var101) * (var99 - var101));
        }
        if (var83 <= 2.0) {
            a = Math.atan2(var4[0] - this.cy, var7[0] - this.cx);
            var var138: Float = this.cx + Math.cos(a) * 3.0;
            var var144: Int = Std.int((var138 > 0.0 ? var138 + 0.5 : (var138 < 0.0 ? var138 - 0.5 : 0.0)));
            var var151: Float = this.cy + Math.sin(a) * 3.0;
            var var157: Int = Std.int((var151 > 0.0 ? var151 + 0.5 : (var151 < 0.0 ? var151 - 0.5 : 0.0)));
            var var158: Array<Int> = var7;
            var158[0] = var144;
            var var162: Array<Int> = var4;
            var162[0] = var157;
        }
        var canonAng: Float = (this.dir == 1 ? -1.0 : -2.14);
        a = Math.atan2((var4[0] + 0.5) * 24.0 - this.get_shootY(), (var7[0] + 0.5) * 24.0 - this.get_shootX());
        var var202: Float = a;
        while (var202 < -3.141592653589793) {
            var202 += 6.283185307179586;
        }
        while (var202 > 3.141592653589793) {
            var202 -= 6.283185307179586;
        }
        var var210: Float = canonAng;
        while (var210 < -3.141592653589793) {
            var210 += 6.283185307179586;
        }
        while (var210 > 3.141592653589793) {
            var210 -= 6.283185307179586;
        }
        var var216: Float = var202 - var210;
        while (var216 < -3.141592653589793) {
            var216 += 6.283185307179586;
        }
        while (var216 > 3.141592653589793) {
            var216 -= 6.283185307179586;
        }
        a = (var216 > 0.2 ? canonAng + 0.2 : (var216 < -0.2 ? canonAng - 0.2 : a));
        this._level.fx.canon(this.get_shootX(), this.get_shootY(), a);
        FlashLight.create(this._level, this.get_shootX(), this.get_shootY(), 14751763, 96.0, cast 2, 0.1, null);
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gSpr: HSprite = g.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (gSpr.allocated && gSpr.lib != null) {
                gSpr.lib.removeChild(gSpr);
            }
            gSpr.lib = null;
            if (gSpr.allocated) {
                gSpr.lib.addChild(gSpr);
            }
            if (gSpr.pivot.isUndefined) {
                pivot2 = gSpr.pivot;
                pivot2.centerFactorX = gSpr.lib.defaultCenterX;
                pivot2.centerFactorY = gSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (gSpr.groupName != "cannonball") {
            gSpr.groupName = "cannonball";
        }
        if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
            var lib3: SpriteLib = gSpr.lib;
            var groupName2: String = gSpr.groupName;
            if (groupName2 == null) {
                var42 = lib3.currentGroup;
            } else {
                var42 = lib3.groups.get(groupName2);
            }
            gSpr.group = var42;
            var lib2: SpriteLib = gSpr.lib;
            var groupName3: String = gSpr.groupName;
            if (groupName3 == null) {
                var265 = lib2.currentGroup;
            } else {
                var265 = lib2.groups.get(groupName3);
            }
            if (var265 == null) {
                var47 = null;
            } else {
                var47 = var265.frames[0];
            }
            gSpr.frameData = var47;
            if (gSpr.frameData == null) {
                throw 'Unknown frame: ${gSpr.groupName}(${0})';
            }
            if (gSpr.rawTile == null) {
                gSpr.rawTile = gSpr.lib.pages[gSpr.frameData.page].clone();
            } else {
                gSpr.rawTile.setTexture(gSpr.lib.pages[gSpr.frameData.page].innerTex);
            }
            if (gSpr.lastPage != gSpr.frameData.page && gSpr.onPageChange != null) {
                gSpr.onPageChange();
            }
            gSpr.lastPage = gSpr.frameData.page;
            gSpr.setFrame(0);
        } else {
            gSpr.setEmptyTexture();
        }
        var gCd3: tool.Cooldown = g.cd;
        var var310: Float = Math.ffloor(99999.0 * g.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = gCd3.fastCheck.get(369098752);
        if (get4 == null || !(var310 < get4.frames) || !false) {
            if (var310 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    gCd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    gCd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var310;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(369098752, var310);
                    gCd3.fastCheck.set(369098752, cdInst3);
                    gCd3.cdList.push(cdInst3);
                }
            }
        }
        g.throwUsingFakePhysics(var7[0], var4[0]);
        g.onFixedUpdate = () -> {
        var var4_: LevelMap;
        var var44: LevelMap;
        var cx2: Int;
        var var49: Int;
        var yr2: Float;
        var var10: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var15: Float;
        var dy2: Float;
        var var83: LevelMap;
        var var87: Int;
        var var89: Int;
        var var20: Bool;
        var cd2: tool.Cooldown;
        var var113: Float;
        var var29: Bool;
        var var118: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var134: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        if (g._level != null) {
            if (g._level == null) {
                var4_ = null;
            } else {
                var4_ = g._level.map;
            }
            if (var4_ != null) {
                if (g._level == null) {
                    var44 = null;
                } else {
                    var44 = g._level.map;
                }
                cx2 = g.cx;
                var49 = g.cy + 1;
                if (cx2 < 0 || cx2 >= var44.wid || var49 < 0 || var49 >= var44.hei || var44.collisions[cx2 + var49 * var44.wid] & 1 != 0) {
                    yr2 = g.yr;
                    if (g._level == null) {
                        var10 = null;
                    } else {
                        var10 = g._level.map;
                    }
                    cx3 = g.cx;
                    cy2 = g.cy;
                    var15 = g.xr;
                    var15 = var10.getGroundYr(cx3, cy2, var15, g.yr);
                    if (yr2 >= var15) {
                        dy2 = g.dy;
                        if (dy2 != 0.0) {
                            if (!g.ignoreSlopes && Math.abs(g.dy) < 0.1) {
                                if (g._level == null) {
                                    var83 = null;
                                } else {
                                    var83 = g._level.map;
                                }
                                var87 = g.cx;
                                var89 = g.cy;
                                var20 = var87 >= 0 && var87 < var83.wid && var89 >= 0 && var89 < var83.hei && var83.collisions[var87 + var89 * var83.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        } else {
                            var20 = true;
                        }
                    } else {
                        if (!g.ignoreSlopes && Math.abs(g.dy) < 0.1) {
                            if (g._level == null) {
                                var83 = null;
                            } else {
                                var83 = g._level.map;
                            }
                            var87 = g.cx;
                            var89 = g.cy;
                            var20 = var87 >= 0 && var87 < var83.wid && var89 >= 0 && var89 < var83.hei && var83.collisions[var87 + var89 * var83.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!g.ignoreSlopes && Math.abs(g.dy) < 0.1) {
                        if (g._level == null) {
                            var83 = null;
                        } else {
                            var83 = g._level.map;
                        }
                        var87 = g.cx;
                        var89 = g.cy;
                        var20 = var87 >= 0 && var87 < var83.wid && var89 >= 0 && var89 < var83.hei && var83.collisions[var87 + var89 * var83.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            var dy3: Float = g.dy;
            if (dy3 == 0.0) {
                cd2 = g.cd;
                var113 = (cast(inf.props.triggerDelay, Float) + 1.0) * g.cd.baseFps;
                if (cd2.fastCheck.exists(-2090860544)) {
                    var29 = true;
                } else {
                    var118 = Math.ffloor(var113 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-2090860544);
                    if (get2 == null || !(var118 < get2.frames) || !false) {
                        if (var118 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var118;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-2090860544, var118);
                                cd2.fastCheck.set(-2090860544, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var29 = false;
                }
                var134 = !var29;
            } else {
                var134 = false;
            }
        } else {
            var134 = false;
        }
        if (var134) {
            var cd3: tool.Cooldown = g.cd;
            var var153: Float = Math.ffloor(cast(inf.props.triggerDelay, Float) * (this.elite ? 0.8 : 1.0) * g.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(369098752);
            if (get3 == null || !(var153 < get3.frames) || !false) {
                if (var153 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var153;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(369098752, var153);
                        cd3.fastCheck.set(369098752, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        return;
        };
        g.onTrigger = () -> {
        var g_: en.gr.EnemyGrenadeSub;
        var propsTriggerDelay: Null<Float>;
        var var35: Float;
        var gCd: tool.Cooldown;
        var var39: Float;
        var gCd2: tool.Cooldown;
        var var45: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var63: Float;
        var var68: Float;
        this.explosion(inf, g, 0.75);
        var cInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.getOldSkillInfos("subGrenade");
        var propsCount: Null<Int> = cInf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            g_ = new en.gr.EnemyGrenadeSub(g);
            g_.init();
            g_.parent = this;
            propsTriggerDelay = cInf.props.triggerDelay;
            var35 = 0.15 + Math.random() * 0.1;
            gCd = g_.cd;
            var39 = cast(propsTriggerDelay, Float) + i * var35;
            gCd2 = g_.cd;
            var45 = Math.ffloor(var39 * g_.cd.baseFps * 1000.0) / 1000.0;
            fastCheck2 = gCd.fastCheck;
            get2 = gCd.fastCheck.get(369098752);
            if (get2 == null || !(var45 < get2.frames) || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        gCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        gCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(369098752, var45);
                        gCd.fastCheck.set(369098752, cdInst);
                        gCd.cdList.push(cdInst);
                    }
                }
            }
            var63 = 0.1 + Math.random() * 0.04999999999999999;
            var68 = 0.3 + Math.random() * 0.10000000000000003;
            g_.throwFree((i % 2 == 0 ? -1 : 1) * (i + 1) * var63, -var68);
            g_.onTrigger = () -> this.explosion(cInf, g_, 0.33);
        }
        return;
        };
        return;
    };
        atk.dynNeedFacing = function(): Bool {
        var var16: Float;
        var var4: Float = this.aTarget.cy - this.cy;
        if ((var4 < 0.0 ? -var4 : var4) >= 2.0) {
            var var15: Float = this.cx - this.aTarget.cx;
            var16 = (var15 < 0.0 ? -var15 : var15);
        } else {
            return false;
        }
        return var16 >= 2.0;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {};
        s.dynOnExecute = (inf) -> {
        var var16: Int;
        var cdInst: tool.Cooldown.CdInst;
        s.playReleaseSfx(null, null, false, 0.0, null);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget2: Entity = this.aTarget;
        var propsDistance: Float = cast(inf1.props.distance, Float);
        if (aTarget2 == null) {
            var16 = this.dir;
        } else {
            var var36: Float = this.cx + this.xr;
            var16 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var36 * 24.0 ? -1 : 1);
        }
        mvWalk.hJump(propsDistance * -var16, 0.75, 1.5, false);
        var cd2: tool.Cooldown = this.cd;
        var var59: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(562036736);
        if (get2 == null || !(var59 < get2.frames) || !false) {
            if (var59 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var59;
                } else {
                    cdInst = new tool.Cooldown.CdInst(562036736, var59);
                    cd2.fastCheck.set(562036736, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        return;
    };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 20;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 56.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function inDetectArea(e: Entity): Bool {
        var oldSkill: OldSkill;
        var var9: Room;
        var var11: LevelMap;
        var var30: Room;
        var var32: LevelMap;
        var var38: Int;
        var var40: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var48: Int;
        var var53: Int;
        var var55: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var67: Int;
        var var72: Room;
        var var74: LevelMap;
        var var21: Room;
        var var80: LevelMap;
        if (!super.inDetectArea(e)) {
            oldSkill = super.getOldSkill("mainGrenade");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "mainGrenade";
            }
        } else {
            return true;
        }
        if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) != null) {
            if (this._level == null) {
                var9 = null;
            } else {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var9 = var11.getRoomAt(this.cx, this.cy);
            }
        } else {
            return false;
        }
        if (var9 != null) {
            if (e._level == null) {
                var30 = null;
            } else {
                if (e._level == null) {
                    var32 = null;
                } else {
                    var32 = e._level.map;
                }
                var30 = var32.getRoomAt(e.cx, e.cy);
            }
            if (var30 != null) {
                if (this._level == null) {
                    var38 = -1;
                } else {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    if (cx2 >= 0 && cx2 < var40.wid && cy2 >= 0 && cy2 < var40.hei) {
                        var48 = var40.cellToRoom[cx2 + cy2 * var40.wid];
                    } else {
                        var48 = -1;
                    }
                    var38 = var48;
                }
                if (e._level == null) {
                    var53 = -1;
                } else {
                    if (e._level == null) {
                        var55 = null;
                    } else {
                        var55 = e._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var55.wid && eCy >= 0 && eCy < var55.hei) {
                        var67 = var55.cellToRoom[eCx + eCy * var55.wid];
                    } else {
                        var67 = -1;
                    }
                    var53 = var67;
                }
                if (var38 != var53) {
                    if (this._level == null) {
                        var72 = null;
                    } else {
                        if (this._level == null) {
                            var74 = null;
                        } else {
                            var74 = this._level.map;
                        }
                        var72 = var74.getRoomAt(this.cx, this.cy);
                    }
                } else {
                    return true;
                }
                if (e._level == null) {
                    var21 = null;
                } else {
                    if (e._level == null) {
                        var80 = null;
                    } else {
                        var80 = e._level.map;
                    }
                    var21 = var80.getRoomAt(e.cx, e.cy);
                }
                return var72.isConnected(var21);
            }
        }
        return false;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(562036736)) {
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        }
    }

    public function explosion(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, g: en.Grenade, feedBack: Float): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var83: Float;
        var var89: Float;
        var var98: Float;
        var var104: Float;
        var var112: Float;
        var var28: Bool;
        var var122: Int;
        var var143: Float;
        var var46: String;
        var var41: Array<Float>;
        var var160: Float;
        var var169: Float;
        var var174: Float;
        var var187: Float;
        var var200: Float;
        var var218: Float;
        var var234: Float;
        var var242: Float;
        var var275: Float;
        var var277: Float;
        var var287: Float;
        var var300: Float;
        var var306: Float;
        var var308: Bool;
        var var328: Float;
        var var334: Float;
        var var344: Float;
        var var350: Float;
        var var360: Float;
        var r: Float = inf.radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(feedBack, feedBack, 0.5 * feedBack);
        if (this._team == null) {
            e = null;
        } else {
            var var78: tool.Team = this._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var83 = 99999.0;
                } else {
                    var89 = (g.cx + g.xr) * 24.0;
                    var98 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var104 = (e1.cx + e1.xr) * 24.0;
                    var112 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var83 = Math.sqrt((var89 - var104) * (var89 - var104) + (var98 - var112) * (var98 - var112));
                }
                var28 = var83 <= r;
            } else {
                var28 = false;
            }
            if (var28) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    if (e1 == null) {
                        var122 = g.dir;
                    } else {
                        var122 = ((e1.cx + e1.xr) * 24.0 < (g.cx + g.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(var122 * 0.3, -0.2, null);
                }
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        if (infPower == null) {
            var143 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(infPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var143 = cast(infPower, Float);
                case TBool:
                    var143 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            var143 = 0.0;
                        } else {
                            if (infPower == null) {
                                var46 = null;
                            } else {
                                var46 = Std.string(infPower);
                            }
                            var143 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                        }
                    } else {
                        var41 = infPower;
                        if (var41.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var160 = var41[0];
                                if (null == null) {
                                    var169 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var174 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var174;
                                    var169 = 0.9 + ((Std.int(var174) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var187 = var160 * var169;
                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                    var200 = Std.int((var187 > 0.0 ? var187 + 0.5 : (var187 < 0.0 ? var187 - 0.5 : 0.0)));
                                } else {
                                    var200 = var187;
                                }
                                var143 = var200;
                            } else {
                                var143 = var41[0];
                            }
                        } else {
                            if (false) {
                                var143 = (var41[0] + var41[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var218 = var41[0];
                                    var143 = var218 + Math.random() * (var41[1] - var218);
                                } else {
                                    var234 = var41[0];
                                    var242 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var242;
                                    var143 = var234 + ((Std.int(var242) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var234);
                                }
                            }
                        }
                    }
                default:
                    var143 = 0.0;
            }
        }
        if (!(0.0 >= var143) && g._level != null) {
            for (var21 in g._level.listCurrentQuadElements) {
                if (var21 == null) {
                    var275 = 99999.0;
                } else {
                    if (var21 == null) {
                        var277 = 99999.0;
                    } else {
                        var287 = g.cx + g.xr - (var21.cx + var21.xr);
                        var300 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var21.cy + var21.yr - 0.020833333333333332 * var21.hei);
                        var277 = var287 * var287 + var300 * var300;
                    }
                    var275 = Math.sqrt(var277);
                }
                if (var275 < infRadius) {
                    var306 = var143 * g.getIntensityFromDist(var21, infRadius);
                    if (var306 <= 0.0) {
                        continue;
                    }
                    var308 = true;
                    if (g.parent != null) {
                        var308 = Std.is(g.parent, en.Hero);
                    }
                    if (var308) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var306, null, var21);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var306, null, var21);
                    }
                }
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 22099) : Array<en.inter.BreakableOneWay>)) {
            if (e2 == null) {
                var328 = 99999.0;
            } else {
                var334 = (g.cx + g.xr) * 24.0;
                var344 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                var350 = (e2.cx + e2.xr) * 24.0;
                var360 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                var328 = Math.sqrt((var334 - var350) * (var334 - var350) + (var344 - var360) * (var344 - var360));
            }
            if (r >= var328 && g.cy < e2.cy) {
                e2.kill();
                var audioTmp1 = this._level.lAudio;
                var loaderTmp1 = hxd.Res.get_loader();
                audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            }
        }
    }

    public override function behaviourAi(): Void {
        var var38: Float;
        var var39: Float;
        var var46: Float;
        var var59: Float;
        var oldSkill: OldSkill;
        var var67: Bool;
        var var71: Float;
        var aTarget4: Entity;
        var var77: Float;
        var var79: Float;
        var var89: Float;
        var var102: Float;
        var aTarget5: Entity;
        var var109: Int;
        var var124: Float;
        var var128: Float;
        var var131: Int;
        var pf2: Platform;
        var var139: Float;
        var aTarget6: Entity;
        var var152: Float;
        var var154: Float;
        var var164: Float;
        var var178: Float;
        var aTarget2: Entity;
        var var185: Int;
        var var200: Float;
        var var204: Float;
        var var207: Int;
        var pf3: Platform;
        var var216: Float;
        var move2: tool.AutoMove;
        var pf4: Platform;
        var aTarget7: Entity;
        var var231: Int;
        var var245: Int;
        var pf: Platform;
        var aTargetCx: Int;
        var pf5: Platform;
        var var36: Bool;
        var aTargetCx2: Int;
        var var292: Entity;
        var var293: Int;
        var var308: Float;
        var var312: Float;
        var var315: Int;
        var var316: Platform;
        var var324: Float;
        var var328: tool.AutoMove;
        var var329: Platform;
        var var330: Entity;
        var var331: Int;
        var var345: Int;
        if (super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var safeDist: Float = (cast 11) * 0.6;
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var38 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var39 = 99999.0;
                } else {
                    var46 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var59 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var39 = var46 * var46 + var59 * var59;
                }
                var38 = Math.sqrt(var39);
            }
            if (var38 >= safeDist) {
                oldSkill = super.getOldSkill("mainGrenade");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "mainGrenade";
                }
                var67 = Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null;
            } else {
                var67 = false;
            }
            if (var67) {
                this.move.stop();
            } else {
                var71 = this.cy - this.aTarget.cy;
                if ((var71 < 0.0 ? -var71 : var71) <= 3.0) {
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        var77 = 99999.0;
                    } else {
                        if (aTarget4 == null) {
                            var79 = 99999.0;
                        } else {
                            var89 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var102 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                            var79 = var89 * var89 + var102 * var102;
                        }
                        var77 = Math.sqrt(var79);
                    }
                    if (var77 < safeDist) {
                        if (super.lookAtDelayed(this.aTarget)) {
                            aTarget5 = this.aTarget;
                            if (aTarget5 == null) {
                                var109 = this.dir;
                            } else {
                                var109 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var124 = 0.0;
                            } else {
                                var128 = this.cx + this.xr;
                                if (-var109 == -1) {
                                    var131 = super.get_pf().left;
                                } else {
                                    pf2 = super.get_pf();
                                    var131 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var139 = var128 - var131;
                                var124 = (var139 < 0.0 ? -var139 : var139);
                            }
                            if (var124 >= 2.0 && super.getOldSkill("dodge").isReady()) {
                                super.getOldSkill("dodge").prepare(null);
                            } else {
                                this.move.stop();
                            }
                        }
                    } else {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var152 = 99999.0;
                        } else {
                            if (aTarget6 == null) {
                                var154 = 99999.0;
                            } else {
                                var164 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var178 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                var154 = var164 * var164 + var178 * var178;
                            }
                            var152 = Math.sqrt(var154);
                        }
                        if ((cast 11) < var152) {
                            aTarget2 = this.aTarget;
                            if (aTarget2 == null) {
                                var185 = this.dir;
                            } else {
                                var185 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var200 = 0.0;
                            } else {
                                var204 = this.cx + this.xr;
                                if (var185 == -1) {
                                    var207 = super.get_pf().left;
                                } else {
                                    pf3 = super.get_pf();
                                    var207 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var216 = var204 - var207;
                                var200 = (var216 < 0.0 ? -var216 : var216);
                            }
                            if (var200 <= 1.0) {
                                super.lookAtDelayed(this.aTarget);
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            } else {
                                move2 = this.move;
                                pf4 = super.get_pf();
                                aTarget7 = this.aTarget;
                                if (aTarget7 == null) {
                                    var231 = this.dir;
                                } else {
                                    var231 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var231 == -1) {
                                    var245 = pf4.left;
                                } else {
                                    var245 = pf4.left + pf4.wid - 1;
                                }
                                pf = super.get_pf();
                                move2.goto(var245, pf.walkY);
                            }
                        }
                    }
                } else {
                    if (this.cx + 3 < this.aTarget.cx) {
                        aTargetCx = this.aTarget.cx;
                        pf5 = super.get_pf();
                        var36 = aTargetCx < pf5.left + pf5.wid - 1 + 3;
                    } else {
                        var36 = false;
                    }
                    if (var36) {
                        this.move.goto(this.aTarget.cx - 1, this.cy);
                    } else {
                        if (this.aTarget.cx < this.cx - 3) {
                            aTargetCx2 = this.aTarget.cx;
                            if (super.get_pf().left - 3 < aTargetCx2) {
                                this.move.goto(this.aTarget.cx + 1, this.cy);
                            } else {
                                var292 = this.aTarget;
                                if (var292 == null) {
                                    var293 = this.dir;
                                } else {
                                    var293 = ((var292.cx + var292.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (super.get_pf() == null) {
                                    var308 = 0.0;
                                } else {
                                    var312 = this.cx + this.xr;
                                    if (var293 == -1) {
                                        var315 = super.get_pf().left;
                                    } else {
                                        var316 = super.get_pf();
                                        var315 = var316.left + var316.wid - 1 + 1;
                                    }
                                    var324 = var312 - var315;
                                    var308 = (var324 < 0.0 ? -var324 : var324);
                                }
                                if (var308 > 1.0) {
                                    var328 = this.move;
                                    var329 = super.get_pf();
                                    var330 = this.aTarget;
                                    if (var330 == null) {
                                        var331 = this.dir;
                                    } else {
                                        var331 = ((var330.cx + var330.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                    }
                                    if (var331 == -1) {
                                        var345 = var329.left;
                                    } else {
                                        var345 = var329.left + var329.wid - 1;
                                    }
                                    var328.goto(var345, this.cy);
                                } else {
                                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                                }
                            }
                        } else {
                            var292 = this.aTarget;
                            if (var292 == null) {
                                var293 = this.dir;
                            } else {
                                var293 = ((var292.cx + var292.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (super.get_pf() == null) {
                                var308 = 0.0;
                            } else {
                                var312 = this.cx + this.xr;
                                if (var293 == -1) {
                                    var315 = super.get_pf().left;
                                } else {
                                    var316 = super.get_pf();
                                    var315 = var316.left + var316.wid - 1 + 1;
                                }
                                var324 = var312 - var315;
                                var308 = (var324 < 0.0 ? -var324 : var324);
                            }
                            if (var308 > 1.0) {
                                var328 = this.move;
                                var329 = super.get_pf();
                                var330 = this.aTarget;
                                if (var330 == null) {
                                    var331 = this.dir;
                                } else {
                                    var331 = ((var330.cx + var330.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var331 == -1) {
                                    var345 = var329.left;
                                } else {
                                    var345 = var329.left + var329.wid - 1;
                                }
                                var328.goto(var345, this.cy);
                            } else {
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.spr.groupName == "atk" && !super.aiLocked()) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ClusterGrenader.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.ClusterGrenader.__clid;
    }

    public static function __anon_27683(tLocked: __ClosureCtx_12687, atk: Float): Void {
        var var6: Bool = (switch (tLocked) { case __ClosureCtx_12687.Ctx(__param, _, _, _, _): __param; })[0];
        if (!var6 && (switch (tLocked) { case __ClosureCtx_12687.Ctx(_, __param, _, _, _): __param; }).getTouchingAreaFor((switch (tLocked) { case __ClosureCtx_12687.Ctx(_, _, __param, _, _): __param; }).aTarget) != null) {
            var aTargetCy: Int = (switch (tLocked) { case __ClosureCtx_12687.Ctx(_, _, __param, _, _): __param; }).aTarget.cy;
            var var13: Array<Int> = (switch (tLocked) { case __ClosureCtx_12687.Ctx(_, _, _, __param, _): __param; });
            var13[0] = (switch (tLocked) { case __ClosureCtx_12687.Ctx(_, _, __param, _, _): __param; }).aTarget.cx;
            var var25: Array<Int> = (switch (tLocked) { case __ClosureCtx_12687.Ctx(_, _, _, _, __param): __param; });
            var25[0] = aTargetCy;
        }
    }

    public static function __anon_27685(atk: __ClosureCtx_12692): Void {
        (switch (atk) { case __ClosureCtx_12692.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null).stopOnLastFrame();
        (switch (atk) { case __ClosureCtx_12692.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

}
