// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_14377;
class Worm extends en.Mob {
    public static var __eclids: Array<Int> = [18959, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Worm);

    public var oldDir: Int;
    public var volte: Float;
    public var crawl: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.crawl = 0.0;
        super(lvl, x, y, "Worm", dmgTier, lifeTier);
        this.oldDir = this.dir;
        this.volte = -1.0;
        this.radius = 18.0;
        this.hei = 30.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Worm {
        var e: en.mob.Worm = new en.mob.Worm(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/unstableWorm.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/unstableWorm_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void { __anon_28924(__ClosureCtx_14377.Ctx(atk, this)); };
        atk.dynOnTouchEntity = function(this_: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
    }

    public override function getMovePauseMul(): Float {
        return super.getMovePauseMul() + (this.aTarget != null ? 0.25 : 1.0);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() + (this.aTarget != null ? 2 : 1);
    }

    public override function onDie(): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("egg");
        var propsCount: Null<Int> = inf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            var g: en.Grenade;
            g = new en.Grenade(this, 3.0);
            g.init();
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_leech_egg_charge.wav", hxd.res.Sound) : hxd.res.Sound), g, null, null, null);
            var var64: Float;
            var64 = 0.05 + Math.random() * 0.3;
            var var68: Float;
            var68 = 0.1 + Math.random() * 0.5;
            g.throwFree(var64 * (i % 2 == 0 ? -1 : 1), -var68);
            var gSpr: HSprite;
            gSpr = g.spr;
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
                    var pivot2: SpritePivot;
                    pivot2 = gSpr.pivot;
                    pivot2.centerFactorX = gSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = gSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (gSpr.groupName != "egg") {
                gSpr.groupName = "egg";
            }
            if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
                var lib3: SpriteLib;
                lib3 = gSpr.lib;
                var groupName2: String;
                groupName2 = gSpr.groupName;
                var var36: LibGroup;
                if (groupName2 == null) {
                    var36 = lib3.currentGroup;
                } else {
                    var36 = lib3.groups.get(groupName2);
                }
                gSpr.group = var36;
                var lib2: SpriteLib;
                lib2 = gSpr.lib;
                var groupName3: String;
                groupName3 = gSpr.groupName;
                var var99: LibGroup;
                if (groupName3 == null) {
                    var99 = lib2.currentGroup;
                } else {
                    var99 = lib2.groups.get(groupName3);
                }
                var var41: FrameData;
                if (var99 == null) {
                    var41 = null;
                } else {
                    var41 = var99.frames[0];
                }
                gSpr.frameData = var41;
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
            g.color = 10106010;
            var var142: Float;
            var142 = cast(inf.props.triggerDelay, Float) + i * 0.25;
            var var145: Float;
            var145 = Math.random() * 0.15;
            var gCd: tool.Cooldown;
            gCd = g.cd;
            var gCd2: tool.Cooldown;
            gCd2 = g.cd;
            gCd._setF(369098752, (var142 + var145) * g.cd.baseFps, false);
            g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var92: Float;
        var var94: Float;
        var var104: Float;
        var var120: Float;
        var var131: Float;
        var var44: String;
        var var38: Array<Float>;
        var var146: Float;
        var var155: Float;
        var var160: Float;
        var var173: Float;
        var var186: Float;
        var var204: Float;
        var var220: Float;
        var var228: Float;
        var var266: Bool;
        var var298: Float;
        var var300: Float;
        var var312: Float;
        var var328: Float;
        var var335: Float;
        var var337: Bool;
        var r: Float = inf.radius;
        g._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r * 24.0, 16711680, null);
        g._level.viewport.shakeS(0.15, 0.25, 0.25);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(9);
        a.carrier = g;
        if (this._team == null) {
            e = null;
        } else {
            var var88: tool.Team = this._team;
            e = var88.opponentsIterator.reset(var88);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var92 = 99999.0;
            } else {
                if (e1 == null) {
                    var94 = 99999.0;
                } else {
                    var104 = g.cx + g.xr - (e1.cx + e1.xr);
                    var120 = g.cy + g.yr - 0.020833333333333332 * g.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    var94 = var104 * var104 + var120 * var120;
                }
                var92 = Math.sqrt(var94);
            }
            if (r >= var92) {
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        var radius2: Float = inf.radius;
        var power2: Dynamic = inf.power;
        if (power2 == null) {
            var131 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var131 = cast(power2, Float);
                case TBool:
                    var131 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var35):
                    if (var35 != hl.types.ArrayBase) {
                        if (var35 != String) {
                            var131 = 0.0;
                        } else {
                            if (power2 == null) {
                                var44 = null;
                            } else {
                                var44 = Std.string(power2);
                            }
                            var131 = cast(Std.parseInt("0x" + var44.substr(1, 999)), Int);
                        }
                    } else {
                        var38 = power2;
                        if (var38.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var146 = var38[0];
                                if (null == null) {
                                    var155 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var160 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var160;
                                    var155 = 0.9 + ((Std.int(var160) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var173 = var146 * var155;
                                if (Type.typeof(var38[0]) == Type.ValueType.TInt) {
                                    var186 = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0)));
                                } else {
                                    var186 = var173;
                                }
                                var131 = var186;
                            } else {
                                var131 = var38[0];
                            }
                        } else {
                            if (false) {
                                var131 = (var38[0] + var38[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var204 = var38[0];
                                    var131 = var204 + Math.random() * (var38[1] - var204);
                                } else {
                                    var220 = var38[0];
                                    var228 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var228;
                                    var131 = var220 + ((Std.int(var228) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var220);
                                }
                            }
                        }
                    }
                default:
                    var131 = 0.0;
            }
        }
        if (!(0.0 >= var131) && g._level != null) {
            var var46: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
            if (null != null) {
                var266 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var266 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var46 != null) {
                        var266 = infosFlagsProps.gameplayFlags & 1 << cast(var46, Int) != 0;
                    } else {
                        if (null != null) {
                            var266 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var266 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var266) {
                for (var23 in g._level.listCurrentQuadElements) {
                    if (var23 == null) {
                        var298 = 99999.0;
                    } else {
                        if (var23 == null) {
                            var300 = 99999.0;
                        } else {
                            var312 = g.cx + g.xr - (var23.cx + var23.xr);
                            var328 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var23.cy + var23.yr - 0.020833333333333332 * var23.hei);
                            var300 = var312 * var312 + var328 * var328;
                        }
                        var298 = Math.sqrt(var300);
                    }
                    if (var298 < radius2) {
                        var335 = var131 * g.getIntensityFromDist(var23, radius2);
                        if (var335 <= 0.0) {
                            continue;
                        }
                        var337 = true;
                        if (g.parent != null) {
                            var337 = Std.is(g.parent, en.Hero);
                        }
                        if (var337) {
                            tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var335, null, var23);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(g.parent, var335, null, var23);
                        }
                    }
                }
            }
        }
        return;
    };
        }
        super.onDie();
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
        var play2: AnimManager = this.spr.get_anim().play("walk", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 2.0;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.oldDir != this.dir) {
            this.volte = 0.0;
            this.oldDir = this.dir;
        }
        if (this.volte >= 0.0) {
            this.volte += 0.25 * super.get_tmod();
            var spr2: HSprite = this.spr;
            var var34: Float = this.sprScaleX * this.dir * (1.0 - 0.45 * Math.sin(3.14 * this.volte));
            spr2.posChanged = true;
            spr2.scaleX = var34;
            if (this.volte < 0.5) {
                var spr3: HSprite;
                spr3 = this.spr;
                spr3.posChanged = true;
                spr3.scaleX *= -1.0;
            }
            if (this.volte >= 1.0) {
                this.volte = -1.0;
            }
        }
        var spr4: HSprite = this.spr;
        var rotation2: Float = spr4.rotation;
        var var53: Float;
        if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            var53 = 0.0;
        } else {
            var53 = -this.dir * 1.6;
        }
        var sprRotation: Float = this.spr.rotation;
        var var55: Float = var53;
        while (var55 < -3.141592653589793) {
            var55 += 6.283185307179586;
        }
        while (var55 > 3.141592653589793) {
            var55 -= 6.283185307179586;
        }
        var var62: Float = sprRotation;
        while (var62 < -3.141592653589793) {
            var62 += 6.283185307179586;
        }
        while (var62 > 3.141592653589793) {
            var62 -= 6.283185307179586;
        }
        var var68: Float = var55 - var62;
        while (var68 < -3.141592653589793) {
            var68 += 6.283185307179586;
        }
        while (var68 > 3.141592653589793) {
            var68 -= 6.283185307179586;
        }
        spr4.posChanged = true;
        spr4.rotation = rotation2 + var68 * 0.4;
    }

    public override function behaviourAi(): Void {
        if (super.get_pf() == null) {
            return;
        }
        var dJump: Int = 6;
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var var27: Float;
            if (this.cx < this.aTarget.cx) {
                var cx2: Int;
                cx2 = this.cx;
                var pf3: Platform;
                pf3 = super.get_pf();
                if (cx2 < pf3.left + pf3.wid - 1) {
                    var move2: tool.AutoMove;
                    move2 = this.move;
                    var pf: Platform;
                    pf = super.get_pf();
                    var var89: Int;
                    var89 = pf.left + pf.wid - 1;
                    var aTargetCx: Int;
                    aTargetCx = this.aTarget.cx;
                    var var92: Int;
                    if (var89 < aTargetCx) {
                        var92 = var89;
                    } else {
                        var92 = aTargetCx;
                    }
                    var pf2: Platform;
                    pf2 = super.get_pf();
                    move2.goto(var92, pf2.walkY);
                } else {
                    var var28: Bool;
                    if (this.aTarget.cy >= this.cy) {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        if (aTarget2._level != null) {
                            var var17: LevelMap;
                            if (aTarget2._level == null) {
                                var17 = null;
                            } else {
                                var17 = aTarget2._level.map;
                            }
                            if (var17 != null) {
                                var var100: LevelMap;
                                if (aTarget2._level == null) {
                                    var100 = null;
                                } else {
                                    var100 = aTarget2._level.map;
                                }
                                var cx3: Int;
                                cx3 = aTarget2.cx;
                                var var105: Int;
                                var105 = aTarget2.cy + 1;
                                var var129: LevelMap;
                                var var131: Int;
                                var var132: Int;
                                if (cx3 < 0 || cx3 >= var100.wid || var105 < 0 || var105 >= var100.hei || var100.collisions[cx3 + var105 * var100.wid] & 1 != 0) {
                                    var yr2: Float;
                                    yr2 = aTarget2.yr;
                                    var var18: LevelMap;
                                    if (aTarget2._level == null) {
                                        var18 = null;
                                    } else {
                                        var18 = aTarget2._level.map;
                                    }
                                    var groundYr: Float;
                                    groundYr = var18.getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr);
                                    if (yr2 >= groundYr && aTarget2.dy == 0.0) {
                                        var28 = true;
                                    } else {
                                        if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                            if (aTarget2._level == null) {
                                                var129 = null;
                                            } else {
                                                var129 = aTarget2._level.map;
                                            }
                                            var131 = aTarget2.cx;
                                            var132 = aTarget2.cy;
                                            var28 = var131 >= 0 && var131 < var129.wid && var132 >= 0 && var132 < var129.hei && var129.collisions[var131 + var132 * var129.wid] & 512 != 0;
                                        } else {
                                            var28 = false;
                                        }
                                    }
                                } else {
                                    if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                        if (aTarget2._level == null) {
                                            var129 = null;
                                        } else {
                                            var129 = aTarget2._level.map;
                                        }
                                        var131 = aTarget2.cx;
                                        var132 = aTarget2.cy;
                                        var28 = var131 >= 0 && var131 < var129.wid && var132 >= 0 && var132 < var129.hei && var129.collisions[var131 + var132 * var129.wid] & 512 != 0;
                                    } else {
                                        var28 = false;
                                    }
                                }
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = false;
                    }
                    var var38: Bool;
                    if (var28) {
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var var148: Float;
                        if (aTarget3 == null) {
                            var148 = 99999.0;
                        } else {
                            if (aTarget3 == null) {
                                var27 = 99999.0;
                            } else {
                                var var155: Float;
                                var155 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                                var var168: Float;
                                var168 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                                var27 = var155 * var155 + var168 * var168;
                            }
                            var148 = Math.sqrt(var27);
                        }
                        var38 = var148 <= dJump;
                    } else {
                        var38 = false;
                    }
                    var var210: Bool;
                    if (var38) {
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        var var43: Bool;
                        if (!Std.is(aTarget4, en.inter.Door) && !Std.is(aTarget4, en.active.EtheralDoorSocle)) {
                            var43 = false;
                        } else {
                            var var178: LevelMap;
                            if (this._level == null) {
                                var178 = null;
                            } else {
                                var178 = this._level.map;
                            }
                            var cx4: Int;
                            cx4 = aTarget4.cx;
                            var cy2: Int;
                            cy2 = aTarget4.cy;
                            var43 = cx4 < 0 || cx4 >= var178.wid || cy2 < 0 || cy2 >= var178.hei || var178.collisions[cx4 + cy2 * var178.wid] & 1 != 0;
                        }
                        if (var43) {
                            var210 = super.sightCheckCase(aTarget4.cx - 1, aTarget4.cy, false, null) || super.sightCheckCase(aTarget4.cx + 1, aTarget4.cy, false, null);
                        } else {
                            var var216: Int;
                            var216 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var var224: Int;
                            var224 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var var233: Int;
                            var233 = Std.int((aTarget4.cx + aTarget4.xr) * 24.0 / 24.0);
                            var var246: Int;
                            var246 = Std.int(((aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var247: Int;
                                var247 = var216;
                                var var248: Int;
                                var248 = var224;
                                var var249: Int;
                                var249 = var233;
                                var var47: Int;
                                var47 = var246;
                                var var251: LevelMap;
                                if (this._level == null) {
                                    var251 = null;
                                } else {
                                    var251 = this._level.map;
                                }
                                var var284: LevelMap;
                                var var52: Bool;
                                if (var216 >= 0 && var216 < var251.wid && var224 >= 0 && var224 < var251.hei) {
                                    if (var216 < 0 || var216 >= var251.wid || var224 < 0 || var224 >= var251.hei || var251.collisions[var216 + var224 * var251.wid] & 1 != 0 && var251.collisions[var216 + var224 * var251.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var284 = null;
                                            } else {
                                                var284 = this._level.map;
                                            }
                                            if (var216 >= 0 && var216 < var284.wid && var224 >= 0 && var224 < var284.hei) {
                                                if (var284.collisions[var216 + var224 * var284.wid] & 8 != 0) {
                                                    if (var216 < 0 || var216 >= var284.wid || var224 + 1 < 0 || var224 + 1 >= var284.hei || var284.collisions[var216 + (var224 + 1) * var284.wid] & 1 != 0) {
                                                        var52 = var216 >= 0 && var216 < var284.wid && var224 - 1 >= 0 && var224 - 1 < var284.hei && var284.collisions[var216 + (var224 - 1) * var284.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var284 = null;
                                        } else {
                                            var284 = this._level.map;
                                        }
                                        if (var216 >= 0 && var216 < var284.wid && var224 >= 0 && var224 < var284.hei) {
                                            if (var284.collisions[var216 + var224 * var284.wid] & 8 != 0) {
                                                if (var216 < 0 || var216 >= var284.wid || var224 + 1 < 0 || var224 + 1 >= var284.hei || var284.collisions[var216 + (var224 + 1) * var284.wid] & 1 != 0) {
                                                    var52 = var216 >= 0 && var216 < var284.wid && var224 - 1 >= 0 && var224 - 1 < var284.hei && var284.collisions[var216 + (var224 - 1) * var284.wid] & 512 != 0;
                                                } else {
                                                    var52 = true;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                }
                                var var55: Bool;
                                if (!var52) {
                                    var var338: LevelMap;
                                    if (this._level == null) {
                                        var338 = null;
                                    } else {
                                        var338 = this._level.map;
                                    }
                                    var var340: Int;
                                    var340 = cast(null, Int);
                                    var var343: Int;
                                    var343 = var216 + var224 * var338.wid;
                                    if (var343 >= var338.fastSpots.length) {
                                        var55 = false;
                                    } else {
                                        var var56: SpotFlags;
                                        var56 = var338.fastSpots[var343];
                                        if (var56 != null) {
                                            var var348: Int;
                                            if (var340 > 31) {
                                                var348 = var56.high;
                                            } else {
                                                var348 = var56.low;
                                            }
                                            var55 = var348 & 1 << var340 != 0;
                                        } else {
                                            var55 = false;
                                        }
                                    }
                                } else {
                                    var55 = true;
                                }
                                var var464: Bool;
                                if (var55) {
                                    var var354: LevelMap;
                                    if (this._level == null) {
                                        var354 = null;
                                    } else {
                                        var354 = this._level.map;
                                    }
                                    var var30: LevelMap;
                                    var var58: Bool;
                                    if (var233 >= 0 && var233 < var354.wid && var246 >= 0 && var246 < var354.hei) {
                                        if (var233 < 0 || var233 >= var354.wid || var246 < 0 || var246 >= var354.hei || var354.collisions[var233 + var246 * var354.wid] & 1 != 0 && var354.collisions[var233 + var246 * var354.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var30 = null;
                                                } else {
                                                    var30 = this._level.map;
                                                }
                                                if (var233 >= 0 && var233 < var30.wid && var246 >= 0 && var246 < var30.hei) {
                                                    if (var30.collisions[var233 + var246 * var30.wid] & 8 != 0) {
                                                        if (var233 < 0 || var233 >= var30.wid || var246 + 1 < 0 || var246 + 1 >= var30.hei || var30.collisions[var233 + (var246 + 1) * var30.wid] & 1 != 0) {
                                                            var58 = var233 >= 0 && var233 < var30.wid && var246 - 1 >= 0 && var246 - 1 < var30.hei && var30.collisions[var233 + (var246 - 1) * var30.wid] & 512 != 0;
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
                                        if (false) {
                                            if (this._level == null) {
                                                var30 = null;
                                            } else {
                                                var30 = this._level.map;
                                            }
                                            if (var233 >= 0 && var233 < var30.wid && var246 >= 0 && var246 < var30.hei) {
                                                if (var30.collisions[var233 + var246 * var30.wid] & 8 != 0) {
                                                    if (var233 < 0 || var233 >= var30.wid || var246 + 1 < 0 || var246 + 1 >= var30.hei || var30.collisions[var233 + (var246 + 1) * var30.wid] & 1 != 0) {
                                                        var58 = var233 >= 0 && var233 < var30.wid && var246 - 1 >= 0 && var246 - 1 < var30.hei && var30.collisions[var233 + (var246 - 1) * var30.wid] & 512 != 0;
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
                                    var var59: Bool;
                                    if (!var58) {
                                        var var445: LevelMap;
                                        if (this._level == null) {
                                            var445 = null;
                                        } else {
                                            var445 = this._level.map;
                                        }
                                        var var447: Int;
                                        var447 = cast(null, Int);
                                        var var450: Int;
                                        var450 = var233 + var246 * var445.wid;
                                        if (var450 >= var445.fastSpots.length) {
                                            var59 = false;
                                        } else {
                                            var var455: SpotFlags;
                                            var455 = var445.fastSpots[var450];
                                            if (var455 != null) {
                                                var var459: Int;
                                                if (var447 > 31) {
                                                    var459 = var455.high;
                                                } else {
                                                    var459 = var455.low;
                                                }
                                                var59 = var459 & 1 << var447 != 0;
                                            } else {
                                                var59 = false;
                                            }
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                    var464 = !var59;
                                } else {
                                    var464 = true;
                                }
                                if (var464) {
                                    var210 = false;
                                } else {
                                    var var467: Int;
                                    var467 = var246 - var224;
                                    var var468: Int;
                                    var468 = var233 - var216;
                                    var var470: Int;
                                    var470 = (var467 < 0 ? -var467 : var467);
                                    var var472: Int;
                                    var472 = (var468 < 0 ? -var468 : var468);
                                    var var473: Bool;
                                    var473 = var470 > var472;
                                    if (var470 > var472) {
                                        var247 = var224;
                                        var248 = var216;
                                        var249 = var246;
                                        var47 = var233;
                                    }
                                    if (var249 < var247) {
                                        var var474: Int;
                                        var474 = var247;
                                        var247 = var249;
                                        var249 = var474;
                                        var var475: Int;
                                        var475 = var248;
                                        var248 = var47;
                                        var47 = var475;
                                    }
                                    var var476: Int;
                                    var476 = var249 - var247;
                                    var var477: Int;
                                    var477 = var47 - var248;
                                    var var479: Int;
                                    var479 = Math.floor((var47 - var248 < 0 ? -var477 : var477));
                                    var var483: Int;
                                    var483 = Math.floor(var476 / 2.0);
                                    var var63: Int;
                                    var63 = var248;
                                    var var64: Int;
                                    var64 = (var248 < var47 ? 1 : -1);
                                    var var484: Bool;
                                    var484 = true;
                                    if (var473) {
                                        var var66: Int;
                                        var66 = var249 + 1;
                                        for (var485 in var247...var66) {
                                            var var487: LevelMap;
                                            if (this._level == null) {
                                                var487 = null;
                                            } else {
                                                var487 = this._level.map;
                                            }
                                            var var520: LevelMap;
                                            var var526: Array<Int>;
                                            var var527: Int;
                                            var var529: Int;
                                            var var531: Int;
                                            var var72: Bool;
                                            if (var63 >= 0 && var63 < var487.wid && var485 >= 0 && var485 < var487.hei) {
                                                var var506: Bool;
                                                if (var63 >= 0 && var63 < var487.wid && var485 >= 0 && var485 < var487.hei) {
                                                    var wid2: Int;
                                                    wid2 = var487.wid;
                                                    var506 = var487.collisions[var63 + var485 * var487.wid] & 1 != 0;
                                                } else {
                                                    var506 = true;
                                                }
                                                if (var506) {
                                                    var wid3: Int;
                                                    wid3 = var487.wid;
                                                    if (var487.collisions[var63 + var485 * var487.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var520 = null;
                                                            } else {
                                                                var520 = this._level.map;
                                                            }
                                                            if (var63 >= 0 && var63 < var520.wid && var485 >= 0 && var485 < var520.hei) {
                                                                var526 = var520.collisions;
                                                                var527 = var520.wid;
                                                                var529 = var63 + var485 * var527;
                                                                var531 = var526[var529];
                                                                if (var531 & 8 != 0) {
                                                                    if (var63 < 0 || var63 >= var520.wid || var485 + 1 < 0 || var485 + 1 >= var520.hei || var520.collisions[var63 + (var485 + 1) * var520.wid] & 1 != 0) {
                                                                        var72 = var63 >= 0 && var63 < var520.wid && var485 - 1 >= 0 && var485 - 1 < var520.hei && var520.collisions[var63 + (var485 - 1) * var520.wid] & 512 != 0;
                                                                    } else {
                                                                        var72 = true;
                                                                    }
                                                                } else {
                                                                    var72 = false;
                                                                }
                                                            } else {
                                                                var72 = false;
                                                            }
                                                        } else {
                                                            var72 = false;
                                                        }
                                                    } else {
                                                        var72 = true;
                                                    }
                                                } else {
                                                    var72 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var520 = null;
                                                    } else {
                                                        var520 = this._level.map;
                                                    }
                                                    if (var63 >= 0 && var63 < var520.wid && var485 >= 0 && var485 < var520.hei) {
                                                        var526 = var520.collisions;
                                                        var527 = var520.wid;
                                                        var529 = var63 + var485 * var527;
                                                        var531 = var526[var529];
                                                        if (var531 & 8 != 0) {
                                                            if (var63 < 0 || var63 >= var520.wid || var485 + 1 < 0 || var485 + 1 >= var520.hei || var520.collisions[var63 + (var485 + 1) * var520.wid] & 1 != 0) {
                                                                var72 = var63 >= 0 && var63 < var520.wid && var485 - 1 >= 0 && var485 - 1 < var520.hei && var520.collisions[var63 + (var485 - 1) * var520.wid] & 512 != 0;
                                                            } else {
                                                                var72 = true;
                                                            }
                                                        } else {
                                                            var72 = false;
                                                        }
                                                    } else {
                                                        var72 = false;
                                                    }
                                                } else {
                                                    var72 = false;
                                                }
                                            }
                                            var var74: Bool;
                                            if (!var72) {
                                                var var574: LevelMap;
                                                if (this._level == null) {
                                                    var574 = null;
                                                } else {
                                                    var574 = this._level.map;
                                                }
                                                var var576: Int;
                                                var576 = cast(null, Int);
                                                var wid4: Int;
                                                wid4 = var574.wid;
                                                var var579: Int;
                                                var579 = var63 + var485 * var574.wid;
                                                if (var579 >= var574.fastSpots.length) {
                                                    var74 = false;
                                                } else {
                                                    var fastSpots2: Array<SpotFlags>;
                                                    fastSpots2 = cast var574.fastSpots;
                                                    var var584: SpotFlags;
                                                    var584 = var574.fastSpots[var579];
                                                    if (var584 != null) {
                                                        var var588: Int;
                                                        if (var576 > 31) {
                                                            var588 = var584.high;
                                                        } else {
                                                            var588 = var584.low;
                                                        }
                                                        var74 = var588 & 1 << var576 != 0;
                                                    } else {
                                                        var74 = false;
                                                    }
                                                }
                                            } else {
                                                var74 = true;
                                            }
                                            if (!var74) {
                                                var484 = false;
                                                break;
                                            }
                                            var var594: Int;
                                            var594 = var483 - var479;
                                            var483 = var594;
                                            if (var594 < 0) {
                                                var63 += var64;
                                                var483 += var476;
                                            }
                                        }
                                    } else {
                                        var var600: Int;
                                        var600 = var249 + 1;
                                        for (var601 in var247...var600) {
                                            var var603: LevelMap;
                                            if (this._level == null) {
                                                var603 = null;
                                            } else {
                                                var603 = this._level.map;
                                            }
                                            var var639: LevelMap;
                                            var var645: Array<Int>;
                                            var var646: Int;
                                            var var648: Int;
                                            var var650: Int;
                                            var var694: Bool;
                                            if (var601 >= 0 && var601 < var603.wid && var63 >= 0 && var63 < var603.hei) {
                                                var var625: Bool;
                                                if (var601 >= 0 && var601 < var603.wid && var63 >= 0 && var63 < var603.hei) {
                                                    var wid5: Int;
                                                    wid5 = var603.wid;
                                                    var625 = var603.collisions[var601 + var63 * var603.wid] & 1 != 0;
                                                } else {
                                                    var625 = true;
                                                }
                                                if (var625) {
                                                    var wid6: Int;
                                                    wid6 = var603.wid;
                                                    if (var603.collisions[var601 + var63 * var603.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var639 = null;
                                                            } else {
                                                                var639 = this._level.map;
                                                            }
                                                            if (var601 >= 0 && var601 < var639.wid && var63 >= 0 && var63 < var639.hei) {
                                                                var645 = var639.collisions;
                                                                var646 = var639.wid;
                                                                var648 = var601 + var63 * var646;
                                                                var650 = var645[var648];
                                                                if (var650 & 8 != 0) {
                                                                    if (var601 < 0 || var601 >= var639.wid || var63 + 1 < 0 || var63 + 1 >= var639.hei || var639.collisions[var601 + (var63 + 1) * var639.wid] & 1 != 0) {
                                                                        var694 = var601 >= 0 && var601 < var639.wid && var63 - 1 >= 0 && var63 - 1 < var639.hei && var639.collisions[var601 + (var63 - 1) * var639.wid] & 512 != 0;
                                                                    } else {
                                                                        var694 = true;
                                                                    }
                                                                } else {
                                                                    var694 = false;
                                                                }
                                                            } else {
                                                                var694 = false;
                                                            }
                                                        } else {
                                                            var694 = false;
                                                        }
                                                    } else {
                                                        var694 = true;
                                                    }
                                                } else {
                                                    var694 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var639 = null;
                                                    } else {
                                                        var639 = this._level.map;
                                                    }
                                                    if (var601 >= 0 && var601 < var639.wid && var63 >= 0 && var63 < var639.hei) {
                                                        var645 = var639.collisions;
                                                        var646 = var639.wid;
                                                        var648 = var601 + var63 * var646;
                                                        var650 = var645[var648];
                                                        if (var650 & 8 != 0) {
                                                            if (var601 < 0 || var601 >= var639.wid || var63 + 1 < 0 || var63 + 1 >= var639.hei || var639.collisions[var601 + (var63 + 1) * var639.wid] & 1 != 0) {
                                                                var694 = var601 >= 0 && var601 < var639.wid && var63 - 1 >= 0 && var63 - 1 < var639.hei && var639.collisions[var601 + (var63 - 1) * var639.wid] & 512 != 0;
                                                            } else {
                                                                var694 = true;
                                                            }
                                                        } else {
                                                            var694 = false;
                                                        }
                                                    } else {
                                                        var694 = false;
                                                    }
                                                } else {
                                                    var694 = false;
                                                }
                                            }
                                            var var704: Bool;
                                            if (!var694) {
                                                var var696: LevelMap;
                                                if (this._level == null) {
                                                    var696 = null;
                                                } else {
                                                    var696 = this._level.map;
                                                }
                                                var var698: Int;
                                                var698 = cast(null, Int);
                                                var wid7: Int;
                                                wid7 = var696.wid;
                                                var var701: Int;
                                                var701 = var601 + var63 * var696.wid;
                                                if (var701 >= var696.fastSpots.length) {
                                                    var704 = false;
                                                } else {
                                                    var fastSpots3: Array<SpotFlags>;
                                                    fastSpots3 = cast var696.fastSpots;
                                                    var var707: SpotFlags;
                                                    var707 = var696.fastSpots[var701];
                                                    if (var707 != null) {
                                                        var var711: Int;
                                                        if (var698 > 31) {
                                                            var711 = var707.high;
                                                        } else {
                                                            var711 = var707.low;
                                                        }
                                                        var704 = var711 & 1 << var698 != 0;
                                                    } else {
                                                        var704 = false;
                                                    }
                                                }
                                            } else {
                                                var704 = true;
                                            }
                                            if (!var704) {
                                                var484 = false;
                                                break;
                                            }
                                            var var717: Int;
                                            var717 = var483 - var479;
                                            var483 = var717;
                                            if (var717 < 0) {
                                                var63 += var64;
                                                var483 += var476;
                                            }
                                        }
                                    }
                                    var210 = var484;
                                }
                            } else {
                                var var721: Int;
                                var721 = var216;
                                var var722: Int;
                                var722 = var224;
                                var var723: Int;
                                var723 = var233;
                                var var724: Int;
                                var724 = var246;
                                var var75: ((Int, Int) -> Bool);
                                if (false) {
                                    var75 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var75 = this.isPositionEmpty;
                                }
                                if (var75(var216, var224) && var75(var233, var246)) {
                                    var var728: Int;
                                    var728 = var246 - var224;
                                    var var729: Int;
                                    var729 = var233 - var216;
                                    var var731: Int;
                                    var731 = (var728 < 0 ? -var728 : var728);
                                    var var733: Int;
                                    var733 = (var729 < 0 ? -var729 : var729);
                                    var var734: Bool;
                                    var734 = var731 > var733;
                                    if (var731 > var733) {
                                        var721 = var224;
                                        var722 = var216;
                                        var723 = var246;
                                        var724 = var233;
                                    }
                                    if (var723 < var721) {
                                        var var735: Int;
                                        var735 = var721;
                                        var721 = var723;
                                        var723 = var735;
                                        var var736: Int;
                                        var736 = var722;
                                        var722 = var724;
                                        var724 = var736;
                                    }
                                    var var737: Int;
                                    var737 = var723 - var721;
                                    var var738: Int;
                                    var738 = var724 - var722;
                                    var var742: Int;
                                    var742 = Math.floor((var724 - var722 < 0 ? -var738 : var738));
                                    var var746: Int;
                                    var746 = Math.floor(var737 / 2.0);
                                    var var747: Int;
                                    var747 = var722;
                                    var var748: Int;
                                    var748 = (var722 < var724 ? 1 : -1);
                                    var var749: Bool;
                                    var749 = true;
                                    if (var734) {
                                        var var752: Int;
                                        var752 = var723 + 1;
                                        for (var753 in var721...var752) {
                                            var var754: Bool;
                                            var754 = var75(var747, var753);
                                            if (!var754) {
                                                var749 = false;
                                                break;
                                            }
                                            var var756: Int;
                                            var756 = var746 - var742;
                                            var746 = var756;
                                            if (var756 < 0) {
                                                var747 += var748;
                                                var746 += var737;
                                            }
                                        }
                                    } else {
                                        var var762: Int;
                                        var762 = var723 + 1;
                                        for (var763 in var721...var762) {
                                            var var764: Bool;
                                            var764 = var75(var763, var747);
                                            if (!var764) {
                                                var749 = false;
                                                break;
                                            }
                                            var var766: Int;
                                            var766 = var746 - var742;
                                            var746 = var766;
                                            if (var766 < 0) {
                                                var747 += var748;
                                                var746 += var737;
                                            }
                                        }
                                    }
                                    var210 = var749;
                                } else {
                                    var210 = false;
                                }
                            }
                        }
                    } else {
                        var210 = false;
                    }
                    if (var210) {
                        super.get_mvWalk().hJumpWithoutChecks(this.aTarget.cx - this.cx, 0.5, 1.5);
                    }
                }
            } else {
                if (super.get_pf().left < this.cx) {
                    var move3: tool.AutoMove;
                    move3 = this.move;
                    var left2: Int;
                    left2 = super.get_pf().left;
                    var aTargetCx2: Int;
                    aTargetCx2 = this.aTarget.cx;
                    var var785: Int;
                    if (aTargetCx2 < left2) {
                        var785 = left2;
                    } else {
                        var785 = aTargetCx2;
                    }
                    var pf4: Platform;
                    pf4 = super.get_pf();
                    move3.goto(var785, pf4.walkY);
                } else {
                    var var857: Bool;
                    if (this.aTarget.cy >= this.cy) {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        if (aTarget5._level != null) {
                            var var795: LevelMap;
                            if (aTarget5._level == null) {
                                var795 = null;
                            } else {
                                var795 = aTarget5._level.map;
                            }
                            if (var795 != null) {
                                var var798: LevelMap;
                                if (aTarget5._level == null) {
                                    var798 = null;
                                } else {
                                    var798 = aTarget5._level.map;
                                }
                                var cx5: Int;
                                cx5 = aTarget5.cx;
                                var var803: Int;
                                var803 = aTarget5.cy + 1;
                                var var837: LevelMap;
                                var var839: Int;
                                var var840: Int;
                                if (cx5 < 0 || cx5 >= var798.wid || var803 < 0 || var803 >= var798.hei || var798.collisions[cx5 + var803 * var798.wid] & 1 != 0) {
                                    var yr3: Float;
                                    yr3 = aTarget5.yr;
                                    var var823: LevelMap;
                                    if (aTarget5._level == null) {
                                        var823 = null;
                                    } else {
                                        var823 = aTarget5._level.map;
                                    }
                                    var27 = var823.getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr);
                                    if (yr3 >= var27 && aTarget5.dy == 0.0) {
                                        var857 = true;
                                    } else {
                                        if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                            if (aTarget5._level == null) {
                                                var837 = null;
                                            } else {
                                                var837 = aTarget5._level.map;
                                            }
                                            var839 = aTarget5.cx;
                                            var840 = aTarget5.cy;
                                            var857 = var839 >= 0 && var839 < var837.wid && var840 >= 0 && var840 < var837.hei && var837.collisions[var839 + var840 * var837.wid] & 512 != 0;
                                        } else {
                                            var857 = false;
                                        }
                                    }
                                } else {
                                    if (!aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1) {
                                        if (aTarget5._level == null) {
                                            var837 = null;
                                        } else {
                                            var837 = aTarget5._level.map;
                                        }
                                        var839 = aTarget5.cx;
                                        var840 = aTarget5.cy;
                                        var857 = var839 >= 0 && var839 < var837.wid && var840 >= 0 && var840 < var837.hei && var837.collisions[var839 + var840 * var837.wid] & 512 != 0;
                                    } else {
                                        var857 = false;
                                    }
                                }
                            } else {
                                var857 = false;
                            }
                        } else {
                            var857 = false;
                        }
                    } else {
                        var857 = false;
                    }
                    var var891: Bool;
                    if (var857) {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var var860: Float;
                        if (aTarget6 == null) {
                            var860 = 99999.0;
                        } else {
                            var var862: Float;
                            if (aTarget6 == null) {
                                var862 = 99999.0;
                            } else {
                                var var872: Float;
                                var872 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var var885: Float;
                                var885 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                var862 = var872 * var872 + var885 * var885;
                            }
                            var860 = Math.sqrt(var862);
                        }
                        var891 = var860 <= dJump;
                    } else {
                        var891 = false;
                    }
                    var var937: Bool;
                    if (var891) {
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        var var921: Bool;
                        if (!Std.is(aTarget7, en.inter.Door) && !Std.is(aTarget7, en.active.EtheralDoorSocle)) {
                            var921 = false;
                        } else {
                            var var901: LevelMap;
                            if (this._level == null) {
                                var901 = null;
                            } else {
                                var901 = this._level.map;
                            }
                            var cx6: Int;
                            cx6 = aTarget7.cx;
                            var cy3: Int;
                            cy3 = aTarget7.cy;
                            var921 = cx6 < 0 || cx6 >= var901.wid || cy3 < 0 || cy3 >= var901.hei || var901.collisions[cx6 + cy3 * var901.wid] & 1 != 0;
                        }
                        if (var921) {
                            var937 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, false, null) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, false, null);
                        } else {
                            var var946: Int;
                            var946 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var var959: Int;
                            var959 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var var968: Int;
                            var968 = Std.int((aTarget7.cx + aTarget7.xr) * 24.0 / 24.0);
                            var var981: Int;
                            var981 = Std.int(((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var982: Int;
                                var982 = var946;
                                var var983: Int;
                                var983 = var959;
                                var var984: Int;
                                var984 = var968;
                                var var985: Int;
                                var985 = var981;
                                var var987: LevelMap;
                                if (this._level == null) {
                                    var987 = null;
                                } else {
                                    var987 = this._level.map;
                                }
                                var var1023: LevelMap;
                                var var1078: Bool;
                                if (var946 >= 0 && var946 < var987.wid && var959 >= 0 && var959 < var987.hei) {
                                    if (var946 < 0 || var946 >= var987.wid || var959 < 0 || var959 >= var987.hei || var987.collisions[var946 + var959 * var987.wid] & 1 != 0 && var987.collisions[var946 + var959 * var987.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var1023 = null;
                                            } else {
                                                var1023 = this._level.map;
                                            }
                                            if (var946 >= 0 && var946 < var1023.wid && var959 >= 0 && var959 < var1023.hei) {
                                                if (var1023.collisions[var946 + var959 * var1023.wid] & 8 != 0) {
                                                    if (var946 < 0 || var946 >= var1023.wid || var959 + 1 < 0 || var959 + 1 >= var1023.hei || var1023.collisions[var946 + (var959 + 1) * var1023.wid] & 1 != 0) {
                                                        var1078 = var946 >= 0 && var946 < var1023.wid && var959 - 1 >= 0 && var959 - 1 < var1023.hei && var1023.collisions[var946 + (var959 - 1) * var1023.wid] & 512 != 0;
                                                    } else {
                                                        var1078 = true;
                                                    }
                                                } else {
                                                    var1078 = false;
                                                }
                                            } else {
                                                var1078 = false;
                                            }
                                        } else {
                                            var1078 = false;
                                        }
                                    } else {
                                        var1078 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1023 = null;
                                        } else {
                                            var1023 = this._level.map;
                                        }
                                        if (var946 >= 0 && var946 < var1023.wid && var959 >= 0 && var959 < var1023.hei) {
                                            if (var1023.collisions[var946 + var959 * var1023.wid] & 8 != 0) {
                                                if (var946 < 0 || var946 >= var1023.wid || var959 + 1 < 0 || var959 + 1 >= var1023.hei || var1023.collisions[var946 + (var959 + 1) * var1023.wid] & 1 != 0) {
                                                    var1078 = var946 >= 0 && var946 < var1023.wid && var959 - 1 >= 0 && var959 - 1 < var1023.hei && var1023.collisions[var946 + (var959 - 1) * var1023.wid] & 512 != 0;
                                                } else {
                                                    var1078 = true;
                                                }
                                            } else {
                                                var1078 = false;
                                            }
                                        } else {
                                            var1078 = false;
                                        }
                                    } else {
                                        var1078 = false;
                                    }
                                }
                                var var1088: Bool;
                                if (!var1078) {
                                    var var1080: LevelMap;
                                    if (this._level == null) {
                                        var1080 = null;
                                    } else {
                                        var1080 = this._level.map;
                                    }
                                    var var1082: Int;
                                    var1082 = cast(null, Int);
                                    var var1085: Int;
                                    var1085 = var946 + var959 * var1080.wid;
                                    if (var1085 >= var1080.fastSpots.length) {
                                        var1088 = false;
                                    } else {
                                        var var1091: SpotFlags;
                                        var1091 = var1080.fastSpots[var1085];
                                        if (var1091 != null) {
                                            var var1095: Int;
                                            if (var1082 > 31) {
                                                var1095 = var1091.high;
                                            } else {
                                                var1095 = var1091.low;
                                            }
                                            var1088 = var1095 & 1 << var1082 != 0;
                                        } else {
                                            var1088 = false;
                                        }
                                    }
                                } else {
                                    var1088 = true;
                                }
                                var var1215: Bool;
                                if (var1088) {
                                    var var1101: LevelMap;
                                    if (this._level == null) {
                                        var1101 = null;
                                    } else {
                                        var1101 = this._level.map;
                                    }
                                    var var1137: LevelMap;
                                    var var1192: Bool;
                                    if (var968 >= 0 && var968 < var1101.wid && var981 >= 0 && var981 < var1101.hei) {
                                        if (var968 < 0 || var968 >= var1101.wid || var981 < 0 || var981 >= var1101.hei || var1101.collisions[var968 + var981 * var1101.wid] & 1 != 0 && var1101.collisions[var968 + var981 * var1101.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1137 = null;
                                                } else {
                                                    var1137 = this._level.map;
                                                }
                                                if (var968 >= 0 && var968 < var1137.wid && var981 >= 0 && var981 < var1137.hei) {
                                                    if (var1137.collisions[var968 + var981 * var1137.wid] & 8 != 0) {
                                                        if (var968 < 0 || var968 >= var1137.wid || var981 + 1 < 0 || var981 + 1 >= var1137.hei || var1137.collisions[var968 + (var981 + 1) * var1137.wid] & 1 != 0) {
                                                            var1192 = var968 >= 0 && var968 < var1137.wid && var981 - 1 >= 0 && var981 - 1 < var1137.hei && var1137.collisions[var968 + (var981 - 1) * var1137.wid] & 512 != 0;
                                                        } else {
                                                            var1192 = true;
                                                        }
                                                    } else {
                                                        var1192 = false;
                                                    }
                                                } else {
                                                    var1192 = false;
                                                }
                                            } else {
                                                var1192 = false;
                                            }
                                        } else {
                                            var1192 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1137 = null;
                                            } else {
                                                var1137 = this._level.map;
                                            }
                                            if (var968 >= 0 && var968 < var1137.wid && var981 >= 0 && var981 < var1137.hei) {
                                                if (var1137.collisions[var968 + var981 * var1137.wid] & 8 != 0) {
                                                    if (var968 < 0 || var968 >= var1137.wid || var981 + 1 < 0 || var981 + 1 >= var1137.hei || var1137.collisions[var968 + (var981 + 1) * var1137.wid] & 1 != 0) {
                                                        var1192 = var968 >= 0 && var968 < var1137.wid && var981 - 1 >= 0 && var981 - 1 < var1137.hei && var1137.collisions[var968 + (var981 - 1) * var1137.wid] & 512 != 0;
                                                    } else {
                                                        var1192 = true;
                                                    }
                                                } else {
                                                    var1192 = false;
                                                }
                                            } else {
                                                var1192 = false;
                                            }
                                        } else {
                                            var1192 = false;
                                        }
                                    }
                                    var var1202: Bool;
                                    if (!var1192) {
                                        var var1194: LevelMap;
                                        if (this._level == null) {
                                            var1194 = null;
                                        } else {
                                            var1194 = this._level.map;
                                        }
                                        var var1196: Int;
                                        var1196 = cast(null, Int);
                                        var var1199: Int;
                                        var1199 = var968 + var981 * var1194.wid;
                                        if (var1199 >= var1194.fastSpots.length) {
                                            var1202 = false;
                                        } else {
                                            var var1205: SpotFlags;
                                            var1205 = var1194.fastSpots[var1199];
                                            if (var1205 != null) {
                                                var var1209: Int;
                                                if (var1196 > 31) {
                                                    var1209 = var1205.high;
                                                } else {
                                                    var1209 = var1205.low;
                                                }
                                                var1202 = var1209 & 1 << var1196 != 0;
                                            } else {
                                                var1202 = false;
                                            }
                                        }
                                    } else {
                                        var1202 = true;
                                    }
                                    var1215 = !var1202;
                                } else {
                                    var1215 = true;
                                }
                                if (var1215) {
                                    var937 = false;
                                } else {
                                    var var1218: Int;
                                    var1218 = var981 - var959;
                                    var var1219: Int;
                                    var1219 = var968 - var946;
                                    var var1221: Int;
                                    var1221 = (var1218 < 0 ? -var1218 : var1218);
                                    var var1223: Int;
                                    var1223 = (var1219 < 0 ? -var1219 : var1219);
                                    var var1224: Bool;
                                    var1224 = var1221 > var1223;
                                    if (var1221 > var1223) {
                                        var982 = var959;
                                        var983 = var946;
                                        var984 = var981;
                                        var985 = var968;
                                    }
                                    if (var984 < var982) {
                                        var var1225: Int;
                                        var1225 = var982;
                                        var982 = var984;
                                        var984 = var1225;
                                        var var1226: Int;
                                        var1226 = var983;
                                        var983 = var985;
                                        var985 = var1226;
                                    }
                                    var var1227: Int;
                                    var1227 = var984 - var982;
                                    var var1228: Int;
                                    var1228 = var985 - var983;
                                    var var1232: Int;
                                    var1232 = Math.floor((var985 - var983 < 0 ? -var1228 : var1228));
                                    var var1236: Int;
                                    var1236 = Math.floor(var1227 / 2.0);
                                    var var1237: Int;
                                    var1237 = var983;
                                    var var1238: Int;
                                    var1238 = (var983 < var985 ? 1 : -1);
                                    var var1239: Bool;
                                    var1239 = true;
                                    if (var1224) {
                                        var var1242: Int;
                                        var1242 = var984 + 1;
                                        for (var1243 in var982...var1242) {
                                            var var1245: LevelMap;
                                            if (this._level == null) {
                                                var1245 = null;
                                            } else {
                                                var1245 = this._level.map;
                                            }
                                            var var1281: LevelMap;
                                            var var1287: Array<Int>;
                                            var var1288: Int;
                                            var var1290: Int;
                                            var var1292: Int;
                                            var var1336: Bool;
                                            if (var1237 >= 0 && var1237 < var1245.wid && var1243 >= 0 && var1243 < var1245.hei) {
                                                var var1267: Bool;
                                                if (var1237 >= 0 && var1237 < var1245.wid && var1243 >= 0 && var1243 < var1245.hei) {
                                                    var wid8: Int;
                                                    wid8 = var1245.wid;
                                                    var1267 = var1245.collisions[var1237 + var1243 * var1245.wid] & 1 != 0;
                                                } else {
                                                    var1267 = true;
                                                }
                                                if (var1267) {
                                                    var wid9: Int;
                                                    wid9 = var1245.wid;
                                                    if (var1245.collisions[var1237 + var1243 * var1245.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1281 = null;
                                                            } else {
                                                                var1281 = this._level.map;
                                                            }
                                                            if (var1237 >= 0 && var1237 < var1281.wid && var1243 >= 0 && var1243 < var1281.hei) {
                                                                var1287 = var1281.collisions;
                                                                var1288 = var1281.wid;
                                                                var1290 = var1237 + var1243 * var1288;
                                                                var1292 = var1287[var1290];
                                                                if (var1292 & 8 != 0) {
                                                                    if (var1237 < 0 || var1237 >= var1281.wid || var1243 + 1 < 0 || var1243 + 1 >= var1281.hei || var1281.collisions[var1237 + (var1243 + 1) * var1281.wid] & 1 != 0) {
                                                                        var1336 = var1237 >= 0 && var1237 < var1281.wid && var1243 - 1 >= 0 && var1243 - 1 < var1281.hei && var1281.collisions[var1237 + (var1243 - 1) * var1281.wid] & 512 != 0;
                                                                    } else {
                                                                        var1336 = true;
                                                                    }
                                                                } else {
                                                                    var1336 = false;
                                                                }
                                                            } else {
                                                                var1336 = false;
                                                            }
                                                        } else {
                                                            var1336 = false;
                                                        }
                                                    } else {
                                                        var1336 = true;
                                                    }
                                                } else {
                                                    var1336 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1281 = null;
                                                    } else {
                                                        var1281 = this._level.map;
                                                    }
                                                    if (var1237 >= 0 && var1237 < var1281.wid && var1243 >= 0 && var1243 < var1281.hei) {
                                                        var1287 = var1281.collisions;
                                                        var1288 = var1281.wid;
                                                        var1290 = var1237 + var1243 * var1288;
                                                        var1292 = var1287[var1290];
                                                        if (var1292 & 8 != 0) {
                                                            if (var1237 < 0 || var1237 >= var1281.wid || var1243 + 1 < 0 || var1243 + 1 >= var1281.hei || var1281.collisions[var1237 + (var1243 + 1) * var1281.wid] & 1 != 0) {
                                                                var1336 = var1237 >= 0 && var1237 < var1281.wid && var1243 - 1 >= 0 && var1243 - 1 < var1281.hei && var1281.collisions[var1237 + (var1243 - 1) * var1281.wid] & 512 != 0;
                                                            } else {
                                                                var1336 = true;
                                                            }
                                                        } else {
                                                            var1336 = false;
                                                        }
                                                    } else {
                                                        var1336 = false;
                                                    }
                                                } else {
                                                    var1336 = false;
                                                }
                                            }
                                            var var1346: Bool;
                                            if (!var1336) {
                                                var var1338: LevelMap;
                                                if (this._level == null) {
                                                    var1338 = null;
                                                } else {
                                                    var1338 = this._level.map;
                                                }
                                                var var1340: Int;
                                                var1340 = cast(null, Int);
                                                var wid10: Int;
                                                wid10 = var1338.wid;
                                                var var1343: Int;
                                                var1343 = var1237 + var1243 * var1338.wid;
                                                if (var1343 >= var1338.fastSpots.length) {
                                                    var1346 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var1338.fastSpots;
                                                    var var1349: SpotFlags;
                                                    var1349 = var1338.fastSpots[var1343];
                                                    if (var1349 != null) {
                                                        var var1353: Int;
                                                        if (var1340 > 31) {
                                                            var1353 = var1349.high;
                                                        } else {
                                                            var1353 = var1349.low;
                                                        }
                                                        var1346 = var1353 & 1 << var1340 != 0;
                                                    } else {
                                                        var1346 = false;
                                                    }
                                                }
                                            } else {
                                                var1346 = true;
                                            }
                                            if (!var1346) {
                                                var1239 = false;
                                                break;
                                            }
                                            var var1359: Int;
                                            var1359 = var1236 - var1232;
                                            var1236 = var1359;
                                            if (var1359 < 0) {
                                                var1237 += var1238;
                                                var1236 += var1227;
                                            }
                                        }
                                    } else {
                                        var var1365: Int;
                                        var1365 = var984 + 1;
                                        for (var1366 in var982...var1365) {
                                            var var1368: LevelMap;
                                            if (this._level == null) {
                                                var1368 = null;
                                            } else {
                                                var1368 = this._level.map;
                                            }
                                            var var1404: LevelMap;
                                            var var1410: Array<Int>;
                                            var var1411: Int;
                                            var var1413: Int;
                                            var var1415: Int;
                                            var var1459: Bool;
                                            if (var1366 >= 0 && var1366 < var1368.wid && var1237 >= 0 && var1237 < var1368.hei) {
                                                var var1390: Bool;
                                                if (var1366 >= 0 && var1366 < var1368.wid && var1237 >= 0 && var1237 < var1368.hei) {
                                                    var wid11: Int;
                                                    wid11 = var1368.wid;
                                                    var1390 = var1368.collisions[var1366 + var1237 * var1368.wid] & 1 != 0;
                                                } else {
                                                    var1390 = true;
                                                }
                                                if (var1390) {
                                                    var wid12: Int;
                                                    wid12 = var1368.wid;
                                                    if (var1368.collisions[var1366 + var1237 * var1368.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var1404 = null;
                                                            } else {
                                                                var1404 = this._level.map;
                                                            }
                                                            if (var1366 >= 0 && var1366 < var1404.wid && var1237 >= 0 && var1237 < var1404.hei) {
                                                                var1410 = var1404.collisions;
                                                                var1411 = var1404.wid;
                                                                var1413 = var1366 + var1237 * var1411;
                                                                var1415 = var1410[var1413];
                                                                if (var1415 & 8 != 0) {
                                                                    if (var1366 < 0 || var1366 >= var1404.wid || var1237 + 1 < 0 || var1237 + 1 >= var1404.hei || var1404.collisions[var1366 + (var1237 + 1) * var1404.wid] & 1 != 0) {
                                                                        var1459 = var1366 >= 0 && var1366 < var1404.wid && var1237 - 1 >= 0 && var1237 - 1 < var1404.hei && var1404.collisions[var1366 + (var1237 - 1) * var1404.wid] & 512 != 0;
                                                                    } else {
                                                                        var1459 = true;
                                                                    }
                                                                } else {
                                                                    var1459 = false;
                                                                }
                                                            } else {
                                                                var1459 = false;
                                                            }
                                                        } else {
                                                            var1459 = false;
                                                        }
                                                    } else {
                                                        var1459 = true;
                                                    }
                                                } else {
                                                    var1459 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1404 = null;
                                                    } else {
                                                        var1404 = this._level.map;
                                                    }
                                                    if (var1366 >= 0 && var1366 < var1404.wid && var1237 >= 0 && var1237 < var1404.hei) {
                                                        var1410 = var1404.collisions;
                                                        var1411 = var1404.wid;
                                                        var1413 = var1366 + var1237 * var1411;
                                                        var1415 = var1410[var1413];
                                                        if (var1415 & 8 != 0) {
                                                            if (var1366 < 0 || var1366 >= var1404.wid || var1237 + 1 < 0 || var1237 + 1 >= var1404.hei || var1404.collisions[var1366 + (var1237 + 1) * var1404.wid] & 1 != 0) {
                                                                var1459 = var1366 >= 0 && var1366 < var1404.wid && var1237 - 1 >= 0 && var1237 - 1 < var1404.hei && var1404.collisions[var1366 + (var1237 - 1) * var1404.wid] & 512 != 0;
                                                            } else {
                                                                var1459 = true;
                                                            }
                                                        } else {
                                                            var1459 = false;
                                                        }
                                                    } else {
                                                        var1459 = false;
                                                    }
                                                } else {
                                                    var1459 = false;
                                                }
                                            }
                                            var var1469: Bool;
                                            if (!var1459) {
                                                var var1461: LevelMap;
                                                if (this._level == null) {
                                                    var1461 = null;
                                                } else {
                                                    var1461 = this._level.map;
                                                }
                                                var var1463: Int;
                                                var1463 = cast(null, Int);
                                                var wid13: Int;
                                                wid13 = var1461.wid;
                                                var var1466: Int;
                                                var1466 = var1366 + var1237 * var1461.wid;
                                                if (var1466 >= var1461.fastSpots.length) {
                                                    var1469 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var1461.fastSpots;
                                                    var var1472: SpotFlags;
                                                    var1472 = var1461.fastSpots[var1466];
                                                    if (var1472 != null) {
                                                        var var1476: Int;
                                                        if (var1463 > 31) {
                                                            var1476 = var1472.high;
                                                        } else {
                                                            var1476 = var1472.low;
                                                        }
                                                        var1469 = var1476 & 1 << var1463 != 0;
                                                    } else {
                                                        var1469 = false;
                                                    }
                                                }
                                            } else {
                                                var1469 = true;
                                            }
                                            if (!var1469) {
                                                var1239 = false;
                                                break;
                                            }
                                            var var1482: Int;
                                            var1482 = var1236 - var1232;
                                            var1236 = var1482;
                                            if (var1482 < 0) {
                                                var1237 += var1238;
                                                var1236 += var1227;
                                            }
                                        }
                                    }
                                    var937 = var1239;
                                }
                            } else {
                                var var1486: Int;
                                var1486 = var946;
                                var var1487: Int;
                                var1487 = var959;
                                var var1488: Int;
                                var1488 = var968;
                                var var1489: Int;
                                var1489 = var981;
                                var var1490: ((Int, Int) -> Bool);
                                if (false) {
                                    var1490 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var1490 = this.isPositionEmpty;
                                }
                                if (var1490(var946, var959) && var1490(var968, var981)) {
                                    var var1494: Int;
                                    var1494 = var981 - var959;
                                    var var1495: Int;
                                    var1495 = var968 - var946;
                                    var var1497: Int;
                                    var1497 = (var1494 < 0 ? -var1494 : var1494);
                                    var var1499: Int;
                                    var1499 = (var1495 < 0 ? -var1495 : var1495);
                                    var var1500: Bool;
                                    var1500 = var1497 > var1499;
                                    if (var1497 > var1499) {
                                        var1486 = var959;
                                        var1487 = var946;
                                        var1488 = var981;
                                        var1489 = var968;
                                    }
                                    if (var1488 < var1486) {
                                        var var1501: Int;
                                        var1501 = var1486;
                                        var1486 = var1488;
                                        var1488 = var1501;
                                        var var1502: Int;
                                        var1502 = var1487;
                                        var1487 = var1489;
                                        var1489 = var1502;
                                    }
                                    var var1503: Int;
                                    var1503 = var1488 - var1486;
                                    var var1504: Int;
                                    var1504 = var1489 - var1487;
                                    var var1508: Int;
                                    var1508 = Math.floor((var1489 - var1487 < 0 ? -var1504 : var1504));
                                    var var1512: Int;
                                    var1512 = Math.floor(var1503 / 2.0);
                                    var var1513: Int;
                                    var1513 = var1487;
                                    var var1514: Int;
                                    var1514 = (var1487 < var1489 ? 1 : -1);
                                    var var1515: Bool;
                                    var1515 = true;
                                    if (var1500) {
                                        var var1518: Int;
                                        var1518 = var1488 + 1;
                                        for (var1519 in var1486...var1518) {
                                            var var1520: Bool;
                                            var1520 = var1490(var1513, var1519);
                                            if (!var1520) {
                                                var1515 = false;
                                                break;
                                            }
                                            var var1522: Int;
                                            var1522 = var1512 - var1508;
                                            var1512 = var1522;
                                            if (var1522 < 0) {
                                                var1513 += var1514;
                                                var1512 += var1503;
                                            }
                                        }
                                    } else {
                                        var var1528: Int;
                                        var1528 = var1488 + 1;
                                        for (var1529 in var1486...var1528) {
                                            var var1530: Bool;
                                            var1530 = var1490(var1529, var1513);
                                            if (!var1530) {
                                                var1515 = false;
                                                break;
                                            }
                                            var var1532: Int;
                                            var1532 = var1512 - var1508;
                                            var1512 = var1532;
                                            if (var1532 < 0) {
                                                var1513 += var1514;
                                                var1512 += var1503;
                                            }
                                        }
                                    }
                                    var937 = var1515;
                                } else {
                                    var937 = false;
                                }
                            }
                        }
                    } else {
                        var937 = false;
                    }
                    if (var937) {
                        super.get_mvWalk().hJumpWithoutChecks(this.aTarget.cx - this.cx, 0.5, 1.5);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Worm.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Worm.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var oldDir2: Int = this.oldDir;
        if (oldDir2 >= 0 && oldDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = oldDir2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), oldDir2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("oldDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Worm.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.crawl = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.oldDir = var8;
    }

    public static function __anon_28924(atk: __ClosureCtx_14377): Void {
        (switch (atk) { case __ClosureCtx_14377.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).xr) * 24.0 + (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).dir * 25, ((switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).hei * 0.5, (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).dir, 0.35, (switch (atk) { case __ClosureCtx_14377.Ctx(__param, _): __param; }).getCastSpeed(), null);
        var anim: AnimManager = (switch (atk) { case __ClosureCtx_14377.Ctx(_, __param): __param; }).spr.get_anim();
        anim.play("atk", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
    }
}
