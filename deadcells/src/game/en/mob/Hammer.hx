// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13126;
class Hammer extends en.Mob {
    public static var __eclids: Array<Int> = [38483, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Hammer);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hammer", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 38.400000000000006;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hammer {
        var e: en.mob.Hammer = new en.mob.Hammer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/hammer_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var33: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var33;
        spr2.posChanged = true;
        spr2.scaleY = var33;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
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
        var var71: Bool;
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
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
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", cast 2, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIlde", null, null, null);
        en.mob.S_Fly.preloadGfx();
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 72.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpBack");
        var s: OldSkill = super.createOldSkill(inf.id, (__lam0: Float) -> __anon_28014(__ClosureCtx_13126.Ctx(inf, this), __lam0));
        s.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play("idleAtkLoad", null, null).loop(null);
};
        s.setTimers(inf.charge, inf.coolDown, null);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var a: tool.Area = new tool.Area(384.0, cast 72);
        a.setRelativePos(this, 0.0, 0.0);
        atk.areas.push(a);
        var n: Null<Int> = inf1.props.count;
        atk.dynOnChargeStart = () -> {
        this._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), inf1.charge, 10108609);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        atk.dynOnExecute = (inf) -> {
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var var10: Null<Int> = n;
        for (i in 0...cast(var10, Int)) {
            this.delayer.addS(null, () -> {
        var pivot2: SpritePivot;
        var var25: LibGroup;
        var var98: LibGroup;
        var var30: FrameData;
        var g: en.Grenade = new en.Grenade(this, 3.0);
        g.init();
        var a: Float = -3.14 * i / ((cast(n, Int) : Int) - 1);
        var s: Float = 0.6;
        var var68: Float = -this.dir * 0.25 + this.dir * (1.3 * i / cast(n, Int));
        var var73: Float = 0.25 + Math.random() * 0.15000000000000002;
        g.throwFree(var68, -var73);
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
        if (gSpr.groupName != "ennemyGrenade") {
            gSpr.groupName = "ennemyGrenade";
        }
        if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
            var lib3: SpriteLib = gSpr.lib;
            var groupName2: String = gSpr.groupName;
            if (groupName2 == null) {
                var25 = lib3.currentGroup;
            } else {
                var25 = lib3.groups.get(groupName2);
            }
            gSpr.group = var25;
            var lib2: SpriteLib = gSpr.lib;
            var groupName3: String = gSpr.groupName;
            if (groupName3 == null) {
                var98 = lib2.currentGroup;
            } else {
                var98 = lib2.groups.get(groupName3);
            }
            if (var98 == null) {
                var30 = null;
            } else {
                var30 = var98.frames[0];
            }
            gSpr.frameData = var30;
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
        g.color = 16711680;
        var propsTriggerDelay: Null<Float> = inf1.props.triggerDelay;
        var var141: Float = 1.0 + Math.random() * 0.30000000000000004;
        var gCd: tool.Cooldown = g.cd;
        gCd._setF(369098752, cast(propsTriggerDelay, Float) * var141 * g.cd.baseFps, false);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var86: Float;
        var var88: Float;
        var var98: Float;
        var var114: Float;
        var var29: Bool;
        var var125: Float;
        var var44: String;
        var var38: Array<Float>;
        var var141: Float;
        var var150: Float;
        var var155: Float;
        var var168: Float;
        var var181: Float;
        var var199: Float;
        var var215: Float;
        var var223: Float;
        var var258: Float;
        var var260: Float;
        var var272: Float;
        var var288: Float;
        var var295: Float;
        var var297: Bool;
        var r: Float = inf1.radius;
        g._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, null);
        g._level.viewport.shakeS(0.15, 0.25, 0.25);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        a.addTag(9);
        a.carrier = g;
        if (this._team == null) {
            e = null;
        } else {
            var var80: tool.Team = this._team;
            e = var80.opponentsIterator.reset(var80);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var86 = 99999.0;
                } else {
                    if (e1 == null) {
                        var88 = 99999.0;
                    } else {
                        var98 = g.cx + g.xr - (e1.cx + e1.xr);
                        var114 = g.cy + g.yr - 0.020833333333333332 * g.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                        var88 = var98 * var98 + var114 * var114;
                    }
                    var86 = Math.sqrt(var88);
                }
                var29 = var86 <= r;
            } else {
                var29 = false;
            }
            if (var29) {
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        var radius2: Float = inf1.radius;
        var power2: Dynamic = inf1.power;
        if (power2 == null) {
            var125 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var125 = cast(power2, Float);
                case TBool:
                    var125 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var35):
                    if (var35 != hl.types.ArrayBase) {
                        if (var35 != String) {
                            var125 = 0.0;
                        } else {
                            if (power2 == null) {
                                var44 = null;
                            } else {
                                var44 = Std.string(power2);
                            }
                            var125 = cast(Std.parseInt("0x" + var44.substr(1, 999)), Int);
                        }
                    } else {
                        var38 = power2;
                        if (var38.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var141 = var38[0];
                                if (null == null) {
                                    var150 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var155 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var155;
                                    var150 = 0.9 + ((Std.int(var155) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var168 = var141 * var150;
                                if (Type.typeof(var38[0]) == Type.ValueType.TInt) {
                                    var181 = Std.int((var168 > 0.0 ? var168 + 0.5 : (var168 < 0.0 ? var168 - 0.5 : 0.0)));
                                } else {
                                    var181 = var168;
                                }
                                var125 = var181;
                            } else {
                                var125 = var38[0];
                            }
                        } else {
                            if (false) {
                                var125 = (var38[0] + var38[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var199 = var38[0];
                                    var125 = var199 + Math.random() * (var38[1] - var199);
                                } else {
                                    var215 = var38[0];
                                    var223 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var223;
                                    var125 = var215 + ((Std.int(var223) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var215);
                                }
                            }
                        }
                    }
                default:
                    var125 = 0.0;
            }
        }
        if (!(0.0 >= var125) && g._level != null) {
            for (var23 in g._level.listCurrentQuadElements) {
                if (var23 == null) {
                    var258 = 99999.0;
                } else {
                    if (var23 == null) {
                        var260 = 99999.0;
                    } else {
                        var272 = g.cx + g.xr - (var23.cx + var23.xr);
                        var288 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var23.cy + var23.yr - 0.020833333333333332 * var23.hei);
                        var260 = var272 * var272 + var288 * var288;
                    }
                    var258 = Math.sqrt(var260);
                }
                if (var258 < radius2) {
                    var295 = var125 * g.getIntensityFromDist(var23, radius2);
                    if (var295 <= 0.0) {
                        continue;
                    }
                    var297 = true;
                    if (g.parent != null) {
                        var297 = Std.is(g.parent, en.Hero);
                    }
                    if (var297) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var295, null, var23);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var295, null, var23);
                    }
                }
            }
        }
        return;
        };
        return;
        }, 0.4 * i / cast(n, Int));
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("invoke");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk1.addSurroundingCircle(inf2.radius);
        atk1.canUse = () -> this.countChildren() <= cast(inf2.props.max, Int);
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null, false, 0.0, null); };
        atk1.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play("atk", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    };
        atk1.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 30, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, cast 1, atk1.getCastSpeed(), null);
        var p: HParticle = this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 - this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, -this.dir, 0.5, atk1.getCastSpeed(), null);
        p.scaleY *= -1.0;
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var var52: pr.Level;
        var cx2: Int;
        var var55: en.mob.Hammer;
        var cy2: Int;
        var var56: Int;
        var brutalityTier2: Int;
        var var59: en.mob.Hammer;
        var survivalTier2: Int;
        var var60: Int;
        var var61: en.mob.Hammer;
        var tacticTier2: Int;
        var var66: Float;
        var var67: Int;
        var brutalityTier3: Int;
        var var70: en.mob.Hammer;
        var survivalTier3: Int;
        var var71: Int;
        var var72: en.mob.Hammer;
        var tacticTier3: Int;
        var e: en.mob.S_Fly;
        var var93: en.mob.Hammer;
        var aTarget2: Entity;
        this._level.viewport.shakeS(0.2, 0.5, 0.3);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.hammerPop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 75.6);
        var propsCount: Null<Int> = inf2.props.count;
        for (i in 0...cast(propsCount, Int)) {
            var52 = this._level;
            cx2 = this.cx;
            var55 = this;
            cy2 = var55.cy;
            var56 = var55.cy - 2;
            brutalityTier2 = this.brutalityTier;
            var59 = this;
            survivalTier2 = var59.survivalTier;
            var60 = brutalityTier2 + var59.survivalTier;
            var61 = this;
            tacticTier2 = var61.tacticTier;
            var66 = (var60 + var61.tacticTier) / 3.0;
            var67 = Std.int(var66);
            brutalityTier3 = this.brutalityTier;
            var70 = this;
            survivalTier3 = var70.survivalTier;
            var71 = brutalityTier3 + var70.survivalTier;
            var72 = this;
            tacticTier3 = var72.tacticTier;
            e = new en.mob.S_Fly(var52, cx2, var56, var67, Std.int((var71 + var72.tacticTier) / 3.0));
            e.init();
            e.dy = -(0.35 + Math.random() * 0.20000000000000007);
            e.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            var93 = this;
            aTarget2 = var93.aTarget;
            e.setNemesisTarget(var93.aTarget);
            e.parent = this;
            e.lockAiS(i * 0.1);
        }
        return;
    };
    }

    public function countChildren(): Int {
        var n: Int = 0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 59993) : Array<en.mob.S_Fly>)) {
            if (e.parent == this && e.life > 0 && !e.destroyed) {
                n++;
            }
        }
        return n;
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var62: Float;
            if (e == null) {
                var62 = 99999.0;
            } else {
                var var68: Float;
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var var81: Float;
                var81 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        var var12: Bool;
        var var13: Null<Int>;
        var var2: Entity;
        var var20: Bool;
        if ((cast 15) >= var3) {
            var12 = false;
            var13 = null;
            var2 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var20 = false;
            } else {
                var var17: LevelMap;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var20 = eCx < 0 || eCx >= var17.wid || eCy < 0 || eCy >= var17.hei || var17.collisions[eCx + eCy * var17.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var20) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var123: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var136: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var145: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var158: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var13 != null) {
            var var159: Int = var123;
            var var30: Int = var136;
            var var31: Int = var145;
            var var32: Int = var158;
            var var161: LevelMap;
            if (this._level == null) {
                var161 = null;
            } else {
                var161 = this._level.map;
            }
            var var23: LevelMap;
            var var38: Bool;
            if (var123 >= 0 && var123 < var161.wid && var136 >= 0 && var136 < var161.hei) {
                if (var123 < 0 || var123 >= var161.wid || var136 < 0 || var136 >= var161.hei || var161.collisions[var123 + var136 * var161.wid] & 1 != 0 && var161.collisions[var123 + var136 * var161.wid] & 4 == 0) {
                    if (var12) {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (var123 >= 0 && var123 < var23.wid && var136 >= 0 && var136 < var23.hei) {
                            if (var23.collisions[var123 + var136 * var23.wid] & 8 != 0) {
                                if (var123 < 0 || var123 >= var23.wid || var136 + 1 < 0 || var136 + 1 >= var23.hei || var23.collisions[var123 + (var136 + 1) * var23.wid] & 1 != 0) {
                                    var38 = var123 >= 0 && var123 < var23.wid && var136 - 1 >= 0 && var136 - 1 < var23.hei && var23.collisions[var123 + (var136 - 1) * var23.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                } else {
                    var38 = true;
                }
            } else {
                if (var12) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    if (var123 >= 0 && var123 < var23.wid && var136 >= 0 && var136 < var23.hei) {
                        if (var23.collisions[var123 + var136 * var23.wid] & 8 != 0) {
                            if (var123 < 0 || var123 >= var23.wid || var136 + 1 < 0 || var136 + 1 >= var23.hei || var23.collisions[var123 + (var136 + 1) * var23.wid] & 1 != 0) {
                                var38 = var123 >= 0 && var123 < var23.wid && var136 - 1 >= 0 && var136 - 1 < var23.hei && var23.collisions[var123 + (var136 - 1) * var23.wid] & 512 != 0;
                            } else {
                                var38 = true;
                            }
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = false;
                    }
                } else {
                    var38 = false;
                }
            }
            var var41: Bool;
            if (!var38) {
                var var247: LevelMap;
                if (this._level == null) {
                    var247 = null;
                } else {
                    var247 = this._level.map;
                }
                var var249: Int;
                var249 = cast(var13, Int);
                var var252: Int;
                var252 = var123 + var136 * var247.wid;
                if (var252 >= var247.fastSpots.length) {
                    var41 = false;
                } else {
                    var var42: SpotFlags;
                    var42 = var247.fastSpots[var252];
                    if (var42 != null) {
                        var var257: Int;
                        if (var249 > 31) {
                            var257 = var42.high;
                        } else {
                            var257 = var42.low;
                        }
                        var41 = var257 & 1 << var249 != 0;
                    } else {
                        var41 = false;
                    }
                }
            } else {
                var41 = true;
            }
            var var373: Bool;
            if (var41) {
                var var263: LevelMap;
                if (this._level == null) {
                    var263 = null;
                } else {
                    var263 = this._level.map;
                }
                var var36: LevelMap;
                var var44: Bool;
                if (var145 >= 0 && var145 < var263.wid && var158 >= 0 && var158 < var263.hei) {
                    if (var145 < 0 || var145 >= var263.wid || var158 < 0 || var158 >= var263.hei || var263.collisions[var145 + var158 * var263.wid] & 1 != 0 && var263.collisions[var145 + var158 * var263.wid] & 4 == 0) {
                        if (var12) {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var145 >= 0 && var145 < var36.wid && var158 >= 0 && var158 < var36.hei) {
                                if (var36.collisions[var145 + var158 * var36.wid] & 8 != 0) {
                                    if (var145 < 0 || var145 >= var36.wid || var158 + 1 < 0 || var158 + 1 >= var36.hei || var36.collisions[var145 + (var158 + 1) * var36.wid] & 1 != 0) {
                                        var44 = var145 >= 0 && var145 < var36.wid && var158 - 1 >= 0 && var158 - 1 < var36.hei && var36.collisions[var145 + (var158 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                } else {
                    if (var12) {
                        if (this._level == null) {
                            var36 = null;
                        } else {
                            var36 = this._level.map;
                        }
                        if (var145 >= 0 && var145 < var36.wid && var158 >= 0 && var158 < var36.hei) {
                            if (var36.collisions[var145 + var158 * var36.wid] & 8 != 0) {
                                if (var145 < 0 || var145 >= var36.wid || var158 + 1 < 0 || var158 + 1 >= var36.hei || var36.collisions[var145 + (var158 + 1) * var36.wid] & 1 != 0) {
                                    var44 = var145 >= 0 && var145 < var36.wid && var158 - 1 >= 0 && var158 - 1 < var36.hei && var36.collisions[var145 + (var158 - 1) * var36.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                }
                var var45: Bool;
                if (!var44) {
                    var var354: LevelMap;
                    if (this._level == null) {
                        var354 = null;
                    } else {
                        var354 = this._level.map;
                    }
                    var var356: Int;
                    var356 = cast(var13, Int);
                    var var359: Int;
                    var359 = var145 + var158 * var354.wid;
                    if (var359 >= var354.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var364: SpotFlags;
                        var364 = var354.fastSpots[var359];
                        if (var364 != null) {
                            var var368: Int;
                            if (var356 > 31) {
                                var368 = var364.high;
                            } else {
                                var368 = var364.low;
                            }
                            var45 = var368 & 1 << var356 != 0;
                        } else {
                            var45 = false;
                        }
                    }
                } else {
                    var45 = true;
                }
                var373 = !var45;
            } else {
                var373 = true;
            }
            if (var373) {
                return false;
            }
            var var376: Int = var158 - var136;
            var var377: Int = var145 - var123;
            var var379: Int = (var376 < 0 ? -var376 : var376);
            var var381: Int = (var377 < 0 ? -var377 : var377);
            var var382: Bool = var379 > var381;
            if (var379 > var381) {
                var159 = var136;
                var30 = var123;
                var31 = var158;
                var32 = var145;
            }
            if (var31 < var159) {
                var var383: Int;
                var383 = var159;
                var159 = var31;
                var31 = var383;
                var var384: Int;
                var384 = var30;
                var30 = var32;
                var32 = var384;
            }
            var var385: Int = var31 - var159;
            var var386: Int = var32 - var30;
            var var388: Int = Math.floor((var32 - var30 < 0 ? -var386 : var386));
            var var392: Int = Math.floor(var385 / 2.0);
            var var49: Int = var30;
            var var50: Int = (var30 < var32 ? 1 : -1);
            var var393: Bool = true;
            if (var382) {
                var var52: Int;
                var52 = var31 + 1;
                for (var394 in var159...var52) {
                    var var396: LevelMap;
                    if (var2._level == null) {
                        var396 = null;
                    } else {
                        var396 = var2._level.map;
                    }
                    var var429: LevelMap;
                    var var58: Bool;
                    if (var49 >= 0 && var49 < var396.wid && var394 >= 0 && var394 < var396.hei) {
                        var var415: Bool;
                        if (var49 >= 0 && var49 < var396.wid && var394 >= 0 && var394 < var396.hei) {
                            var wid2: Int;
                            wid2 = var396.wid;
                            var415 = var396.collisions[var49 + var394 * var396.wid] & 1 != 0;
                        } else {
                            var415 = true;
                        }
                        if (var415) {
                            var wid3: Int;
                            wid3 = var396.wid;
                            if (var396.collisions[var49 + var394 * var396.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var429 = null;
                                    } else {
                                        var429 = var2._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var429.wid && var394 >= 0 && var394 < var429.hei) {
                                        if (var429.collisions[var49 + var394 * var429.wid] & 8 != 0) {
                                            if (var49 < 0 || var49 >= var429.wid || var394 + 1 < 0 || var394 + 1 >= var429.hei || var429.collisions[var49 + (var394 + 1) * var429.wid] & 1 != 0) {
                                                var58 = var49 >= 0 && var49 < var429.wid && var394 - 1 >= 0 && var394 - 1 < var429.hei && var429.collisions[var49 + (var394 - 1) * var429.wid] & 512 != 0;
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                        } else {
                            var58 = true;
                        }
                    } else {
                        if (var12) {
                            if (var2._level == null) {
                                var429 = null;
                            } else {
                                var429 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var429.wid && var394 >= 0 && var394 < var429.hei) {
                                if (var429.collisions[var49 + var394 * var429.wid] & 8 != 0) {
                                    if (var49 < 0 || var49 >= var429.wid || var394 + 1 < 0 || var394 + 1 >= var429.hei || var429.collisions[var49 + (var394 + 1) * var429.wid] & 1 != 0) {
                                        var58 = var49 >= 0 && var49 < var429.wid && var394 - 1 >= 0 && var394 - 1 < var429.hei && var429.collisions[var49 + (var394 - 1) * var429.wid] & 512 != 0;
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = false;
                        }
                    }
                    var var60: Bool;
                    if (!var58) {
                        var var483: LevelMap;
                        if (var2._level == null) {
                            var483 = null;
                        } else {
                            var483 = var2._level.map;
                        }
                        var var485: Int;
                        var485 = cast(var13, Int);
                        var wid4: Int;
                        wid4 = var483.wid;
                        var var488: Int;
                        var488 = var49 + var394 * var483.wid;
                        if (var488 >= var483.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var493: SpotFlags;
                            var493 = var483.fastSpots[var488];
                            if (var493 != null) {
                                var var497: Int;
                                if (var485 > 31) {
                                    var497 = var493.high;
                                } else {
                                    var497 = var493.low;
                                }
                                var60 = var497 & 1 << var485 != 0;
                            } else {
                                var60 = false;
                            }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var393 = false;
                        break;
                    }
                    var var503: Int;
                    var503 = var392 - var388;
                    var392 = var503;
                    if (var503 < 0) {
                        var49 += var50;
                        var392 += var385;
                    }
                }
            } else {
                var var509: Int;
                var509 = var31 + 1;
                for (var510 in var159...var509) {
                    var var512: LevelMap;
                    if (var2._level == null) {
                        var512 = null;
                    } else {
                        var512 = var2._level.map;
                    }
                    var var548: LevelMap;
                    var var603: Bool;
                    if (var510 >= 0 && var510 < var512.wid && var49 >= 0 && var49 < var512.hei) {
                        var var534: Bool;
                        if (var510 >= 0 && var510 < var512.wid && var49 >= 0 && var49 < var512.hei) {
                            var wid5: Int;
                            wid5 = var512.wid;
                            var534 = var512.collisions[var510 + var49 * var512.wid] & 1 != 0;
                        } else {
                            var534 = true;
                        }
                        if (var534) {
                            var wid6: Int;
                            wid6 = var512.wid;
                            if (var512.collisions[var510 + var49 * var512.wid] & 4 == 0) {
                                if (var12) {
                                    if (var2._level == null) {
                                        var548 = null;
                                    } else {
                                        var548 = var2._level.map;
                                    }
                                    if (var510 >= 0 && var510 < var548.wid && var49 >= 0 && var49 < var548.hei) {
                                        if (var548.collisions[var510 + var49 * var548.wid] & 8 != 0) {
                                            if (var510 < 0 || var510 >= var548.wid || var49 + 1 < 0 || var49 + 1 >= var548.hei || var548.collisions[var510 + (var49 + 1) * var548.wid] & 1 != 0) {
                                                var603 = var510 >= 0 && var510 < var548.wid && var49 - 1 >= 0 && var49 - 1 < var548.hei && var548.collisions[var510 + (var49 - 1) * var548.wid] & 512 != 0;
                                            } else {
                                                var603 = true;
                                            }
                                        } else {
                                            var603 = false;
                                        }
                                    } else {
                                        var603 = false;
                                    }
                                } else {
                                    var603 = false;
                                }
                            } else {
                                var603 = true;
                            }
                        } else {
                            var603 = true;
                        }
                    } else {
                        if (var12) {
                            if (var2._level == null) {
                                var548 = null;
                            } else {
                                var548 = var2._level.map;
                            }
                            if (var510 >= 0 && var510 < var548.wid && var49 >= 0 && var49 < var548.hei) {
                                if (var548.collisions[var510 + var49 * var548.wid] & 8 != 0) {
                                    if (var510 < 0 || var510 >= var548.wid || var49 + 1 < 0 || var49 + 1 >= var548.hei || var548.collisions[var510 + (var49 + 1) * var548.wid] & 1 != 0) {
                                        var603 = var510 >= 0 && var510 < var548.wid && var49 - 1 >= 0 && var49 - 1 < var548.hei && var548.collisions[var510 + (var49 - 1) * var548.wid] & 512 != 0;
                                    } else {
                                        var603 = true;
                                    }
                                } else {
                                    var603 = false;
                                }
                            } else {
                                var603 = false;
                            }
                        } else {
                            var603 = false;
                        }
                    }
                    var var613: Bool;
                    if (!var603) {
                        var var605: LevelMap;
                        if (var2._level == null) {
                            var605 = null;
                        } else {
                            var605 = var2._level.map;
                        }
                        var var607: Int;
                        var607 = cast(var13, Int);
                        var wid7: Int;
                        wid7 = var605.wid;
                        var var610: Int;
                        var610 = var510 + var49 * var605.wid;
                        if (var610 >= var605.fastSpots.length) {
                            var613 = false;
                        } else {
                            var var616: SpotFlags;
                            var616 = var605.fastSpots[var610];
                            if (var616 != null) {
                                var var620: Int;
                                if (var607 > 31) {
                                    var620 = var616.high;
                                } else {
                                    var620 = var616.low;
                                }
                                var613 = var620 & 1 << var607 != 0;
                            } else {
                                var613 = false;
                            }
                        }
                    } else {
                        var613 = true;
                    }
                    if (!var613) {
                        var393 = false;
                        break;
                    }
                    var var626: Int;
                    var626 = var392 - var388;
                    var392 = var626;
                    if (var626 < 0) {
                        var49 += var50;
                        var392 += var385;
                    }
                }
            }
            return var393;
        }
        var var630: Int = var123;
        var var631: Int = var136;
        var var632: Int = var145;
        var var633: Int = var158;
        var var61: ((Int, Int) -> Bool);
        if (var12) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var638: Int;
        var var640: Int;
        if (var61(var123, var136) && var61(var145, var158)) {
            var var637: Int = var158 - var136;
            var638 = var145 - var123;
            var640 = (var637 < 0 ? -var637 : var637);
        } else {
            return false;
        }
        var var642: Int = (var638 < 0 ? -var638 : var638);
        var var643: Bool = var640 > var642;
        if (var640 > var642) {
            var630 = var136;
            var631 = var123;
            var632 = var158;
            var633 = var145;
        }
        if (var632 < var630) {
            var var644: Int = var630;
            var630 = var632;
            var632 = var644;
            var var645: Int = var631;
            var631 = var633;
            var633 = var645;
        }
        var var646: Int = var632 - var630;
        var var647: Int = var633 - var631;
        var var651: Int = Math.floor((var633 - var631 < 0 ? -var647 : var647));
        var var655: Int = Math.floor(var646 / 2.0);
        var var656: Int = var631;
        var var657: Int = (var631 < var633 ? 1 : -1);
        var var658: Bool = true;
        if (var643) {
            var var661: Int = var632 + 1;
            for (var662 in var630...var661) {
                if (!var61(var656, var662)) {
                    var658 = false;
                    break;
                }
                var var665: Int;
                var665 = var655 - var651;
                var655 = var665;
                if (var665 < 0) {
                    var656 += var657;
                    var655 += var646;
                }
            }
        } else {
            var var671: Int = var632 + 1;
            for (var672 in var630...var671) {
                if (!var61(var672, var656)) {
                    var658 = false;
                    break;
                }
                var var675: Int;
                var675 = var655 - var651;
                var655 = var675;
                if (var675 < 0) {
                    var656 += var657;
                    var655 += var646;
                }
            }
        }
        return var658;
    }

    public override function behaviourAi(): Void {
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
            return;
        }
        var aTarget3: Entity = this.aTarget;
        var dir2: Int = this.dir;
        var var5: Int;
        if (aTarget3 == null) {
            var5 = this.dir;
        } else {
            var5 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (dir2 != var5 && !super.lookAtDelayed(this.aTarget)) {
            return;
        }
        var var140: Bool;
        if (super.get_pf() != null) {
            var aTarget4: Entity = this.aTarget;
            var var84: Float;
            if (aTarget4 == null) {
                var84 = 99999.0;
            } else {
                var var86: Float;
                if (aTarget4 == null) {
                    var86 = 99999.0;
                } else {
                    var var93: Float;
                    var93 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var var106: Float;
                    var106 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                    var86 = var93 * var93 + var106 * var106;
                }
                var84 = Math.sqrt(var86);
            }
            if (!(10.0 >= var84)) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var25: Bool;
                if (!Std.is(aTarget2, en.inter.Door) && !Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var25 = false;
                } else {
                    var var23: LevelMap;
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = aTarget2.cx;
                    var cy2: Int;
                    cy2 = aTarget2.cy;
                    var25 = cx2 < 0 || cx2 >= var23.wid || cy2 < 0 || cy2 >= var23.hei || var23.collisions[cx2 + cy2 * var23.wid] & 1 != 0;
                }
                if (var25) {
                    var140 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, false, null) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, false, null);
                } else {
                    var var149: Int;
                    var149 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var var162: Int;
                    var162 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var var171: Int;
                    var171 = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var var184: Int;
                    var184 = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var185: Int;
                        var185 = var149;
                        var var35: Int;
                        var35 = var162;
                        var var36: Int;
                        var36 = var171;
                        var var37: Int;
                        var37 = var184;
                        var var187: LevelMap;
                        if (this._level == null) {
                            var187 = null;
                        } else {
                            var187 = this._level.map;
                        }
                        var var28: LevelMap;
                        var var43: Bool;
                        if (var149 >= 0 && var149 < var187.wid && var162 >= 0 && var162 < var187.hei) {
                            if (var149 < 0 || var149 >= var187.wid || var162 < 0 || var162 >= var187.hei || var187.collisions[var149 + var162 * var187.wid] & 1 != 0 && var187.collisions[var149 + var162 * var187.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var28 = null;
                                    } else {
                                        var28 = this._level.map;
                                    }
                                    if (var149 >= 0 && var149 < var28.wid && var162 >= 0 && var162 < var28.hei) {
                                        if (var28.collisions[var149 + var162 * var28.wid] & 8 != 0) {
                                            if (var149 < 0 || var149 >= var28.wid || var162 + 1 < 0 || var162 + 1 >= var28.hei || var28.collisions[var149 + (var162 + 1) * var28.wid] & 1 != 0) {
                                                var43 = var149 >= 0 && var149 < var28.wid && var162 - 1 >= 0 && var162 - 1 < var28.hei && var28.collisions[var149 + (var162 - 1) * var28.wid] & 512 != 0;
                                            } else {
                                                var43 = true;
                                            }
                                        } else {
                                            var43 = false;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var28 = null;
                                } else {
                                    var28 = this._level.map;
                                }
                                if (var149 >= 0 && var149 < var28.wid && var162 >= 0 && var162 < var28.hei) {
                                    if (var28.collisions[var149 + var162 * var28.wid] & 8 != 0) {
                                        if (var149 < 0 || var149 >= var28.wid || var162 + 1 < 0 || var162 + 1 >= var28.hei || var28.collisions[var149 + (var162 + 1) * var28.wid] & 1 != 0) {
                                            var43 = var149 >= 0 && var149 < var28.wid && var162 - 1 >= 0 && var162 - 1 < var28.hei && var28.collisions[var149 + (var162 - 1) * var28.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        }
                        var var46: Bool;
                        if (!var43) {
                            var var273: LevelMap;
                            if (this._level == null) {
                                var273 = null;
                            } else {
                                var273 = this._level.map;
                            }
                            var var275: Int;
                            var275 = cast(null, Int);
                            var var278: Int;
                            var278 = var149 + var162 * var273.wid;
                            if (var278 >= var273.fastSpots.length) {
                                var46 = false;
                            } else {
                                var var47: SpotFlags;
                                var47 = var273.fastSpots[var278];
                                if (var47 != null) {
                                    var var283: Int;
                                    if (var275 > 31) {
                                        var283 = var47.high;
                                    } else {
                                        var283 = var47.low;
                                    }
                                    var46 = var283 & 1 << var275 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var var399: Bool;
                        if (var46) {
                            var var289: LevelMap;
                            if (this._level == null) {
                                var289 = null;
                            } else {
                                var289 = this._level.map;
                            }
                            var var41: LevelMap;
                            var var49: Bool;
                            if (var171 >= 0 && var171 < var289.wid && var184 >= 0 && var184 < var289.hei) {
                                if (var171 < 0 || var171 >= var289.wid || var184 < 0 || var184 >= var289.hei || var289.collisions[var171 + var184 * var289.wid] & 1 != 0 && var289.collisions[var171 + var184 * var289.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var41 = null;
                                        } else {
                                            var41 = this._level.map;
                                        }
                                        if (var171 >= 0 && var171 < var41.wid && var184 >= 0 && var184 < var41.hei) {
                                            if (var41.collisions[var171 + var184 * var41.wid] & 8 != 0) {
                                                if (var171 < 0 || var171 >= var41.wid || var184 + 1 < 0 || var184 + 1 >= var41.hei || var41.collisions[var171 + (var184 + 1) * var41.wid] & 1 != 0) {
                                                    var49 = var171 >= 0 && var171 < var41.wid && var184 - 1 >= 0 && var184 - 1 < var41.hei && var41.collisions[var171 + (var184 - 1) * var41.wid] & 512 != 0;
                                                } else {
                                                    var49 = true;
                                                }
                                            } else {
                                                var49 = false;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = this._level.map;
                                    }
                                    if (var171 >= 0 && var171 < var41.wid && var184 >= 0 && var184 < var41.hei) {
                                        if (var41.collisions[var171 + var184 * var41.wid] & 8 != 0) {
                                            if (var171 < 0 || var171 >= var41.wid || var184 + 1 < 0 || var184 + 1 >= var41.hei || var41.collisions[var171 + (var184 + 1) * var41.wid] & 1 != 0) {
                                                var49 = var171 >= 0 && var171 < var41.wid && var184 - 1 >= 0 && var184 - 1 < var41.hei && var41.collisions[var171 + (var184 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var49 = true;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            }
                            var var50: Bool;
                            if (!var49) {
                                var var380: LevelMap;
                                if (this._level == null) {
                                    var380 = null;
                                } else {
                                    var380 = this._level.map;
                                }
                                var var382: Int;
                                var382 = cast(null, Int);
                                var var385: Int;
                                var385 = var171 + var184 * var380.wid;
                                if (var385 >= var380.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var var390: SpotFlags;
                                    var390 = var380.fastSpots[var385];
                                    if (var390 != null) {
                                        var var394: Int;
                                        if (var382 > 31) {
                                            var394 = var390.high;
                                        } else {
                                            var394 = var390.low;
                                        }
                                        var50 = var394 & 1 << var382 != 0;
                                    } else {
                                        var50 = false;
                                    }
                                }
                            } else {
                                var50 = true;
                            }
                            var399 = !var50;
                        } else {
                            var399 = true;
                        }
                        if (var399) {
                            var140 = false;
                        } else {
                            var var402: Int;
                            var402 = var184 - var162;
                            var var403: Int;
                            var403 = var171 - var149;
                            var var405: Int;
                            var405 = (var402 < 0 ? -var402 : var402);
                            var var407: Int;
                            var407 = (var403 < 0 ? -var403 : var403);
                            var var408: Bool;
                            var408 = var405 > var407;
                            if (var405 > var407) {
                                var185 = var162;
                                var35 = var149;
                                var36 = var184;
                                var37 = var171;
                            }
                            if (var36 < var185) {
                                var var409: Int;
                                var409 = var185;
                                var185 = var36;
                                var36 = var409;
                                var var410: Int;
                                var410 = var35;
                                var35 = var37;
                                var37 = var410;
                            }
                            var var411: Int;
                            var411 = var36 - var185;
                            var var412: Int;
                            var412 = var37 - var35;
                            var var414: Int;
                            var414 = Math.floor((var37 - var35 < 0 ? -var412 : var412));
                            var var418: Int;
                            var418 = Math.floor(var411 / 2.0);
                            var var54: Int;
                            var54 = var35;
                            var var55: Int;
                            var55 = (var35 < var37 ? 1 : -1);
                            var var419: Bool;
                            var419 = true;
                            if (var408) {
                                var var57: Int;
                                var57 = var36 + 1;
                                for (var420 in var185...var57) {
                                    var var422: LevelMap;
                                    if (this._level == null) {
                                        var422 = null;
                                    } else {
                                        var422 = this._level.map;
                                    }
                                    var var455: LevelMap;
                                    var var63: Bool;
                                    if (var54 >= 0 && var54 < var422.wid && var420 >= 0 && var420 < var422.hei) {
                                        var var441: Bool;
                                        if (var54 >= 0 && var54 < var422.wid && var420 >= 0 && var420 < var422.hei) {
                                            var wid2: Int;
                                            wid2 = var422.wid;
                                            var441 = var422.collisions[var54 + var420 * var422.wid] & 1 != 0;
                                        } else {
                                            var441 = true;
                                        }
                                        if (var441) {
                                            var wid3: Int;
                                            wid3 = var422.wid;
                                            if (var422.collisions[var54 + var420 * var422.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var455 = null;
                                                    } else {
                                                        var455 = this._level.map;
                                                    }
                                                    if (var54 >= 0 && var54 < var455.wid && var420 >= 0 && var420 < var455.hei) {
                                                        if (var455.collisions[var54 + var420 * var455.wid] & 8 != 0) {
                                                            if (var54 < 0 || var54 >= var455.wid || var420 + 1 < 0 || var420 + 1 >= var455.hei || var455.collisions[var54 + (var420 + 1) * var455.wid] & 1 != 0) {
                                                                var63 = var54 >= 0 && var54 < var455.wid && var420 - 1 >= 0 && var420 - 1 < var455.hei && var455.collisions[var54 + (var420 - 1) * var455.wid] & 512 != 0;
                                                            } else {
                                                                var63 = true;
                                                            }
                                                        } else {
                                                            var63 = false;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var455 = null;
                                            } else {
                                                var455 = this._level.map;
                                            }
                                            if (var54 >= 0 && var54 < var455.wid && var420 >= 0 && var420 < var455.hei) {
                                                if (var455.collisions[var54 + var420 * var455.wid] & 8 != 0) {
                                                    if (var54 < 0 || var54 >= var455.wid || var420 + 1 < 0 || var420 + 1 >= var455.hei || var455.collisions[var54 + (var420 + 1) * var455.wid] & 1 != 0) {
                                                        var63 = var54 >= 0 && var54 < var455.wid && var420 - 1 >= 0 && var420 - 1 < var455.hei && var455.collisions[var54 + (var420 - 1) * var455.wid] & 512 != 0;
                                                    } else {
                                                        var63 = true;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                    var var65: Bool;
                                    if (!var63) {
                                        var var509: LevelMap;
                                        if (this._level == null) {
                                            var509 = null;
                                        } else {
                                            var509 = this._level.map;
                                        }
                                        var var511: Int;
                                        var511 = cast(null, Int);
                                        var wid4: Int;
                                        wid4 = var509.wid;
                                        var var514: Int;
                                        var514 = var54 + var420 * var509.wid;
                                        if (var514 >= var509.fastSpots.length) {
                                            var65 = false;
                                        } else {
                                            var var519: SpotFlags;
                                            var519 = var509.fastSpots[var514];
                                            if (var519 != null) {
                                                var var523: Int;
                                                if (var511 > 31) {
                                                    var523 = var519.high;
                                                } else {
                                                    var523 = var519.low;
                                                }
                                                var65 = var523 & 1 << var511 != 0;
                                            } else {
                                                var65 = false;
                                            }
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                    if (!var65) {
                                        var419 = false;
                                        break;
                                    }
                                    var var529: Int;
                                    var529 = var418 - var414;
                                    var418 = var529;
                                    if (var529 < 0) {
                                        var54 += var55;
                                        var418 += var411;
                                    }
                                }
                            } else {
                                var var535: Int;
                                var535 = var36 + 1;
                                for (var536 in var185...var535) {
                                    var var538: LevelMap;
                                    if (this._level == null) {
                                        var538 = null;
                                    } else {
                                        var538 = this._level.map;
                                    }
                                    var var574: LevelMap;
                                    var var629: Bool;
                                    if (var536 >= 0 && var536 < var538.wid && var54 >= 0 && var54 < var538.hei) {
                                        var var560: Bool;
                                        if (var536 >= 0 && var536 < var538.wid && var54 >= 0 && var54 < var538.hei) {
                                            var wid5: Int;
                                            wid5 = var538.wid;
                                            var560 = var538.collisions[var536 + var54 * var538.wid] & 1 != 0;
                                        } else {
                                            var560 = true;
                                        }
                                        if (var560) {
                                            var wid6: Int;
                                            wid6 = var538.wid;
                                            if (var538.collisions[var536 + var54 * var538.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var574 = null;
                                                    } else {
                                                        var574 = this._level.map;
                                                    }
                                                    if (var536 >= 0 && var536 < var574.wid && var54 >= 0 && var54 < var574.hei) {
                                                        if (var574.collisions[var536 + var54 * var574.wid] & 8 != 0) {
                                                            if (var536 < 0 || var536 >= var574.wid || var54 + 1 < 0 || var54 + 1 >= var574.hei || var574.collisions[var536 + (var54 + 1) * var574.wid] & 1 != 0) {
                                                                var629 = var536 >= 0 && var536 < var574.wid && var54 - 1 >= 0 && var54 - 1 < var574.hei && var574.collisions[var536 + (var54 - 1) * var574.wid] & 512 != 0;
                                                            } else {
                                                                var629 = true;
                                                            }
                                                        } else {
                                                            var629 = false;
                                                        }
                                                    } else {
                                                        var629 = false;
                                                    }
                                                } else {
                                                    var629 = false;
                                                }
                                            } else {
                                                var629 = true;
                                            }
                                        } else {
                                            var629 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var574 = null;
                                            } else {
                                                var574 = this._level.map;
                                            }
                                            if (var536 >= 0 && var536 < var574.wid && var54 >= 0 && var54 < var574.hei) {
                                                if (var574.collisions[var536 + var54 * var574.wid] & 8 != 0) {
                                                    if (var536 < 0 || var536 >= var574.wid || var54 + 1 < 0 || var54 + 1 >= var574.hei || var574.collisions[var536 + (var54 + 1) * var574.wid] & 1 != 0) {
                                                        var629 = var536 >= 0 && var536 < var574.wid && var54 - 1 >= 0 && var54 - 1 < var574.hei && var574.collisions[var536 + (var54 - 1) * var574.wid] & 512 != 0;
                                                    } else {
                                                        var629 = true;
                                                    }
                                                } else {
                                                    var629 = false;
                                                }
                                            } else {
                                                var629 = false;
                                            }
                                        } else {
                                            var629 = false;
                                        }
                                    }
                                    var var639: Bool;
                                    if (!var629) {
                                        var var631: LevelMap;
                                        if (this._level == null) {
                                            var631 = null;
                                        } else {
                                            var631 = this._level.map;
                                        }
                                        var var633: Int;
                                        var633 = cast(null, Int);
                                        var wid7: Int;
                                        wid7 = var631.wid;
                                        var var636: Int;
                                        var636 = var536 + var54 * var631.wid;
                                        if (var636 >= var631.fastSpots.length) {
                                            var639 = false;
                                        } else {
                                            var var642: SpotFlags;
                                            var642 = var631.fastSpots[var636];
                                            if (var642 != null) {
                                                var var646: Int;
                                                if (var633 > 31) {
                                                    var646 = var642.high;
                                                } else {
                                                    var646 = var642.low;
                                                }
                                                var639 = var646 & 1 << var633 != 0;
                                            } else {
                                                var639 = false;
                                            }
                                        }
                                    } else {
                                        var639 = true;
                                    }
                                    if (!var639) {
                                        var419 = false;
                                        break;
                                    }
                                    var var652: Int;
                                    var652 = var418 - var414;
                                    var418 = var652;
                                    if (var652 < 0) {
                                        var54 += var55;
                                        var418 += var411;
                                    }
                                }
                            }
                            var140 = var419;
                        }
                    } else {
                        var var656: Int;
                        var656 = var149;
                        var var657: Int;
                        var657 = var162;
                        var var658: Int;
                        var658 = var171;
                        var var659: Int;
                        var659 = var184;
                        var var66: ((Int, Int) -> Bool);
                        if (false) {
                            var66 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var66 = this.isPositionEmpty;
                        }
                        if (var66(var149, var162) && var66(var171, var184)) {
                            var var663: Int;
                            var663 = var184 - var162;
                            var var664: Int;
                            var664 = var171 - var149;
                            var var666: Int;
                            var666 = (var663 < 0 ? -var663 : var663);
                            var var668: Int;
                            var668 = (var664 < 0 ? -var664 : var664);
                            var var669: Bool;
                            var669 = var666 > var668;
                            if (var666 > var668) {
                                var656 = var162;
                                var657 = var149;
                                var658 = var184;
                                var659 = var171;
                            }
                            if (var658 < var656) {
                                var var670: Int;
                                var670 = var656;
                                var656 = var658;
                                var658 = var670;
                                var var671: Int;
                                var671 = var657;
                                var657 = var659;
                                var659 = var671;
                            }
                            var var672: Int;
                            var672 = var658 - var656;
                            var var673: Int;
                            var673 = var659 - var657;
                            var var677: Int;
                            var677 = Math.floor((var659 - var657 < 0 ? -var673 : var673));
                            var var681: Int;
                            var681 = Math.floor(var672 / 2.0);
                            var var682: Int;
                            var682 = var657;
                            var var683: Int;
                            var683 = (var657 < var659 ? 1 : -1);
                            var var684: Bool;
                            var684 = true;
                            if (var669) {
                                var var687: Int;
                                var687 = var658 + 1;
                                for (var688 in var656...var687) {
                                    if (!var66(var682, var688)) {
                                        var684 = false;
                                        break;
                                    }
                                    var var691: Int;
                                    var691 = var681 - var677;
                                    var681 = var691;
                                    if (var691 < 0) {
                                        var682 += var683;
                                        var681 += var672;
                                    }
                                }
                            } else {
                                var var697: Int;
                                var697 = var658 + 1;
                                for (var698 in var656...var697) {
                                    if (!var66(var698, var682)) {
                                        var684 = false;
                                        break;
                                    }
                                    var var701: Int;
                                    var701 = var681 - var677;
                                    var681 = var701;
                                    if (var701 < 0) {
                                        var682 += var683;
                                        var681 += var672;
                                    }
                                }
                            }
                            var140 = var684;
                        } else {
                            var140 = false;
                        }
                    }
                }
            } else {
                var140 = true;
            }
        } else {
            var140 = false;
        }
        if (var140) {
            var aTarget5: Entity = this.aTarget;
            var fDir: Int = ((this.cx + this.xr) * 24.0 < (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1);
            var move2: tool.AutoMove = this.move;
            var pf: Platform = super.get_pf();
            var var722: Int;
            if (fDir == -1) {
                var722 = pf.left;
            } else {
                var722 = pf.left + pf.wid - 1;
            }
            move2.goto(var722, this.cy);
        }
        if (this.aTarget.get_pf() == super.get_pf()) {
            var aTarget6: Entity = this.aTarget;
            var var733: Float;
            if (aTarget6 == null) {
                var733 = 99999.0;
            } else {
                var var735: Float;
                if (aTarget6 == null) {
                    var735 = 99999.0;
                } else {
                    var var745: Float;
                    var745 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    var var760: Float;
                    var760 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                    var735 = var745 * var745 + var760 * var760;
                }
                var733 = Math.sqrt(var735);
            }
            if (var733 <= 6.0) {
                super.lookAtDelayed(this.aTarget);
                this.move.stop();
                var aTarget7: Entity;
                aTarget7 = this.aTarget;
                var var771: Float;
                if (aTarget7 == null) {
                    var771 = 99999.0;
                } else {
                    var var773: Float;
                    if (aTarget7 == null) {
                        var773 = 99999.0;
                    } else {
                        var var783: Float;
                        var783 = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var var797: Float;
                        var797 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget7.cy + aTarget7.yr - 0.020833333333333332 * aTarget7.hei);
                        var773 = var783 * var783 + var797 * var797;
                    }
                    var771 = Math.sqrt(var773);
                }
                var var818: Bool;
                if (var771 <= 9.0) {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var dir3: Int;
                    dir3 = this.dir;
                    var var805: Int;
                    if (aTarget8 == null) {
                        var805 = this.dir;
                    } else {
                        var805 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var818 = dir3 == var805;
                } else {
                    var818 = false;
                }
                var var843: Bool;
                if (var818) {
                    var var820: Int;
                    var820 = -this.dir;
                    var var823: Float;
                    if (super.get_pf() == null) {
                        var823 = 0.0;
                    } else {
                        var var827: Float;
                        var827 = this.cx + this.xr;
                        var var830: Int;
                        if (var820 == -1) {
                            var830 = super.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            var830 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var var839: Float;
                        var839 = var827 - var830;
                        var823 = (var839 < 0.0 ? -var839 : var839);
                    }
                    var843 = var823 >= 2.0;
                } else {
                    var843 = false;
                }
                if (var843 && super.getOldSkill("jumpBack").isReady()) {
                    super.getOldSkill("jumpBack").prepare(null);
                }
            } else {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
            }
        } else {
            var var859: Float = this.cx - this.aTarget.cx;
            if ((var859 < 0.0 ? -var859 : var859) <= 4.0) {
                this.move.stop();
            } else {
                var aTarget9: Entity;
                aTarget9 = this.aTarget;
                var var865: Int;
                if (aTarget9 == null) {
                    var865 = this.dir;
                } else {
                    var865 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var var880: Float;
                if (super.get_pf() == null) {
                    var880 = 0.0;
                } else {
                    var var884: Float;
                    var884 = this.cx + this.xr;
                    var var887: Int;
                    if (var865 == -1) {
                        var887 = super.get_pf().left;
                    } else {
                        var pf3: Platform;
                        pf3 = super.get_pf();
                        var887 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var var896: Float;
                    var896 = var884 - var887;
                    var880 = (var896 < 0.0 ? -var896 : var896);
                }
                if (var880 <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                } else {
                    var move3: tool.AutoMove;
                    move3 = this.move;
                    var pf4: Platform;
                    pf4 = super.get_pf();
                    var aTarget10: Entity;
                    aTarget10 = this.aTarget;
                    var var905: Int;
                    if (aTarget10 == null) {
                        var905 = this.dir;
                    } else {
                        var905 = ((aTarget10.cx + aTarget10.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var var919: Int;
                    if (var905 == -1) {
                        var919 = pf4.left;
                    } else {
                        var919 = pf4.left + pf4.wid - 1;
                    }
                    var pf5: Platform;
                    pf5 = super.get_pf();
                    move3.goto(var919, pf5.walkY);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hammer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Hammer.__clid;
    }

    public static function __anon_28014(_arg: __ClosureCtx_13126, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_13126.Ctx(_, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (_arg) { case __ClosureCtx_13126.Ctx(_, __param): __param; }).get_mvWalk().hJump(-(switch (_arg) { case __ClosureCtx_13126.Ctx(_, __param): __param; }).dir * cast((switch (_arg) { case __ClosureCtx_13126.Ctx(__param, _): __param; }).props.distance, Float), 0.6, 1.4, false);
    }
}
