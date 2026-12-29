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
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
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
                            var var45: String = (life2 == null ? null : Std.string(life2));
                            var91 = cast(Std.parseInt("0x" + var45.substr(1, 999)), Int);
                        }
                    } else {
                        var var35: Array<Float>;
                        var35 = life2;
                        if (var35.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var var107: Float;
                                var107 = var35[0];
                                var var38: Float;
                                if (rangeRng == null) {
                                    var38 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var117: Float;
                                    var117 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var117;
                                    var38 = 0.9 + ((Std.int(var117) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var129: Float;
                                var129 = var107 * var38;
                                var var142: Float = (Type.typeof(var35[0]) == Type.ValueType.TInt ? Std.int((var129 > 0.0 ? var129 + 0.5 : (var129 < 0.0 ? var129 - 0.5 : 0.0))) : var129);
                                var91 = var142;
                            } else {
                                var91 = var35[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                var91 = (var35[0] + var35[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var var160: Float;
                                    var160 = var35[0];
                                    var rangeUpper: Float = var35[1];
                                    var91 = var160 + Math.random() * (rangeUpper - var160);
                                } else {
                                    var var176: Float;
                                    var176 = var35[0];
                                    var var184: Float;
                                    var184 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var184;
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
        var length2: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 62401) : Array<en.pet.AdeleScytheGhost>).length;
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
    this.sprData.stateAnims.sort((a, b) -> a.priority - b.priority);
    var baseStateAnim: StateAnim = this.sprData.stateAnims[0];
    if (baseStateAnim != null) {
        this.baseAnim = baseStateAnim.group;
        this.baseAnimSpd = baseStateAnim.spd;
    }
    for (copiedStateAnim in this.sprData.stateAnims) {
        if (copiedStateAnim.group.indexOf("fall", null) != -1 || copiedStateAnim.group.indexOf("Fall", null) != -1) {
            this.chargeAnim = copiedStateAnim.group;
            this.chargeAnimSpd = copiedStateAnim.spd;
        }
        if (!this.isFlying && copiedStateAnim.group.indexOf("walk", null) != -1 || copiedStateAnim.group.indexOf("Walk", null) != -1) {
            this.walkAnim = copiedStateAnim.group;
            var copiedStateAnimSpd: Float = copiedStateAnim.spd;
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
            var copiedStateAnimSpd2: Float = copiedStateAnim.spd;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.walkAnimSpd = copiedStateAnimSpd2 * cast(this._infos.props.moveSpeedMul, Float);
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
        if (this.sprData == null || this.sprData.lib == null) {
            super.destroy();
            return;
        }
        super.initSprite(this.sprData.lib, null, 0.5, this.sprData.pivotY, Const.DP_ROOM_MAIN, true, null, null);
        if (this.chargeAnim != null) {
            this.spr.get_anim().registerStateAnim(this.chargeAnim, 10, this.chargeAnimSpd, () -> this.cd.fastCheck.exists(134217728));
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
            var pivot1: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                var29.x = -Std.int(spr2.pivot.coordX + realX2);
                var29.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = spr2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    var29.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var29.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var29 = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var29.x = -Std.int(spr2.pivot.coordX);
                var29.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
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
                var pivot5: libs.heaps.slib.SpritePivot = spr3.pivot;
                if (!pivot5.isUndefined && !pivot5.usingFactor) {
                    var169.x = -Std.int(spr3.pivot.coordX + realX3);
                    var169.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    var pivot6: libs.heaps.slib.SpritePivot = spr3.pivot;
                    if (!pivot6.isUndefined && pivot6.usingFactor) {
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
                var pivot7: libs.heaps.slib.SpritePivot = spr3.pivot;
                if (!pivot7.isUndefined && !pivot7.usingFactor) {
                    var169.x = -Std.int(spr3.pivot.coordX);
                    var169.y = -Std.int(spr3.pivot.coordY);
                } else {
                    var pivot8: libs.heaps.slib.SpritePivot = spr3.pivot;
                    if (!pivot8.isUndefined && pivot8.usingFactor) {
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
        this.cd._setF(1333788672, cast(this.chargeInf.props.triggerDelay, Float) * this.cd.baseFps, false);
        this.charge.interruptOnNoTarget = false;
        this.charge.canUse = () -> !this.cd.fastCheck.exists(1333788672);
        this.charge.dynOnChargeStart = function() {
        var var18: Float;
        var var56: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var259: Int;
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this.getDangerousMobs() : Array<en.Mob>));
        dh.score(function(element1) {
            var arg0Parent: Entity = this.parent;
            if (element1 == null) {
                var18 = 99999.0;
            } else {
                if (element1 == null) {
                    var56 = 99999.0;
                } else {
                    var var62: Float = arg0Parent.cx + arg0Parent.xr - (element1.cx + element1.xr);
                    var var75: Float = arg0Parent.cy + arg0Parent.yr - 0.020833333333333332 * arg0Parent.hei - (element1.cy + element1.yr - 0.020833333333333332 * element1.hei);
                    var56 = var62 * var62 + var75 * var75;
                }
                var18 = Math.sqrt(var56);
            }
            return -var18 * 10.0;
        });
        dh.score(function(element2) return element2.aTarget == this.parent ? 3.0 : 0.0);
        dh.score(function(element3) return element3.isFacing(this.parent) ? 2.0 : 0.0);
        dh.score(function(element4) return !this.parent.isFacing(element4) ? 1.0 : 0.0);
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
        this.charge.playChargeSfx(null, null);
        this._level.fx.wakeUp(this);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.cd._setF(134217728, 99999.0 * this.cd.baseFps, false);
        this.cd._setF(1337982976, cast(this.chargeInf.props.triggerDelay2, Float) * this.cd.baseFps, false);
        this.chargeTarget.cd._setF(1335885824, cast(this.chargeInf.props.delay, Float) * this.chargeTarget.cd.baseFps, false);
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
        var angToTarget: Float;
        var arg0ChargeTarget: en.Mob = this.chargeTarget;
        var var29: Int = (((arg0ChargeTarget == null ? this.dir : ((arg0ChargeTarget.cx + arg0ChargeTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1))) >= 0 ? 1 : -1);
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
        
        var var22: ((Float) -> Void);
        if (this.destroyed) {
            return;
        }
        if (r > 0.0) {
            this.charge.prepare(null);
        }
        this.hasChargedOnce = false;
        this.cd._unsetK(134217728);
        this.cd._unsetK(1337982976);
        this.enableAllPhysics();
        this.baseWeight = 0.0;
        this.frict = 0.3;
        this.hasGravity = false;
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            
            
            

            var _tween: Tween = this.tw.create_(function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, null, 0.0, null, this.teleportInf.charge * 1000.0);
        }
        this.interruptSkills();
        this.teleport.prepare(null);
    };
        this.explosionInf = super.getOldSkillInfos("explosion");
        this.explosion = super.createOldMobSkill(this.explosionInf);
        this.explosion.dynOnChargeStart = function() {
        this.explosion.interrupt();
        this.explosion.playReleaseSfx(null, null);
        this.explode();
    };
        this.teleportInf = super.getOldSkillInfos("teleport");
        this.teleport = super.createOldMobSkill(this.teleportInf);
        this.teleport.interruptOnNoTarget = false;
        var cdInst4: tool.Cooldown.CdInst;
        this.teleport.dynOnChargeStart = function() {
        this.teleportSpot = this.getTeleportSpot();
        if (this.teleportSpot == null) {
            this.teleport.interrupt();
            return;
        }
        this.teleport.playChargeSfx(null, null);
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            var _tween: Tween = this.tw.create_(function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, null, 0.0, null, this.teleportInf.charge * 1000.0);
        }
    };
        this.teleport.dynOnChargeComplete = function() {
        var cdInst4: Bool;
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
        this.teleport.playReleaseSfx(null, null);
        this.lookAt(this.parent);
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            var _tween: Tween = this.tw.create_(function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, null, 1.0, null, this.teleportInf.charge * 1000.0);
        }
        this.cd._unsetK(1333788672);
        this.cd._unsetK(1333788672);
        this.cd._setF(1333788672, cast(this.chargeInf.props.triggerDelay, Float) * this.cd.baseFps, false);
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
        var var38: Bool;
        var var162: Float;
        var var163: Float;
        var var209: Float;
        var var63: String;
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
        var var131: Bool;
        var var42: Bool;
        var var45: Bool;
        var var279: Int;
        var var49: Bool;
        var var50: Bool;
        var var390: Int;
        var var395: Bool;
        var var437: Bool;
        var var457: Array<Int>;
        var var458: Int;
        var var460: Int;
        var var63: Bool;
        var var65: Bool;
        var var519: Int;
        var var556: Bool;
        var var576: Array<Int>;
        var var577: Int;
        var var579: Int;
        var var625: Bool;
        var var635: Bool;
        var var642: Int;
        var sightCheck: Bool;
        var var890: Bool;
        var var900: Bool;
        var var907: Int;
        var var1004: Bool;
        var var1014: Bool;
        var var1021: Int;
        var var1027: Bool;
        var var1079: Bool;
        var var1099: Array<Int>;
        var var1100: Int;
        var var1102: Int;
        var var1148: Bool;
        var var67: Bool;
        var var1164: Int;
        var var1201: Bool;
        var var1221: Array<Int>;
        var var1222: Int;
        var var1224: Int;
        var var1270: Bool;
        var var1280: Bool;
        var var1287: Int;
        var var1329: Int;
        var var1339: Int;
        if (this_ == null) {
            var3 = 99999.0;
        } else {
            if (this_ == null) {
                var68 = 99999.0;
            } else {
                var hk0: Float = 0.020833333333333332;
                var var75: Float = this.cx + this.xr - (this_.cx + this_.xr);
                var var91: Float = this.cy + this.yr - hk0 * this.hei - (this_.cy + this_.yr - hk0 * this_.hei);
                var68 = var75 * var75 + var91 * var91;
            }
            var3 = Math.sqrt(var68);
        }
        var closeEnough: Bool = var3 <= range;
        var canHit: Bool = this_.canBeHitBy(this) && !Std.is(this_, en.inter.door.MoneyDoor);
        if (this_ != this.chargeTarget) {
            var rtLimit0:Null<Int> = null;
            var var2: Entity = this;
            var rtOwner0:Entity = this;
            if ((Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle) ? (this._level == null ? null : this._level.map).hasColl(this_.cx, this_.cy) : false)) {
                var131 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
            } else {
                var var142: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var158: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var167: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                var var180: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var181: Int = var142;
                    var var34: Int = var158;
                    var infosFlagsProps: Int = var167;
                    var var36: Int = var180;
                    var var183: LevelMap = (var2._level == null ? null : var2._level.map);
                    if (!(var142 >= 0 && var142 < var183.wid && var158 >= 0 && var158 < var183.hei) || var183.hasColl(var142, var158) && var183.collisions[var142 + var158 * var183.wid] & 4 == 0) {
                        var var27: LevelMap = (var2._level == null ? null : var2._level.map);
                        if (var142 >= 0 && var142 < var27.wid && var158 >= 0 && var158 < var27.hei) {
                            if (var27.collisions[var142 + var158 * var27.wid] & 8 != 0) {
                                if (var27.hasColl(var142, var158 + 1)) {
                                    var rtIndex = var158 - 1;
                                    var42 = var142 >= 0 && var142 < var27.wid && rtIndex >= 0 && rtIndex < var27.hei && var27.collisions[var142 + (rtIndex) * var27.wid] & 512 != 0;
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
                    if (!var42) {
                        var var269: LevelMap = (var2._level == null ? null : var2._level.map);
                        var var271: Int = cast(rtLimit0, Int);
                        var var274: Int = var142 + var158 * var269.wid;
                        if (var274 >= var269.fastSpots.length) {
                            var45 = false;
                        } else {
                            var var46: SpotFlags = var269.fastSpots[var274];
                            if (var46 != null && (var271 > 31 ? var46.high : var46.low) & 1 << var271 != 0) { var45 = true; } else { var45 = false; }
                        }
                    } else {
                        var45 = true;
                    }
                    if (var45) {
                        var var285: LevelMap = (var2._level == null ? null : var2._level.map);
                        if (!(var167 >= 0 && var167 < var285.wid && var180 >= 0 && var180 < var285.hei) || var285.hasColl(var167, var180) && var285.collisions[var167 + var180 * var285.wid] & 4 == 0) {
                            var var40: LevelMap = (var2._level == null ? null : var2._level.map);
                            if (var167 >= 0 && var167 < var40.wid && var180 >= 0 && var180 < var40.hei) {
                                if (var40.collisions[var167 + var180 * var40.wid] & 8 != 0) {
                                    if (var40.hasColl(var167, var180 + 1)) {
                                        var rtIndex = var180 - 1;
                                        var49 = var167 >= 0 && var167 < var40.wid && rtIndex >= 0 && rtIndex < var40.hei && var40.collisions[var167 + (rtIndex) * var40.wid] & 512 != 0;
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
                        if (!var49) {
                            var var376: LevelMap = (var2._level == null ? null : var2._level.map);
                            var var378: Int = cast(rtLimit0, Int);
                            var var381: Int = var167 + var180 * var376.wid;
                            if (var381 >= var376.fastSpots.length) {
                                var50 = false;
                            } else {
                                var var386: SpotFlags = var376.fastSpots[var381];
                                if (var386 != null && (var378 > 31 ? var386.high : var386.low) & 1 << var378 != 0) { var50 = true; } else { var50 = false; }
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
                        var var398: Int = var180 - var158;
                        var var399: Int = var167 - var142;
                        var var404: Bool = (var398 < 0 ? -var398 : var398) > (var399 < 0 ? -var399 : var399);
                        if (var404) {
                            var181 = var158;
                            var34 = var142;
                            infosFlagsProps = var180;
                            var36 = var167;
                        }
                        if (infosFlagsProps < var181) {
                            var var405: Int = var181;
                            var181 = infosFlagsProps;
                            infosFlagsProps = var405;
                            var var406: Int = var34;
                            var34 = var36;
                            var36 = var406;
                        }
                        var var407: Int = infosFlagsProps - var181;
                        var var408: Int = var36 - var34;
                        var var410: Int = Math.floor(cast((var408 < 0 ? -var408 : var408), Int));
                        var var414: Int = Math.floor(var407 / 2.0);
                        var var54: Int = var34;
                        var var55: Int = (var34 < var36 ? 1 : -1);
                        var var415: Bool = true;
                        if (var404) {
                            for (var416 in var181...(infosFlagsProps + 1)) {
                                var var418: LevelMap = (var2._level == null ? null : var2._level.map);
                                if (!(var54 >= 0 && var54 < var418.wid && var416 >= 0 && var416 < var418.hei) || (var54 >= 0 && var54 < var418.wid && var416 >= 0 && var416 < var418.hei ? var418.collisions[var54 + var416 * var418.wid] & 1 != 0 : true) && var418.collisions[var54 + var416 * var418.wid] & 4 == 0) {
                                    var var451: LevelMap = (var2._level == null ? null : var2._level.map);
                                    if (var54 >= 0 && var54 < var451.wid && var416 >= 0 && var416 < var451.hei) {
                                        if (var451.collisions[var54 + var416 * var451.wid] & 8 != 0) {
                                            if (var451.hasColl(var54, var416 + 1)) {
                                                var rtIndex = var416 - 1;
                                                var63 = var54 >= 0 && var54 < var451.wid && rtIndex >= 0 && rtIndex < var451.hei && var451.collisions[var54 + (rtIndex) * var451.wid] & 512 != 0;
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
                                if (!var63) {
                                    var var505: LevelMap = (var2._level == null ? null : var2._level.map);
                                    var var507: Int = cast(rtLimit0, Int);
                                    var var510: Int = var54 + var416 * var505.wid;
                                    if (var510 >= var505.fastSpots.length) {
                                        var65 = false;
                                    } else {
                                        var var515: SpotFlags = var505.fastSpots[var510];
                                        if (var515 != null && (var507 > 31 ? var515.high : var515.low) & 1 << var507 != 0) { var65 = true; } else { var65 = false; }
                                    }
                                } else {
                                    var65 = true;
                                }
                                if (!var65) {
                                    var415 = false;
                                    break;
                                }
                                var var525: Int = var414 - var410;
                                var414 = var525;
                                if (var525 < 0) {
                                    var54 += var55;
                                    var414 += var407;
                                }
                            }
                        } else {
                            for (var532 in var181...(infosFlagsProps + 1)) {
                                var var534: LevelMap = (var2._level == null ? null : var2._level.map);
                                if (!(var532 >= 0 && var532 < var534.wid && var54 >= 0 && var54 < var534.hei) || (var532 >= 0 && var532 < var534.wid && var54 >= 0 && var54 < var534.hei ? var534.collisions[var532 + var54 * var534.wid] & 1 != 0 : true) && var534.collisions[var532 + var54 * var534.wid] & 4 == 0) {
                                    var var570: LevelMap = (var2._level == null ? null : var2._level.map);
                                    if (var532 >= 0 && var532 < var570.wid && var54 >= 0 && var54 < var570.hei) {
                                        if (var570.collisions[var532 + var54 * var570.wid] & 8 != 0) {
                                            if (var570.hasColl(var532, var54 + 1)) {
                                                var rtIndex = var54 - 1;
                                                var625 = var532 >= 0 && var532 < var570.wid && rtIndex >= 0 && rtIndex < var570.hei && var570.collisions[var532 + (rtIndex) * var570.wid] & 512 != 0;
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
                                if (!var625) {
                                    var var627: LevelMap = (var2._level == null ? null : var2._level.map);
                                    var var629: Int = cast(rtLimit0, Int);
                                    var var632: Int = var532 + var54 * var627.wid;
                                    if (var632 >= var627.fastSpots.length) {
                                        var635 = false;
                                    } else {
                                        var var638: SpotFlags = var627.fastSpots[var632];
                                        if (var638 != null && (var629 > 31 ? var638.high : var638.low) & 1 << var629 != 0) { var635 = true; } else { var635 = false; }
                                    }
                                } else {
                                    var635 = true;
                                }
                                if (!var635) {
                                    var415 = false;
                                    break;
                                }
                                var var648: Int = var414 - var410;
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
                    var var652: Int = var142;
                    var var653: Int = var158;
                    var var654: Int = var167;
                    var var655: Int = var180;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay2(var142, var158) && isPositionEmptyWithoutOneWay2(var167, var180))) {
                        var131 = false;
                    } else {
                        var var660: Int = var180 - var158;
                        var var661: Int = var167 - var142;
                        var var666: Bool = (var660 < 0 ? -var660 : var660) > (var661 < 0 ? -var661 : var661);
                        if (var666) {
                            var652 = var158;
                            var653 = var142;
                            var654 = var180;
                            var655 = var167;
                        }
                        if (var654 < var652) {
                            var var667: Int = var652;
                            var652 = var654;
                            var654 = var667;
                            var var668: Int = var653;
                            var653 = var655;
                            var655 = var668;
                        }
                        var var669: Int = var654 - var652;
                        var var670: Int = var655 - var653;
                        var var674: Int = Math.floor(cast((var670 < 0 ? -var670 : var670), Int));
                        var var678: Int = Math.floor(var669 / 2.0);
                        var var679: Int = var653;
                        var var680: Int = (var653 < var655 ? 1 : -1);
                        var var681: Bool = true;
                        if (var666) {
                            for (var685 in var652...(var654 + 1)) {
                                if (!isPositionEmptyWithoutOneWay2(var679, var685)) {
                                    var681 = false;
                                    break;
                                }
                                var var688: Int = var678 - var674;
                                var678 = var688;
                                if (var688 < 0) {
                                    var679 += var680;
                                    var678 += var669;
                                }
                            }
                        } else {
                            for (var695 in var652...(var654 + 1)) {
                                if (!isPositionEmptyWithoutOneWay2(var695, var679)) {
                                    var681 = false;
                                    break;
                                }
                                var var698: Int = var678 - var674;
                                var678 = var698;
                                if (var698 < 0) {
                                    var679 += var680;
                                    var678 += var669;
                                }
                            }
                        }
                        var131 = var681;
                    }
                }
            }
        } else {
            var131 = true;
        }
        if (!var131) {
            if (this.chargeTarget != null) {
                var chargeTarget2: en.Mob = this.chargeTarget;
                var rtLimit1:Null<Int> = null;
                var rtOwner1:Entity = chargeTarget2;
                if ((Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle) ? (chargeTarget2._level == null ? null : chargeTarget2._level.map).hasColl(this_.cx, this_.cy) : false)) {
                    sightCheck = chargeTarget2.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || chargeTarget2.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
                } else {
                    var var758: Int = Std.int((chargeTarget2.cx + chargeTarget2.xr) * 24.0 / 24.0);
                    var var771: Int = Std.int(((chargeTarget2.cy + chargeTarget2.yr) * 24.0 - chargeTarget2.hei * 0.5) / 24.0);
                    var var780: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                    var var793: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                    if (rtLimit1 != null) {
                        var var794: Int = var758;
                        var var795: Int = var771;
                        var var796: Int = var780;
                        var var797: Int = var793;
                        var var799: LevelMap = (chargeTarget2._level == null ? null : chargeTarget2._level.map);
                        if (!(var758 >= 0 && var758 < var799.wid && var771 >= 0 && var771 < var799.hei) || var799.hasColl(var758, var771) && var799.collisions[var758 + var771 * var799.wid] & 4 == 0) {
                            var var835: LevelMap = (chargeTarget2._level == null ? null : chargeTarget2._level.map);
                            if (var758 >= 0 && var758 < var835.wid && var771 >= 0 && var771 < var835.hei) {
                                if (var835.collisions[var758 + var771 * var835.wid] & 8 != 0) {
                                    if (var835.hasColl(var758, var771 + 1)) {
                                        var rtIndex = var771 - 1;
                                        var890 = var758 >= 0 && var758 < var835.wid && rtIndex >= 0 && rtIndex < var835.hei && var835.collisions[var758 + (rtIndex) * var835.wid] & 512 != 0;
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
                        if (!var890) {
                            var var892: LevelMap = (chargeTarget2._level == null ? null : chargeTarget2._level.map);
                            var var894: Int = cast(rtLimit1, Int);
                            var var897: Int = var758 + var771 * var892.wid;
                            if (var897 >= var892.fastSpots.length) {
                                var900 = false;
                            } else {
                                var var903: SpotFlags = var892.fastSpots[var897];
                                if (var903 != null && (var894 > 31 ? var903.high : var903.low) & 1 << var894 != 0) { var900 = true; } else { var900 = false; }
                            }
                        } else {
                            var900 = true;
                        }
                        if (var900) {
                            var var913: LevelMap = (chargeTarget2._level == null ? null : chargeTarget2._level.map);
                            if (!(var780 >= 0 && var780 < var913.wid && var793 >= 0 && var793 < var913.hei) || var913.hasColl(var780, var793) && var913.collisions[var780 + var793 * var913.wid] & 4 == 0) {
                                var var949: LevelMap = (chargeTarget2._level == null ? null : chargeTarget2._level.map);
                                if (var780 >= 0 && var780 < var949.wid && var793 >= 0 && var793 < var949.hei) {
                                    if (var949.collisions[var780 + var793 * var949.wid] & 8 != 0) {
                                        if (var949.hasColl(var780, var793 + 1)) {
                                            var rtIndex = var793 - 1;
                                            var1004 = var780 >= 0 && var780 < var949.wid && rtIndex >= 0 && rtIndex < var949.hei && var949.collisions[var780 + (rtIndex) * var949.wid] & 512 != 0;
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
                            if (!var1004) {
                                var var1006: LevelMap = (chargeTarget2._level == null ? null : chargeTarget2._level.map);
                                var var1008: Int = cast(rtLimit1, Int);
                                var var1011: Int = var780 + var793 * var1006.wid;
                                if (var1011 >= var1006.fastSpots.length) {
                                    var1014 = false;
                                } else {
                                    var var1017: SpotFlags = var1006.fastSpots[var1011];
                                    if (var1017 != null && (var1008 > 31 ? var1017.high : var1017.low) & 1 << var1008 != 0) { var1014 = true; } else { var1014 = false; }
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
                            var var1030: Int = var793 - var771;
                            var var1031: Int = var780 - var758;
                            var var1036: Bool = (var1030 < 0 ? -var1030 : var1030) > (var1031 < 0 ? -var1031 : var1031);
                            if (var1036) {
                                var794 = var771;
                                var795 = var758;
                                var796 = var793;
                                var797 = var780;
                            }
                            if (var796 < var794) {
                                var var1037: Int = var794;
                                var794 = var796;
                                var796 = var1037;
                                var var1038: Int = var795;
                                var795 = var797;
                                var797 = var1038;
                            }
                            var var1039: Int = var796 - var794;
                            var var1040: Int = var797 - var795;
                            var var1044: Int = Math.floor(cast((var1040 < 0 ? -var1040 : var1040), Int));
                            var var1048: Int = Math.floor(var1039 / 2.0);
                            var var1049: Int = var795;
                            var var1050: Int = (var795 < var797 ? 1 : -1);
                            var var1051: Bool = true;
                            if (var1036) {
                                for (var1055 in var794...(var796 + 1)) {
                                    var var1057: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    if (!(var1049 >= 0 && var1049 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) || (var1049 >= 0 && var1049 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei ? var1057.collisions[var1049 + var1055 * var1057.wid] & 1 != 0 : true) && var1057.collisions[var1049 + var1055 * var1057.wid] & 4 == 0) {
                                        var var1093: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (var1049 >= 0 && var1049 < var1093.wid && var1055 >= 0 && var1055 < var1093.hei) {
                                            if (var1093.collisions[var1049 + var1055 * var1093.wid] & 8 != 0) {
                                                if (var1093.hasColl(var1049, var1055 + 1)) {
                                                    var rtIndex = var1055 - 1;
                                                    var1148 = var1049 >= 0 && var1049 < var1093.wid && rtIndex >= 0 && rtIndex < var1093.hei && var1093.collisions[var1049 + (rtIndex) * var1093.wid] & 512 != 0;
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
                                    if (!var1148) {
                                        var var1150: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        var var1152: Int = cast(rtLimit1, Int);
                                        var var1155: Int = var1049 + var1055 * var1150.wid;
                                        if (var1155 >= var1150.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            var var1160: SpotFlags = var1150.fastSpots[var1155];
                                            if (var1160 != null && (var1152 > 31 ? var1160.high : var1160.low) & 1 << var1152 != 0) { var67 = true; } else { var67 = false; }
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    if (!var67) {
                                        var1051 = false;
                                        break;
                                    }
                                    var var1170: Int = var1048 - var1044;
                                    var1048 = var1170;
                                    if (var1170 < 0) {
                                        var1049 += var1050;
                                        var1048 += var1039;
                                    }
                                }
                            } else {
                                for (var1177 in var794...(var796 + 1)) {
                                    var var1179: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    if (!(var1177 >= 0 && var1177 < var1179.wid && var1049 >= 0 && var1049 < var1179.hei) || (var1177 >= 0 && var1177 < var1179.wid && var1049 >= 0 && var1049 < var1179.hei ? var1179.collisions[var1177 + var1049 * var1179.wid] & 1 != 0 : true) && var1179.collisions[var1177 + var1049 * var1179.wid] & 4 == 0) {
                                        var var1215: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (var1177 >= 0 && var1177 < var1215.wid && var1049 >= 0 && var1049 < var1215.hei) {
                                            if (var1215.collisions[var1177 + var1049 * var1215.wid] & 8 != 0) {
                                                if (var1215.hasColl(var1177, var1049 + 1)) {
                                                    var rtIndex = var1049 - 1;
                                                    var1270 = var1177 >= 0 && var1177 < var1215.wid && rtIndex >= 0 && rtIndex < var1215.hei && var1215.collisions[var1177 + (rtIndex) * var1215.wid] & 512 != 0;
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
                                    if (!var1270) {
                                        var var1272: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        var var1274: Int = cast(rtLimit1, Int);
                                        var var1277: Int = var1177 + var1049 * var1272.wid;
                                        if (var1277 >= var1272.fastSpots.length) {
                                            var1280 = false;
                                        } else {
                                            var var1283: SpotFlags = var1272.fastSpots[var1277];
                                            if (var1283 != null && (var1274 > 31 ? var1283.high : var1283.low) & 1 << var1274 != 0) { var1280 = true; } else { var1280 = false; }
                                        }
                                    } else {
                                        var1280 = true;
                                    }
                                    if (!var1280) {
                                        var1051 = false;
                                        break;
                                    }
                                    var var1293: Int = var1048 - var1044;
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
                        var var1297: Int = var758;
                        var var1298: Int = var771;
                        var var1299: Int = var780;
                        var var1300: Int = var793;
                        var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool) = chargeTarget2.isPositionEmptyWithoutOneWay;
                        if (!(isPositionEmptyWithoutOneWay3(var758, var771) && isPositionEmptyWithoutOneWay3(var780, var793))) {
                            sightCheck = false;
                        } else {
                            var var1305: Int = var793 - var771;
                            var var1306: Int = var780 - var758;
                            var var1311: Bool = (var1305 < 0 ? -var1305 : var1305) > (var1306 < 0 ? -var1306 : var1306);
                            if (var1311) {
                                var1297 = var771;
                                var1298 = var758;
                                var1299 = var793;
                                var1300 = var780;
                            }
                            if (var1299 < var1297) {
                                var var1312: Int = var1297;
                                var1297 = var1299;
                                var1299 = var1312;
                                var var1313: Int = var1298;
                                var1298 = var1300;
                                var1300 = var1313;
                            }
                            var var1314: Int = var1299 - var1297;
                            var var1315: Int = var1300 - var1298;
                            var var1319: Int = Math.floor(cast((var1315 < 0 ? -var1315 : var1315), Int));
                            var var1323: Int = Math.floor(var1314 / 2.0);
                            var var1324: Int = var1298;
                            var var1325: Int = (var1298 < var1300 ? 1 : -1);
                            var var1326: Bool = true;
                            if (var1311) {
                                for (var1330 in var1297...(var1299 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay3(var1324, var1330)) {
                                        var1326 = false;
                                        break;
                                    }
                                    var var1333: Int = var1323 - var1319;
                                    var1323 = var1333;
                                    if (var1333 < 0) {
                                        var1324 += var1325;
                                        var1323 += var1314;
                                    }
                                }
                            } else {
                                for (var1340 in var1297...(var1299 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay3(var1340, var1324)) {
                                        var1326 = false;
                                        break;
                                    }
                                    var var1343: Int = var1323 - var1319;
                                    var1323 = var1343;
                                    if (var1343 < 0) {
                                        var1324 += var1325;
                                        var1323 += var1314;
                                    }
                                }
                            }
                            sightCheck = var1326;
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
            var opponent1: Entity = opponent.next();
            if (canHitEntity(opponent1)) {
                entitiesToHit.push(opponent1);
            }
        }
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var gameplayBit: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var flags: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            var38 = (genBit != null ? flags.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? flags.lootFlags & 1 << cast(lootBit, Int) != 0 : (gameplayBit != null ? flags.gameplayFlags & 1 << cast(gameplayBit, Int) != 0 : (metaBit != null ? flags.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? flags.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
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
                    var hk1: Float = 0.020833333333333332;
                    var var170: Float = this.cx + this.xr - (target.cx + target.xr);
                    var var183: Float = this.cy + this.yr - hk1 * this.hei - (target.cy + target.yr - hk1 * target.hei);
                    var163 = var170 * var170 + var183 * var183;
                }
                var162 = Math.sqrt(var163);
            }
            var dist: Float = var162 - target.radius / 24.0;
            var ratio: Float = 1.0;
            if (cast(fullDamageDist, Int) < dist) {
                ratio = minMul + (1.0 - minMul : Float) * (1.0 - (dist - cast(fullDamageDist, Int)) / (this.explosionInf.radius - cast(fullDamageDist, Int)));
            }
            var explosionInfPower: Dynamic = this.explosionInf.power;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (explosionInfPower == null) {
                var209 = 0.0;
            } else {
                switch (Type.typeof(explosionInfPower)) {
                    case TInt, TFloat:
                        var209 = cast(explosionInfPower, Float);
                    case TBool:
                        var209 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var var58: Array<Float> = explosionInfPower;
                            if (var58.length == 1) {
                                if (rangeDeterministic || Cdb.NO_RANDOM) {
                                    var209 = var58[0];
                                } else {
                                    var var225: Float = var58[0];
                                    var var234: Float = (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                                    var var252: Float = var225 * var234;
                                    var209 = (Type.typeof(var58[0]) == Type.ValueType.TInt ? Std.int((var252 > 0.0 ? var252 + 0.5 : (var252 < 0.0 ? var252 - 0.5 : 0.0))) : var252);
                                }
                            } else {
                                if (rangeDeterministic) {
                                    var209 = (var58[0] + var58[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var var283: Float = var58[0];
                                        var rangeUpper: Float = var58[1];
                                        var209 = var283 + Math.random() * (rangeUpper - var283);
                                    } else {
                                        var var299: Float = var58[0];
                                        var209 = var299 + rangeRng.rand() * (var58[1] - var299);
                                    }
                                }
                            }
                    case TClass(String):
                        var209 = cast(Std.parseInt("0x" + (explosionInfPower : String).substr(1, 999)), Int);
                    default:
                        var209 = 0.0;
                }
            }
            var dmg: Float = var209 * this.dmgMul * ratio;
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem((cast this.parent : en.Hero), this.item, dmg);
            atk.addTag(14);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, target);
            if (atk.isSuccess()) {
                target.bump(cast(this.explosionInf.props.bump, Float) * (target == null ? this.dir : ((this.cx + this.xr) * 24.0 > (target.cx + target.xr) * 24.0 ? -1 : 1)) * ratio, ratio * -cast(this.explosionInf.props.bump, Float), null);
                if (Std.is(target, en.Mob) && !Std.is(target, en.mob.Boss) && target.life <= 0 && this.item.hasAffix("CascadingGhosts")) {
                    tool.weap.AdeleScythe.createGhost((cast target : en.Mob), this.item);
                }
            }
        }
        super.destroy();
    }

    public function getDangerousMobs(): Array<en.Mob> {
        var omitted: Null<Int> = null;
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
            if (var8.team.opposingTeams == null) {
                break;
            }
            if (var8.teamIdx >= var8.team.opposingTeams.length) {
                break;
            }
            var teamOpposingTeams: Array<tool.Team>;
            teamOpposingTeams = cast var8.team.opposingTeams;
            if (teamOpposingTeams[var8.teamIdx] != null) {
                var team5: tool.Team = var8.team;
                var teamOpposingTeams2: Array<tool.Team> = cast var8.team.opposingTeams;
                if (var8.memberIdx >= teamOpposingTeams2[var8.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = var8.next();
                var var22: Bool;
                if (e.life > 0 && !e.destroyed) {
                    var viewport2: Viewport;
                    viewport2 = this._level.viewport;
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
                        var var27: LevelMap = (parent3._level == null ? null : parent3._level.map);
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
                        var159 = parent3.sightCheckCase(var149, e.cy, (null : Null<Int>)) || parent3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                        if (omitted != null) {
                            var var202: Int;
                            var202 = var168;
                            var var39: Int;
                            var39 = var181;
                            var var40: Int;
                            var40 = var190;
                            var var41: Int;
                            var41 = var201;
                            var var204: LevelMap = (parent3._level == null ? null : parent3._level.map);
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
                                            if (var48 != null && (var238 > 31 ? var48.high : var48.low) & 1 << var238 != 0) { var47 = true; } else { var47 = false; }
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
                                    if (var48 != null && (var238 > 31 ? var48.high : var48.low) & 1 << var238 != 0) { var47 = true; } else { var47 = false; }
                                }
                            }
                            var var308: Bool;
                            if (var47) {
                                var var254: LevelMap = (parent3._level == null ? null : parent3._level.map);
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
                                                if (var299 != null && (var291 > 31 ? var299.high : var299.low) & 1 << var291 != 0) { var50 = true; } else { var50 = false; }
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
                                        if (var299 != null && (var291 > 31 ? var299.high : var299.low) & 1 << var291 != 0) { var50 = true; } else { var50 = false; }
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
                                if (var316) {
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
                                var var322T: Int = (var320 < 0 ? -var320 : var320);
                                var322 = Math.floor(var322T);
                                var var326: Int;
                                var326 = Math.floor(var319 / 2.0);
                                var var54: Int;
                                var54 = var39;
                                var var55: Int;
                                var55 = (var39 < var41 ? 1 : -1);
                                var var327: Bool;
                                var327 = true;
                                if (var316) {
                                    for (var328 in var202...var40 + 1) {
                                        var var330: LevelMap = (parent3._level == null ? null : parent3._level.map);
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
                                                        if (var371 != null && (var364 > 31 ? var371.high : var371.low) & 1 << var364 != 0) { var64 = true; } else { var64 = false; }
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
                                                if (var371 != null && (var364 > 31 ? var371.high : var371.low) & 1 << var364 != 0) { var64 = true; } else { var64 = false; }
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
                                    for (var388 in var202...var40 + 1) {
                                        var var390: LevelMap = (parent3._level == null ? null : parent3._level.map);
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
                                                        if (var437 != null && (var428 > 31 ? var437.high : var437.low) & 1 << var428 != 0) { var434 = true; } else { var434 = false; }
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
                                                if (var437 != null && (var428 > 31 ? var437.high : var437.low) & 1 << var428 != 0) { var434 = true; } else { var434 = false; }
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
                                if (var464) {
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
                                var var472T: Int = (var468 < 0 ? -var468 : var468);
                                var472 = Math.floor(var472T);
                                var var476: Int;
                                var476 = Math.floor(var467 / 2.0);
                                var var477: Int;
                                var477 = var452;
                                var var478: Int;
                                var478 = (var452 < var454 ? 1 : -1);
                                var var479: Bool;
                                var479 = true;
                                if (var464) {
                                    for (var483 in var451...var453 + 1) {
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
                                    for (var493 in var451...var453 + 1) {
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
                        var var508: LevelMap = (this._level == null ? null : this._level.map);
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
                        var544 = super.sightCheckCase(var531, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                        if (omitted != null) {
                            var var589: Int;
                            var589 = var553;
                            var var590: Int;
                            var590 = var566;
                            var var591: Int;
                            var591 = var575;
                            var var592: Int;
                            var592 = var588;
                            var var594: LevelMap = (this._level == null ? null : this._level.map);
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
                                                if (var630.hasColl(var553, var566 + 1)) {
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
                                        if (var630.hasColl(var553, var566 + 1)) {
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
                                var var687: LevelMap = (this._level == null ? null : this._level.map);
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
                                    if (var698 != null && (var689 > 31 ? var698.high : var698.low) & 1 << var689 != 0) { var695 = true; } else { var695 = false; }
                                }
                            } else {
                                var695 = true;
                            }
                            var var821: Bool;
                            if (var695) {
                                var var708: LevelMap = (this._level == null ? null : this._level.map);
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
                                                    if (var744.hasColl(var575, var588 + 1)) {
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
                                            if (var744.hasColl(var575, var588 + 1)) {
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
                                    var var801: LevelMap = (this._level == null ? null : this._level.map);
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
                                        if (var812 != null && (var803 > 31 ? var812.high : var812.low) & 1 << var803 != 0) { var809 = true; } else { var809 = false; }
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
                                if (var830) {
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
                                var var838T: Int = (var834 < 0 ? -var834 : var834);
                                var838 = Math.floor(var838T);
                                var var842: Int;
                                var842 = Math.floor(var833 / 2.0);
                                var var843: Int;
                                var843 = var590;
                                var var844: Int;
                                var844 = (var590 < var592 ? 1 : -1);
                                var var845: Bool;
                                var845 = true;
                                if (var830) {
                                    for (var849 in var589...var591 + 1) {
                                        var var851: LevelMap = (this._level == null ? null : this._level.map);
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
                                                            if (var887.hasColl(var843, var849 + 1)) {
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
                                                    if (var887.hasColl(var843, var849 + 1)) {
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
                                            var var942: LevelMap = (this._level == null ? null : this._level.map);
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
                                                if (var952 != null && (var944 > 31 ? var952.high : var952.low) & 1 << var944 != 0) { var69 = true; } else { var69 = false; }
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
                                    for (var969 in var589...var591 + 1) {
                                        var var971: LevelMap = (this._level == null ? null : this._level.map);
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
                                                            if (var1007.hasColl(var969, var843 + 1)) {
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
                                                    if (var1007.hasColl(var969, var843 + 1)) {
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
                                            var var1064: LevelMap = (this._level == null ? null : this._level.map);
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
                                                if (var1075 != null && (var1066 > 31 ? var1075.high : var1075.low) & 1 << var1066 != 0) { var1072 = true; } else { var1072 = false; }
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
                                if (var1103) {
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
                                var var1111T: Int = (var1107 < 0 ? -var1107 : var1107);
                                var1111 = Math.floor(var1111T);
                                var var1115: Int;
                                var1115 = Math.floor(var1106 / 2.0);
                                var var1116: Int;
                                var1116 = var1090;
                                var var1117: Int;
                                var1117 = (var1090 < var1092 ? 1 : -1);
                                var var1118: Bool;
                                var1118 = true;
                                if (var1103) {
                                    for (var1122 in var1089...var1091 + 1) {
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
                                    for (var1132 in var1089...var1091 + 1) {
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
        var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper(var7);
        dh.score(function(element1) {
            var pad: Int = 100;
            var viewport2: Viewport = this._level.viewport;
            var var54: Float = element1.x * 24 - viewport2.x;
            var var28: Bool;
            if ((var54 < 0.0 ? -var54 : var54) <= ((viewport2.wid >> 1) + pad : Float)) {
                var var66: Float = element1.y * 24 - viewport2.y;
                var28 = (var66 < 0.0 ? -var66 : var66) <= ((viewport2.hei >> 1) + pad : Float);
            } else {
                var28 = false;
            }
            return var28 ? 500.0 : 0.0;
        });
        dh.score(function(element2) return -Math.floor(Math.abs(element2.x - this.parent.cx) / 3.6));
        dh.score(function(element3) {
            element3;
            return Math.random() * 9.0;
        });
        var spot: { var x: Int; var y: Int; } = dh.getBest();
        if (this.isFlying) {
            spot.y += this.flyingOffsetCy;
        }
        return dh.getBest();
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
