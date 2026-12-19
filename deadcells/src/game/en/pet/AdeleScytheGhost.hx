// This file has been completely decompiled.
package en.pet;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
import tool.weap.SprData;
import libs.heaps.slib.AnimManager.StateAnim;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.Ghost;
import shader.NormalMap;

class AdeleScytheGhost extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, sprData: SprData): en.pet.AdeleScytheGhost {
        var e: en.pet.AdeleScytheGhost = new en.pet.AdeleScytheGhost(lvl, x, y, dmgTier, lifeTier, parent, item, sprData);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [62401, 32068, 38538];

    public var charge: tool.skill.OldMobSkill;
    public var chargeInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var chargeTarget: en.Mob;
    public var hasChargedOnce: Bool;
    public var explosion: tool.skill.OldMobSkill;
    public var explosionInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var teleport: tool.skill.OldMobSkill;
    public var teleportInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var teleportSpot: { var x: Int; var y: Int; };
    public var item: tool.InventItem;
    public var minHpMul: Float;
    public var maxHpMul: Float;
    public var minDmgMul: Float;
    public var maxDmgMul: Float;
    public var dmgMul: Float;
    public var isFlying: Bool;
    public var flyingOffsetCy: Int;
    public var sprData: SprData;
    public var copiedNrmShader: NormalMap;
    public var baseAnim: String;
    public var baseAnimSpd: Float;
    public var chargeAnim: String;
    public var chargeAnimSpd: Float;
    public var walkAnim: String;
    public var walkAnimSpd: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, sprData: SprData) {
        this.walkAnim = null;
        this.chargeAnim = null;
        this.flyingOffsetCy = -2;
        this.maxDmgMul = 3.0;
        this.minDmgMul = 1.0;
        this.maxHpMul = 300.0;
        this.minHpMul = 120.0;
        this.hasChargedOnce = false;
        super(lvl, x, y, "AdeleScytheGhost", dmgTier, lifeTier);
        this.parent = parent;
        this.item = item;
        super.set_targetable(false);
        super.set_team(this._level.teamHero);
        this.isAlwaysUpdated = true;
        this.detectsWater = false;
        this.sprData = sprData;
        var sprDataMob: en.Mob = sprData.mob;
        if (sprDataMob._infos == null) {
            sprDataMob._infos = Data.mob.byId.get(sprDataMob.type);
        }
        if (sprDataMob._infos.group == 2) {
            this.isFlying = true;
            this.hasGravity = false;
            this.cy += this.flyingOffsetCy;
        }
        this.hei = sprData.mob.hei;
        this.radius = sprData.mob.radius;
        this.initSprState();
        var sprDataMob2: en.Mob = sprData.mob;
        if (sprDataMob2._infos == null) {
            sprDataMob2._infos = Data.mob.byId.get(sprDataMob2.type);
        }
        var life2: Dynamic = sprDataMob2._infos.life;
        var var91: Float;
        if (life2 == null) {
            var91 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(life2);
            switch (typeof2) {
                case TInt, TFloat:
                    var91 = cast(life2, Float);
                case TBool:
                    var91 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                case TClass(var32):
                    if (var32 != hl.types.ArrayBase) {
                        if (var32 != String) {
                            var91 = 0.0;
                        } else {
                            var var45: String;
                            if (life2 == null) {
                                var45 = null;
                            } else {
                                var45 = Std.string(life2);
                            }
                            var91 = cast(Std.parseInt("0x" + var45.substr(1, 999)), Int);
                        }
                    } else {
                        var var35: Array<Float>;
                        var35 = life2;
                        if (var35.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var107: Float;
                                var107 = var35[0];
                                var var38: Float;
                                if (null == null) {
                                    var38 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var117: Float;
                                    var117 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var117;
                                    var38 = 0.9 + ((Std.int(var117) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var129: Float;
                                var129 = var107 * var38;
                                var var142: Float;
                                if (Type.typeof(var35[0]) == Type.ValueType.TInt) {
                                    var142 = Std.int((var129 > 0.0 ? var129 + 0.5 : (var129 < 0.0 ? var129 - 0.5 : 0.0)));
                                } else {
                                    var142 = var129;
                                }
                                var91 = var142;
                            } else {
                                var91 = var35[0];
                            }
                        } else {
                            if (false) {
                                var91 = (var35[0] + var35[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var160: Float;
                                    var160 = var35[0];
                                    var91 = var160 + Math.random() * (var35[1] - var160);
                                } else {
                                    var var176: Float;
                                    var176 = var35[0];
                                    var var184: Float;
                                    var184 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var184;
                                    var91 = var176 + ((Std.int(var184) & 1073741823) : Int) % 10007 / 10007.0 * (var35[1] - var176);
                                }
                            }
                        }
                    }
                default:
                    var91 = 0.0;
            }
        }
        var minHpMul2: Float = this.minHpMul;
        var maxHpMul2: Float = this.maxHpMul;
        var hpMul: Float;
        if (var91 < minHpMul2) {
            hpMul = minHpMul2;
        } else {
            if (maxHpMul2 < var91) {
                hpMul = maxHpMul2;
            } else {
                hpMul = var91;
            }
        }
        var lerpVal: Float = (hpMul - this.minHpMul) / (this.maxHpMul - this.minHpMul);
        var minDmgMul2: Float = this.minDmgMul;
        this.dmgMul = minDmgMul2 + (this.maxDmgMul - minDmgMul2) * lerpVal;
        this.onScreenPadding = 20;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        cd2._setF(1314914304, cast(this._infos.props.duration, Float) * cd3.baseFps, false);
        var length2: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 62401) : Array<Dynamic>).length;
        if (length2 > 6) {
            for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 62401) : Array<en.pet.AdeleScytheGhost>)) {
                if (g != this && !g.destroyed && !this.cd.fastCheck.exists(134217728)) {
                    g.explode();
                    break;
                }
            }
        }
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.pet.AdeleScytheGhost);

    public override function canBeHit(): Bool {
        return false;
    }

    public function initSprState(): Void {
        var var5: ((Dynamic, Dynamic) -> Int);
        var copiedStateAnimSpd: Float;
        var copiedStateAnimSpd2: Float;
        var props2: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; };
        var moveSpeedMul2: Null<Float>;
        var sprDataStateAnims: Array<StateAnim> = cast this.sprData.stateAnims;
        if (((a, b) -> a.priority - b.priority) == null) {
            var5 = null;
        } else {
            var5 = (a, b) -> a.priority - b.priority;
        }
        sprDataStateAnims.sort(var5);
        var baseStateAnim: StateAnim = this.sprData.stateAnims[0];
        if (baseStateAnim != null) {
            this.baseAnim = baseStateAnim.group;
            this.baseAnimSpd = baseStateAnim.spd;
        }
        var copiedStateAnim: StateAnim = null;
        for (copiedStateAnim_it in this.sprData.stateAnims) {
            copiedStateAnim = copiedStateAnim_it;
            if (copiedStateAnim.group.indexOf("fall", null) != -1 || copiedStateAnim.group.indexOf("Fall", null) != -1) {
                this.chargeAnim = copiedStateAnim.group;
                this.chargeAnimSpd = copiedStateAnim.spd;
            }
            if (!this.isFlying && copiedStateAnim.group.indexOf("walk", null) != -1 || copiedStateAnim.group.indexOf("Walk", null) != -1) {
                this.walkAnim = copiedStateAnim.group;
                copiedStateAnimSpd = copiedStateAnim.spd;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                this.walkAnimSpd = copiedStateAnimSpd * cast(this._infos.props.moveSpeedMul, Float);
            }
        }
        if (!this.isFlying && this.walkAnim == null) {
            for (copiedStateAnim in this.sprData.stateAnims) {
                if (copiedStateAnim.group.indexOf("run", null) == -1 && copiedStateAnim.group.indexOf("Run", null) == -1 && copiedStateAnim.group.indexOf("bootlegWalk", null) == -1) {
                    continue;
                }
                this.walkAnim = copiedStateAnim.group;
                copiedStateAnimSpd2 = copiedStateAnim.spd;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                props2 = this._infos.props;
                moveSpeedMul2 = props2.moveSpeedMul;
                this.walkAnimSpd = copiedStateAnimSpd2 * cast(props2.moveSpeedMul, Float);
            }
        }
        this.copiedNrmShader = this.sprData.mob.nrmShader;
        this.minPfSize = 1;
    }

    public override function init(): Void {
        super.init();
        super.updateCulling();
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.sprData != null && this.sprData.lib != null) {
            super.initSprite(this.sprData.lib, null, 0.5, this.sprData.pivotY, Const.DP_ROOM_MAIN, true, null, null);
            if (this.chargeAnim != null) {
                this.spr.get_anim().registerStateAnim(this.chargeAnim, 10, this.chargeAnimSpd, () -> this.cd.fastCheck.exists(134217728));
            }
        } else {
            super.destroy();
            return;
        }
        if (this.walkAnim != null && !this.isFlying) {
            var anim: AnimManager = this.spr.get_anim();
            var walkAnim2: String = this.walkAnim;
            var walkAnimSpd2: Null<Float> = this.walkAnimSpd;
            var var20: (Void -> (Void -> Bool)) = () -> this.isWalking;
            var var65: (Void -> Void);
            var65 = var20;
            anim.registerStateAnim(walkAnim2, 1, walkAnimSpd2, null, var65);
        }
        if (this.baseAnim != null) {
            this.spr.get_anim().registerStateAnim(this.baseAnim, 0, this.baseAnimSpd, null);
        }
        var spr4: HSprite = this.spr;
        var spr2: HSprite = this.spr;
        var var29: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var29 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var29.x = -Std.int(spr2.pivot.coordX + realX2);
                var29.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var29.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var29.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var29 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var29.x = -Std.int(spr2.pivot.coordX);
                var29.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var29.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var29.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var29.x;
        spr2.rawTile.dy = var29.y;
        var rawTileInnerTex: h3d.mat.Texture = spr2.rawTile.innerTex;
        var var39: h3d.mat.Texture;
        if (this.copiedNrmShader == null) {
            var spr3: HSprite = this.spr;
            var var169: h2d.col.IPoint;
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
                var frameData3: FrameData;
                frameData3 = spr3.frameData;
                spr3.rawTile.setPosition(frameData3.x, frameData3.y);
                spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var169 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var169.x = -Std.int(spr3.pivot.coordX + realX3);
                    var169.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var169.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        var169.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = spr3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = spr3.rawTile.height;
                var169 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var169.x = -Std.int(spr3.pivot.coordX);
                    var169.y = -Std.int(spr3.pivot.coordY);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var169.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                        var169.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = var169.x;
            spr3.rawTile.dy = var169.y;
            var39 = spr3.rawTile.innerTex;
        } else {
            var39 = this.copiedNrmShader.texture__;
        }
        (cast spr4.addShader(new Ghost(rawTileInnerTex, var39)) : Ghost);
        var sprDataMob: en.Mob = this.sprData.mob;
        var var243: Float = sprDataMob.sprScaleX + sprDataMob.sprScaleY;
        this.sprScaleX = this.sprScaleY = var243 * 0.5;
        this.spr.blendMode = h2d.BlendMode.Add;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.chargeInf = super.getOldSkillInfos("charge");
        this.charge = super.createOldMobSkill(this.chargeInf);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1333788672, cast(this.chargeInf.props.triggerDelay, Float) * this.cd.baseFps, false);
        this.charge.interruptOnNoTarget = false;
        this.charge.canUse = () -> !this.cd.fastCheck.exists(1333788672);
        this.charge.dynOnChargeStart = function() {
        var var48: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: en.Mob;
        var arg0Parent: Entity;
        var var18: Float;
        var var56: Float;
        var var62: Float;
        var var75: Float;
        var var94: tool.DecisionHelper.DecisionElement;
        var var118: tool.DecisionHelper.DecisionElement;
        var var142: tool.DecisionHelper.DecisionElement;
        var cdInst: tool.Cooldown.CdInst;
        var var259: Int;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.getDangerousMobs() : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var7 in 0...dhElementsCount) {
            if (!dh.all[var7].out) {
                var48 = dh.all[var7];
                score2 = var48.score;
                item2 = dh.all[var7].item;
                arg0Parent = this.parent;
                if (item2 == null) {
                    var18 = 99999.0;
                } else {
                    if (item2 == null) {
                        var56 = 99999.0;
                    } else {
                        var62 = arg0Parent.cx + arg0Parent.xr - (item2.cx + item2.xr);
                        var75 = arg0Parent.cy + arg0Parent.yr - 0.020833333333333332 * arg0Parent.hei - (item2.cy + item2.yr - 0.020833333333333332 * item2.hei);
                        var56 = var62 * var62 + var75 * var75;
                    }
                    var18 = Math.sqrt(var56);
                }
                var48.score = score2 + -var18 * 10.0;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var86 in 0...dhElementsCount2) {
            if (!dh.all[var86].out) {
                var94 = dh.all[var86];
                var94.score += ((dh.all[var86].item : en.Mob).aTarget == this.parent ? 3.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var110 in 0...dhElementsCount3) {
            if (!dh.all[var110].out) {
                var118 = dh.all[var110];
                var118.score += ((dh.all[var110].item : en.Mob).isFacing(this.parent) ? 2.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var134 in 0...dhElementsCount4) {
            if (!dh.all[var134].out) {
                var142 = dh.all[var134];
                var142.score += (!this.parent.isFacing(dh.all[var134].item) ? 1.0 : 0.0);
            }
        }
        this.chargeTarget = dh.getBest();
        if (this.chargeTarget == null) {
            if (this.hasChargedOnce) {
                this.charge.interrupt();
                return;
            }
            this.charge.interrupt();
            return;
        }
        this.aTarget = this.chargeTarget;
        this.charge.playChargeSfx(null, null, false, 0.0, null);
        this._level.fx.wakeUp(this);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(134217728, 99999.0 * this.cd.baseFps, false);
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd2._setF(1337982976, cast(this.chargeInf.props.triggerDelay2, Float) * this.cd.baseFps, false);
        var chargeTargetCd: tool.Cooldown = this.chargeTarget.cd;
        chargeTargetCd._setF(1335885824, cast(this.chargeInf.props.delay, Float) * this.chargeTarget.cd.baseFps, false);
        this.disableAllPhysics(true);
        this.frict = 1.0;
        var arg0ChargeTarget: en.Mob = this.chargeTarget;
        if (arg0ChargeTarget == null) {
            var259 = this.dir;
        } else {
            var259 = ((arg0ChargeTarget.cx + arg0ChargeTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var273: Int = (var259 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var273) {
            this.onDirChange(var273);
        }
        this.dir = var273;
        if (!this.hasChargedOnce) {
            this.dx = -this.dir * cast(this.chargeInf.props.bump, Float);
            this.dy = (-1.0 + Math.random() * 2.0) * cast(this.chargeInf.props.bump, Float);
        }
        this.hasChargedOnce = true;
    };
        this.charge.dynOnCharging = function(r: Float) {
        var var4: Int;
        var angToTarget: Float;
        var arg0ChargeTarget: en.Mob = this.chargeTarget;
        if (arg0ChargeTarget == null) {
            var4 = this.dir;
        } else {
            var4 = ((arg0ChargeTarget.cx + arg0ChargeTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var29: Int = (var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var29) {
            this.onDirChange(var29);
        }
        this.dir = var29;
        var arg0ChargeTarget2: en.Mob = this.chargeTarget;
        if (arg0ChargeTarget2 == null) {
            angToTarget = 0.0;
        } else {
            angToTarget = Math.atan2((arg0ChargeTarget2.cy + arg0ChargeTarget2.yr) * 24.0 - arg0ChargeTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0ChargeTarget2.cx + arg0ChargeTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var accel: Float = cast(this.chargeInf.props.speed, Float) * r;
        this.dx += Math.cos(angToTarget) * accel;
        this.dy += Math.sin(angToTarget) * accel;
        var curSpeed: Float = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
        var maxSpeed: Null<Int> = this.chargeInf.props.max;
        if (cast(maxSpeed, Int) < curSpeed) {
            this.dx = this.dx / curSpeed * cast(maxSpeed, Int);
            this.dy = this.dy / curSpeed * cast(maxSpeed, Int);
        }
        if (this.chargeTarget == null || this.chargeTarget.life <= 0 || this._level.game.hasCinematic()) {
            this.charge.interrupt();
        }
    };
        this.charge.dynOnChargeComplete = function(): Void { this.explosion.prepare(null); };
        this.charge.dynOnInterrupt = function(r: Float) {
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        if (this.destroyed) {
            return;
        }
        if (r > 0.0) {
            this.charge.prepare(null);
        }
        this.hasChargedOnce = false;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(134217728);
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd2._unsetK(1337982976);
        this.enableAllPhysics();
        this.baseWeight = 0.0;
        this.frict = 0.3;
        this.hasGravity = false;
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            var arg0Tw: Tweenie = this.tw;
            var var19: (Void -> Dynamic) = () -> this.spr.alpha;
            if (var19 == null) {
                var20 = null;
            } else {
                var20 = () -> cast(var19(), Float);
            }
            var var21: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
            var22 = var21;
            var _tween: Tween = Tweenie.inlineL357(arg0Tw, var20, var22, null, 0.0, this.teleportInf.charge * 1000.0);
        }
        this.interruptSkills();
        this.teleport.prepare(null);
    };
        this.explosionInf = super.getOldSkillInfos("explosion");
        this.explosion = super.createOldMobSkill(this.explosionInf);
        this.explosion.dynOnChargeStart = function() {
        this.explosion.interrupt();
        this.explosion.playReleaseSfx(null, null, false, 0.0, null);
        this.explode();
    };
        this.teleportInf = super.getOldSkillInfos("teleport");
        this.teleport = super.createOldMobSkill(this.teleportInf);
        this.teleport.interruptOnNoTarget = false;
        var cdInst4: tool.Cooldown.CdInst;
        this.teleport.dynOnChargeStart = function() {
        var var14: (Void -> Float);
        var cdInst4: ((Float) -> Void);
        this.teleportSpot = this.getTeleportSpot();
        if (this.teleportSpot == null) {
            this.teleport.interrupt();
            return;
        }
        this.teleport.playChargeSfx(null, null, false, 0.0, null);
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            var arg0Tw: Tweenie = this.tw;
            var var13: (Void -> Dynamic) = () -> this.spr.alpha;
            if (var13 == null) {
                var14 = null;
            } else {
                var14 = () -> cast(var13(), Float);
            }
            var get5: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
            cdInst4 = get5;
            var _tween: Tween = Tweenie.inlineL357(arg0Tw, var14, cdInst4, null, 0.0, this.teleportInf.charge * 1000.0);
        }
    };
        this.teleport.dynOnChargeComplete = function() {
        var cdInst4: Bool;
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        this.setPosCase(this.teleportSpot.x, this.teleportSpot.y, null, null);
        this.hasGravity = true;
        if (this.sprData.mob != null) {
            var sprDataMob: en.Mob = this.sprData.mob;
            if (sprDataMob._infos == null) {
                sprDataMob._infos = Data.mob.byId.get(sprDataMob.type);
            }
            cdInst4 = sprDataMob._infos.group == 2;
        } else {
            cdInst4 = false;
        }
        if (cdInst4) {
            this.isFlying = true;
            this.hasGravity = false;
            this.cy += this.flyingOffsetCy;
        }
        this.teleport.playReleaseSfx(null, null, false, 0.0, null);
        this.lookAt(this.parent);
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            var arg0Tw: Tweenie = this.tw;
            var var26: (Void -> Dynamic) = () -> this.spr.alpha;
            if (var26 == null) {
                var27 = null;
            } else {
                var27 = () -> cast(var26(), Float);
            }
            var var28: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
            var29 = var28;
            var _tween: Tween = Tweenie.inlineL357(arg0Tw, var27, var29, null, 1.0, this.teleportInf.charge * 1000.0);
        }
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(1333788672);
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd2._unsetK(1333788672);
        var arg0Cd3: tool.Cooldown = this.cd;
        arg0Cd3._setF(1333788672, cast(this.chargeInf.props.triggerDelay, Float) * this.cd.baseFps, false);
    };
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
        super.fixedUpdate();
    }

    public function canMove(): Bool {
        return this.walkAnim != null;
    }

    public override function behaviourAi(): Void {
        if (this.parent == null || this.parent.life <= 0 || this.cd.fastCheck.exists(1323302912) || this.cd.fastCheck.exists(134217728)) {
            return;
        }
        if (this.canMove()) {
            super.behaviourAi();
        } else {
            super.lookAt(this.parent);
        }
        if (this.parent.get_pf() != null && (!this.isFlying && this.parent.get_pf() != super.get_pf() && this.parent.get_pf().wid > 3 || !this.isOnScreen)) {
            this.teleport.prepare(null);
        } else {
            if (!this._level.game.hasCinematic() && (this.cd == null || !this.cd.fastCheck.exists(46137344)) && this.life > 0 && !this.destroyed && !super.aiLocked() && this.getDangerousMobs().length > 0) {
                if (this.affects[23].length <= 0 && this.charge.canUse()) {
                    this.charge.prepare(null);
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.fastCheck.exists(134217728) && e == this.chargeTarget && !this.cd.fastCheck.exists(1337982976)) {
            this.explosion.prepare(null);
        }
    }

    public function explode(): Void {
        var opponent: tool.Team.TeamIterator;
        var opponent1: Entity;
        var var38: Bool;
        var var162: Float;
        var var163: Float;
        var var170: Float;
        var var183: Float;
        var dist: Float;
        var ratio: Float;
        var maxFalloff: Float;
        var explosionInfPower: Dynamic;
        var var209: Float;
        var typeof2: Type.ValueType;
        var var63: String;
        var var58: Array<Float>;
        var var225: Float;
        var var234: Float;
        var var239: Float;
        var var252: Float;
        var var265: Float;
        var var283: Float;
        var var299: Float;
        var var307: Float;
        var dmg: Float;
        var hero: en.Hero;
        var atk: tool.atk.AttackData;
        var propsBump: Float;
        var var343: Int;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.explosionInf.radius * 24.0, 16777215, 16777215);
        this._level.viewport.shakeS(1.2, 1.2, 0.2);
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2.0, null, null);
        var range: Float = this.explosionInf.radius;
        var fullDamageDist: Null<Int> = this.explosionInf.props.range;
        var minMul: Float = 0.6;
        var entitiesToHit: Array<Entity> = ([] : Array<Entity>);
        var canHitEntity: ((Entity) -> Bool) = (this_) -> {
        var var3: Float;
        var var68: Float;
        var var75: Float;
        var var91: Float;
        var var24: Bool;
        var var21: LevelMap;
        var this_Cx: Int;
        var this_Cy: Int;
        var var131: Bool;
        var var142: Int;
        var var158: Int;
        var var167: Int;
        var var180: Int;
        var var181: Int;
        var var34: Int;
        var infosFlagsProps: Int;
        var var36: Int;
        var var183: LevelMap;
        var var27: LevelMap;
        var var42: Bool;
        var var269: LevelMap;
        var var271: Int;
        var var274: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var279: Int;
        var var285: LevelMap;
        var var40: LevelMap;
        var var49: Bool;
        var var376: LevelMap;
        var var378: Int;
        var var381: Int;
        var var50: Bool;
        var var386: SpotFlags;
        var var390: Int;
        var var395: Bool;
        var var398: Int;
        var var399: Int;
        var var401: Int;
        var var403: Int;
        var var404: Bool;
        var var405: Int;
        var var406: Int;
        var var407: Int;
        var var408: Int;
        var var410: Int;
        var var414: Int;
        var var54: Int;
        var var55: Int;
        var var415: Bool;
        var var57: Int;
        var var418: LevelMap;
        var wid2: Int;
        var var437: Bool;
        var wid3: Int;
        var var451: LevelMap;
        var var457: Array<Int>;
        var var458: Int;
        var var460: Int;
        var var462: Int;
        var var63: Bool;
        var var505: LevelMap;
        var var507: Int;
        var wid4: Int;
        var var510: Int;
        var var65: Bool;
        var fastSpots2: Array<Dynamic>;
        var var515: SpotFlags;
        var var519: Int;
        var var525: Int;
        var var531: Int;
        var var534: LevelMap;
        var wid5: Int;
        var var556: Bool;
        var wid6: Int;
        var var570: LevelMap;
        var var576: Array<Int>;
        var var577: Int;
        var var579: Int;
        var var581: Int;
        var var625: Bool;
        var var627: LevelMap;
        var var629: Int;
        var wid7: Int;
        var var632: Int;
        var var635: Bool;
        var fastSpots3: Array<Dynamic>;
        var var638: SpotFlags;
        var var642: Int;
        var var648: Int;
        var var652: Int;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var660: Int;
        var var661: Int;
        var var663: Int;
        var var665: Int;
        var var666: Bool;
        var var667: Int;
        var var668: Int;
        var var669: Int;
        var var670: Int;
        var var674: Int;
        var var678: Int;
        var var679: Int;
        var var680: Int;
        var var681: Bool;
        var var684: Int;
        var var686: Bool;
        var var688: Int;
        var var694: Int;
        var var696: Bool;
        var var698: Int;
        var chargeTarget2: en.Mob;
        var var734: Bool;
        var var714: LevelMap;
        var this_Cx2: Int;
        var this_Cy2: Int;
        var sightCheck: Bool;
        var var758: Int;
        var var771: Int;
        var var780: Int;
        var var793: Int;
        var var794: Int;
        var var795: Int;
        var var796: Int;
        var var797: Int;
        var var799: LevelMap;
        var var835: LevelMap;
        var var890: Bool;
        var var892: LevelMap;
        var var894: Int;
        var var897: Int;
        var var900: Bool;
        var var903: SpotFlags;
        var var907: Int;
        var var913: LevelMap;
        var var949: LevelMap;
        var var1004: Bool;
        var var1006: LevelMap;
        var var1008: Int;
        var var1011: Int;
        var var1014: Bool;
        var var1017: SpotFlags;
        var var1021: Int;
        var var1027: Bool;
        var var1030: Int;
        var var1031: Int;
        var var1033: Int;
        var var1035: Int;
        var var1036: Bool;
        var var1037: Int;
        var var1038: Int;
        var var1039: Int;
        var var1040: Int;
        var var1044: Int;
        var var1048: Int;
        var var1049: Int;
        var var1050: Int;
        var var1051: Bool;
        var var1054: Int;
        var var1057: LevelMap;
        var wid8: Int;
        var var1079: Bool;
        var wid9: Int;
        var var1093: LevelMap;
        var var1099: Array<Int>;
        var var1100: Int;
        var var1102: Int;
        var var1104: Int;
        var var1148: Bool;
        var var1150: LevelMap;
        var var1152: Int;
        var wid10: Int;
        var var1155: Int;
        var var67: Bool;
        var fastSpots4: Array<Dynamic>;
        var var1160: SpotFlags;
        var var1164: Int;
        var var1170: Int;
        var var1176: Int;
        var var1179: LevelMap;
        var wid11: Int;
        var var1201: Bool;
        var wid12: Int;
        var var1215: LevelMap;
        var var1221: Array<Int>;
        var var1222: Int;
        var var1224: Int;
        var var1226: Int;
        var var1270: Bool;
        var var1272: LevelMap;
        var var1274: Int;
        var wid13: Int;
        var var1277: Int;
        var var1280: Bool;
        var fastSpots5: Array<Dynamic>;
        var var1283: SpotFlags;
        var var1287: Int;
        var var1293: Int;
        var var1297: Int;
        var var1298: Int;
        var var1299: Int;
        var var1300: Int;
        var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool);
        var var1305: Int;
        var var1306: Int;
        var var1308: Int;
        var var1310: Int;
        var var1311: Bool;
        var var1312: Int;
        var var1313: Int;
        var var1314: Int;
        var var1315: Int;
        var var1319: Int;
        var var1323: Int;
        var var1324: Int;
        var var1325: Int;
        var var1326: Bool;
        var var1329: Int;
        var var1331: Bool;
        var var1333: Int;
        var var1339: Int;
        var var1341: Bool;
        var var1343: Int;
        if (this_ == null) {
            var3 = 99999.0;
        } else {
            if (this_ == null) {
                var68 = 99999.0;
            } else {
                var75 = this.cx + this.xr - (this_.cx + this_.xr);
                var91 = this.cy + this.yr - 0.020833333333333332 * this.hei - (this_.cy + this_.yr - 0.020833333333333332 * this_.hei);
                var68 = var75 * var75 + var91 * var91;
            }
            var3 = Math.sqrt(var68);
        }
        var closeEnough: Bool = var3 <= range;
        var canHit: Bool = this_.canBeHitBy(this) && !Std.is(this_, en.inter.door.MoneyDoor);
        if (this_ != this.chargeTarget) {
            var var2: Entity = this;
            if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
                var24 = false;
            } else {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                this_Cx = this_.cx;
                this_Cy = this_.cy;
                var24 = this_Cx < 0 || this_Cx >= var21.wid || this_Cy < 0 || this_Cy >= var21.hei || var21.collisions[this_Cx + this_Cy * var21.wid] & 1 != 0;
            }
            if (var24) {
                var131 = this.sightCheckCase(this_.cx - 1, this_.cy, false, null) || this.sightCheckCase(this_.cx + 1, this_.cy, false, null);
            } else {
                var142 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var158 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var167 = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                var180 = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                if (null != null) {
                    var181 = var142;
                    var34 = var158;
                    infosFlagsProps = var167;
                    var36 = var180;
                    if (var2._level == null) {
                        var183 = null;
                    } else {
                        var183 = var2._level.map;
                    }
                    if (var142 >= 0 && var142 < var183.wid && var158 >= 0 && var158 < var183.hei) {
                        if (var142 < 0 || var142 >= var183.wid || var158 < 0 || var158 >= var183.hei || var183.collisions[var142 + var158 * var183.wid] & 1 != 0 && var183.collisions[var142 + var158 * var183.wid] & 4 == 0) {
                            if (var2._level == null) {
                                var27 = null;
                            } else {
                                var27 = var2._level.map;
                            }
                            if (var142 >= 0 && var142 < var27.wid && var158 >= 0 && var158 < var27.hei) {
                                if (var27.collisions[var142 + var158 * var27.wid] & 8 != 0) {
                                    if (var142 < 0 || var142 >= var27.wid || var158 + 1 < 0 || var158 + 1 >= var27.hei || var27.collisions[var142 + (var158 + 1) * var27.wid] & 1 != 0) {
                                        var42 = var142 >= 0 && var142 < var27.wid && var158 - 1 >= 0 && var158 - 1 < var27.hei && var27.collisions[var142 + (var158 - 1) * var27.wid] & 512 != 0;
                                    } else {
                                        var42 = true;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = true;
                        }
                    } else {
                        if (var2._level == null) {
                            var27 = null;
                        } else {
                            var27 = var2._level.map;
                        }
                        if (var142 >= 0 && var142 < var27.wid && var158 >= 0 && var158 < var27.hei) {
                            if (var27.collisions[var142 + var158 * var27.wid] & 8 != 0) {
                                if (var142 < 0 || var142 >= var27.wid || var158 + 1 < 0 || var158 + 1 >= var27.hei || var27.collisions[var142 + (var158 + 1) * var27.wid] & 1 != 0) {
                                    var42 = var142 >= 0 && var142 < var27.wid && var158 - 1 >= 0 && var158 - 1 < var27.hei && var27.collisions[var142 + (var158 - 1) * var27.wid] & 512 != 0;
                                } else {
                                    var42 = true;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    }
                    if (!var42) {
                        if (var2._level == null) {
                            var269 = null;
                        } else {
                            var269 = var2._level.map;
                        }
                        var271 = cast(null, Int);
                        var274 = var142 + var158 * var269.wid;
                        if (var274 >= var269.fastSpots.length) {
                            var45 = false;
                        } else {
                            var46 = var269.fastSpots[var274];
                            if (var46 != null) {
                                if (var271 > 31) {
                                    var279 = var46.high;
                                } else {
                                    var279 = var46.low;
                                }
                                var45 = var279 & 1 << var271 != 0;
                            } else {
                                var45 = false;
                            }
                        }
                    } else {
                        var45 = true;
                    }
                    if (var45) {
                        if (var2._level == null) {
                            var285 = null;
                        } else {
                            var285 = var2._level.map;
                        }
                        if (var167 >= 0 && var167 < var285.wid && var180 >= 0 && var180 < var285.hei) {
                            if (var167 < 0 || var167 >= var285.wid || var180 < 0 || var180 >= var285.hei || var285.collisions[var167 + var180 * var285.wid] & 1 != 0 && var285.collisions[var167 + var180 * var285.wid] & 4 == 0) {
                                if (var2._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = var2._level.map;
                                }
                                if (var167 >= 0 && var167 < var40.wid && var180 >= 0 && var180 < var40.hei) {
                                    if (var40.collisions[var167 + var180 * var40.wid] & 8 != 0) {
                                        if (var167 < 0 || var167 >= var40.wid || var180 + 1 < 0 || var180 + 1 >= var40.hei || var40.collisions[var167 + (var180 + 1) * var40.wid] & 1 != 0) {
                                            var49 = var167 >= 0 && var167 < var40.wid && var180 - 1 >= 0 && var180 - 1 < var40.hei && var40.collisions[var167 + (var180 - 1) * var40.wid] & 512 != 0;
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
                                var49 = true;
                            }
                        } else {
                            if (var2._level == null) {
                                var40 = null;
                            } else {
                                var40 = var2._level.map;
                            }
                            if (var167 >= 0 && var167 < var40.wid && var180 >= 0 && var180 < var40.hei) {
                                if (var40.collisions[var167 + var180 * var40.wid] & 8 != 0) {
                                    if (var167 < 0 || var167 >= var40.wid || var180 + 1 < 0 || var180 + 1 >= var40.hei || var40.collisions[var167 + (var180 + 1) * var40.wid] & 1 != 0) {
                                        var49 = var167 >= 0 && var167 < var40.wid && var180 - 1 >= 0 && var180 - 1 < var40.hei && var40.collisions[var167 + (var180 - 1) * var40.wid] & 512 != 0;
                                    } else {
                                        var49 = true;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        }
                        if (!var49) {
                            if (var2._level == null) {
                                var376 = null;
                            } else {
                                var376 = var2._level.map;
                            }
                            var378 = cast(null, Int);
                            var381 = var167 + var180 * var376.wid;
                            if (var381 >= var376.fastSpots.length) {
                                var50 = false;
                            } else {
                                var386 = var376.fastSpots[var381];
                                if (var386 != null) {
                                    if (var378 > 31) {
                                        var390 = var386.high;
                                    } else {
                                        var390 = var386.low;
                                    }
                                    var50 = var390 & 1 << var378 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            var50 = true;
                        }
                        var395 = !var50;
                    } else {
                        var395 = true;
                    }
                    if (var395) {
                        var131 = false;
                    } else {
                        var398 = var180 - var158;
                        var399 = var167 - var142;
                        var401 = (var398 < 0 ? -var398 : var398);
                        var403 = (var399 < 0 ? -var399 : var399);
                        var404 = var401 > var403;
                        if (var401 > var403) {
                            var181 = var158;
                            var34 = var142;
                            infosFlagsProps = var180;
                            var36 = var167;
                        }
                        if (infosFlagsProps < var181) {
                            var405 = var181;
                            var181 = infosFlagsProps;
                            infosFlagsProps = var405;
                            var406 = var34;
                            var34 = var36;
                            var36 = var406;
                        }
                        var407 = infosFlagsProps - var181;
                        var408 = var36 - var34;
                        var410 = Math.floor((var36 - var34 < 0 ? -var408 : var408));
                        var414 = Math.floor(var407 / 2.0);
                        var54 = var34;
                        var55 = (var34 < var36 ? 1 : -1);
                        var415 = true;
                        if (var404) {
                            var57 = infosFlagsProps + 1;
                            for (var416 in var181...var57) {
                                if (var2._level == null) {
                                    var418 = null;
                                } else {
                                    var418 = var2._level.map;
                                }
                                if (var54 >= 0 && var54 < var418.wid && var416 >= 0 && var416 < var418.hei) {
                                    if (var54 >= 0 && var54 < var418.wid && var416 >= 0 && var416 < var418.hei) {
                                        wid2 = var418.wid;
                                        var437 = var418.collisions[var54 + var416 * var418.wid] & 1 != 0;
                                    } else {
                                        var437 = true;
                                    }
                                    if (var437) {
                                        wid3 = var418.wid;
                                        if (var418.collisions[var54 + var416 * var418.wid] & 4 == 0) {
                                            if (var2._level == null) {
                                                var451 = null;
                                            } else {
                                                var451 = var2._level.map;
                                            }
                                            if (var54 >= 0 && var54 < var451.wid && var416 >= 0 && var416 < var451.hei) {
                                                var457 = var451.collisions;
                                                var458 = var451.wid;
                                                var460 = var54 + var416 * var458;
                                                var462 = var457[var460];
                                                if (var462 & 8 != 0) {
                                                    if (var54 < 0 || var54 >= var451.wid || var416 + 1 < 0 || var416 + 1 >= var451.hei || var451.collisions[var54 + (var416 + 1) * var451.wid] & 1 != 0) {
                                                        var63 = var54 >= 0 && var54 < var451.wid && var416 - 1 >= 0 && var416 - 1 < var451.hei && var451.collisions[var54 + (var416 - 1) * var451.wid] & 512 != 0;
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
                                            var63 = true;
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    if (var2._level == null) {
                                        var451 = null;
                                    } else {
                                        var451 = var2._level.map;
                                    }
                                    if (var54 >= 0 && var54 < var451.wid && var416 >= 0 && var416 < var451.hei) {
                                        var457 = var451.collisions;
                                        var458 = var451.wid;
                                        var460 = var54 + var416 * var458;
                                        var462 = var457[var460];
                                        if (var462 & 8 != 0) {
                                            if (var54 < 0 || var54 >= var451.wid || var416 + 1 < 0 || var416 + 1 >= var451.hei || var451.collisions[var54 + (var416 + 1) * var451.wid] & 1 != 0) {
                                                var63 = var54 >= 0 && var54 < var451.wid && var416 - 1 >= 0 && var416 - 1 < var451.hei && var451.collisions[var54 + (var416 - 1) * var451.wid] & 512 != 0;
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                }
                                if (!var63) {
                                    if (var2._level == null) {
                                        var505 = null;
                                    } else {
                                        var505 = var2._level.map;
                                    }
                                    var507 = cast(null, Int);
                                    wid4 = var505.wid;
                                    var510 = var54 + var416 * var505.wid;
                                    if (var510 >= var505.fastSpots.length) {
                                        var65 = false;
                                    } else {
                                        fastSpots2 = var505.fastSpots;
                                        var515 = var505.fastSpots[var510];
                                        if (var515 != null) {
                                            if (var507 > 31) {
                                                var519 = var515.high;
                                            } else {
                                                var519 = var515.low;
                                            }
                                            var65 = var519 & 1 << var507 != 0;
                                        } else {
                                            var65 = false;
                                        }
                                    }
                                } else {
                                    var65 = true;
                                }
                                if (!var65) {
                                    var415 = false;
                                    break;
                                }
                                var525 = var414 - var410;
                                var414 = var525;
                                if (var525 < 0) {
                                    var54 += var55;
                                    var414 += var407;
                                }
                            }
                        } else {
                            var531 = infosFlagsProps + 1;
                            for (var532 in var181...var531) {
                                if (var2._level == null) {
                                    var534 = null;
                                } else {
                                    var534 = var2._level.map;
                                }
                                if (var532 >= 0 && var532 < var534.wid && var54 >= 0 && var54 < var534.hei) {
                                    if (var532 >= 0 && var532 < var534.wid && var54 >= 0 && var54 < var534.hei) {
                                        wid5 = var534.wid;
                                        var556 = var534.collisions[var532 + var54 * var534.wid] & 1 != 0;
                                    } else {
                                        var556 = true;
                                    }
                                    if (var556) {
                                        wid6 = var534.wid;
                                        if (var534.collisions[var532 + var54 * var534.wid] & 4 == 0) {
                                            if (var2._level == null) {
                                                var570 = null;
                                            } else {
                                                var570 = var2._level.map;
                                            }
                                            if (var532 >= 0 && var532 < var570.wid && var54 >= 0 && var54 < var570.hei) {
                                                var576 = var570.collisions;
                                                var577 = var570.wid;
                                                var579 = var532 + var54 * var577;
                                                var581 = var576[var579];
                                                if (var581 & 8 != 0) {
                                                    if (var532 < 0 || var532 >= var570.wid || var54 + 1 < 0 || var54 + 1 >= var570.hei || var570.collisions[var532 + (var54 + 1) * var570.wid] & 1 != 0) {
                                                        var625 = var532 >= 0 && var532 < var570.wid && var54 - 1 >= 0 && var54 - 1 < var570.hei && var570.collisions[var532 + (var54 - 1) * var570.wid] & 512 != 0;
                                                    } else {
                                                        var625 = true;
                                                    }
                                                } else {
                                                    var625 = false;
                                                }
                                            } else {
                                                var625 = false;
                                            }
                                        } else {
                                            var625 = true;
                                        }
                                    } else {
                                        var625 = true;
                                    }
                                } else {
                                    if (var2._level == null) {
                                        var570 = null;
                                    } else {
                                        var570 = var2._level.map;
                                    }
                                    if (var532 >= 0 && var532 < var570.wid && var54 >= 0 && var54 < var570.hei) {
                                        var576 = var570.collisions;
                                        var577 = var570.wid;
                                        var579 = var532 + var54 * var577;
                                        var581 = var576[var579];
                                        if (var581 & 8 != 0) {
                                            if (var532 < 0 || var532 >= var570.wid || var54 + 1 < 0 || var54 + 1 >= var570.hei || var570.collisions[var532 + (var54 + 1) * var570.wid] & 1 != 0) {
                                                var625 = var532 >= 0 && var532 < var570.wid && var54 - 1 >= 0 && var54 - 1 < var570.hei && var570.collisions[var532 + (var54 - 1) * var570.wid] & 512 != 0;
                                            } else {
                                                var625 = true;
                                            }
                                        } else {
                                            var625 = false;
                                        }
                                    } else {
                                        var625 = false;
                                    }
                                }
                                if (!var625) {
                                    if (var2._level == null) {
                                        var627 = null;
                                    } else {
                                        var627 = var2._level.map;
                                    }
                                    var629 = cast(null, Int);
                                    wid7 = var627.wid;
                                    var632 = var532 + var54 * var627.wid;
                                    if (var632 >= var627.fastSpots.length) {
                                        var635 = false;
                                    } else {
                                        fastSpots3 = var627.fastSpots;
                                        var638 = var627.fastSpots[var632];
                                        if (var638 != null) {
                                            if (var629 > 31) {
                                                var642 = var638.high;
                                            } else {
                                                var642 = var638.low;
                                            }
                                            var635 = var642 & 1 << var629 != 0;
                                        } else {
                                            var635 = false;
                                        }
                                    }
                                } else {
                                    var635 = true;
                                }
                                if (!var635) {
                                    var415 = false;
                                    break;
                                }
                                var648 = var414 - var410;
                                var414 = var648;
                                if (var648 < 0) {
                                    var54 += var55;
                                    var414 += var407;
                                }
                            }
                        }
                        var131 = var415;
                    }
                } else {
                    var652 = var142;
                    var653 = var158;
                    var654 = var167;
                    var655 = var180;
                    isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                    if (isPositionEmptyWithoutOneWay2(var142, var158) && isPositionEmptyWithoutOneWay2(var167, var180)) {
                        var660 = var180 - var158;
                        var661 = var167 - var142;
                        var663 = (var660 < 0 ? -var660 : var660);
                        var665 = (var661 < 0 ? -var661 : var661);
                        var666 = var663 > var665;
                        if (var663 > var665) {
                            var652 = var158;
                            var653 = var142;
                            var654 = var180;
                            var655 = var167;
                        }
                        if (var654 < var652) {
                            var667 = var652;
                            var652 = var654;
                            var654 = var667;
                            var668 = var653;
                            var653 = var655;
                            var655 = var668;
                        }
                        var669 = var654 - var652;
                        var670 = var655 - var653;
                        var674 = Math.floor((var655 - var653 < 0 ? -var670 : var670));
                        var678 = Math.floor(var669 / 2.0);
                        var679 = var653;
                        var680 = (var653 < var655 ? 1 : -1);
                        var681 = true;
                        if (var666) {
                            var684 = var654 + 1;
                            for (var685 in var652...var684) {
                                var686 = isPositionEmptyWithoutOneWay2(var679, var685);
                                if (!var686) {
                                    var681 = false;
                                    break;
                                }
                                var688 = var678 - var674;
                                var678 = var688;
                                if (var688 < 0) {
                                    var679 += var680;
                                    var678 += var669;
                                }
                            }
                        } else {
                            var694 = var654 + 1;
                            for (var695 in var652...var694) {
                                var696 = isPositionEmptyWithoutOneWay2(var695, var679);
                                if (!var696) {
                                    var681 = false;
                                    break;
                                }
                                var698 = var678 - var674;
                                var678 = var698;
                                if (var698 < 0) {
                                    var679 += var680;
                                    var678 += var669;
                                }
                            }
                        }
                        var131 = var681;
                    } else {
                        var131 = false;
                    }
                }
            }
        } else {
            var131 = true;
        }
        if (!var131) {
            if (this.chargeTarget != null) {
                chargeTarget2 = this.chargeTarget;
                if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
                    var734 = false;
                } else {
                    if (chargeTarget2._level == null) {
                        var714 = null;
                    } else {
                        var714 = chargeTarget2._level.map;
                    }
                    this_Cx2 = this_.cx;
                    this_Cy2 = this_.cy;
                    var734 = this_Cx2 < 0 || this_Cx2 >= var714.wid || this_Cy2 < 0 || this_Cy2 >= var714.hei || var714.collisions[this_Cx2 + this_Cy2 * var714.wid] & 1 != 0;
                }
                if (var734) {
                    sightCheck = chargeTarget2.sightCheckCase(this_.cx - 1, this_.cy, false, null) || chargeTarget2.sightCheckCase(this_.cx + 1, this_.cy, false, null);
                } else {
                    var758 = Std.int((chargeTarget2.cx + chargeTarget2.xr) * 24.0 / 24.0);
                    var771 = Std.int(((chargeTarget2.cy + chargeTarget2.yr) * 24.0 - chargeTarget2.hei * 0.5) / 24.0);
                    var780 = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                    var793 = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                    if (null != null) {
                        var794 = var758;
                        var795 = var771;
                        var796 = var780;
                        var797 = var793;
                        if (chargeTarget2._level == null) {
                            var799 = null;
                        } else {
                            var799 = chargeTarget2._level.map;
                        }
                        if (var758 >= 0 && var758 < var799.wid && var771 >= 0 && var771 < var799.hei) {
                            if (var758 < 0 || var758 >= var799.wid || var771 < 0 || var771 >= var799.hei || var799.collisions[var758 + var771 * var799.wid] & 1 != 0 && var799.collisions[var758 + var771 * var799.wid] & 4 == 0) {
                                if (chargeTarget2._level == null) {
                                    var835 = null;
                                } else {
                                    var835 = chargeTarget2._level.map;
                                }
                                if (var758 >= 0 && var758 < var835.wid && var771 >= 0 && var771 < var835.hei) {
                                    if (var835.collisions[var758 + var771 * var835.wid] & 8 != 0) {
                                        if (var758 < 0 || var758 >= var835.wid || var771 + 1 < 0 || var771 + 1 >= var835.hei || var835.collisions[var758 + (var771 + 1) * var835.wid] & 1 != 0) {
                                            var890 = var758 >= 0 && var758 < var835.wid && var771 - 1 >= 0 && var771 - 1 < var835.hei && var835.collisions[var758 + (var771 - 1) * var835.wid] & 512 != 0;
                                        } else {
                                            var890 = true;
                                        }
                                    } else {
                                        var890 = false;
                                    }
                                } else {
                                    var890 = false;
                                }
                            } else {
                                var890 = true;
                            }
                        } else {
                            if (chargeTarget2._level == null) {
                                var835 = null;
                            } else {
                                var835 = chargeTarget2._level.map;
                            }
                            if (var758 >= 0 && var758 < var835.wid && var771 >= 0 && var771 < var835.hei) {
                                if (var835.collisions[var758 + var771 * var835.wid] & 8 != 0) {
                                    if (var758 < 0 || var758 >= var835.wid || var771 + 1 < 0 || var771 + 1 >= var835.hei || var835.collisions[var758 + (var771 + 1) * var835.wid] & 1 != 0) {
                                        var890 = var758 >= 0 && var758 < var835.wid && var771 - 1 >= 0 && var771 - 1 < var835.hei && var835.collisions[var758 + (var771 - 1) * var835.wid] & 512 != 0;
                                    } else {
                                        var890 = true;
                                    }
                                } else {
                                    var890 = false;
                                }
                            } else {
                                var890 = false;
                            }
                        }
                        if (!var890) {
                            if (chargeTarget2._level == null) {
                                var892 = null;
                            } else {
                                var892 = chargeTarget2._level.map;
                            }
                            var894 = cast(null, Int);
                            var897 = var758 + var771 * var892.wid;
                            if (var897 >= var892.fastSpots.length) {
                                var900 = false;
                            } else {
                                var903 = var892.fastSpots[var897];
                                if (var903 != null) {
                                    if (var894 > 31) {
                                        var907 = var903.high;
                                    } else {
                                        var907 = var903.low;
                                    }
                                    var900 = var907 & 1 << var894 != 0;
                                } else {
                                    var900 = false;
                                }
                            }
                        } else {
                            var900 = true;
                        }
                        if (var900) {
                            if (chargeTarget2._level == null) {
                                var913 = null;
                            } else {
                                var913 = chargeTarget2._level.map;
                            }
                            if (var780 >= 0 && var780 < var913.wid && var793 >= 0 && var793 < var913.hei) {
                                if (var780 < 0 || var780 >= var913.wid || var793 < 0 || var793 >= var913.hei || var913.collisions[var780 + var793 * var913.wid] & 1 != 0 && var913.collisions[var780 + var793 * var913.wid] & 4 == 0) {
                                    if (chargeTarget2._level == null) {
                                        var949 = null;
                                    } else {
                                        var949 = chargeTarget2._level.map;
                                    }
                                    if (var780 >= 0 && var780 < var949.wid && var793 >= 0 && var793 < var949.hei) {
                                        if (var949.collisions[var780 + var793 * var949.wid] & 8 != 0) {
                                            if (var780 < 0 || var780 >= var949.wid || var793 + 1 < 0 || var793 + 1 >= var949.hei || var949.collisions[var780 + (var793 + 1) * var949.wid] & 1 != 0) {
                                                var1004 = var780 >= 0 && var780 < var949.wid && var793 - 1 >= 0 && var793 - 1 < var949.hei && var949.collisions[var780 + (var793 - 1) * var949.wid] & 512 != 0;
                                            } else {
                                                var1004 = true;
                                            }
                                        } else {
                                            var1004 = false;
                                        }
                                    } else {
                                        var1004 = false;
                                    }
                                } else {
                                    var1004 = true;
                                }
                            } else {
                                if (chargeTarget2._level == null) {
                                    var949 = null;
                                } else {
                                    var949 = chargeTarget2._level.map;
                                }
                                if (var780 >= 0 && var780 < var949.wid && var793 >= 0 && var793 < var949.hei) {
                                    if (var949.collisions[var780 + var793 * var949.wid] & 8 != 0) {
                                        if (var780 < 0 || var780 >= var949.wid || var793 + 1 < 0 || var793 + 1 >= var949.hei || var949.collisions[var780 + (var793 + 1) * var949.wid] & 1 != 0) {
                                            var1004 = var780 >= 0 && var780 < var949.wid && var793 - 1 >= 0 && var793 - 1 < var949.hei && var949.collisions[var780 + (var793 - 1) * var949.wid] & 512 != 0;
                                        } else {
                                            var1004 = true;
                                        }
                                    } else {
                                        var1004 = false;
                                    }
                                } else {
                                    var1004 = false;
                                }
                            }
                            if (!var1004) {
                                if (chargeTarget2._level == null) {
                                    var1006 = null;
                                } else {
                                    var1006 = chargeTarget2._level.map;
                                }
                                var1008 = cast(null, Int);
                                var1011 = var780 + var793 * var1006.wid;
                                if (var1011 >= var1006.fastSpots.length) {
                                    var1014 = false;
                                } else {
                                    var1017 = var1006.fastSpots[var1011];
                                    if (var1017 != null) {
                                        if (var1008 > 31) {
                                            var1021 = var1017.high;
                                        } else {
                                            var1021 = var1017.low;
                                        }
                                        var1014 = var1021 & 1 << var1008 != 0;
                                    } else {
                                        var1014 = false;
                                    }
                                }
                            } else {
                                var1014 = true;
                            }
                            var1027 = !var1014;
                        } else {
                            var1027 = true;
                        }
                        if (var1027) {
                            sightCheck = false;
                        } else {
                            var1030 = var793 - var771;
                            var1031 = var780 - var758;
                            var1033 = (var1030 < 0 ? -var1030 : var1030);
                            var1035 = (var1031 < 0 ? -var1031 : var1031);
                            var1036 = var1033 > var1035;
                            if (var1033 > var1035) {
                                var794 = var771;
                                var795 = var758;
                                var796 = var793;
                                var797 = var780;
                            }
                            if (var796 < var794) {
                                var1037 = var794;
                                var794 = var796;
                                var796 = var1037;
                                var1038 = var795;
                                var795 = var797;
                                var797 = var1038;
                            }
                            var1039 = var796 - var794;
                            var1040 = var797 - var795;
                            var1044 = Math.floor((var797 - var795 < 0 ? -var1040 : var1040));
                            var1048 = Math.floor(var1039 / 2.0);
                            var1049 = var795;
                            var1050 = (var795 < var797 ? 1 : -1);
                            var1051 = true;
                            if (var1036) {
                                var1054 = var796 + 1;
                                for (var1055 in var794...var1054) {
                                    if (chargeTarget2._level == null) {
                                        var1057 = null;
                                    } else {
                                        var1057 = chargeTarget2._level.map;
                                    }
                                    if (var1049 >= 0 && var1049 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                        if (var1049 >= 0 && var1049 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                            wid8 = var1057.wid;
                                            var1079 = var1057.collisions[var1049 + var1055 * var1057.wid] & 1 != 0;
                                        } else {
                                            var1079 = true;
                                        }
                                        if (var1079) {
                                            wid9 = var1057.wid;
                                            if (var1057.collisions[var1049 + var1055 * var1057.wid] & 4 == 0) {
                                                if (chargeTarget2._level == null) {
                                                    var1093 = null;
                                                } else {
                                                    var1093 = chargeTarget2._level.map;
                                                }
                                                if (var1049 >= 0 && var1049 < var1093.wid && var1055 >= 0 && var1055 < var1093.hei) {
                                                    var1099 = var1093.collisions;
                                                    var1100 = var1093.wid;
                                                    var1102 = var1049 + var1055 * var1100;
                                                    var1104 = var1099[var1102];
                                                    if (var1104 & 8 != 0) {
                                                        if (var1049 < 0 || var1049 >= var1093.wid || var1055 + 1 < 0 || var1055 + 1 >= var1093.hei || var1093.collisions[var1049 + (var1055 + 1) * var1093.wid] & 1 != 0) {
                                                            var1148 = var1049 >= 0 && var1049 < var1093.wid && var1055 - 1 >= 0 && var1055 - 1 < var1093.hei && var1093.collisions[var1049 + (var1055 - 1) * var1093.wid] & 512 != 0;
                                                        } else {
                                                            var1148 = true;
                                                        }
                                                    } else {
                                                        var1148 = false;
                                                    }
                                                } else {
                                                    var1148 = false;
                                                }
                                            } else {
                                                var1148 = true;
                                            }
                                        } else {
                                            var1148 = true;
                                        }
                                    } else {
                                        if (chargeTarget2._level == null) {
                                            var1093 = null;
                                        } else {
                                            var1093 = chargeTarget2._level.map;
                                        }
                                        if (var1049 >= 0 && var1049 < var1093.wid && var1055 >= 0 && var1055 < var1093.hei) {
                                            var1099 = var1093.collisions;
                                            var1100 = var1093.wid;
                                            var1102 = var1049 + var1055 * var1100;
                                            var1104 = var1099[var1102];
                                            if (var1104 & 8 != 0) {
                                                if (var1049 < 0 || var1049 >= var1093.wid || var1055 + 1 < 0 || var1055 + 1 >= var1093.hei || var1093.collisions[var1049 + (var1055 + 1) * var1093.wid] & 1 != 0) {
                                                    var1148 = var1049 >= 0 && var1049 < var1093.wid && var1055 - 1 >= 0 && var1055 - 1 < var1093.hei && var1093.collisions[var1049 + (var1055 - 1) * var1093.wid] & 512 != 0;
                                                } else {
                                                    var1148 = true;
                                                }
                                            } else {
                                                var1148 = false;
                                            }
                                        } else {
                                            var1148 = false;
                                        }
                                    }
                                    if (!var1148) {
                                        if (chargeTarget2._level == null) {
                                            var1150 = null;
                                        } else {
                                            var1150 = chargeTarget2._level.map;
                                        }
                                        var1152 = cast(null, Int);
                                        wid10 = var1150.wid;
                                        var1155 = var1049 + var1055 * var1150.wid;
                                        if (var1155 >= var1150.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            fastSpots4 = var1150.fastSpots;
                                            var1160 = var1150.fastSpots[var1155];
                                            if (var1160 != null) {
                                                if (var1152 > 31) {
                                                    var1164 = var1160.high;
                                                } else {
                                                    var1164 = var1160.low;
                                                }
                                                var67 = var1164 & 1 << var1152 != 0;
                                            } else {
                                                var67 = false;
                                            }
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    if (!var67) {
                                        var1051 = false;
                                        break;
                                    }
                                    var1170 = var1048 - var1044;
                                    var1048 = var1170;
                                    if (var1170 < 0) {
                                        var1049 += var1050;
                                        var1048 += var1039;
                                    }
                                }
                            } else {
                                var1176 = var796 + 1;
                                for (var1177 in var794...var1176) {
                                    if (chargeTarget2._level == null) {
                                        var1179 = null;
                                    } else {
                                        var1179 = chargeTarget2._level.map;
                                    }
                                    if (var1177 >= 0 && var1177 < var1179.wid && var1049 >= 0 && var1049 < var1179.hei) {
                                        if (var1177 >= 0 && var1177 < var1179.wid && var1049 >= 0 && var1049 < var1179.hei) {
                                            wid11 = var1179.wid;
                                            var1201 = var1179.collisions[var1177 + var1049 * var1179.wid] & 1 != 0;
                                        } else {
                                            var1201 = true;
                                        }
                                        if (var1201) {
                                            wid12 = var1179.wid;
                                            if (var1179.collisions[var1177 + var1049 * var1179.wid] & 4 == 0) {
                                                if (chargeTarget2._level == null) {
                                                    var1215 = null;
                                                } else {
                                                    var1215 = chargeTarget2._level.map;
                                                }
                                                if (var1177 >= 0 && var1177 < var1215.wid && var1049 >= 0 && var1049 < var1215.hei) {
                                                    var1221 = var1215.collisions;
                                                    var1222 = var1215.wid;
                                                    var1224 = var1177 + var1049 * var1222;
                                                    var1226 = var1221[var1224];
                                                    if (var1226 & 8 != 0) {
                                                        if (var1177 < 0 || var1177 >= var1215.wid || var1049 + 1 < 0 || var1049 + 1 >= var1215.hei || var1215.collisions[var1177 + (var1049 + 1) * var1215.wid] & 1 != 0) {
                                                            var1270 = var1177 >= 0 && var1177 < var1215.wid && var1049 - 1 >= 0 && var1049 - 1 < var1215.hei && var1215.collisions[var1177 + (var1049 - 1) * var1215.wid] & 512 != 0;
                                                        } else {
                                                            var1270 = true;
                                                        }
                                                    } else {
                                                        var1270 = false;
                                                    }
                                                } else {
                                                    var1270 = false;
                                                }
                                            } else {
                                                var1270 = true;
                                            }
                                        } else {
                                            var1270 = true;
                                        }
                                    } else {
                                        if (chargeTarget2._level == null) {
                                            var1215 = null;
                                        } else {
                                            var1215 = chargeTarget2._level.map;
                                        }
                                        if (var1177 >= 0 && var1177 < var1215.wid && var1049 >= 0 && var1049 < var1215.hei) {
                                            var1221 = var1215.collisions;
                                            var1222 = var1215.wid;
                                            var1224 = var1177 + var1049 * var1222;
                                            var1226 = var1221[var1224];
                                            if (var1226 & 8 != 0) {
                                                if (var1177 < 0 || var1177 >= var1215.wid || var1049 + 1 < 0 || var1049 + 1 >= var1215.hei || var1215.collisions[var1177 + (var1049 + 1) * var1215.wid] & 1 != 0) {
                                                    var1270 = var1177 >= 0 && var1177 < var1215.wid && var1049 - 1 >= 0 && var1049 - 1 < var1215.hei && var1215.collisions[var1177 + (var1049 - 1) * var1215.wid] & 512 != 0;
                                                } else {
                                                    var1270 = true;
                                                }
                                            } else {
                                                var1270 = false;
                                            }
                                        } else {
                                            var1270 = false;
                                        }
                                    }
                                    if (!var1270) {
                                        if (chargeTarget2._level == null) {
                                            var1272 = null;
                                        } else {
                                            var1272 = chargeTarget2._level.map;
                                        }
                                        var1274 = cast(null, Int);
                                        wid13 = var1272.wid;
                                        var1277 = var1177 + var1049 * var1272.wid;
                                        if (var1277 >= var1272.fastSpots.length) {
                                            var1280 = false;
                                        } else {
                                            fastSpots5 = var1272.fastSpots;
                                            var1283 = var1272.fastSpots[var1277];
                                            if (var1283 != null) {
                                                if (var1274 > 31) {
                                                    var1287 = var1283.high;
                                                } else {
                                                    var1287 = var1283.low;
                                                }
                                                var1280 = var1287 & 1 << var1274 != 0;
                                            } else {
                                                var1280 = false;
                                            }
                                        }
                                    } else {
                                        var1280 = true;
                                    }
                                    if (!var1280) {
                                        var1051 = false;
                                        break;
                                    }
                                    var1293 = var1048 - var1044;
                                    var1048 = var1293;
                                    if (var1293 < 0) {
                                        var1049 += var1050;
                                        var1048 += var1039;
                                    }
                                }
                            }
                            sightCheck = var1051;
                        }
                    } else {
                        var1297 = var758;
                        var1298 = var771;
                        var1299 = var780;
                        var1300 = var793;
                        isPositionEmptyWithoutOneWay3 = chargeTarget2.isPositionEmptyWithoutOneWay;
                        if (isPositionEmptyWithoutOneWay3(var758, var771) && isPositionEmptyWithoutOneWay3(var780, var793)) {
                            var1305 = var793 - var771;
                            var1306 = var780 - var758;
                            var1308 = (var1305 < 0 ? -var1305 : var1305);
                            var1310 = (var1306 < 0 ? -var1306 : var1306);
                            var1311 = var1308 > var1310;
                            if (var1308 > var1310) {
                                var1297 = var771;
                                var1298 = var758;
                                var1299 = var793;
                                var1300 = var780;
                            }
                            if (var1299 < var1297) {
                                var1312 = var1297;
                                var1297 = var1299;
                                var1299 = var1312;
                                var1313 = var1298;
                                var1298 = var1300;
                                var1300 = var1313;
                            }
                            var1314 = var1299 - var1297;
                            var1315 = var1300 - var1298;
                            var1319 = Math.floor((var1300 - var1298 < 0 ? -var1315 : var1315));
                            var1323 = Math.floor(var1314 / 2.0);
                            var1324 = var1298;
                            var1325 = (var1298 < var1300 ? 1 : -1);
                            var1326 = true;
                            if (var1311) {
                                var1329 = var1299 + 1;
                                for (var1330 in var1297...var1329) {
                                    var1331 = isPositionEmptyWithoutOneWay3(var1324, var1330);
                                    if (!var1331) {
                                        var1326 = false;
                                        break;
                                    }
                                    var1333 = var1323 - var1319;
                                    var1323 = var1333;
                                    if (var1333 < 0) {
                                        var1324 += var1325;
                                        var1323 += var1314;
                                    }
                                }
                            } else {
                                var1339 = var1299 + 1;
                                for (var1340 in var1297...var1339) {
                                    var1341 = isPositionEmptyWithoutOneWay3(var1340, var1324);
                                    if (!var1341) {
                                        var1326 = false;
                                        break;
                                    }
                                    var1343 = var1323 - var1319;
                                    var1323 = var1343;
                                    if (var1343 < 0) {
                                        var1324 += var1325;
                                        var1323 += var1314;
                                    }
                                }
                            }
                            sightCheck = var1326;
                        } else {
                            sightCheck = false;
                        }
                    }
                }
            } else {
                sightCheck = false;
            }
        } else {
            sightCheck = true;
        }
        return (closeEnough && canHit ? sightCheck : false);
    };
        if (this._team == null) {
            opponent = null;
        } else {
            var var112: tool.Team = this._team;
            opponent = var112.opponentsIterator.reset(var112);
        }
        while (opponent.hasNext()) {
            opponent1 = opponent.next();
            if (canHitEntity(opponent1)) {
                entitiesToHit.push(opponent1);
            }
        }
        if (this._level != null) {
            var var32: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var38 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var38 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var32 != null) {
                        var38 = infosFlagsProps.gameplayFlags & 1 << cast(var32, Int) != 0;
                    } else {
                        if (null != null) {
                            var38 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var38 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var38 = false;
        }
        if (var38) {
            for (entity in this._level.listCurrentQuadElements) {
                if (canHitEntity(entity)) {
                    entitiesToHit.push(entity);
                }
            }
        }
        for (target in entitiesToHit) {
            if (target == null) {
                var162 = 99999.0;
            } else {
                if (target == null) {
                    var163 = 99999.0;
                } else {
                    var170 = this.cx + this.xr - (target.cx + target.xr);
                    var183 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                    var163 = var170 * var170 + var183 * var183;
                }
                var162 = Math.sqrt(var163);
            }
            dist = var162 - target.radius / 24.0;
            ratio = 1.0;
            if (cast(fullDamageDist, Int) < dist) {
                maxFalloff = 1.0 - minMul;
                ratio = minMul + maxFalloff * (1.0 - (dist - cast(fullDamageDist, Int)) / (this.explosionInf.radius - cast(fullDamageDist, Int)));
            }
            explosionInfPower = this.explosionInf.power;
            if (explosionInfPower == null) {
                var209 = 0.0;
            } else {
                typeof2 = Type.typeof(explosionInfPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var209 = cast(explosionInfPower, Float);
                    case TBool:
                        var209 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var55):
                        if (var55 != hl.types.ArrayBase) {
                            if (var55 != String) {
                                var209 = 0.0;
                            } else {
                                if (explosionInfPower == null) {
                                    var63 = null;
                                } else {
                                    var63 = Std.string(explosionInfPower);
                                }
                                var209 = cast(Std.parseInt("0x" + var63.substr(1, 999)), Int);
                            }
                        } else {
                            var58 = explosionInfPower;
                            if (var58.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var225 = var58[0];
                                    if (null == null) {
                                        var234 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var239 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var239;
                                        var234 = 0.9 + ((Std.int(var239) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var252 = var225 * var234;
                                    if (Type.typeof(var58[0]) == Type.ValueType.TInt) {
                                        var265 = Std.int((var252 > 0.0 ? var252 + 0.5 : (var252 < 0.0 ? var252 - 0.5 : 0.0)));
                                    } else {
                                        var265 = var252;
                                    }
                                    var209 = var265;
                                } else {
                                    var209 = var58[0];
                                }
                            } else {
                                if (false) {
                                    var209 = (var58[0] + var58[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var283 = var58[0];
                                        var209 = var283 + Math.random() * (var58[1] - var283);
                                    } else {
                                        var299 = var58[0];
                                        var307 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var307;
                                        var209 = var299 + ((Std.int(var307) & 1073741823) : Int) % 10007 / 10007.0 * (var58[1] - var299);
                                    }
                                }
                            }
                        }
                    default:
                        var209 = 0.0;
                }
            }
            dmg = var209 * this.dmgMul * ratio;
            hero = (cast this.parent : en.Hero);
            atk = tool.atk.AttackUtils.createFromHeroItem(hero, this.item, dmg);
            atk.addTag(14);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, target);
            if (atk.isSuccess()) {
                propsBump = cast(this.explosionInf.props.bump, Float);
                if (target == null) {
                    var343 = this.dir;
                } else {
                    var343 = ((target.cx + target.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                target.bump(propsBump * var343 * ratio, ratio * -cast(this.explosionInf.props.bump, Float), null);
                if (Std.is(target, en.Mob) && !Std.is(target, en.mob.Boss) && target.life <= 0 && this.item.hasAffix("CascadingGhosts")) {
                    tool.weap.AdeleScythe.createGhost((cast target : en.Mob), this.item);
                }
            }
        }
        super.destroy();
    }

    public function getDangerousMobs(): Array<en.Mob> {
        var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
        var parent2: Entity = this.parent;
        var var8: tool.Team.TeamMobIterator;
        if (parent2._team == null) {
            var8 = null;
        } else {
            var var72: tool.Team = parent2._team;
            var8 = var72.opponentMobsIterator.reset(var72);
        }
        while (true) {
            var team2: tool.Team = var8.team;
            if (var8.team.opposingTeams == null) {
                break;
            }
            var team3: tool.Team = var8.team;
            if (var8.teamIdx >= var8.team.opposingTeams.length) {
                break;
            }
            var team4: tool.Team = var8.team;
            var teamOpposingTeams: Array<tool.Team>;
            teamOpposingTeams = cast var8.team.opposingTeams;
            var teamIdx2: Int = var8.teamIdx;
            if (teamOpposingTeams[var8.teamIdx] != null) {
                var team5: tool.Team = var8.team;
                var teamOpposingTeams2: Array<tool.Team> = cast var8.team.opposingTeams;
                var teamIdx3: Int = var8.teamIdx;
                if (var8.memberIdx >= teamOpposingTeams2[var8.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = var8.next();
                var var22: Bool;
                if (e.life > 0 && !e.destroyed) {
                    var var17: pr.Level;
                    var17 = this._level;
                    var viewport2: Viewport;
                    viewport2 = this._level.viewport;
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCx: Float;
                    eCx = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var var99: Float;
                    var99 = (eCx + e.xr) * 24.0;
                    var x2: Float;
                    x2 = viewport2.x;
                    var var101: Float;
                    var101 = var99 - viewport2.x;
                    var var102: Float;
                    var102 = (var101 < 0.0 ? -var101 : var101);
                    var wid5: Int;
                    wid5 = viewport2.wid;
                    if (viewport2.wid >> 1 >= var102) {
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var112: Float;
                        var112 = (eCy2 + e.yr) * 24.0;
                        var eHei: Float;
                        eHei = e.hei;
                        var var115: Float;
                        var115 = var112 - e.hei * 0.5;
                        var y2: Float;
                        y2 = viewport2.y;
                        var var117: Float;
                        var117 = var115 - viewport2.y;
                        var var119: Float;
                        var119 = (var117 < 0.0 ? -var117 : var117);
                        var hei2: Int;
                        hei2 = viewport2.hei;
                        var22 = var119 <= viewport2.hei >> 1;
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = false;
                }
                var var159: Bool;
                if (var22 && e.canBeHitBy(this.parent) && this.parent.isOpponent(e) && e.canBeDetected()) {
                    var parent3: Entity;
                    parent3 = this.parent;
                    var is2: Bool;
                    is2 = Std.is(e, en.inter.Door);
                    var var28: Bool;
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var28 = false;
                    } else {
                        var var27: LevelMap;
                        if (parent3._level == null) {
                            var27 = null;
                        } else {
                            var27 = parent3._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var27.wid && eCy3 >= 0 && eCy3 < var27.hei) {
                            var wid2: Int;
                            wid2 = var27.wid;
                            var28 = var27.collisions[eCx3 + eCy3 * var27.wid] & 1 != 0;
                        } else {
                            var28 = true;
                        }
                    }
                    if (var28) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var var149: Int;
                        var149 = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        var159 = parent3.sightCheckCase(var149, e.cy, false, null) || parent3.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx2: Int;
                        cx2 = parent3.cx;
                        var cx3: Float;
                        cx3 = parent3.cx;
                        var xr2: Float;
                        xr2 = parent3.xr;
                        var var168: Int;
                        var168 = Std.int((cx3 + parent3.xr) * 24.0 / 24.0);
                        var cy2: Int;
                        cy2 = parent3.cy;
                        var cy3: Float;
                        cy3 = parent3.cy;
                        var yr2: Float;
                        yr2 = parent3.yr;
                        var var174: Float;
                        var174 = (cy3 + parent3.yr) * 24.0;
                        var hei3: Float;
                        hei3 = parent3.hei;
                        var var181: Int;
                        var181 = Std.int((var174 - parent3.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var190: Int;
                        var190 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var195: Float;
                        var195 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var201: Int;
                        var201 = Std.int((var195 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var202: Int;
                            var202 = var168;
                            var var39: Int;
                            var39 = var181;
                            var var40: Int;
                            var40 = var190;
                            var var41: Int;
                            var41 = var201;
                            var var204: LevelMap;
                            if (parent3._level == null) {
                                var204 = null;
                            } else {
                                var204 = parent3._level.map;
                            }
                            var var30: LevelMap;
                            var var238: Int;
                            var var45: Int;
                            var var240: Int;
                            var var47: Bool;
                            var var243: Array<SpotFlags>;
                            var var48: SpotFlags;
                            var var248: Int;
                            if (var168 >= 0 && var168 < var204.wid && var181 >= 0 && var181 < var204.hei) {
                                var var223: Bool;
                                if (var168 >= 0 && var168 < var204.wid && var181 >= 0 && var181 < var204.hei) {
                                    var wid3: Int;
                                    wid3 = var204.wid;
                                    var223 = var204.collisions[var168 + var181 * var204.wid] & 1 != 0;
                                } else {
                                    var223 = true;
                                }
                                if (var223) {
                                    var wid6: Int;
                                    wid6 = var204.wid;
                                    if (var204.collisions[var168 + var181 * var204.wid] & 4 == 0) {
                                        if (parent3._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = parent3._level.map;
                                        }
                                        var238 = cast(null, Int);
                                        var45 = var30.wid;
                                        var240 = var168 + var181 * var45;
                                        if (var240 >= var30.fastSpots.length) {
                                            var47 = false;
                                        } else {
                                            var243 = cast var30.fastSpots;
                                            var48 = var243[var240];
                                            if (var48 != null) {
                                                if (var238 > 31) {
                                                    var248 = var48.high;
                                                } else {
                                                    var248 = var48.low;
                                                }
                                                var47 = var248 & 1 << var238 != 0;
                                            } else {
                                                var47 = false;
                                            }
                                        }
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (parent3._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = parent3._level.map;
                                }
                                var238 = cast(null, Int);
                                var45 = var30.wid;
                                var240 = var168 + var181 * var45;
                                if (var240 >= var30.fastSpots.length) {
                                    var47 = false;
                                } else {
                                    var243 = cast var30.fastSpots;
                                    var48 = var243[var240];
                                    if (var48 != null) {
                                        if (var238 > 31) {
                                            var248 = var48.high;
                                        } else {
                                            var248 = var48.low;
                                        }
                                        var47 = var248 & 1 << var238 != 0;
                                    } else {
                                        var47 = false;
                                    }
                                }
                            }
                            var var308: Bool;
                            if (var47) {
                                var var254: LevelMap;
                                if (parent3._level == null) {
                                    var254 = null;
                                } else {
                                    var254 = parent3._level.map;
                                }
                                var var46: LevelMap;
                                var var291: Int;
                                var var292: Int;
                                var var294: Int;
                                var var50: Bool;
                                var var297: Array<SpotFlags>;
                                var var299: SpotFlags;
                                var var303: Int;
                                if (var190 >= 0 && var190 < var254.wid && var201 >= 0 && var201 < var254.hei) {
                                    var var276: Bool;
                                    if (var190 >= 0 && var190 < var254.wid && var201 >= 0 && var201 < var254.hei) {
                                        var wid7: Int;
                                        wid7 = var254.wid;
                                        var276 = var254.collisions[var190 + var201 * var254.wid] & 1 != 0;
                                    } else {
                                        var276 = true;
                                    }
                                    if (var276) {
                                        var wid8: Int;
                                        wid8 = var254.wid;
                                        if (var254.collisions[var190 + var201 * var254.wid] & 4 == 0) {
                                            if (parent3._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = parent3._level.map;
                                            }
                                            var291 = cast(null, Int);
                                            var292 = var46.wid;
                                            var294 = var190 + var201 * var292;
                                            if (var294 >= var46.fastSpots.length) {
                                                var50 = false;
                                            } else {
                                                var297 = cast var46.fastSpots;
                                                var299 = var297[var294];
                                                if (var299 != null) {
                                                    if (var291 > 31) {
                                                        var303 = var299.high;
                                                    } else {
                                                        var303 = var299.low;
                                                    }
                                                    var50 = var303 & 1 << var291 != 0;
                                                } else {
                                                    var50 = false;
                                                }
                                            }
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    if (parent3._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = parent3._level.map;
                                    }
                                    var291 = cast(null, Int);
                                    var292 = var46.wid;
                                    var294 = var190 + var201 * var292;
                                    if (var294 >= var46.fastSpots.length) {
                                        var50 = false;
                                    } else {
                                        var297 = cast var46.fastSpots;
                                        var299 = var297[var294];
                                        if (var299 != null) {
                                            if (var291 > 31) {
                                                var303 = var299.high;
                                            } else {
                                                var303 = var299.low;
                                            }
                                            var50 = var303 & 1 << var291 != 0;
                                        } else {
                                            var50 = false;
                                        }
                                    }
                                }
                                var308 = !var50;
                            } else {
                                var308 = true;
                            }
                            if (var308) {
                                var159 = false;
                            } else {
                                var var311: Int;
                                var311 = var201 - var181;
                                var var312: Int;
                                var312 = var190 - var168;
                                var var314: Int;
                                var314 = (var311 < 0 ? -var311 : var311);
                                var var315: Int;
                                var315 = (var312 < 0 ? -var312 : var312);
                                var var316: Bool;
                                var316 = var314 > var315;
                                if (var314 > var315) {
                                    var202 = var181;
                                    var39 = var168;
                                    var40 = var201;
                                    var41 = var190;
                                }
                                if (var40 < var202) {
                                    var var317: Int;
                                    var317 = var202;
                                    var202 = var40;
                                    var40 = var317;
                                    var var318: Int;
                                    var318 = var39;
                                    var39 = var41;
                                    var41 = var318;
                                }
                                var var319: Int;
                                var319 = var40 - var202;
                                var var320: Int;
                                var320 = var41 - var39;
                                var var322: Int;
                                var322 = Math.floor((var41 - var39 < 0 ? -var320 : var320));
                                var var326: Int;
                                var326 = Math.floor(var319 / 2.0);
                                var var54: Int;
                                var54 = var39;
                                var var55: Int;
                                var55 = (var39 < var41 ? 1 : -1);
                                var var327: Bool;
                                var327 = true;
                                if (var316) {
                                    var var58: Int;
                                    var58 = var40 + 1;
                                    for (var328 in var202...var58) {
                                        var var330: LevelMap;
                                        if (parent3._level == null) {
                                            var330 = null;
                                        } else {
                                            var330 = parent3._level.map;
                                        }
                                        var var362: LevelMap;
                                        var var364: Int;
                                        var var63: Int;
                                        var var366: Int;
                                        var var64: Bool;
                                        var var369: Array<SpotFlags>;
                                        var var371: SpotFlags;
                                        var var375: Int;
                                        if (var54 >= 0 && var54 < var330.wid && var328 >= 0 && var328 < var330.hei) {
                                            var var57: Bool;
                                            if (var54 >= 0 && var54 < var330.wid && var328 >= 0 && var328 < var330.hei) {
                                                var wid4: Int;
                                                wid4 = var330.wid;
                                                var57 = var330.collisions[var54 + var328 * var330.wid] & 1 != 0;
                                            } else {
                                                var57 = true;
                                            }
                                            if (var57) {
                                                var wid9: Int;
                                                wid9 = var330.wid;
                                                if (var330.collisions[var54 + var328 * var330.wid] & 4 == 0) {
                                                    if (parent3._level == null) {
                                                        var362 = null;
                                                    } else {
                                                        var362 = parent3._level.map;
                                                    }
                                                    var364 = cast(null, Int);
                                                    var63 = var362.wid;
                                                    var366 = var54 + var328 * var63;
                                                    if (var366 >= var362.fastSpots.length) {
                                                        var64 = false;
                                                    } else {
                                                        var369 = cast var362.fastSpots;
                                                        var371 = var369[var366];
                                                        if (var371 != null) {
                                                            if (var364 > 31) {
                                                                var375 = var371.high;
                                                            } else {
                                                                var375 = var371.low;
                                                            }
                                                            var64 = var375 & 1 << var364 != 0;
                                                        } else {
                                                            var64 = false;
                                                        }
                                                    }
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            if (parent3._level == null) {
                                                var362 = null;
                                            } else {
                                                var362 = parent3._level.map;
                                            }
                                            var364 = cast(null, Int);
                                            var63 = var362.wid;
                                            var366 = var54 + var328 * var63;
                                            if (var366 >= var362.fastSpots.length) {
                                                var64 = false;
                                            } else {
                                                var369 = cast var362.fastSpots;
                                                var371 = var369[var366];
                                                if (var371 != null) {
                                                    if (var364 > 31) {
                                                        var375 = var371.high;
                                                    } else {
                                                        var375 = var371.low;
                                                    }
                                                    var64 = var375 & 1 << var364 != 0;
                                                } else {
                                                    var64 = false;
                                                }
                                            }
                                        }
                                        if (!var64) {
                                            var327 = false;
                                            break;
                                        }
                                        var var381: Int;
                                        var381 = var326 - var322;
                                        var326 = var381;
                                        if (var381 < 0) {
                                            var54 += var55;
                                            var326 += var319;
                                        }
                                    }
                                } else {
                                    var var387: Int;
                                    var387 = var40 + 1;
                                    for (var388 in var202...var387) {
                                        var var390: LevelMap;
                                        if (parent3._level == null) {
                                            var390 = null;
                                        } else {
                                            var390 = parent3._level.map;
                                        }
                                        var var426: LevelMap;
                                        var var428: Int;
                                        var var429: Int;
                                        var var431: Int;
                                        var var434: Bool;
                                        var var435: Array<SpotFlags>;
                                        var var437: SpotFlags;
                                        var var441: Int;
                                        if (var388 >= 0 && var388 < var390.wid && var54 >= 0 && var54 < var390.hei) {
                                            var var412: Bool;
                                            if (var388 >= 0 && var388 < var390.wid && var54 >= 0 && var54 < var390.hei) {
                                                var wid10: Int;
                                                wid10 = var390.wid;
                                                var412 = var390.collisions[var388 + var54 * var390.wid] & 1 != 0;
                                            } else {
                                                var412 = true;
                                            }
                                            if (var412) {
                                                var wid11: Int;
                                                wid11 = var390.wid;
                                                if (var390.collisions[var388 + var54 * var390.wid] & 4 == 0) {
                                                    if (parent3._level == null) {
                                                        var426 = null;
                                                    } else {
                                                        var426 = parent3._level.map;
                                                    }
                                                    var428 = cast(null, Int);
                                                    var429 = var426.wid;
                                                    var431 = var388 + var54 * var429;
                                                    if (var431 >= var426.fastSpots.length) {
                                                        var434 = false;
                                                    } else {
                                                        var435 = cast var426.fastSpots;
                                                        var437 = var435[var431];
                                                        if (var437 != null) {
                                                            if (var428 > 31) {
                                                                var441 = var437.high;
                                                            } else {
                                                                var441 = var437.low;
                                                            }
                                                            var434 = var441 & 1 << var428 != 0;
                                                        } else {
                                                            var434 = false;
                                                        }
                                                    }
                                                } else {
                                                    var434 = true;
                                                }
                                            } else {
                                                var434 = true;
                                            }
                                        } else {
                                            if (parent3._level == null) {
                                                var426 = null;
                                            } else {
                                                var426 = parent3._level.map;
                                            }
                                            var428 = cast(null, Int);
                                            var429 = var426.wid;
                                            var431 = var388 + var54 * var429;
                                            if (var431 >= var426.fastSpots.length) {
                                                var434 = false;
                                            } else {
                                                var435 = cast var426.fastSpots;
                                                var437 = var435[var431];
                                                if (var437 != null) {
                                                    if (var428 > 31) {
                                                        var441 = var437.high;
                                                    } else {
                                                        var441 = var437.low;
                                                    }
                                                    var434 = var441 & 1 << var428 != 0;
                                                } else {
                                                    var434 = false;
                                                }
                                            }
                                        }
                                        if (!var434) {
                                            var327 = false;
                                            break;
                                        }
                                        var var447: Int;
                                        var447 = var326 - var322;
                                        var326 = var447;
                                        if (var447 < 0) {
                                            var54 += var55;
                                            var326 += var319;
                                        }
                                    }
                                }
                                var159 = var327;
                            }
                        } else {
                            var var451: Int;
                            var451 = var168;
                            var var452: Int;
                            var452 = var181;
                            var var453: Int;
                            var453 = var190;
                            var var454: Int;
                            var454 = var201;
                            var isPositionEmpty2: ((Int, Int) -> Bool);
                            isPositionEmpty2 = parent3.isPositionEmpty;
                            if (isPositionEmpty2(var168, var181) && isPositionEmpty2(var190, var201)) {
                                var var458: Int;
                                var458 = var201 - var181;
                                var var459: Int;
                                var459 = var190 - var168;
                                var var461: Int;
                                var461 = (var458 < 0 ? -var458 : var458);
                                var var463: Int;
                                var463 = (var459 < 0 ? -var459 : var459);
                                var var464: Bool;
                                var464 = var461 > var463;
                                if (var461 > var463) {
                                    var451 = var181;
                                    var452 = var168;
                                    var453 = var201;
                                    var454 = var190;
                                }
                                if (var453 < var451) {
                                    var var465: Int;
                                    var465 = var451;
                                    var451 = var453;
                                    var453 = var465;
                                    var var466: Int;
                                    var466 = var452;
                                    var452 = var454;
                                    var454 = var466;
                                }
                                var var467: Int;
                                var467 = var453 - var451;
                                var var468: Int;
                                var468 = var454 - var452;
                                var var472: Int;
                                var472 = Math.floor((var454 - var452 < 0 ? -var468 : var468));
                                var var476: Int;
                                var476 = Math.floor(var467 / 2.0);
                                var var477: Int;
                                var477 = var452;
                                var var478: Int;
                                var478 = (var452 < var454 ? 1 : -1);
                                var var479: Bool;
                                var479 = true;
                                if (var464) {
                                    var var482: Int;
                                    var482 = var453 + 1;
                                    for (var483 in var451...var482) {
                                        var var484: Bool;
                                        var484 = isPositionEmpty2(var477, var483);
                                        if (!var484) {
                                            var479 = false;
                                            break;
                                        }
                                        var var486: Int;
                                        var486 = var476 - var472;
                                        var476 = var486;
                                        if (var486 < 0) {
                                            var477 += var478;
                                            var476 += var467;
                                        }
                                    }
                                } else {
                                    var var492: Int;
                                    var492 = var453 + 1;
                                    for (var493 in var451...var492) {
                                        var var494: Bool;
                                        var494 = isPositionEmpty2(var493, var477);
                                        if (!var494) {
                                            var479 = false;
                                            break;
                                        }
                                        var var496: Int;
                                        var496 = var476 - var472;
                                        var476 = var496;
                                        if (var496 < 0) {
                                            var477 += var478;
                                            var476 += var467;
                                        }
                                    }
                                }
                                var159 = var479;
                            } else {
                                var159 = false;
                            }
                        }
                    }
                } else {
                    var159 = false;
                }
                var var544: Bool;
                if (var159) {
                    var is3: Bool;
                    is3 = Std.is(e, en.inter.Door);
                    var var528: Bool;
                    if (!is3 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var528 = false;
                    } else {
                        var var508: LevelMap;
                        if (this._level == null) {
                            var508 = null;
                        } else {
                            var508 = this._level.map;
                        }
                        var eCx7: Int;
                        eCx7 = e.cx;
                        var eCy7: Int;
                        eCy7 = e.cy;
                        if (eCx7 >= 0 && eCx7 < var508.wid && eCy7 >= 0 && eCy7 < var508.hei) {
                            var wid12: Int;
                            wid12 = var508.wid;
                            var528 = var508.collisions[eCx7 + eCy7 * var508.wid] & 1 != 0;
                        } else {
                            var528 = true;
                        }
                    }
                    if (var528) {
                        var eCx8: Int;
                        eCx8 = e.cx;
                        var var531: Int;
                        var531 = e.cx - 1;
                        var eCy8: Int;
                        eCy8 = e.cy;
                        var544 = super.sightCheckCase(var531, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var553: Int;
                        var553 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var559: Float;
                        var559 = (cy5 + this.yr) * 24.0;
                        var hei4: Float;
                        hei4 = this.hei;
                        var var566: Int;
                        var566 = Std.int((var559 - this.hei * 0.5) / 24.0);
                        var eCx9: Int;
                        eCx9 = e.cx;
                        var eCx10: Float;
                        eCx10 = e.cx;
                        var eXr3: Float;
                        eXr3 = e.xr;
                        var var575: Int;
                        var575 = Std.int((eCx10 + e.xr) * 24.0 / 24.0);
                        var eCy9: Int;
                        eCy9 = e.cy;
                        var eCy10: Float;
                        eCy10 = e.cy;
                        var eYr3: Float;
                        eYr3 = e.yr;
                        var var581: Float;
                        var581 = (eCy10 + e.yr) * 24.0;
                        var eHei3: Float;
                        eHei3 = e.hei;
                        var var588: Int;
                        var588 = Std.int((var581 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var589: Int;
                            var589 = var553;
                            var var590: Int;
                            var590 = var566;
                            var var591: Int;
                            var591 = var575;
                            var var592: Int;
                            var592 = var588;
                            var var594: LevelMap;
                            if (this._level == null) {
                                var594 = null;
                            } else {
                                var594 = this._level.map;
                            }
                            var var630: LevelMap;
                            var var636: Array<Int>;
                            var var637: Int;
                            var var639: Int;
                            var var641: Int;
                            var var685: Bool;
                            if (var553 >= 0 && var553 < var594.wid && var566 >= 0 && var566 < var594.hei) {
                                var var616: Bool;
                                if (var553 >= 0 && var553 < var594.wid && var566 >= 0 && var566 < var594.hei) {
                                    var wid13: Int;
                                    wid13 = var594.wid;
                                    var616 = var594.collisions[var553 + var566 * var594.wid] & 1 != 0;
                                } else {
                                    var616 = true;
                                }
                                if (var616) {
                                    var wid14: Int;
                                    wid14 = var594.wid;
                                    if (var594.collisions[var553 + var566 * var594.wid] & 4 == 0) {
                                        if (this._level == null) {
                                            var630 = null;
                                        } else {
                                            var630 = this._level.map;
                                        }
                                        if (var553 >= 0 && var553 < var630.wid && var566 >= 0 && var566 < var630.hei) {
                                            var636 = var630.collisions;
                                            var637 = var630.wid;
                                            var639 = var553 + var566 * var637;
                                            var641 = var636[var639];
                                            if (var641 & 8 != 0) {
                                                if (var553 < 0 || var553 >= var630.wid || var566 + 1 < 0 || var566 + 1 >= var630.hei || var630.collisions[var553 + (var566 + 1) * var630.wid] & 1 != 0) {
                                                    var685 = var553 >= 0 && var553 < var630.wid && var566 - 1 >= 0 && var566 - 1 < var630.hei && var630.collisions[var553 + (var566 - 1) * var630.wid] & 512 != 0;
                                                } else {
                                                    var685 = true;
                                                }
                                            } else {
                                                var685 = false;
                                            }
                                        } else {
                                            var685 = false;
                                        }
                                    } else {
                                        var685 = true;
                                    }
                                } else {
                                    var685 = true;
                                }
                            } else {
                                if (this._level == null) {
                                    var630 = null;
                                } else {
                                    var630 = this._level.map;
                                }
                                if (var553 >= 0 && var553 < var630.wid && var566 >= 0 && var566 < var630.hei) {
                                    var636 = var630.collisions;
                                    var637 = var630.wid;
                                    var639 = var553 + var566 * var637;
                                    var641 = var636[var639];
                                    if (var641 & 8 != 0) {
                                        if (var553 < 0 || var553 >= var630.wid || var566 + 1 < 0 || var566 + 1 >= var630.hei || var630.collisions[var553 + (var566 + 1) * var630.wid] & 1 != 0) {
                                            var685 = var553 >= 0 && var553 < var630.wid && var566 - 1 >= 0 && var566 - 1 < var630.hei && var630.collisions[var553 + (var566 - 1) * var630.wid] & 512 != 0;
                                        } else {
                                            var685 = true;
                                        }
                                    } else {
                                        var685 = false;
                                    }
                                } else {
                                    var685 = false;
                                }
                            }
                            var var695: Bool;
                            if (!var685) {
                                var var687: LevelMap;
                                if (this._level == null) {
                                    var687 = null;
                                } else {
                                    var687 = this._level.map;
                                }
                                var var689: Int;
                                var689 = cast(null, Int);
                                var wid15: Int;
                                wid15 = var687.wid;
                                var var692: Int;
                                var692 = var553 + var566 * var687.wid;
                                if (var692 >= var687.fastSpots.length) {
                                    var695 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var687.fastSpots;
                                    var var698: SpotFlags;
                                    var698 = var687.fastSpots[var692];
                                    if (var698 != null) {
                                        var var702: Int;
                                        if (var689 > 31) {
                                            var702 = var698.high;
                                        } else {
                                            var702 = var698.low;
                                        }
                                        var695 = var702 & 1 << var689 != 0;
                                    } else {
                                        var695 = false;
                                    }
                                }
                            } else {
                                var695 = true;
                            }
                            var var821: Bool;
                            if (var695) {
                                var var708: LevelMap;
                                if (this._level == null) {
                                    var708 = null;
                                } else {
                                    var708 = this._level.map;
                                }
                                var var744: LevelMap;
                                var var750: Array<Int>;
                                var var751: Int;
                                var var753: Int;
                                var var755: Int;
                                var var799: Bool;
                                if (var575 >= 0 && var575 < var708.wid && var588 >= 0 && var588 < var708.hei) {
                                    var var730: Bool;
                                    if (var575 >= 0 && var575 < var708.wid && var588 >= 0 && var588 < var708.hei) {
                                        var wid16: Int;
                                        wid16 = var708.wid;
                                        var730 = var708.collisions[var575 + var588 * var708.wid] & 1 != 0;
                                    } else {
                                        var730 = true;
                                    }
                                    if (var730) {
                                        var wid17: Int;
                                        wid17 = var708.wid;
                                        if (var708.collisions[var575 + var588 * var708.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var744 = null;
                                            } else {
                                                var744 = this._level.map;
                                            }
                                            if (var575 >= 0 && var575 < var744.wid && var588 >= 0 && var588 < var744.hei) {
                                                var750 = var744.collisions;
                                                var751 = var744.wid;
                                                var753 = var575 + var588 * var751;
                                                var755 = var750[var753];
                                                if (var755 & 8 != 0) {
                                                    if (var575 < 0 || var575 >= var744.wid || var588 + 1 < 0 || var588 + 1 >= var744.hei || var744.collisions[var575 + (var588 + 1) * var744.wid] & 1 != 0) {
                                                        var799 = var575 >= 0 && var575 < var744.wid && var588 - 1 >= 0 && var588 - 1 < var744.hei && var744.collisions[var575 + (var588 - 1) * var744.wid] & 512 != 0;
                                                    } else {
                                                        var799 = true;
                                                    }
                                                } else {
                                                    var799 = false;
                                                }
                                            } else {
                                                var799 = false;
                                            }
                                        } else {
                                            var799 = true;
                                        }
                                    } else {
                                        var799 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var744 = null;
                                    } else {
                                        var744 = this._level.map;
                                    }
                                    if (var575 >= 0 && var575 < var744.wid && var588 >= 0 && var588 < var744.hei) {
                                        var750 = var744.collisions;
                                        var751 = var744.wid;
                                        var753 = var575 + var588 * var751;
                                        var755 = var750[var753];
                                        if (var755 & 8 != 0) {
                                            if (var575 < 0 || var575 >= var744.wid || var588 + 1 < 0 || var588 + 1 >= var744.hei || var744.collisions[var575 + (var588 + 1) * var744.wid] & 1 != 0) {
                                                var799 = var575 >= 0 && var575 < var744.wid && var588 - 1 >= 0 && var588 - 1 < var744.hei && var744.collisions[var575 + (var588 - 1) * var744.wid] & 512 != 0;
                                            } else {
                                                var799 = true;
                                            }
                                        } else {
                                            var799 = false;
                                        }
                                    } else {
                                        var799 = false;
                                    }
                                }
                                var var809: Bool;
                                if (!var799) {
                                    var var801: LevelMap;
                                    if (this._level == null) {
                                        var801 = null;
                                    } else {
                                        var801 = this._level.map;
                                    }
                                    var var803: Int;
                                    var803 = cast(null, Int);
                                    var wid18: Int;
                                    wid18 = var801.wid;
                                    var var806: Int;
                                    var806 = var575 + var588 * var801.wid;
                                    if (var806 >= var801.fastSpots.length) {
                                        var809 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var801.fastSpots;
                                        var var812: SpotFlags;
                                        var812 = var801.fastSpots[var806];
                                        if (var812 != null) {
                                            var var816: Int;
                                            if (var803 > 31) {
                                                var816 = var812.high;
                                            } else {
                                                var816 = var812.low;
                                            }
                                            var809 = var816 & 1 << var803 != 0;
                                        } else {
                                            var809 = false;
                                        }
                                    }
                                } else {
                                    var809 = true;
                                }
                                var821 = !var809;
                            } else {
                                var821 = true;
                            }
                            if (var821) {
                                var544 = false;
                            } else {
                                var var824: Int;
                                var824 = var588 - var566;
                                var var825: Int;
                                var825 = var575 - var553;
                                var var827: Int;
                                var827 = (var824 < 0 ? -var824 : var824);
                                var var829: Int;
                                var829 = (var825 < 0 ? -var825 : var825);
                                var var830: Bool;
                                var830 = var827 > var829;
                                if (var827 > var829) {
                                    var589 = var566;
                                    var590 = var553;
                                    var591 = var588;
                                    var592 = var575;
                                }
                                if (var591 < var589) {
                                    var var831: Int;
                                    var831 = var589;
                                    var589 = var591;
                                    var591 = var831;
                                    var var832: Int;
                                    var832 = var590;
                                    var590 = var592;
                                    var592 = var832;
                                }
                                var var833: Int;
                                var833 = var591 - var589;
                                var var834: Int;
                                var834 = var592 - var590;
                                var var838: Int;
                                var838 = Math.floor((var592 - var590 < 0 ? -var834 : var834));
                                var var842: Int;
                                var842 = Math.floor(var833 / 2.0);
                                var var843: Int;
                                var843 = var590;
                                var var844: Int;
                                var844 = (var590 < var592 ? 1 : -1);
                                var var845: Bool;
                                var845 = true;
                                if (var830) {
                                    var var848: Int;
                                    var848 = var591 + 1;
                                    for (var849 in var589...var848) {
                                        var var851: LevelMap;
                                        if (this._level == null) {
                                            var851 = null;
                                        } else {
                                            var851 = this._level.map;
                                        }
                                        var var887: LevelMap;
                                        var var893: Array<Int>;
                                        var var894: Int;
                                        var var896: Int;
                                        var var898: Int;
                                        var var68: Bool;
                                        if (var843 >= 0 && var843 < var851.wid && var849 >= 0 && var849 < var851.hei) {
                                            var var873: Bool;
                                            if (var843 >= 0 && var843 < var851.wid && var849 >= 0 && var849 < var851.hei) {
                                                var wid19: Int;
                                                wid19 = var851.wid;
                                                var873 = var851.collisions[var843 + var849 * var851.wid] & 1 != 0;
                                            } else {
                                                var873 = true;
                                            }
                                            if (var873) {
                                                var wid20: Int;
                                                wid20 = var851.wid;
                                                if (var851.collisions[var843 + var849 * var851.wid] & 4 == 0) {
                                                    if (this._level == null) {
                                                        var887 = null;
                                                    } else {
                                                        var887 = this._level.map;
                                                    }
                                                    if (var843 >= 0 && var843 < var887.wid && var849 >= 0 && var849 < var887.hei) {
                                                        var893 = var887.collisions;
                                                        var894 = var887.wid;
                                                        var896 = var843 + var849 * var894;
                                                        var898 = var893[var896];
                                                        if (var898 & 8 != 0) {
                                                            if (var843 < 0 || var843 >= var887.wid || var849 + 1 < 0 || var849 + 1 >= var887.hei || var887.collisions[var843 + (var849 + 1) * var887.wid] & 1 != 0) {
                                                                var68 = var843 >= 0 && var843 < var887.wid && var849 - 1 >= 0 && var849 - 1 < var887.hei && var887.collisions[var843 + (var849 - 1) * var887.wid] & 512 != 0;
                                                            } else {
                                                                var68 = true;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = true;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            if (this._level == null) {
                                                var887 = null;
                                            } else {
                                                var887 = this._level.map;
                                            }
                                            if (var843 >= 0 && var843 < var887.wid && var849 >= 0 && var849 < var887.hei) {
                                                var893 = var887.collisions;
                                                var894 = var887.wid;
                                                var896 = var843 + var849 * var894;
                                                var898 = var893[var896];
                                                if (var898 & 8 != 0) {
                                                    if (var843 < 0 || var843 >= var887.wid || var849 + 1 < 0 || var849 + 1 >= var887.hei || var887.collisions[var843 + (var849 + 1) * var887.wid] & 1 != 0) {
                                                        var68 = var843 >= 0 && var843 < var887.wid && var849 - 1 >= 0 && var849 - 1 < var887.hei && var887.collisions[var843 + (var849 - 1) * var887.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        }
                                        var var69: Bool;
                                        if (!var68) {
                                            var var942: LevelMap;
                                            if (this._level == null) {
                                                var942 = null;
                                            } else {
                                                var942 = this._level.map;
                                            }
                                            var var944: Int;
                                            var944 = cast(null, Int);
                                            var wid21: Int;
                                            wid21 = var942.wid;
                                            var var947: Int;
                                            var947 = var843 + var849 * var942.wid;
                                            if (var947 >= var942.fastSpots.length) {
                                                var69 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var942.fastSpots;
                                                var var952: SpotFlags;
                                                var952 = var942.fastSpots[var947];
                                                if (var952 != null) {
                                                    var var956: Int;
                                                    if (var944 > 31) {
                                                        var956 = var952.high;
                                                    } else {
                                                        var956 = var952.low;
                                                    }
                                                    var69 = var956 & 1 << var944 != 0;
                                                } else {
                                                    var69 = false;
                                                }
                                            }
                                        } else {
                                            var69 = true;
                                        }
                                        if (!var69) {
                                            var845 = false;
                                            break;
                                        }
                                        var var962: Int;
                                        var962 = var842 - var838;
                                        var842 = var962;
                                        if (var962 < 0) {
                                            var843 += var844;
                                            var842 += var833;
                                        }
                                    }
                                } else {
                                    var var968: Int;
                                    var968 = var591 + 1;
                                    for (var969 in var589...var968) {
                                        var var971: LevelMap;
                                        if (this._level == null) {
                                            var971 = null;
                                        } else {
                                            var971 = this._level.map;
                                        }
                                        var var1007: LevelMap;
                                        var var1013: Array<Int>;
                                        var var1014: Int;
                                        var var1016: Int;
                                        var var1018: Int;
                                        var var1062: Bool;
                                        if (var969 >= 0 && var969 < var971.wid && var843 >= 0 && var843 < var971.hei) {
                                            var var993: Bool;
                                            if (var969 >= 0 && var969 < var971.wid && var843 >= 0 && var843 < var971.hei) {
                                                var wid22: Int;
                                                wid22 = var971.wid;
                                                var993 = var971.collisions[var969 + var843 * var971.wid] & 1 != 0;
                                            } else {
                                                var993 = true;
                                            }
                                            if (var993) {
                                                var wid23: Int;
                                                wid23 = var971.wid;
                                                if (var971.collisions[var969 + var843 * var971.wid] & 4 == 0) {
                                                    if (this._level == null) {
                                                        var1007 = null;
                                                    } else {
                                                        var1007 = this._level.map;
                                                    }
                                                    if (var969 >= 0 && var969 < var1007.wid && var843 >= 0 && var843 < var1007.hei) {
                                                        var1013 = var1007.collisions;
                                                        var1014 = var1007.wid;
                                                        var1016 = var969 + var843 * var1014;
                                                        var1018 = var1013[var1016];
                                                        if (var1018 & 8 != 0) {
                                                            if (var969 < 0 || var969 >= var1007.wid || var843 + 1 < 0 || var843 + 1 >= var1007.hei || var1007.collisions[var969 + (var843 + 1) * var1007.wid] & 1 != 0) {
                                                                var1062 = var969 >= 0 && var969 < var1007.wid && var843 - 1 >= 0 && var843 - 1 < var1007.hei && var1007.collisions[var969 + (var843 - 1) * var1007.wid] & 512 != 0;
                                                            } else {
                                                                var1062 = true;
                                                            }
                                                        } else {
                                                            var1062 = false;
                                                        }
                                                    } else {
                                                        var1062 = false;
                                                    }
                                                } else {
                                                    var1062 = true;
                                                }
                                            } else {
                                                var1062 = true;
                                            }
                                        } else {
                                            if (this._level == null) {
                                                var1007 = null;
                                            } else {
                                                var1007 = this._level.map;
                                            }
                                            if (var969 >= 0 && var969 < var1007.wid && var843 >= 0 && var843 < var1007.hei) {
                                                var1013 = var1007.collisions;
                                                var1014 = var1007.wid;
                                                var1016 = var969 + var843 * var1014;
                                                var1018 = var1013[var1016];
                                                if (var1018 & 8 != 0) {
                                                    if (var969 < 0 || var969 >= var1007.wid || var843 + 1 < 0 || var843 + 1 >= var1007.hei || var1007.collisions[var969 + (var843 + 1) * var1007.wid] & 1 != 0) {
                                                        var1062 = var969 >= 0 && var969 < var1007.wid && var843 - 1 >= 0 && var843 - 1 < var1007.hei && var1007.collisions[var969 + (var843 - 1) * var1007.wid] & 512 != 0;
                                                    } else {
                                                        var1062 = true;
                                                    }
                                                } else {
                                                    var1062 = false;
                                                }
                                            } else {
                                                var1062 = false;
                                            }
                                        }
                                        var var1072: Bool;
                                        if (!var1062) {
                                            var var1064: LevelMap;
                                            if (this._level == null) {
                                                var1064 = null;
                                            } else {
                                                var1064 = this._level.map;
                                            }
                                            var var1066: Int;
                                            var1066 = cast(null, Int);
                                            var wid24: Int;
                                            wid24 = var1064.wid;
                                            var var1069: Int;
                                            var1069 = var969 + var843 * var1064.wid;
                                            if (var1069 >= var1064.fastSpots.length) {
                                                var1072 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1064.fastSpots;
                                                var var1075: SpotFlags;
                                                var1075 = var1064.fastSpots[var1069];
                                                if (var1075 != null) {
                                                    var var1079: Int;
                                                    if (var1066 > 31) {
                                                        var1079 = var1075.high;
                                                    } else {
                                                        var1079 = var1075.low;
                                                    }
                                                    var1072 = var1079 & 1 << var1066 != 0;
                                                } else {
                                                    var1072 = false;
                                                }
                                            }
                                        } else {
                                            var1072 = true;
                                        }
                                        if (!var1072) {
                                            var845 = false;
                                            break;
                                        }
                                        var var1085: Int;
                                        var1085 = var842 - var838;
                                        var842 = var1085;
                                        if (var1085 < 0) {
                                            var843 += var844;
                                            var842 += var833;
                                        }
                                    }
                                }
                                var544 = var845;
                            }
                        } else {
                            var var1089: Int;
                            var1089 = var553;
                            var var1090: Int;
                            var1090 = var566;
                            var var1091: Int;
                            var1091 = var575;
                            var var1092: Int;
                            var1092 = var588;
                            var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
                            isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                            if (isPositionEmptyWithoutOneWay2(var553, var566) && isPositionEmptyWithoutOneWay2(var575, var588)) {
                                var var1097: Int;
                                var1097 = var588 - var566;
                                var var1098: Int;
                                var1098 = var575 - var553;
                                var var1100: Int;
                                var1100 = (var1097 < 0 ? -var1097 : var1097);
                                var var1102: Int;
                                var1102 = (var1098 < 0 ? -var1098 : var1098);
                                var var1103: Bool;
                                var1103 = var1100 > var1102;
                                if (var1100 > var1102) {
                                    var1089 = var566;
                                    var1090 = var553;
                                    var1091 = var588;
                                    var1092 = var575;
                                }
                                if (var1091 < var1089) {
                                    var var1104: Int;
                                    var1104 = var1089;
                                    var1089 = var1091;
                                    var1091 = var1104;
                                    var var1105: Int;
                                    var1105 = var1090;
                                    var1090 = var1092;
                                    var1092 = var1105;
                                }
                                var var1106: Int;
                                var1106 = var1091 - var1089;
                                var var1107: Int;
                                var1107 = var1092 - var1090;
                                var var1111: Int;
                                var1111 = Math.floor((var1092 - var1090 < 0 ? -var1107 : var1107));
                                var var1115: Int;
                                var1115 = Math.floor(var1106 / 2.0);
                                var var1116: Int;
                                var1116 = var1090;
                                var var1117: Int;
                                var1117 = (var1090 < var1092 ? 1 : -1);
                                var var1118: Bool;
                                var1118 = true;
                                if (var1103) {
                                    var var1121: Int;
                                    var1121 = var1091 + 1;
                                    for (var1122 in var1089...var1121) {
                                        var var1123: Bool;
                                        var1123 = isPositionEmptyWithoutOneWay2(var1116, var1122);
                                        if (!var1123) {
                                            var1118 = false;
                                            break;
                                        }
                                        var var1125: Int;
                                        var1125 = var1115 - var1111;
                                        var1115 = var1125;
                                        if (var1125 < 0) {
                                            var1116 += var1117;
                                            var1115 += var1106;
                                        }
                                    }
                                } else {
                                    var var1131: Int;
                                    var1131 = var1091 + 1;
                                    for (var1132 in var1089...var1131) {
                                        var var1133: Bool;
                                        var1133 = isPositionEmptyWithoutOneWay2(var1132, var1116);
                                        if (!var1133) {
                                            var1118 = false;
                                            break;
                                        }
                                        var var1135: Int;
                                        var1135 = var1115 - var1111;
                                        var1115 = var1135;
                                        if (var1135 < 0) {
                                            var1116 += var1117;
                                            var1115 += var1106;
                                        }
                                    }
                                }
                                var544 = var1118;
                            } else {
                                var544 = false;
                            }
                        }
                    }
                } else {
                    var544 = false;
                }
                if (var544 && (this.hasChargedOnce || !e.cd.fastCheck.exists(1335885824))) {
                    mobs.push(e);
                }
            } else {
                break;
            }
        }
        return mobs;
    }

    public function getTeleportSpot(): { var x: Int; var y: Int; } {
        if (this.parent.get_pf() == null) {
            return null;
        }
        var var7: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        for (var14 in this.parent.get_pf().getPoints()) {
            var7.push({ x: var14.cx, y: var14.cy });
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var7 : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var41 in 0...dhElementsCount) {
            if (!dh.all[var41].out) {
                var item2: { var x: Int; var y: Int; };
                item2 = dh.all[var41].item;
                var viewport2: Viewport;
                viewport2 = this._level.viewport;
                var var54: Float;
                var54 = item2.x * 24 - viewport2.x;
                var var28: Bool;
                if (((viewport2.wid >> 1) + 100 : Float) >= (var54 < 0.0 ? -var54 : var54)) {
                    var var66: Float;
                    var66 = item2.y * 24 - viewport2.y;
                    var28 = (var66 < 0.0 ? -var66 : var66) <= ((viewport2.hei >> 1) + 100 : Float);
                } else {
                    var28 = false;
                }
                var var75: tool.DecisionHelper.DecisionElement;
                var75 = dh.all[var41];
                var75.score += (var28 ? 500.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var83 in 0...dhElementsCount2) {
            if (!dh.all[var83].out) {
                var var92: tool.DecisionHelper.DecisionElement;
                var92 = dh.all[var83];
                var92.score += -Math.floor(Math.abs((cast dh.all[var83].item : { var x: Int; var y: Int; }).x - this.parent.cx) / 3.6);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var116 in 0...dhElementsCount3) {
            if (!dh.all[var116].out) {
                dh.all[var116].item;
                var var132: tool.DecisionHelper.DecisionElement;
                var132 = dh.all[var116];
                var132.score += Math.random() * 9.0;
            }
        }
        var spot: { var x: Int; var y: Int; } = dh.getBest();
        if (this.isFlying) {
            spot.y += this.flyingOffsetCy;
        }
        return cast dh.getBest();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "lifeSpan") {
            this.explode();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.AdeleScytheGhost.__eclids;
    }

    public override function getCLID(): Int {
        return en.pet.AdeleScytheGhost.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasChargedOnce = false;
        this.minHpMul = 120.0;
        this.maxHpMul = 300.0;
        this.minDmgMul = 1.0;
        this.maxDmgMul = 3.0;
        this.flyingOffsetCy = -2;
        this.chargeAnim = null;
        this.walkAnim = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
