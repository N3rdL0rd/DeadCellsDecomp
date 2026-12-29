// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13472;
import tool.Cooldown.__ClosureCtx_13483;
class Mimic extends en.Mob {
    public static var __eclids: Array<Int> = [16616, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Mimic);

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var explode: tool.skill.OldMobSkill;
    public var hideSpr: HSprite;
    public var spikesInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var explodeInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var spikes: tool.skill.OldMobSkill;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var sfxBip: hxd.res.Sound;
    public var sfxAppear: hxd.res.Sound;
    public var shouldExplode: Bool;
    public var hasAppearFxBeenPlayed: Bool;
    public var angleSign: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.angleSign = 1;
        this.hasAppearFxBeenPlayed = false;
        super(lvl, x, y, "Mimic", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.shouldExplode = false;
        super.hide(0.5);
        for (barrel in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
            if (barrel.cy != this.cy || this.cx < barrel.cx - 1 || barrel.cx + 1 < this.cx) {
                continue;
            }
            var dir: Int;
            dir = (this.cx - barrel.cx > 0 ? 1 : -1);
            var newX: Int;
            newX = barrel.cx + dir * 2;
            var var21: LevelMap = (this._level == null ? null : this._level.map);
            var var59: Int;
            var59 = this.cy + 1;
            var var91: Bool;
            if (var21.hasColl(newX, var59)) {
                var var23: LevelMap = (this._level == null ? null : this._level.map);
                var cy2: Int;
                cy2 = this.cy;
                var91 = !(var23.hasColl(newX, cy2));
            } else {
                var91 = false;
            }
            if (var91) {
                super.setPosCase(newX, this.cy, null, null);
            } else {
                newX = barrel.cx - dir * 2;
                var var98: LevelMap = (this._level == null ? null : this._level.map);
                var var102: Int;
                var102 = this.cy + 1;
                var var138: Bool;
                if (var98.hasColl(newX, var102)) {
                    var var28: LevelMap = (this._level == null ? null : this._level.map);
                    var cy3: Int;
                    cy3 = this.cy;
                    var138 = !(var28.hasColl(newX, cy3));
                } else {
                    var138 = false;
                }
                if (var138) {
                    super.setPosCase(newX, this.cy, null, null);
                }
            }
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Mimic {
        var e: en.mob.Mimic = new en.mob.Mimic(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.sfxBip = hxd.Res.load("sfx/enm/enm_mimic_bip.wav").toSound();
        this.sfxAppear = hxd.Res.load("sfx/enm/enm_mimic_appear.wav").toSound();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Mimic.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Mimic0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
            if (!this.cd.fastCheck.exists(73400320)) {
                return false;
            }
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            var var7: Float = (get2 == null ? 0.0 : get2.frames);
            return var7 / this.cd.baseFps >= 0.1;
        });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
            var get3: LevelMap;
            var var26: LevelMap;
            var arg0Yr: Float;
            var var8: LevelMap;
            var groundYr: Float;
            var var18: Bool;
            var var51: LevelMap;
            var var71: Bool;
            if (this._level != null) {
                if (this._level == null) {
                    get3 = null;
                } else {
                    get3 = this._level.map;
                }
                if (get3 != null) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    if (var26.hasColl(this.cx, this.cy + 1)) {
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
                                var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
            var get3: LevelMap;
            var var26: LevelMap;
            var arg0Yr: Float;
            var var8: LevelMap;
            var groundYr: Float;
            var var18: Bool;
            var var51: LevelMap;
            if (this._level != null) {
                if (this._level == null) {
                    get3 = null;
                } else {
                    get3 = this._level.map;
                }
                if (get3 != null) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    if (var26.hasColl(this.cx, this.cy + 1)) {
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
                                var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
        this.spr.get_anim().registerStateAnim("run", 5, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleLoadJump", cast 1, null, null);
        if (this.hidden) {
            var var110: Null<Float> = 0.5;
            var var112: Null<Float> = 1.0;
            var smoothSprite = null;
            var parentSprite: h2d.Object<Dynamic> = null;
            if (var112 == null) {
                var112 = 0.0;
            }
            if (var110 == null) {
                var110 = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "mimic_hidden", 0, parentSprite);
            if (parentSprite != null) {
                parentSprite.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var110, Float);
            pivot2.centerFactorY = cast(var112, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (smoothSprite != null) {
                hSprite.smooth = smoothSprite;
            }
            this.hideSpr = hSprite;
            this._level.lDisp.applyLayerConf(this.hideSpr, "MainBackProps");
            this._level.scroller.addChildAt(this.hideSpr, Const.DP_ROOM_MAIN_BACK);
            var hideSpr2: HSprite = this.hideSpr;
            hideSpr2.posChanged = true;
            hideSpr2.x = (this.cx + this.xr) * 24.0;
            hideSpr2.posChanged = true;
            hideSpr2.y = (this.cy + this.yr) * 24.0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, this.hideSpr);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("self-destroy");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        return play2;
    };
        atk.dynOnCharging = function(t: Float) {
        var d: Float = 0.5 * (1.0 - t);
        t -= 1.0;
        this.sprScaleX = this.sprScaleY = 1.0 + 0.2 * (1.0 + t * t * t);
        this.updateEnrageEffects(0.025);
    };
        atk.dynOnExecute = function(__lam0: Float): Void {
            atk.playReleaseSfx(null, null);
            this._level.viewport.shakeS(1.0, 1.0, 0.5);
            this.markAsSuicided();
            this.kill();
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var85: tool.Team = this._team;
                e = var85.opponentsIterator.reset(var85);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                var var27: Bool;
                if (e1.canBeHitBy(this)) {
                    var var90: Float;
                    if (e1 == null) {
                        var90 = 99999.0;
                    } else {
                        var var92: Float;
                        if (e1 == null) {
                            var92 = 99999.0;
                        } else {
                            var footK: Float = 0.020833333333333332;
                            var dxx: Float = this.cx + this.xr - (e1.cx + e1.xr);
                            var dyy: Float = this.cy + this.yr - footK * this.hei - (e1.cy + e1.yr - footK * e1.hei);
                            var92 = dxx * dxx + dyy * dyy;
                        }
                        var90 = Math.sqrt(var92);
                    }
                    var var29: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                    var27 = var90 <= cast(var29.props.distance, Float);
                } else {
                    var27 = false;
                }
                var var157: Bool;
                if (var27) {
                    var pickFlag0: Bool = false;
                    var pickLimit: Null<Int> = null;
                    var var20: Entity = this;
                    if ((Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) && ((this._level == null ? null : this._level.map)).hasColl(e1.cx, e1.cy)) {
                        var157 = (!(this.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>))) ? this.sightCheckCase((e1.cx + 1), e1.cy, (null : Null<Int>)) : true);
                    } else {
                        var var168: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var var184: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var var193: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                        var var206: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var var207: Int;
                            var207 = var168;
                            var var45: Int;
                            var45 = var184;
                            var var46: Int;
                            var46 = var193;
                            var var47: Int;
                            var47 = var206;
                            var var209: LevelMap = (var20._level == null ? null : var20._level.map);
                            var var53: Bool = var168 >= 0 && var168 < var209.wid && var184 >= 0 && var184 < var209.hei && (!(var209.hasColl(var168, var184)) || var209.collisions[var168 + var184 * var209.wid] & 4 != 0) || pickFlag0 && ({ var var39: LevelMap = (var20._level == null ? null : var20._level.map); var168 >= 0 && var168 < var39.wid && var184 >= 0 && var184 < var39.hei && (var39.collisions[var168 + var184 * var39.wid] & 8 != 0 && (!(var39.hasColl(var168, var184 + 1)) || ({ var probeY: Int = var184 - 1; var168 >= 0 && var168 < var39.wid && probeY >= 0 && probeY < var39.hei && var39.collisions[var168 + probeY * var39.wid] & 512 != 0; }))); });
                            var var56: Bool;
                            if (!var53) {
                                var var295: LevelMap = (var20._level == null ? null : var20._level.map);
                                var var297: Int;
                                var297 = cast(pickLimit, Int);
                                var wid6: Int;
                                var var300: Int;
                                var300 = var168 + var184 * var295.wid;
                                if (var300 >= var295.fastSpots.length) {
                                    var56 = false;
                                } else {
                                    var fastSpots2: Array<Dynamic>;
                                    var var57: SpotFlags;
                                    var57 = var295.fastSpots[var300];
                                    if (var57 != null && (var297 > 31 ? var57.high : var57.low) & 1 << var297 != 0) { var56 = true; } else { var56 = false; }
                                }
                            } else {
                                var56 = true;
                            }
                            var var421: Bool;
                            if (var56) {
                                var var311: LevelMap = (var20._level == null ? null : var20._level.map);
                                var var60: Bool = var193 >= 0 && var193 < var311.wid && var206 >= 0 && var206 < var311.hei && (!(var311.hasColl(var193, var206)) || var311.collisions[var193 + var206 * var311.wid] & 4 != 0) || pickFlag0 && ({ var var51: LevelMap = (var20._level == null ? null : var20._level.map); var193 >= 0 && var193 < var51.wid && var206 >= 0 && var206 < var51.hei && (var51.collisions[var193 + var206 * var51.wid] & 8 != 0 && (!(var51.hasColl(var193, var206 + 1)) || ({ var probeY: Int = var206 - 1; var193 >= 0 && var193 < var51.wid && probeY >= 0 && probeY < var51.hei && var51.collisions[var193 + probeY * var51.wid] & 512 != 0; }))); });
                                var var61: Bool;
                                if (!var60) {
                                    var var402: LevelMap = (var20._level == null ? null : var20._level.map);
                                    var var404: Int;
                                    var404 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    var var407: Int;
                                    var407 = var193 + var206 * var402.wid;
                                    if (var407 >= var402.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var fastSpots3: Array<Dynamic>;
                                        var var412: SpotFlags;
                                        var412 = var402.fastSpots[var407];
                                        if (var412 != null && (var404 > 31 ? var412.high : var412.low) & 1 << var404 != 0) { var61 = true; } else { var61 = false; }
                                    }
                                } else {
                                    var61 = true;
                                }
                                var421 = !var61;
                            } else {
                                var421 = true;
                            }
                            if (var421) {
                                var157 = false;
                            } else {
                                var var424: Int;
                                var424 = var206 - var184;
                                var var425: Int;
                                var425 = var193 - var168;
                                var var427: Int;
                                var427 = (var424 < 0 ? -var424 : var424);
                                var var429: Int;
                                var429 = (var425 < 0 ? -var425 : var425);
                                var var430: Bool;
                                var430 = var427 > var429;
                                if (var430) {
                                    var207 = var184;
                                    var45 = var168;
                                    var46 = var206;
                                    var47 = var193;
                                }
                                if (var46 < var207) {
                                    var swapA: Int = var207;
                                    var207 = var46;
                                    var46 = swapA;
                                    var swapB: Int = var45;
                                    var45 = var47;
                                    var47 = swapB;
                                }
                                var var433: Int;
                                var433 = var46 - var207;
                                var var434: Int;
                                var434 = var47 - var45;
                                var var436: Int;
                                var436 = Math.floor((((var434 < 0 ? -var434 : var434) : Int)));
                                var var440: Int;
                                var440 = Math.floor(var433 / 2.0);
                                var var65: Int;
                                var65 = var45;
                                var var66: Int;
                                var66 = (var45 < var47 ? 1 : -1);
                                var var441: Bool;
                                var441 = true;
                                if (var430) {
                                    for (var442 in var207...(var46 + 1)) {
                                        var var444: LevelMap = (var20._level == null ? null : var20._level.map);
                                        var var74: Bool = var65 >= 0 && var65 < var444.wid && var442 >= 0 && var442 < var444.hei && (!(var444.hasColl(var65, var442)) || var444.collisions[var65 + var442 * var444.wid] & 4 != 0) || pickFlag0 && ({ var var477: LevelMap = (var20._level == null ? null : var20._level.map); var65 >= 0 && var65 < var477.wid && var442 >= 0 && var442 < var477.hei && (var477.collisions[var65 + var442 * var477.wid] & 8 != 0 && (!(var477.hasColl(var65, var442 + 1)) || ({ var probeY: Int = var442 - 1; var65 >= 0 && var65 < var477.wid && probeY >= 0 && probeY < var477.hei && var477.collisions[var65 + probeY * var477.wid] & 512 != 0; }))); });
                                        var var76: Bool;
                                        if (!var74) {
                                            var var531: LevelMap = (var20._level == null ? null : var20._level.map);
                                            var var533: Int;
                                            var533 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            var var536: Int;
                                            var536 = var65 + var442 * var531.wid;
                                            if (var536 >= var531.fastSpots.length) {
                                                var76 = false;
                                            } else {
                                                var fastSpots4: Array<Dynamic>;
                                                var var541: SpotFlags;
                                                var541 = var531.fastSpots[var536];
                                                if (var541 != null && (var533 > 31 ? var541.high : var541.low) & 1 << var533 != 0) { var76 = true; } else { var76 = false; }
                                            }
                                        } else {
                                            var76 = true;
                                        }
                                        if (!var76) {
                                            var441 = false;
                                            break;
                                        }
                                        var var551: Int;
                                        var551 = var440 - var436;
                                        var440 = var551;
                                        if (var551 < 0) {
                                            var65 += var66;
                                            var440 += var433;
                                        }
                                    }
                                } else {
                                    for (var558 in var207...(var46 + 1)) {
                                        var var560: LevelMap = (var20._level == null ? null : var20._level.map);
                                        var var651: Bool = var558 >= 0 && var558 < var560.wid && var65 >= 0 && var65 < var560.hei && (!(var560.hasColl(var558, var65)) || var560.collisions[var558 + var65 * var560.wid] & 4 != 0) || pickFlag0 && ({ var var596: LevelMap = (var20._level == null ? null : var20._level.map); var558 >= 0 && var558 < var596.wid && var65 >= 0 && var65 < var596.hei && (var596.collisions[var558 + var65 * var596.wid] & 8 != 0 && (!(var596.hasColl(var558, var65 + 1)) || ({ var probeY: Int = var65 - 1; var558 >= 0 && var558 < var596.wid && probeY >= 0 && probeY < var596.hei && var596.collisions[var558 + probeY * var596.wid] & 512 != 0; }))); });
                                        var var661: Bool;
                                        if (!var651) {
                                            var var653: LevelMap = (var20._level == null ? null : var20._level.map);
                                            var var655: Int;
                                            var655 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            var var658: Int;
                                            var658 = var558 + var65 * var653.wid;
                                            if (var658 >= var653.fastSpots.length) {
                                                var661 = false;
                                            } else {
                                                var fastSpots5: Array<Dynamic>;
                                                var var664: SpotFlags;
                                                var664 = var653.fastSpots[var658];
                                                if (var664 != null && (var655 > 31 ? var664.high : var664.low) & 1 << var655 != 0) { var661 = true; } else { var661 = false; }
                                            }
                                        } else {
                                            var661 = true;
                                        }
                                        if (!var661) {
                                            var441 = false;
                                            break;
                                        }
                                        var var674: Int;
                                        var674 = var440 - var436;
                                        var440 = var674;
                                        if (var674 < 0) {
                                            var65 += var66;
                                            var440 += var433;
                                        }
                                    }
                                }
                                var157 = var441;
                            }
                        } else {
                            var var678: Int;
                            var678 = var168;
                            var var679: Int;
                            var679 = var184;
                            var var680: Int;
                            var680 = var193;
                            var var681: Int;
                            var681 = var206;
                            var var77: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(var77(var168, var184) && var77(var193, var206))) {
                                var157 = false;
                            } else {
                                var var687: Int;
                                var687 = var206 - var184;
                                var var688: Int;
                                var688 = var193 - var168;
                                var var690: Int;
                                var690 = (var687 < 0 ? -var687 : var687);
                                var var692: Int;
                                var692 = (var688 < 0 ? -var688 : var688);
                                var var693: Bool;
                                var693 = var690 > var692;
                                if (var693) {
                                    var678 = var184;
                                    var679 = var168;
                                    var680 = var206;
                                    var681 = var193;
                                }
                                if (var680 < var678) {
                                    var swapA: Int = var678;
                                    var678 = var680;
                                    var680 = swapA;
                                    var swapB: Int = var679;
                                    var679 = var681;
                                    var681 = swapB;
                                }
                                var var696: Int;
                                var696 = var680 - var678;
                                var var697: Int;
                                var697 = var681 - var679;
                                var var701: Int;
                                var701 = Math.floor((((var697 < 0 ? -var697 : var697) : Int)));
                                var var705: Int;
                                var705 = Math.floor(var696 / 2.0);
                                var var706: Int;
                                var706 = var679;
                                var var707: Int;
                                var707 = (var679 < var681 ? 1 : -1);
                                var var708: Bool;
                                var708 = true;
                                if (var693) {
                                    for (var712 in var678...(var680 + 1)) {
                                        if (!var77(var706, var712)) {
                                            var708 = false;
                                            break;
                                        }
                                        var var715: Int;
                                        var715 = var705 - var701;
                                        var705 = var715;
                                        if (var715 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                } else {
                                    for (var722 in var678...(var680 + 1)) {
                                        if (!var77(var722, var706)) {
                                            var708 = false;
                                            break;
                                        }
                                        var var725: Int;
                                        var725 = var705 - var701;
                                        var705 = var725;
                                        if (var725 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                }
                                var157 = var708;
                            }
                        }
                    }
                } else {
                    var157 = false;
                }
                if (var157) {
                    var var731: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                    var power3: Dynamic = var731.power;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var731.power, null);
                    a.addTag(9);
                    a.addTag(21);
                    tool.atk.AttackUtils.hit(a, e1);
                    e1.bump((e1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * (0.5 + Math.random() * 0.19999999999999996), (((this.cy + this.yr) * 24.0 - this.hei * 0.5) < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 ? 1 : -1) * (0.2 + Math.random() * 0.09999999999999998), null);
                    if (a.isSuccess()) {
                        var var792: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                        var792 = inf;
                        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                        props3 = var792.props;
                        e1.setAffectS(8, cast(var792.props.stunTime, Float));
                    }
                }
            }
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 16719904, 5687704, true);
        };
        this.explode = atk;
        this.explodeInf = inf;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spikes");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius);
        atk1.canUse = function(): Bool {
        var lifeRatio: Float = this.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return lifeRatio > cast(this._infos.props.prct, Float);
    };
        var var24: (Void -> AnimManager) = () -> {
        atk1.playChargeSfx(null, null);
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        return loop2;
    };
        atk1.dynOnChargeStart = var24;
        var var26: (Void -> AnimManager) = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        return play2;
    };
        atk1.dynOnAttackAnim = var26;
        atk1.dynOnExecute = function(_arg): Void { this.shootSpikes(); };
        this.spikes = atk1;
        this.spikesInf = inf1;
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 16616) : Array<en.mob.Mimic>)) {
            var1.push(var8);
        }
        return var1;
    };
    }

    public override function reveal(): Void {
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer2: Entity = this.revealer;
            var var5: Int = (revealer2 == null ? this.dir : ((revealer2.cx + revealer2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var57: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var57) {
                this.onDirChange(var57);
            }
            this.dir = var57;
            super.addThreat(this.revealer, 100.0);
        }
        this.visible = true;
        super.lockAiS(this.revealDurationS);
        this.spr.get_anim().play("appear", null, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(262144000);
        var var66: Float = (get2 == null ? 0.0 : get2.frames);
        cd2._setF(260046848, var66 / this.cd.baseFps * 0.75 * cd3.baseFps, false);
        this.hideSpr.set_visible(false);
        this.hideSpr = null;
        this._level.fx.radiusExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(this.spikesInf.props.distance, Float), 16711680);
        this._level.lAudio.playEventOn(this.sfxAppear, this, null, null, null);
        for (i in 0...5) {
            var name: String;
            name = "fxDistillerySmoke";
            if (Math.random() < 0.5) {
                name = name + "2";
            }
            var angle: Float;
            angle = -Math.PI * (0.09999999999999998 + i * 0.2);
            var offsetX: Float;
            offsetX = this.radius * Math.cos(angle);
            var offsetY: Float;
            offsetY = this.radius * Math.cos(angle);
            var p: HParticle;
            p = this._level.fx.playAnimOld(name, (this.cx + this.xr) * 24.0 + offsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY, 1, 0.45 + Math.random() * 0.2, 1.0 + Math.random() * 0.5, true);
            var pT: h2d.Tile;
            pT = p.t;
            var width2: Int;
            width2 = pT.width;
            pT.dx = -Std.int(0.0 * pT.width);
            var height2: Int;
            height2 = pT.height;
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            p.rotation = angle;
            p.a = 0.75;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.spr.groupName == "appear" && this.spr.frame == 1 && !this.hasAppearFxBeenPlayed) {
            this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 18.0, 20, null);
            this.hasAppearFxBeenPlayed = true;
        }
        if (this.cd.fastCheck.exists(1931476992)) {
            var t: Float = this.cd._getRatio(1931476992);
            this.updateEnrageEffects((0.05 + t * t) * 0.5);
        } else {
            var var70: Bool;
            if (this.hidden) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var11: Float = (2.4 + Math.random() * 1.8000000000000003) * cd2.baseFps;
                var var19: Bool;
                if (cd3.fastCheck.exists(1933574144)) {
                    var19 = true;
                } else {
                    cd3._setF(1933574144, var11, false);
                    var19 = false;
                }
                var70 = !var19;
            } else {
                var70 = false;
            }
            if (var70) {
                this.smokeEffect(16777215, 30.0, 0.1);
            }
        }
    }

    public function updateEnrageEffects(delay: Float): Void {
        if (!this.cd._hasSetF(1929379840, delay * this.cd.baseFps, false)) {
            super.colorBlink(16711680, cast 1, 0.15);
            this.smokeEffect(16711680);
            pr.Game.ME.curLevel.lAudio.playEventOn(this.sfxBip, this, cast 1, cast 1, null);
        }
    }

    public function smokeEffect(color: Int = 16777215, dy: Float = 0.0, alpha: Float = 0.5): Void {
        var name: String = "fxDistillerySmoke";
        if (Math.random() < 0.5) {
            name = name + "2";
        }
        var angle: Float = -Math.PI * (this.angleSign * 0.05 + 0.5);
        var offsetX: Float = (this.radius + 10.0) * Math.cos(angle);
        var offsetY: Float = (this.radius + 10.0) * Math.cos(angle) + dy;
        var p: HParticle = this._level.fx.playAnimOld(name, (this.cx + this.xr) * 24.0 + offsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY, 1, 0.32 + Math.random() * 0.12, 0.7 + Math.random() * 0.30000000000000004, true);
        {
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.0 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
        }
        p.animXr = 0.0;
        p.animYr = 0.5;
        {
            var rtChannelWeight14: Float = 1.0;
            var var96: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var102: Float = var96 + (((color >>> 16) : UInt) - var96) * rtChannelWeight14;
            p.r = Std.int((var102 > 0.0 ? var102 + 0.5 : (var102 < 0.0 ? var102 - 0.5 : 0.0))) / 255.0;
            var var116: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var123: Float = var116 + (((color >>> 8 & 255) : UInt) - var116) * rtChannelWeight14;
            p.g = Std.int((var123 > 0.0 ? var123 + 0.5 : (var123 < 0.0 ? var123 - 0.5 : 0.0))) / 255.0;
            var var134: Float = (((16777215 : UInt) & 255) : UInt);
            var var139: Float = var134 + (((color & 255) : UInt) - var134) * rtChannelWeight14;
            p.b = Std.int((var139 > 0.0 ? var139 + 0.5 : (var139 < 0.0 ? var139 - 0.5 : 0.0))) / 255.0;
        }
        p.rotation = angle;
        p.a = alpha;
        p.onUpdate = (function(particle: HParticle): Float {
            p.x = (this.cx + this.xr) * 24.0 + offsetX;
            return p.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY;
        } : HParticle -> Float);
        this.angleSign *= -1;
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var var5: Float;
        if (h.canBeDetected() && h.get_pf() == super.get_pf()) {
            if (h == null) {
                var5 = 99999.0;
            } else {
                var var18: Float;
                var18 = this.cx + this.xr - (h.cx + h.xr);
                var var31: Float;
                var31 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var5 = var18 * var18 + var31 * var31;
            }
        } else {
            return false;
        }
        return var5 <= 81.0;
    }

    public function shootSpikes(): Void {
        this.spikes.playReleaseSfx(null, null);
        this._level.fx.radiusExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(this.spikesInf.props.distance, Float), 10370559);
        var hitLimit: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        var n: Null<Int> = this.spikesInf.props.count;
        for (i in 0...cast(n, Int)) {
            var ang: Float = 6.28 * i / cast(n, Int);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.spikesInf.power, null);
            var b: en.Bullet = new en.Bullet(this, a, ang, 0.8, "smallArrow");
            b.init();
            b.maxDist = cast(this.spikesInf.props.distance, Float) * 0.8 * 24.0;
            b.canStickInWall = true;
            b.tail = en.BulletTail.Line(10370559, 0.3, null);
            b.spr.set(null, "mimicSpike");
            b.removeAllLights(true);
            b.createLight(10370559, 1.2 * 0.7, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.canHit = (e) -> !hitLimit.exists(e.__uid) || hitLimit.get(e.__uid) < 3;
            b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
                if (a.isSuccess()) {
                    if (hitLimit.exists(e.__uid)) {
                        hitLimit.set(e.__uid, hitLimit.get(e.__uid) + 1);
                    } else {
                        hitLimit.set(e.__uid, 1);
                    }
                }
            };
            this._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        }
        FlashLight.create(this._level, super.get_shootX(), super.get_shootY(), 10370559, 48.0, 0.8, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        super.behaviourAi();
        var lifeRatio: Float = super.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (cast(this._infos.props.prct, Float) >= lifeRatio && !super.isUnconscious()) {
            if (this.shouldExplode) {
                this.explode.prepare(null);
            } else {
                if (!this.cd.fastCheck.exists(1931476992)) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var var16: Float = Math.ffloor(cast(this.explodeInf.props.duration, Float) * this.cd.baseFps * 1000.0);
                    var16 /= 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = cd2.fastCheck.get(1931476992);
                    if (!(get2 != null && var16 < get2.frames && false)) {
                        if (var16 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var16;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(1931476992, var16);
                                cd2.fastCheck.set(1931476992, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    super.setGlowColor(16711680, 16711680, null, null);
                }
            }
        }
        var var39: Bool;
        if (!this.shouldExplode) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var var84: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var88: Int = this.cy + 1;
                if (!(var84.hasColl(cx2, var88) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var113: LevelMap = (this._level == null ? null : this._level.map);
                        var var115: Int = this.cx;
                        var var116: Int = this.cy;
                        var39 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = true;
                }
            } else {
                var39 = false;
            }
        } else {
            var39 = false;
        }
        var var46: Bool;
        if (var39 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2._level != null && (aTarget2._level == null ? null : aTarget2._level.map) != null) {
                var var145: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                var cx3: Int = aTarget2.cx;
                var var150: Int = aTarget2.cy + 1;
                if (!(var145.hasColl(cx3, var150) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0)) {
                    if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                        var var182: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                        var var184: Int = aTarget2.cx;
                        var var185: Int = aTarget2.cy;
                        var46 = var184 >= 0 && var184 < var182.wid && var185 >= 0 && var185 < var182.hei && var182.collisions[var184 + var185 * var182.wid] & 512 != 0;
                    } else {
                        var46 = false;
                    }
                } else {
                    var46 = true;
                }
            } else {
                var46 = false;
            }
        } else {
            var46 = false;
        }
        if (var46 && this.aTarget.get_pf() != super.get_pf()) {
            this.teleJump.prepare(null);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && this.nemesisTarget != this.aTarget && Std.is(this.aTarget, en.Hero)) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "countdown") {
            this.shouldExplode = true;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Mimic.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Mimic.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Mimic.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasAppearFxBeenPlayed = false;
        this.angleSign = 1;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }

    public static function __anon_28295(inf: __ClosureCtx_13472, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_13472.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).markAsSuicided();
        (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).kill();
        var e: tool.Team.TeamIterator;
        if ((switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; })._team == null) {
            e = null;
        } else {
            var var85: tool.Team = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; })._team;
            e = var85.opponentsIterator.reset(var85);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var27: Bool;
            if (e1.canBeHitBy((switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }))) {
                var var90: Float;
                if (e1 == null) {
                    var90 = 99999.0;
                } else {
                    var var92: Float;
                    if (e1 == null) {
                        var92 = 99999.0;
                    } else {
                        var var94: en.mob.Mimic;
                        var94 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                        var cx3: Int;
                        cx3 = var94.cx;
                        var cx2: Float;
                        cx2 = var94.cx;
                        var var95: en.mob.Mimic;
                        var95 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                        var xr2: Float;
                        xr2 = var95.xr;
                        var var96: Float;
                        var96 = cx2 + var95.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var100: Float;
                        var100 = var96 - (e1Cx2 + e1.xr);
                        var var101: en.mob.Mimic;
                        var101 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                        var cy2: Int;
                        cy2 = var101.cy;
                        var cy3: Float;
                        cy3 = var101.cy;
                        var var104: en.mob.Mimic;
                        var104 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                        var yr2: Float;
                        yr2 = var104.yr;
                        var var106: Float;
                        var106 = cy3 + var104.yr;
                        var var107: en.mob.Mimic;
                        var107 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                        var hei2: Float;
                        hei2 = var107.hei;
                        var var109: Float;
                        var109 = var106 - 0.020833333333333332 * var107.hei;
                        var e1Cy2: Int;
                        e1Cy2 = e1.cy;
                        var e1Cy3: Float;
                        e1Cy3 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var113: Float;
                        var113 = e1Cy3 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var115: Float;
                        var115 = var113 - 0.020833333333333332 * e1.hei;
                        var92 = var100 * var100 + (var109 - var115) * (var109 - var115);
                    }
                    var90 = Math.sqrt(var92);
                }
                var var29: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (inf) { case __ClosureCtx_13472.Ctx(__param, _, _): __param; });
                var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = var29.props;
                var27 = var90 <= cast(var29.props.distance, Float);
            } else {
                var27 = false;
            }
            var var157: Bool;
            if (var27) {
                var var20: Entity = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                var var36: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var36 = false;
                } else {
                    var var34: LevelMap = ((switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; })._level == null ? null : (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; })._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var34.wid && e1Cy >= 0 && e1Cy < var34.hei) {
                        var wid2: Int;
                        wid2 = var34.wid;
                        var36 = var34.collisions[e1Cx3 + e1Cy * var34.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                }
                if (var36) {
                    var var142: en.mob.Mimic;
                    var142 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var145: Int;
                    var145 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var sightCheckCase2: Bool;
                    sightCheckCase2 = var142.sightCheckCase(var145, e1.cy, false, null);
                    var var156: Bool;
                    if (!sightCheckCase2) {
                        var var148: en.mob.Mimic;
                        var148 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                        var e1Cx5: Int;
                        e1Cx5 = e1.cx;
                        var var151: Int;
                        var151 = e1.cx + 1;
                        var e1Cy5: Int;
                        e1Cy5 = e1.cy;
                        var156 = var148.sightCheckCase(var151, e1.cy, false, null);
                    } else {
                        var156 = true;
                    }
                    var157 = var156;
                } else {
                    var var158: en.mob.Mimic;
                    var158 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var cx4: Int;
                    cx4 = var158.cx;
                    var cx5: Float;
                    cx5 = var158.cx;
                    var var161: en.mob.Mimic;
                    var161 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var xr3: Float;
                    xr3 = var161.xr;
                    var var168: Int;
                    var168 = Std.int((cx5 + var161.xr) * 24.0 / 24.0);
                    var var169: en.mob.Mimic;
                    var169 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var cy4: Int;
                    cy4 = var169.cy;
                    var cy5: Float;
                    cy5 = var169.cy;
                    var var172: en.mob.Mimic;
                    var172 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var yr3: Float;
                    yr3 = var172.yr;
                    var var176: Float;
                    var176 = (cy5 + var172.yr) * 24.0;
                    var var177: en.mob.Mimic;
                    var177 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var hei3: Float;
                    hei3 = var177.hei;
                    var var184: Int;
                    var184 = Std.int((var176 - var177.hei * 0.5) / 24.0);
                    var e1Cx6: Int;
                    e1Cx6 = e1.cx;
                    var e1Cx7: Float;
                    e1Cx7 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var193: Int;
                    var193 = Std.int((e1Cx7 + e1.xr) * 24.0 / 24.0);
                    var e1Cy6: Int;
                    e1Cy6 = e1.cy;
                    var e1Cy7: Float;
                    e1Cy7 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var199: Float;
                    var199 = (e1Cy7 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var206: Int;
                    var206 = Std.int((var199 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var207: Int;
                        var207 = var168;
                        var var45: Int;
                        var45 = var184;
                        var var46: Int;
                        var46 = var193;
                        var var47: Int;
                        var47 = var206;
                        var var209: LevelMap = (var20._level == null ? null : var20._level.map);
                        var var39: LevelMap;
                        var var53: Bool;
                        if (var168 >= 0 && var168 < var209.wid && var184 >= 0 && var184 < var209.hei) {
                            var var228: Bool;
                            if (var168 >= 0 && var168 < var209.wid && var184 >= 0 && var184 < var209.hei) {
                                var wid3: Int;
                                wid3 = var209.wid;
                                var228 = var209.collisions[var168 + var184 * var209.wid] & 1 != 0;
                            } else {
                                var228 = true;
                            }
                            if (var228) {
                                var wid5: Int;
                                wid5 = var209.wid;
                                if (var209.collisions[var168 + var184 * var209.wid] & 4 == 0) {
                                    if (false) {
                                        if (var20._level == null) {
                                            var39 = null;
                                        } else {
                                            var39 = var20._level.map;
                                        }
                                        if (var168 >= 0 && var168 < var39.wid && var184 >= 0 && var184 < var39.hei) {
                                            if (var39.collisions[var168 + var184 * var39.wid] & 8 != 0) {
                                                if (var39.hasColl(var168, var184 + 1)) {
                                                    var53 = var168 >= 0 && var168 < var39.wid && var184 - 1 >= 0 && var184 - 1 < var39.hei && var39.collisions[var168 + (var184 - 1) * var39.wid] & 512 != 0;
                                                } else {
                                                    var53 = true;
                                                }
                                            } else {
                                                var53 = false;
                                            }
                                        } else {
                                            var53 = false;
                                        }
                                    } else {
                                        var53 = false;
                                    }
                                } else {
                                    var53 = true;
                                }
                            } else {
                                var53 = true;
                            }
                        } else {
                            if (false) {
                                if (var20._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = var20._level.map;
                                }
                                if (var168 >= 0 && var168 < var39.wid && var184 >= 0 && var184 < var39.hei) {
                                    if (var39.collisions[var168 + var184 * var39.wid] & 8 != 0) {
                                        if (var39.hasColl(var168, var184 + 1)) {
                                            var53 = var168 >= 0 && var168 < var39.wid && var184 - 1 >= 0 && var184 - 1 < var39.hei && var39.collisions[var168 + (var184 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var53 = true;
                                        }
                                    } else {
                                        var53 = false;
                                    }
                                } else {
                                    var53 = false;
                                }
                            } else {
                                var53 = false;
                            }
                        }
                        var var56: Bool;
                        if (!var53) {
                            var var295: LevelMap = (var20._level == null ? null : var20._level.map);
                            var var297: Int;
                            var297 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var295.wid;
                            var var300: Int;
                            var300 = var168 + var184 * var295.wid;
                            if (var300 >= var295.fastSpots.length) {
                                var56 = false;
                            } else {
                                var fastSpots2: Array<Dynamic>;
                                fastSpots2 = var295.fastSpots;
                                var var57: SpotFlags;
                                var57 = var295.fastSpots[var300];
                                if (var57 != null && (var297 > 31 ? var57.high : var57.low) & 1 << var297 != 0) { var56 = true; } else { var56 = false; }
                            }
                        } else {
                            var56 = true;
                        }
                        var var421: Bool;
                        if (var56) {
                            var var311: LevelMap = (var20._level == null ? null : var20._level.map);
                            var var51: LevelMap;
                            var var60: Bool;
                            if (var193 >= 0 && var193 < var311.wid && var206 >= 0 && var206 < var311.hei) {
                                var var333: Bool;
                                if (var193 >= 0 && var193 < var311.wid && var206 >= 0 && var206 < var311.hei) {
                                    var wid7: Int;
                                    wid7 = var311.wid;
                                    var333 = var311.collisions[var193 + var206 * var311.wid] & 1 != 0;
                                } else {
                                    var333 = true;
                                }
                                if (var333) {
                                    var wid8: Int;
                                    wid8 = var311.wid;
                                    if (var311.collisions[var193 + var206 * var311.wid] & 4 == 0) {
                                        if (false) {
                                            if (var20._level == null) {
                                                var51 = null;
                                            } else {
                                                var51 = var20._level.map;
                                            }
                                            if (var193 >= 0 && var193 < var51.wid && var206 >= 0 && var206 < var51.hei) {
                                                if (var51.collisions[var193 + var206 * var51.wid] & 8 != 0) {
                                                    if (var51.hasColl(var193, var206 + 1)) {
                                                        var60 = var193 >= 0 && var193 < var51.wid && var206 - 1 >= 0 && var206 - 1 < var51.hei && var51.collisions[var193 + (var206 - 1) * var51.wid] & 512 != 0;
                                                    } else {
                                                        var60 = true;
                                                    }
                                                } else {
                                                    var60 = false;
                                                }
                                            } else {
                                                var60 = false;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = true;
                                    }
                                } else {
                                    var60 = true;
                                }
                            } else {
                                if (false) {
                                    if (var20._level == null) {
                                        var51 = null;
                                    } else {
                                        var51 = var20._level.map;
                                    }
                                    if (var193 >= 0 && var193 < var51.wid && var206 >= 0 && var206 < var51.hei) {
                                        if (var51.collisions[var193 + var206 * var51.wid] & 8 != 0) {
                                            if (var51.hasColl(var193, var206 + 1)) {
                                                var60 = var193 >= 0 && var193 < var51.wid && var206 - 1 >= 0 && var206 - 1 < var51.hei && var51.collisions[var193 + (var206 - 1) * var51.wid] & 512 != 0;
                                            } else {
                                                var60 = true;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = false;
                                }
                            }
                            var var61: Bool;
                            if (!var60) {
                                var var402: LevelMap = (var20._level == null ? null : var20._level.map);
                                var var404: Int;
                                var404 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var402.wid;
                                var var407: Int;
                                var407 = var193 + var206 * var402.wid;
                                if (var407 >= var402.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var fastSpots3: Array<Dynamic>;
                                    fastSpots3 = var402.fastSpots;
                                    var var412: SpotFlags;
                                    var412 = var402.fastSpots[var407];
                                    if (var412 != null && (var404 > 31 ? var412.high : var412.low) & 1 << var404 != 0) { var61 = true; } else { var61 = false; }
                                }
                            } else {
                                var61 = true;
                            }
                            var421 = !var61;
                        } else {
                            var421 = true;
                        }
                        if (var421) {
                            var157 = false;
                        } else {
                            var var424: Int;
                            var424 = var206 - var184;
                            var var425: Int;
                            var425 = var193 - var168;
                            var var427: Int;
                            var427 = (var424 < 0 ? -var424 : var424);
                            var var429: Int;
                            var429 = (var425 < 0 ? -var425 : var425);
                            var var430: Bool;
                            var430 = var427 > var429;
                            if (var427 > var429) {
                                var207 = var184;
                                var45 = var168;
                                var46 = var206;
                                var47 = var193;
                            }
                            if (var46 < var207) {
                                var var431: Int;
                                var431 = var207;
                                var207 = var46;
                                var46 = var431;
                                var var432: Int;
                                var432 = var45;
                                var45 = var47;
                                var47 = var432;
                            }
                            var var433: Int;
                            var433 = var46 - var207;
                            var var434: Int;
                            var434 = var47 - var45;
                            var var436: Int;
                            var var436T: Int = (var434 < 0 ? -var434 : var434);
                            var436 = Math.floor(var436T);
                            var var440: Int;
                            var440 = Math.floor(var433 / 2.0);
                            var var65: Int;
                            var65 = var45;
                            var var66: Int;
                            var66 = (var45 < var47 ? 1 : -1);
                            var var441: Bool;
                            var441 = true;
                            if (var430) {
                                var var68: Int;
                                var68 = var46 + 1;
                                for (var442 in var207...var68) {
                                    var var444: LevelMap = (var20._level == null ? null : var20._level.map);
                                    var var477: LevelMap;
                                    var var74: Bool;
                                    if (var65 >= 0 && var65 < var444.wid && var442 >= 0 && var442 < var444.hei) {
                                        var var463: Bool;
                                        if (var65 >= 0 && var65 < var444.wid && var442 >= 0 && var442 < var444.hei) {
                                            var wid4: Int;
                                            wid4 = var444.wid;
                                            var463 = var444.collisions[var65 + var442 * var444.wid] & 1 != 0;
                                        } else {
                                            var463 = true;
                                        }
                                        if (var463) {
                                            var wid10: Int;
                                            wid10 = var444.wid;
                                            if (var444.collisions[var65 + var442 * var444.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var20._level == null) {
                                                        var477 = null;
                                                    } else {
                                                        var477 = var20._level.map;
                                                    }
                                                    if (var65 >= 0 && var65 < var477.wid && var442 >= 0 && var442 < var477.hei) {
                                                        if (var477.collisions[var65 + var442 * var477.wid] & 8 != 0) {
                                                            if (var477.hasColl(var65, var442 + 1)) {
                                                                var74 = var65 >= 0 && var65 < var477.wid && var442 - 1 >= 0 && var442 - 1 < var477.hei && var477.collisions[var65 + (var442 - 1) * var477.wid] & 512 != 0;
                                                            } else {
                                                                var74 = true;
                                                            }
                                                        } else {
                                                            var74 = false;
                                                        }
                                                    } else {
                                                        var74 = false;
                                                    }
                                                } else {
                                                    var74 = false;
                                                }
                                            } else {
                                                var74 = true;
                                            }
                                        } else {
                                            var74 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var20._level == null) {
                                                var477 = null;
                                            } else {
                                                var477 = var20._level.map;
                                            }
                                            if (var65 >= 0 && var65 < var477.wid && var442 >= 0 && var442 < var477.hei) {
                                                if (var477.collisions[var65 + var442 * var477.wid] & 8 != 0) {
                                                    if (var477.hasColl(var65, var442 + 1)) {
                                                        var74 = var65 >= 0 && var65 < var477.wid && var442 - 1 >= 0 && var442 - 1 < var477.hei && var477.collisions[var65 + (var442 - 1) * var477.wid] & 512 != 0;
                                                    } else {
                                                        var74 = true;
                                                    }
                                                } else {
                                                    var74 = false;
                                                }
                                            } else {
                                                var74 = false;
                                            }
                                        } else {
                                            var74 = false;
                                        }
                                    }
                                    var var76: Bool;
                                    if (!var74) {
                                        var var531: LevelMap = (var20._level == null ? null : var20._level.map);
                                        var var533: Int;
                                        var533 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var531.wid;
                                        var var536: Int;
                                        var536 = var65 + var442 * var531.wid;
                                        if (var536 >= var531.fastSpots.length) {
                                            var76 = false;
                                        } else {
                                            var fastSpots4: Array<Dynamic>;
                                            fastSpots4 = var531.fastSpots;
                                            var var541: SpotFlags;
                                            var541 = var531.fastSpots[var536];
                                            if (var541 != null && (var533 > 31 ? var541.high : var541.low) & 1 << var533 != 0) { var76 = true; } else { var76 = false; }
                                        }
                                    } else {
                                        var76 = true;
                                    }
                                    if (!var76) {
                                        var441 = false;
                                        break;
                                    }
                                    var var551: Int;
                                    var551 = var440 - var436;
                                    var440 = var551;
                                    if (var551 < 0) {
                                        var65 += var66;
                                        var440 += var433;
                                    }
                                }
                            } else {
                                var var557: Int;
                                var557 = var46 + 1;
                                for (var558 in var207...var557) {
                                    var var560: LevelMap = (var20._level == null ? null : var20._level.map);
                                    var var596: LevelMap;
                                    var var651: Bool;
                                    if (var558 >= 0 && var558 < var560.wid && var65 >= 0 && var65 < var560.hei) {
                                        var var582: Bool;
                                        if (var558 >= 0 && var558 < var560.wid && var65 >= 0 && var65 < var560.hei) {
                                            var wid12: Int;
                                            wid12 = var560.wid;
                                            var582 = var560.collisions[var558 + var65 * var560.wid] & 1 != 0;
                                        } else {
                                            var582 = true;
                                        }
                                        if (var582) {
                                            var wid13: Int;
                                            wid13 = var560.wid;
                                            if (var560.collisions[var558 + var65 * var560.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var20._level == null) {
                                                        var596 = null;
                                                    } else {
                                                        var596 = var20._level.map;
                                                    }
                                                    if (var558 >= 0 && var558 < var596.wid && var65 >= 0 && var65 < var596.hei) {
                                                        if (var596.collisions[var558 + var65 * var596.wid] & 8 != 0) {
                                                            if (var596.hasColl(var558, var65 + 1)) {
                                                                var651 = var558 >= 0 && var558 < var596.wid && var65 - 1 >= 0 && var65 - 1 < var596.hei && var596.collisions[var558 + (var65 - 1) * var596.wid] & 512 != 0;
                                                            } else {
                                                                var651 = true;
                                                            }
                                                        } else {
                                                            var651 = false;
                                                        }
                                                    } else {
                                                        var651 = false;
                                                    }
                                                } else {
                                                    var651 = false;
                                                }
                                            } else {
                                                var651 = true;
                                            }
                                        } else {
                                            var651 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var20._level == null) {
                                                var596 = null;
                                            } else {
                                                var596 = var20._level.map;
                                            }
                                            if (var558 >= 0 && var558 < var596.wid && var65 >= 0 && var65 < var596.hei) {
                                                if (var596.collisions[var558 + var65 * var596.wid] & 8 != 0) {
                                                    if (var596.hasColl(var558, var65 + 1)) {
                                                        var651 = var558 >= 0 && var558 < var596.wid && var65 - 1 >= 0 && var65 - 1 < var596.hei && var596.collisions[var558 + (var65 - 1) * var596.wid] & 512 != 0;
                                                    } else {
                                                        var651 = true;
                                                    }
                                                } else {
                                                    var651 = false;
                                                }
                                            } else {
                                                var651 = false;
                                            }
                                        } else {
                                            var651 = false;
                                        }
                                    }
                                    var var661: Bool;
                                    if (!var651) {
                                        var var653: LevelMap = (var20._level == null ? null : var20._level.map);
                                        var var655: Int;
                                        var655 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var653.wid;
                                        var var658: Int;
                                        var658 = var558 + var65 * var653.wid;
                                        if (var658 >= var653.fastSpots.length) {
                                            var661 = false;
                                        } else {
                                            var fastSpots5: Array<Dynamic>;
                                            fastSpots5 = var653.fastSpots;
                                            var var664: SpotFlags;
                                            var664 = var653.fastSpots[var658];
                                            if (var664 != null && (var655 > 31 ? var664.high : var664.low) & 1 << var655 != 0) { var661 = true; } else { var661 = false; }
                                        }
                                    } else {
                                        var661 = true;
                                    }
                                    if (!var661) {
                                        var441 = false;
                                        break;
                                    }
                                    var var674: Int;
                                    var674 = var440 - var436;
                                    var440 = var674;
                                    if (var674 < 0) {
                                        var65 += var66;
                                        var440 += var433;
                                    }
                                }
                            }
                            var157 = var441;
                        }
                    } else {
                        var var678: Int;
                        var678 = var168;
                        var var679: Int;
                        var679 = var184;
                        var var680: Int;
                        var680 = var193;
                        var var681: Int;
                        var681 = var206;
                        var var77: ((Int, Int) -> Bool) = (false ? (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).isPositionEmptyWithoutOneWay : (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).isPositionEmpty);
                        if (var77(var168, var184) && var77(var193, var206)) {
                            var var687: Int;
                            var687 = var206 - var184;
                            var var688: Int;
                            var688 = var193 - var168;
                            var var690: Int;
                            var690 = (var687 < 0 ? -var687 : var687);
                            var var692: Int;
                            var692 = (var688 < 0 ? -var688 : var688);
                            var var693: Bool;
                            var693 = var690 > var692;
                            if (var690 > var692) {
                                var678 = var184;
                                var679 = var168;
                                var680 = var206;
                                var681 = var193;
                            }
                            if (var680 < var678) {
                                var var694: Int;
                                var694 = var678;
                                var678 = var680;
                                var680 = var694;
                                var var695: Int;
                                var695 = var679;
                                var679 = var681;
                                var681 = var695;
                            }
                            var var696: Int;
                            var696 = var680 - var678;
                            var var697: Int;
                            var697 = var681 - var679;
                            var var701: Int;
                            var var701T: Int = (var697 < 0 ? -var697 : var697);
                            var701 = Math.floor(var701T);
                            var var705: Int;
                            var705 = Math.floor(var696 / 2.0);
                            var var706: Int;
                            var706 = var679;
                            var var707: Int;
                            var707 = (var679 < var681 ? 1 : -1);
                            var var708: Bool;
                            var708 = true;
                            if (var693) {
                                var var711: Int;
                                var711 = var680 + 1;
                                for (var712 in var678...var711) {
                                    if (!var77(var706, var712)) {
                                        var708 = false;
                                        break;
                                    }
                                    var var715: Int;
                                    var715 = var705 - var701;
                                    var705 = var715;
                                    if (var715 < 0) {
                                        var706 += var707;
                                        var705 += var696;
                                    }
                                }
                            } else {
                                var var721: Int;
                                var721 = var680 + 1;
                                for (var722 in var678...var721) {
                                    if (!var77(var722, var706)) {
                                        var708 = false;
                                        break;
                                    }
                                    var var725: Int;
                                    var725 = var705 - var701;
                                    var705 = var725;
                                    if (var725 < 0) {
                                        var706 += var707;
                                        var705 += var696;
                                    }
                                }
                            }
                            var157 = var708;
                        } else {
                            var157 = false;
                        }
                    }
                }
            } else {
                var157 = false;
            }
            if (var157) {
                var var730: en.mob.Mimic = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                var var731: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = (switch (inf) { case __ClosureCtx_13472.Ctx(__param, _, _): __param; });
                var power3: Dynamic = var731.power;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var730, var731.power, null);
                a.addTag(9);
                a.addTag(21);
                tool.atk.AttackUtils.hit(a, e1);
                var var737: Int;
                if (e1 == null) {
                    var737 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).dir;
                } else {
                    var var738: en.mob.Mimic;
                    var738 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var cx6: Int;
                    cx6 = var738.cx;
                    var cx7: Float;
                    cx7 = var738.cx;
                    var var741: en.mob.Mimic;
                    var741 = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                    var xr4: Float;
                    xr4 = var741.xr;
                    var var743: Float;
                    var743 = cx7 + var741.xr;
                    var e1Cx8: Int;
                    e1Cx8 = e1.cx;
                    var e1Cx9: Float;
                    e1Cx9 = e1.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e1.xr;
                    var737 = ((e1Cx9 + e1.xr) * 24.0 < var743 * 24.0 ? -1 : 1);
                }
                var var758: Float = var737 * (0.5 + Math.random() * 0.19999999999999996);
                var var759: en.mob.Mimic = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                var cy6: Int = var759.cy;
                var cy7: Float = var759.cy;
                var var762: en.mob.Mimic = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                var yr4: Float = var762.yr;
                var var766: Float = (cy7 + var762.yr) * 24.0;
                var var767: en.mob.Mimic = (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; });
                var hei4: Float = var767.hei;
                var var771: Float = var766 - var767.hei * 0.5;
                var e1Cy8: Int = e1.cy;
                var e1Cy9: Float = e1.cy;
                var e1Yr3: Float = e1.yr;
                var var775: Float = e1Cy9 + e1.yr;
                var e1Hei3: Float = e1.hei;
                var var782: Int = (var771 < var775 * 24.0 - e1.hei * 0.5 ? 1 : -1);
                var var783: Float = var782;
                var random2: Float = Math.random();
                e1.bump(var758, var783 * (0.2 + random2 * 0.09999999999999998), null);
                if (a.isSuccess()) {
                    var var792: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var792 = (switch (inf) { case __ClosureCtx_13472.Ctx(__param, _, _): __param; });
                    var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props3 = var792.props;
                    e1.setAffectS(8, cast(var792.props.stunTime, Float));
                }
            }
        }
        (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; })._level.fx.deflagration(((switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_13472.Ctx(_, _, __param): __param; }).hei * 0.5, cast((switch (inf) { case __ClosureCtx_13472.Ctx(__param, _, _): __param; }).props.distance, Float) * 24.0, 16719904, 5687704, true);
    }

    public static function __anon_28301(_arg: __ClosureCtx_13483, offsetX: HParticle): Float {
        (switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, __param, _): __param; }).x = ((switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, _, __param): __param; }).cx + (switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, _, __param): __param; }).xr) * 24.0 + (switch (_arg) { case __ClosureCtx_13483.Ctx(__param, _, _, _): __param; });
        var var14: HParticle = (switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, __param, _): __param; });
        var var28: Float = ((switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, _, __param): __param; }).cy + (switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, _, __param): __param; }).yr) * 24.0 - (switch (_arg) { case __ClosureCtx_13483.Ctx(_, _, _, __param): __param; }).hei * 0.5 + (switch (_arg) { case __ClosureCtx_13483.Ctx(_, __param, _, _): __param; });
        var14.y = var28;
        return var28;
    }
}
