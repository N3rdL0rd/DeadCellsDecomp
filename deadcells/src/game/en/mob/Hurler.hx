// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import tool.Cooldown.__ClosureCtx_13225;
class Hurler extends en.Mob {
    public static var __eclids: Array<Int> = [47957, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Hurler);

    public var jumpBack: tool.skill.OldMobSkill;
    public var hurl: tool.skill.OldMobSkill;
    public var barrelSpr: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hurler", dmgTier, lifeTier);
        this.hei = 62.400000000000006;
        this.radius = 24.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hurler {
        var e: en.mob.Hurler = new en.mob.Hurler(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Finger2");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Hurler.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Hurler0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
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
                if (var26.hasColl(arg0Cx, var28)) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
                if (var26.hasColl(arg0Cx, var28)) {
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
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var112_src = ["walk", "idle"];
        var var31: Array<String> = ["loadAtkA"];
        for (var112 in var112_src) {
            for (var115 in var31) {
                anim.registerTransition(var112, var115, "idleLoadAtkA", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var136_src = ["walk", "idle"];
        var var133: Array<String> = ["loadAtkB"];
        for (var136 in var136_src) {
            for (var142 in var133) {
                anim2.registerTransition(var136, var142, "idleLoadAtkB", 1.0, false, null);
            }
        }
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Hurler_tracks.json", hxd.res.Resource); }));
        var var153: Null<Int> = 0;
        var var155: Null<Float> = 0.5;
        var var157: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object<Dynamic> = null;
        if (var157 == null) {
            var157 = 0.0;
        }
        if (var155 == null) {
            var155 = 0.0;
        }
        if (var153 == null) {
            var153 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "explosiveBarrel", var153);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var155, Float);
        pivot2.centerFactorY = cast(var157, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.barrelSpr = hSprite;
        this._level.scroller.addChildAt(this.barrelSpr, Const.DP_ROOM_BACK);
        var barrelSpr2: HSprite = this.barrelSpr;
        var var175: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        barrelSpr2.posChanged = true;
        barrelSpr2.scaleX = var175;
        barrelSpr2.posChanged = true;
        barrelSpr2.scaleY = var175;
        this.barrelSpr.set_visible(false);
        var mInf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("ExplosiveBarrel");
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: cast(mInf.glowInnerColor, Int), outer: mInf.glowOuterColor }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.barrelSpr.addShader(glowShader) : GlowKey);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpBack = super.addAttack_tool_skill_OldMobSkill(tool.skill.mobSkill.JumpBack, "jumpBack");
        var melee: tool.skill.mobSkill.Melee = super.addAttack_tool_skill_mobSkill_Melee(tool.skill.mobSkill.Melee, "melee");
        melee.fxAnim = "fxHurlerAtkA/fxHurlerAtkA";
        var meleeAtkAnim: (Void -> Void) = melee.dynOnAttackAnim;
        var var8: (Void -> Bool) = () -> {
        meleeAtkAnim();
        return this.barrelSpr.set_visible(true);
    };
        var var10: (Void -> Void);
        var10 = var8;
        melee.dynOnAttackAnim = var10;
        melee.dynOnExecute = function(_arg: Float) {
        var var2: Bool = this.barrelSpr.set_visible(false);
        var x: Int = this.cx + this.dir * 2;
        var var8: LevelMap = (this._level == null ? null : this._level.map);
        var arg0Cy: Int = this.cy;
        var2 = var8.hasColl(x, arg0Cy);
        if (var2) {
            x -= this.dir;
        }
        var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, x, this.cy, false, false);
        barrel.init();
        barrel.activate();
        barrel.setAffectS(5, 0.1);
        this._level.fx.dirtExplosion(x * 24, (this.cy + this.yr) * 24.0, 24.0, 6507316, 6451334);
        this._level.fx.wood(x * 24, (this.cy + this.yr) * 24.0, 6, null);
        this._level.viewport.shakeS(0.0, 0.8, 0.5);
        this.queueAttack(this.jumpBack, false, null);
        var barrelCd: tool.Cooldown = barrel.cd;
        var var88: Int = 1925185536 | (this.__uid & 2097151);
        barrelCd._setF(var88, 99999.0 * barrel.cd.baseFps, false);
    };
        var var12: ((Float) -> Bool) = (_arg) -> this.barrelSpr.set_visible(false);
        var var23: ((Float) -> Void);
        var23 = var12;
        melee.dynOnInterrupt = var23;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("hurl");
        this.hurl = super.createOldMobSkill(inf);
        this.hurl.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.distance, null, null);
        this.hurl.canUse = () -> this.aTarget != null && this.aTarget.cy >= this.cy;
        this.hurl.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        this.hurl.playChargeSfx(null, null);
        return;
    };
        this.hurl.dynOnExecute = function(__lam0: Float): Void { __anon_28094(__ClosureCtx_13225.Ctx(this, inf), __lam0); };
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            var var5: Room;
            if (this.hurl.getTouchingAreaFor(e) != null) {
                if (e._level == null) {
                    var5 = null;
                } else {
                    var var7: LevelMap = (e._level == null ? null : e._level.map);
                    var5 = var7.getRoomAt(e.cx, e.cy);
                }
            } else {
                return false;
            }
            var var14: Room;
            if (var5 != null) {
                if (e._level == null) {
                    var14 = null;
                } else {
                    var var16: LevelMap = (e._level == null ? null : e._level.map);
                    var14 = var16.getRoomAt(e.cx, e.cy);
                }
            } else {
                return false;
            }
            var var10: Room;
            if (this._level == null) {
                var10 = null;
            } else {
                var var22: LevelMap = (this._level == null ? null : this._level.map);
                var10 = var22.getRoomAt(this.cx, this.cy);
            }
            var var27: Room;
            if (var14 != var10) {
                if (e._level == null) {
                    var27 = null;
                } else {
                    var var29: LevelMap = (e._level == null ? null : e._level.map);
                    var27 = var29.getRoomAt(e.cx, e.cy);
                }
            } else {
                return true;
            }
            var var34: Room;
            if (this._level == null) {
                var34 = null;
            } else {
                var var36: LevelMap = (this._level == null ? null : this._level.map);
                var34 = var36.getRoomAt(this.cx, this.cy);
            }
            return var27.isConnected(var34);
        }
        return true;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.jumpBack.coolDownF > 0.0) {
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        }
    }

    public override function get_shootX(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootX();
        }
        var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return px + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public override function get_shootY(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootY();
        }
        var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return py + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var barrelSpr2: HSprite = this.barrelSpr;
        var shootX: Float = this.get_shootX();
        barrelSpr2.posChanged = true;
        barrelSpr2.x = shootX;
        var barrelSpr3: HSprite = this.barrelSpr;
        var shootY: Float = this.get_shootY();
        barrelSpr3.posChanged = true;
        barrelSpr3.y = shootY;
    }

    public override function destroy(): Void {
        super.destroy();
        this.barrelSpr.set_visible(false);
        this.barrelSpr = null;
    }

    public override function onDamage(atk: tool.atk.AttackData): Void {
        super.onDamage(atk);
        if (this.life <= 0 && atk.source != null && Std.is(atk.source, en.inter.ExplosiveBarrel) && atk.source.cd.fastCheck.exists(1925185536 | (this.__uid & 2097151))) {
            Achievements.setAchievement(EAchievement.FEAT_KILLWITH_BARREL);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hurler.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Hurler.__clid;
    }

    public static function __anon_28094(arg0: __ClosureCtx_13225, inf: Float): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).execAnimSpd, Float);
        }
        var x: Int = (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).dir * Math.round(cast((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).props.x, Float));
        var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel((switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; })._level, x, (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).cy - Math.round(cast((switch (arg0) { case __ClosureCtx_13225.Ctx(_, __param): __param; }).props.y, Float)), false, false);
        barrel.init();
        barrel.activate();
        var var68: Int = ((switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).dir >= 0 ? 1 : -1);
        if (barrel.onDirChange != null && barrel.dir != var68) {
            barrel.onDirChange(var68);
        }
        barrel.dir = var68;
        barrel.bounce(true);
        barrel.setAffectS(5, 0.1);
        (switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).hurl.playReleaseSfx(null, null);
        var barrelCd: tool.Cooldown = barrel.cd;
        var var85: Int = 1925185536 | ((switch (arg0) { case __ClosureCtx_13225.Ctx(__param, _): __param; }).__uid & 2097151);
        barrelCd._setF(var85, 99999.0 * barrel.cd.baseFps, false);
    }
}
