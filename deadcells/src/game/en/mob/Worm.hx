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
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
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
        atk.dynOnAttackAnim = (__anon_28924).bind(__ClosureCtx_14377.Ctx(atk, this));
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
    }

    public override function getMovePauseMul(): Float {
        return super.getMovePauseMul() + (this.aTarget != null ? 0.25 : 1.0);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() + (this.aTarget != null ? 2 : 1);
    }

    public override function onDie(): Void {
        var g: en.Grenade;
        var var64: Float;
        var var68: Float;
        var gSpr: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var36: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var99: LibGroup;
        var var41: FrameData;
        var var142: Float;
        var var145: Float;
        var gCd: tool.Cooldown;
        var gCd2: tool.Cooldown;
        var var151: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("egg");
        var propsCount: Null<Int> = inf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            g = new en.Grenade(this, 3.0);
            g.init();
            this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_leech_egg_charge.wav", hxd.res.Sound) : hxd.res.Sound), g, null, null, null);
            var64 = 0.05 + Math.random() * 0.3;
            var68 = 0.1 + Math.random() * 0.5;
            g.throwFree(var64 * (i % 2 == 0 ? -1 : 1), -var68);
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
                lib3 = gSpr.lib;
                groupName2 = gSpr.groupName;
                if (groupName2 == null) {
                    var36 = lib3.currentGroup;
                } else {
                    var36 = lib3.groups.get(groupName2);
                }
                gSpr.group = var36;
                lib2 = gSpr.lib;
                groupName3 = gSpr.groupName;
                if (groupName3 == null) {
                    var99 = lib2.currentGroup;
                } else {
                    var99 = lib2.groups.get(groupName3);
                }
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
            var142 = cast(inf.props.triggerDelay, Float) + i * 0.25;
            var145 = Math.random() * 0.15;
            gCd = g.cd;
            gCd2 = g.cd;
            var151 = Math.ffloor((var142 + var145) * g.cd.baseFps * 1000.0) / 1000.0;
            fastCheck2 = gCd.fastCheck;
            get2 = gCd.fastCheck.get(369098752);
            if (get2 == null || var151 >= get2.frames || !false) {
                if (var151 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        gCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        gCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var151;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(369098752, var151);
                        gCd.fastCheck.set(369098752, cdInst);
                        gCd.cdList.push(cdInst);
                    }
                }
            }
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
        var spr3: HSprite;
        var var53: Float;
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
        var cx2: Int;
        var pf3: Platform;
        var move2: tool.AutoMove;
        var pf: Platform;
        var var89: Int;
        var aTargetCx: Int;
        var var92: Int;
        var pf2: Platform;
        var aTarget2: Entity;
        var var17: LevelMap;
        var var100: LevelMap;
        var cx3: Int;
        var var105: Int;
        var yr2: Float;
        var var18: LevelMap;
        var groundYr: Float;
        var var28: Bool;
        var var129: LevelMap;
        var var131: Int;
        var var132: Int;
        var aTarget3: Entity;
        var var148: Float;
        var var27: Float;
        var var155: Float;
        var var168: Float;
        var var38: Bool;
        var aTarget4: Entity;
        var var43: Bool;
        var var178: LevelMap;
        var cx4: Int;
        var cy2: Int;
        var var210: Bool;
        var var216: Int;
        var var224: Int;
        var var233: Int;
        var var246: Int;
        var var247: Int;
        var var248: Int;
        var var249: Int;
        var var47: Int;
        var var251: LevelMap;
        var var284: LevelMap;
        var var52: Bool;
        var var338: LevelMap;
        var var340: Int;
        var var343: Int;
        var var55: Bool;
        var var56: SpotFlags;
        var var348: Int;
        var var354: LevelMap;
        var var30: LevelMap;
        var var58: Bool;
        var var445: LevelMap;
        var var447: Int;
        var var450: Int;
        var var59: Bool;
        var var455: SpotFlags;
        var var459: Int;
        var var464: Bool;
        var var467: Int;
        var var468: Int;
        var var470: Int;
        var var472: Int;
        var var473: Bool;
        var var474: Int;
        var var475: Int;
        var var476: Int;
        var var477: Int;
        var var479: Int;
        var var483: Int;
        var var63: Int;
        var var64: Int;
        var var484: Bool;
        var var66: Int;
        var var487: LevelMap;
        var wid2: Int;
        var var506: Bool;
        var wid3: Int;
        var var520: LevelMap;
        var var526: Array<Int>;
        var var527: Int;
        var var529: Int;
        var var531: Int;
        var var72: Bool;
        var var574: LevelMap;
        var var576: Int;
        var wid4: Int;
        var var579: Int;
        var var74: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var584: SpotFlags;
        var var588: Int;
        var var594: Int;
        var var600: Int;
        var var603: LevelMap;
        var wid5: Int;
        var var625: Bool;
        var wid6: Int;
        var var639: LevelMap;
        var var645: Array<Int>;
        var var646: Int;
        var var648: Int;
        var var650: Int;
        var var694: Bool;
        var var696: LevelMap;
        var var698: Int;
        var wid7: Int;
        var var701: Int;
        var var704: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var707: SpotFlags;
        var var711: Int;
        var var717: Int;
        var var721: Int;
        var var722: Int;
        var var723: Int;
        var var724: Int;
        var var75: ((Int, Int) -> Bool);
        var var728: Int;
        var var729: Int;
        var var731: Int;
        var var733: Int;
        var var734: Bool;
        var var735: Int;
        var var736: Int;
        var var737: Int;
        var var738: Int;
        var var742: Int;
        var var746: Int;
        var var747: Int;
        var var748: Int;
        var var749: Bool;
        var var752: Int;
        var var754: Bool;
        var var756: Int;
        var var762: Int;
        var var764: Bool;
        var var766: Int;
        var move3: tool.AutoMove;
        var left2: Int;
        var aTargetCx2: Int;
        var var785: Int;
        var pf4: Platform;
        var aTarget5: Entity;
        var var795: LevelMap;
        var var798: LevelMap;
        var cx5: Int;
        var var803: Int;
        var yr3: Float;
        var var823: LevelMap;
        var var857: Bool;
        var var837: LevelMap;
        var var839: Int;
        var var840: Int;
        var aTarget6: Entity;
        var var860: Float;
        var var862: Float;
        var var872: Float;
        var var885: Float;
        var var891: Bool;
        var aTarget7: Entity;
        var var921: Bool;
        var var901: LevelMap;
        var cx6: Int;
        var cy3: Int;
        var var937: Bool;
        var var946: Int;
        var var959: Int;
        var var968: Int;
        var var981: Int;
        var var982: Int;
        var var983: Int;
        var var984: Int;
        var var985: Int;
        var var987: LevelMap;
        var var1023: LevelMap;
        var var1078: Bool;
        var var1080: LevelMap;
        var var1082: Int;
        var var1085: Int;
        var var1088: Bool;
        var var1091: SpotFlags;
        var var1095: Int;
        var var1101: LevelMap;
        var var1137: LevelMap;
        var var1192: Bool;
        var var1194: LevelMap;
        var var1196: Int;
        var var1199: Int;
        var var1202: Bool;
        var var1205: SpotFlags;
        var var1209: Int;
        var var1215: Bool;
        var var1218: Int;
        var var1219: Int;
        var var1221: Int;
        var var1223: Int;
        var var1224: Bool;
        var var1225: Int;
        var var1226: Int;
        var var1227: Int;
        var var1228: Int;
        var var1232: Int;
        var var1236: Int;
        var var1237: Int;
        var var1238: Int;
        var var1239: Bool;
        var var1242: Int;
        var var1245: LevelMap;
        var wid8: Int;
        var var1267: Bool;
        var wid9: Int;
        var var1281: LevelMap;
        var var1287: Array<Int>;
        var var1288: Int;
        var var1290: Int;
        var var1292: Int;
        var var1336: Bool;
        var var1338: LevelMap;
        var var1340: Int;
        var wid10: Int;
        var var1343: Int;
        var var1346: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1349: SpotFlags;
        var var1353: Int;
        var var1359: Int;
        var var1365: Int;
        var var1368: LevelMap;
        var wid11: Int;
        var var1390: Bool;
        var wid12: Int;
        var var1404: LevelMap;
        var var1410: Array<Int>;
        var var1411: Int;
        var var1413: Int;
        var var1415: Int;
        var var1459: Bool;
        var var1461: LevelMap;
        var var1463: Int;
        var wid13: Int;
        var var1466: Int;
        var var1469: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1472: SpotFlags;
        var var1476: Int;
        var var1482: Int;
        var var1486: Int;
        var var1487: Int;
        var var1488: Int;
        var var1489: Int;
        var var1490: ((Int, Int) -> Bool);
        var var1494: Int;
        var var1495: Int;
        var var1497: Int;
        var var1499: Int;
        var var1500: Bool;
        var var1501: Int;
        var var1502: Int;
        var var1503: Int;
        var var1504: Int;
        var var1508: Int;
        var var1512: Int;
        var var1513: Int;
        var var1514: Int;
        var var1515: Bool;
        var var1518: Int;
        var var1520: Bool;
        var var1522: Int;
        var var1528: Int;
        var var1530: Bool;
        var var1532: Int;
        if (super.get_pf() == null) {
            return;
        }
        var dJump: Int = 6;
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (this.cx < this.aTarget.cx) {
                cx2 = this.cx;
                pf3 = super.get_pf();
                if (cx2 < pf3.left + pf3.wid - 1) {
                    move2 = this.move;
                    pf = super.get_pf();
                    var89 = pf.left + pf.wid - 1;
                    aTargetCx = this.aTarget.cx;
                    if (var89 < aTargetCx) {
                        var92 = var89;
                    } else {
                        var92 = aTargetCx;
                    }
                    pf2 = super.get_pf();
                    move2.goto(var92, pf2.walkY);
                } else {
                    if (this.aTarget.cy >= this.cy) {
                        aTarget2 = this.aTarget;
                        if (aTarget2._level != null) {
                            if (aTarget2._level == null) {
                                var17 = null;
                            } else {
                                var17 = aTarget2._level.map;
                            }
                            if (var17 != null) {
                                if (aTarget2._level == null) {
                                    var100 = null;
                                } else {
                                    var100 = aTarget2._level.map;
                                }
                                cx3 = aTarget2.cx;
                                var105 = aTarget2.cy + 1;
                                if (cx3 < 0 || cx3 >= var100.wid || var105 < 0 || var105 >= var100.hei || var100.collisions[cx3 + var105 * var100.wid] & 1 != 0) {
                                    yr2 = aTarget2.yr;
                                    if (aTarget2._level == null) {
                                        var18 = null;
                                    } else {
                                        var18 = aTarget2._level.map;
                                    }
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
                    if (var28) {
                        aTarget3 = this.aTarget;
                        if (aTarget3 == null) {
                            var148 = 99999.0;
                        } else {
                            if (aTarget3 == null) {
                                var27 = 99999.0;
                            } else {
                                var155 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                                var168 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                                var27 = var155 * var155 + var168 * var168;
                            }
                            var148 = Math.sqrt(var27);
                        }
                        var38 = var148 <= dJump;
                    } else {
                        var38 = false;
                    }
                    if (var38) {
                        aTarget4 = this.aTarget;
                        if (!Std.is(aTarget4, en.inter.Door) && !Std.is(aTarget4, en.active.EtheralDoorSocle)) {
                            var43 = false;
                        } else {
                            if (this._level == null) {
                                var178 = null;
                            } else {
                                var178 = this._level.map;
                            }
                            cx4 = aTarget4.cx;
                            cy2 = aTarget4.cy;
                            var43 = cx4 < 0 || cx4 >= var178.wid || cy2 < 0 || cy2 >= var178.hei || var178.collisions[cx4 + cy2 * var178.wid] & 1 != 0;
                        }
                        if (var43) {
                            var210 = super.sightCheckCase(aTarget4.cx - 1, aTarget4.cy, false, null) || super.sightCheckCase(aTarget4.cx + 1, aTarget4.cy, false, null);
                        } else {
                            var216 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var224 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var233 = Std.int((aTarget4.cx + aTarget4.xr) * 24.0 / 24.0);
                            var246 = Std.int(((aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5) / 24.0);
                            if (null != null) {
                                var247 = var216;
                                var248 = var224;
                                var249 = var233;
                                var47 = var246;
                                if (this._level == null) {
                                    var251 = null;
                                } else {
                                    var251 = this._level.map;
                                }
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
                                if (!var52) {
                                    if (this._level == null) {
                                        var338 = null;
                                    } else {
                                        var338 = this._level.map;
                                    }
                                    var340 = cast(null, Int);
                                    var343 = var216 + var224 * var338.wid;
                                    if (var343 >= var338.fastSpots.length) {
                                        var55 = false;
                                    } else {
                                        var56 = var338.fastSpots[var343];
                                        if (var56 != null) {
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
                                if (var55) {
                                    if (this._level == null) {
                                        var354 = null;
                                    } else {
                                        var354 = this._level.map;
                                    }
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
                                    if (!var58) {
                                        if (this._level == null) {
                                            var445 = null;
                                        } else {
                                            var445 = this._level.map;
                                        }
                                        var447 = cast(null, Int);
                                        var450 = var233 + var246 * var445.wid;
                                        if (var450 >= var445.fastSpots.length) {
                                            var59 = false;
                                        } else {
                                            var455 = var445.fastSpots[var450];
                                            if (var455 != null) {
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
                                    var467 = var246 - var224;
                                    var468 = var233 - var216;
                                    var470 = (var467 < 0 ? -var467 : var467);
                                    var472 = (var468 < 0 ? -var468 : var468);
                                    var473 = var470 > var472;
                                    if (var470 > var472) {
                                        var247 = var224;
                                        var248 = var216;
                                        var249 = var246;
                                        var47 = var233;
                                    }
                                    if (var249 < var247) {
                                        var474 = var247;
                                        var247 = var249;
                                        var249 = var474;
                                        var475 = var248;
                                        var248 = var47;
                                        var47 = var475;
                                    }
                                    var476 = var249 - var247;
                                    var477 = var47 - var248;
                                    var479 = Math.floor((var47 - var248 < 0 ? -var477 : var477));
                                    var483 = Math.floor(var476 / 2.0);
                                    var63 = var248;
                                    var64 = (var248 < var47 ? 1 : -1);
                                    var484 = true;
                                    if (var473) {
                                        var66 = var249 + 1;
                                        for (var485 in var247...var66) {
                                            if (this._level == null) {
                                                var487 = null;
                                            } else {
                                                var487 = this._level.map;
                                            }
                                            if (var63 >= 0 && var63 < var487.wid && var485 >= 0 && var485 < var487.hei) {
                                                if (var63 >= 0 && var63 < var487.wid && var485 >= 0 && var485 < var487.hei) {
                                                    wid2 = var487.wid;
                                                    var506 = var487.collisions[var63 + var485 * var487.wid] & 1 != 0;
                                                } else {
                                                    var506 = true;
                                                }
                                                if (var506) {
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
                                            if (!var72) {
                                                if (this._level == null) {
                                                    var574 = null;
                                                } else {
                                                    var574 = this._level.map;
                                                }
                                                var576 = cast(null, Int);
                                                wid4 = var574.wid;
                                                var579 = var63 + var485 * var574.wid;
                                                if (var579 >= var574.fastSpots.length) {
                                                    var74 = false;
                                                } else {
                                                    fastSpots2 = cast var574.fastSpots;
                                                    var584 = var574.fastSpots[var579];
                                                    if (var584 != null) {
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
                                            var594 = var483 - var479;
                                            var483 = var594;
                                            if (var594 < 0) {
                                                var63 += var64;
                                                var483 += var476;
                                            }
                                        }
                                    } else {
                                        var600 = var249 + 1;
                                        for (var601 in var247...var600) {
                                            if (this._level == null) {
                                                var603 = null;
                                            } else {
                                                var603 = this._level.map;
                                            }
                                            if (var601 >= 0 && var601 < var603.wid && var63 >= 0 && var63 < var603.hei) {
                                                if (var601 >= 0 && var601 < var603.wid && var63 >= 0 && var63 < var603.hei) {
                                                    wid5 = var603.wid;
                                                    var625 = var603.collisions[var601 + var63 * var603.wid] & 1 != 0;
                                                } else {
                                                    var625 = true;
                                                }
                                                if (var625) {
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
                                            if (!var694) {
                                                if (this._level == null) {
                                                    var696 = null;
                                                } else {
                                                    var696 = this._level.map;
                                                }
                                                var698 = cast(null, Int);
                                                wid7 = var696.wid;
                                                var701 = var601 + var63 * var696.wid;
                                                if (var701 >= var696.fastSpots.length) {
                                                    var704 = false;
                                                } else {
                                                    fastSpots3 = cast var696.fastSpots;
                                                    var707 = var696.fastSpots[var701];
                                                    if (var707 != null) {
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
                                var721 = var216;
                                var722 = var224;
                                var723 = var233;
                                var724 = var246;
                                if (false) {
                                    var75 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var75 = this.isPositionEmpty;
                                }
                                if (var75(var216, var224) && var75(var233, var246)) {
                                    var728 = var246 - var224;
                                    var729 = var233 - var216;
                                    var731 = (var728 < 0 ? -var728 : var728);
                                    var733 = (var729 < 0 ? -var729 : var729);
                                    var734 = var731 > var733;
                                    if (var731 > var733) {
                                        var721 = var224;
                                        var722 = var216;
                                        var723 = var246;
                                        var724 = var233;
                                    }
                                    if (var723 < var721) {
                                        var735 = var721;
                                        var721 = var723;
                                        var723 = var735;
                                        var736 = var722;
                                        var722 = var724;
                                        var724 = var736;
                                    }
                                    var737 = var723 - var721;
                                    var738 = var724 - var722;
                                    var742 = Math.floor((var724 - var722 < 0 ? -var738 : var738));
                                    var746 = Math.floor(var737 / 2.0);
                                    var747 = var722;
                                    var748 = (var722 < var724 ? 1 : -1);
                                    var749 = true;
                                    if (var734) {
                                        var752 = var723 + 1;
                                        for (var753 in var721...var752) {
                                            var754 = var75(var747, var753);
                                            if (!var754) {
                                                var749 = false;
                                                break;
                                            }
                                            var756 = var746 - var742;
                                            var746 = var756;
                                            if (var756 < 0) {
                                                var747 += var748;
                                                var746 += var737;
                                            }
                                        }
                                    } else {
                                        var762 = var723 + 1;
                                        for (var763 in var721...var762) {
                                            var764 = var75(var763, var747);
                                            if (!var764) {
                                                var749 = false;
                                                break;
                                            }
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
                    move3 = this.move;
                    left2 = super.get_pf().left;
                    aTargetCx2 = this.aTarget.cx;
                    if (aTargetCx2 < left2) {
                        var785 = left2;
                    } else {
                        var785 = aTargetCx2;
                    }
                    pf4 = super.get_pf();
                    move3.goto(var785, pf4.walkY);
                } else {
                    if (this.aTarget.cy >= this.cy) {
                        aTarget5 = this.aTarget;
                        if (aTarget5._level != null) {
                            if (aTarget5._level == null) {
                                var795 = null;
                            } else {
                                var795 = aTarget5._level.map;
                            }
                            if (var795 != null) {
                                if (aTarget5._level == null) {
                                    var798 = null;
                                } else {
                                    var798 = aTarget5._level.map;
                                }
                                cx5 = aTarget5.cx;
                                var803 = aTarget5.cy + 1;
                                if (cx5 < 0 || cx5 >= var798.wid || var803 < 0 || var803 >= var798.hei || var798.collisions[cx5 + var803 * var798.wid] & 1 != 0) {
                                    yr3 = aTarget5.yr;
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
                    if (var857) {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            var860 = 99999.0;
                        } else {
                            if (aTarget6 == null) {
                                var862 = 99999.0;
                            } else {
                                var872 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var885 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                                var862 = var872 * var872 + var885 * var885;
                            }
                            var860 = Math.sqrt(var862);
                        }
                        var891 = var860 <= dJump;
                    } else {
                        var891 = false;
                    }
                    if (var891) {
                        aTarget7 = this.aTarget;
                        if (!Std.is(aTarget7, en.inter.Door) && !Std.is(aTarget7, en.active.EtheralDoorSocle)) {
                            var921 = false;
                        } else {
                            if (this._level == null) {
                                var901 = null;
                            } else {
                                var901 = this._level.map;
                            }
                            cx6 = aTarget7.cx;
                            cy3 = aTarget7.cy;
                            var921 = cx6 < 0 || cx6 >= var901.wid || cy3 < 0 || cy3 >= var901.hei || var901.collisions[cx6 + cy3 * var901.wid] & 1 != 0;
                        }
                        if (var921) {
                            var937 = super.sightCheckCase(aTarget7.cx - 1, aTarget7.cy, false, null) || super.sightCheckCase(aTarget7.cx + 1, aTarget7.cy, false, null);
                        } else {
                            var946 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var959 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var968 = Std.int((aTarget7.cx + aTarget7.xr) * 24.0 / 24.0);
                            var981 = Std.int(((aTarget7.cy + aTarget7.yr) * 24.0 - aTarget7.hei * 0.5) / 24.0);
                            if (null != null) {
                                var982 = var946;
                                var983 = var959;
                                var984 = var968;
                                var985 = var981;
                                if (this._level == null) {
                                    var987 = null;
                                } else {
                                    var987 = this._level.map;
                                }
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
                                if (!var1078) {
                                    if (this._level == null) {
                                        var1080 = null;
                                    } else {
                                        var1080 = this._level.map;
                                    }
                                    var1082 = cast(null, Int);
                                    var1085 = var946 + var959 * var1080.wid;
                                    if (var1085 >= var1080.fastSpots.length) {
                                        var1088 = false;
                                    } else {
                                        var1091 = var1080.fastSpots[var1085];
                                        if (var1091 != null) {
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
                                if (var1088) {
                                    if (this._level == null) {
                                        var1101 = null;
                                    } else {
                                        var1101 = this._level.map;
                                    }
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
                                    if (!var1192) {
                                        if (this._level == null) {
                                            var1194 = null;
                                        } else {
                                            var1194 = this._level.map;
                                        }
                                        var1196 = cast(null, Int);
                                        var1199 = var968 + var981 * var1194.wid;
                                        if (var1199 >= var1194.fastSpots.length) {
                                            var1202 = false;
                                        } else {
                                            var1205 = var1194.fastSpots[var1199];
                                            if (var1205 != null) {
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
                                    var1218 = var981 - var959;
                                    var1219 = var968 - var946;
                                    var1221 = (var1218 < 0 ? -var1218 : var1218);
                                    var1223 = (var1219 < 0 ? -var1219 : var1219);
                                    var1224 = var1221 > var1223;
                                    if (var1221 > var1223) {
                                        var982 = var959;
                                        var983 = var946;
                                        var984 = var981;
                                        var985 = var968;
                                    }
                                    if (var984 < var982) {
                                        var1225 = var982;
                                        var982 = var984;
                                        var984 = var1225;
                                        var1226 = var983;
                                        var983 = var985;
                                        var985 = var1226;
                                    }
                                    var1227 = var984 - var982;
                                    var1228 = var985 - var983;
                                    var1232 = Math.floor((var985 - var983 < 0 ? -var1228 : var1228));
                                    var1236 = Math.floor(var1227 / 2.0);
                                    var1237 = var983;
                                    var1238 = (var983 < var985 ? 1 : -1);
                                    var1239 = true;
                                    if (var1224) {
                                        var1242 = var984 + 1;
                                        for (var1243 in var982...var1242) {
                                            if (this._level == null) {
                                                var1245 = null;
                                            } else {
                                                var1245 = this._level.map;
                                            }
                                            if (var1237 >= 0 && var1237 < var1245.wid && var1243 >= 0 && var1243 < var1245.hei) {
                                                if (var1237 >= 0 && var1237 < var1245.wid && var1243 >= 0 && var1243 < var1245.hei) {
                                                    wid8 = var1245.wid;
                                                    var1267 = var1245.collisions[var1237 + var1243 * var1245.wid] & 1 != 0;
                                                } else {
                                                    var1267 = true;
                                                }
                                                if (var1267) {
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
                                            if (!var1336) {
                                                if (this._level == null) {
                                                    var1338 = null;
                                                } else {
                                                    var1338 = this._level.map;
                                                }
                                                var1340 = cast(null, Int);
                                                wid10 = var1338.wid;
                                                var1343 = var1237 + var1243 * var1338.wid;
                                                if (var1343 >= var1338.fastSpots.length) {
                                                    var1346 = false;
                                                } else {
                                                    fastSpots4 = cast var1338.fastSpots;
                                                    var1349 = var1338.fastSpots[var1343];
                                                    if (var1349 != null) {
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
                                            var1359 = var1236 - var1232;
                                            var1236 = var1359;
                                            if (var1359 < 0) {
                                                var1237 += var1238;
                                                var1236 += var1227;
                                            }
                                        }
                                    } else {
                                        var1365 = var984 + 1;
                                        for (var1366 in var982...var1365) {
                                            if (this._level == null) {
                                                var1368 = null;
                                            } else {
                                                var1368 = this._level.map;
                                            }
                                            if (var1366 >= 0 && var1366 < var1368.wid && var1237 >= 0 && var1237 < var1368.hei) {
                                                if (var1366 >= 0 && var1366 < var1368.wid && var1237 >= 0 && var1237 < var1368.hei) {
                                                    wid11 = var1368.wid;
                                                    var1390 = var1368.collisions[var1366 + var1237 * var1368.wid] & 1 != 0;
                                                } else {
                                                    var1390 = true;
                                                }
                                                if (var1390) {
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
                                            if (!var1459) {
                                                if (this._level == null) {
                                                    var1461 = null;
                                                } else {
                                                    var1461 = this._level.map;
                                                }
                                                var1463 = cast(null, Int);
                                                wid13 = var1461.wid;
                                                var1466 = var1366 + var1237 * var1461.wid;
                                                if (var1466 >= var1461.fastSpots.length) {
                                                    var1469 = false;
                                                } else {
                                                    fastSpots5 = cast var1461.fastSpots;
                                                    var1472 = var1461.fastSpots[var1466];
                                                    if (var1472 != null) {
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
                                var1486 = var946;
                                var1487 = var959;
                                var1488 = var968;
                                var1489 = var981;
                                if (false) {
                                    var1490 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var1490 = this.isPositionEmpty;
                                }
                                if (var1490(var946, var959) && var1490(var968, var981)) {
                                    var1494 = var981 - var959;
                                    var1495 = var968 - var946;
                                    var1497 = (var1494 < 0 ? -var1494 : var1494);
                                    var1499 = (var1495 < 0 ? -var1495 : var1495);
                                    var1500 = var1497 > var1499;
                                    if (var1497 > var1499) {
                                        var1486 = var959;
                                        var1487 = var946;
                                        var1488 = var981;
                                        var1489 = var968;
                                    }
                                    if (var1488 < var1486) {
                                        var1501 = var1486;
                                        var1486 = var1488;
                                        var1488 = var1501;
                                        var1502 = var1487;
                                        var1487 = var1489;
                                        var1489 = var1502;
                                    }
                                    var1503 = var1488 - var1486;
                                    var1504 = var1489 - var1487;
                                    var1508 = Math.floor((var1489 - var1487 < 0 ? -var1504 : var1504));
                                    var1512 = Math.floor(var1503 / 2.0);
                                    var1513 = var1487;
                                    var1514 = (var1487 < var1489 ? 1 : -1);
                                    var1515 = true;
                                    if (var1500) {
                                        var1518 = var1488 + 1;
                                        for (var1519 in var1486...var1518) {
                                            var1520 = var1490(var1513, var1519);
                                            if (!var1520) {
                                                var1515 = false;
                                                break;
                                            }
                                            var1522 = var1512 - var1508;
                                            var1512 = var1522;
                                            if (var1522 < 0) {
                                                var1513 += var1514;
                                                var1512 += var1503;
                                            }
                                        }
                                    } else {
                                        var1528 = var1488 + 1;
                                        for (var1529 in var1486...var1528) {
                                            var1530 = var1490(var1529, var1513);
                                            if (!var1530) {
                                                var1515 = false;
                                                break;
                                            }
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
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
