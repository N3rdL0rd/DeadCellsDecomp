// This file has been completely decompiled.
package en.pet;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
import tool.weap.AdeleScythe.SprData;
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
    public var chargeInf: Rows.MobSkillRow;
    public var chargeTarget: en.Mob;
    public var hasChargedOnce: Bool = false;
    public var explosion: tool.skill.OldMobSkill;
    public var explosionInf: Rows.MobSkillRow;
    public var teleport: tool.skill.OldMobSkill;
    public var teleportInf: Rows.MobSkillRow;
    public var teleportSpot: { var x: Int; var y: Int; };
    public var item: tool.InventItem;
    public var minHpMul: Float = 120.0;
    public var maxHpMul: Float = 300.0;
    public var minDmgMul: Float = 1.0;
    public var maxDmgMul: Float = 3.0;
    public var dmgMul: Float;
    public var isFlying: Bool;
    public var flyingOffsetCy: Int = -2;
    public var sprData: SprData;
    public var copiedNrmShader: NormalMap;
    public var baseAnim: String;
    public var baseAnimSpd: Float;
    public var chargeAnim: String = null;
    public var chargeAnimSpd: Float;
    public var walkAnim: String = null;
    public var walkAnimSpd: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, sprData: SprData) {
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
        var life: Dynamic = sprDataMob2._infos.life;
        var life3: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (life == null) {
            life3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(life);
            switch (typeof) {
                case TInt, TFloat:
                    life3 = cast(life, Float);
                case TBool:
                    life3 = (cast(life, Bool) == true ? 1.0 : 0.0);
                case TClass(var32):
                    if (var32 != hl.types.ArrayBase) {
                        if (var32 != String) {
                            life3 = 0.0;
                        } else {
                            var life4: String = (life == null ? null : Std.string(life));
                            life3 = cast(Std.parseInt("0x" + life4.substr(1, 999)), Int);
                        }
                    } else {
                        var life5: Array<Float>;
                        life5 = life;
                        if (life5.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var life6: Float;
                                life6 = life5[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = life6 * value;
                                var life: Float = (Type.typeof(life5[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                life3 = life;
                            } else {
                                life3 = life5[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                life3 = (life5[0] + life5[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var life7: Float;
                                    life7 = life5[0];
                                    var rangeUpper: Float = life5[1];
                                    life3 = life7 + Math.random() * (rangeUpper - life7);
                                } else {
                                    var life8: Float;
                                    life8 = life5[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    life3 = life8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (life5[1] - life8);
                                }
                            }
                        }
                    }
                default:
                    life3 = 0.0;
            }
        }
        var minHpMul: Float = this.minHpMul;
        var maxHpMul: Float = this.maxHpMul;
        var hpMul: Float;
        if (life3 < minHpMul) {
            hpMul = minHpMul;
        } else {
            if (maxHpMul < life3) {
                hpMul = maxHpMul;
            } else {
                hpMul = life3;
            }
        }
        var lerpVal: Float = (hpMul - this.minHpMul) / (this.maxHpMul - this.minHpMul);
        var minDmgMul: Float = this.minDmgMul;
        this.dmgMul = minDmgMul + (this.maxDmgMul - minDmgMul) * lerpVal;
        this.onScreenPadding = 20;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        cd2.setF("lifeSpan", cast(this._infos.props.duration, Float) * cd3.baseFps, false);
        var length: Int = (cast this._level.entitiesByClass.get(62401) : Array<en.pet.AdeleScytheGhost>).length;
        if (length > 6) {
            for (g in (cast this._level.entitiesByClass.get(62401) : Array<en.pet.AdeleScytheGhost>)) {
                if (g != this && !g.destroyed && !this.cd.has("charging")) {
                    g.explode();
                    break;
                }
            }
        }
    }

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
            this.spr.get_anim().registerStateAnim(this.chargeAnim, 10, this.chargeAnimSpd, () -> this.cd.has("charging"));
        }
        if (this.walkAnim != null && !this.isFlying) {
            var anim: AnimManager = this.spr.get_anim();
            var walkAnim: String = this.walkAnim;
            var walkAnimSpd: Null<Float> = this.walkAnimSpd;
            var isWalking: (Void -> (Void -> Bool)) = () -> this.isWalking;
            var isWalking2: (Void -> Void);
            isWalking2 = isWalking;
            anim.registerStateAnim(walkAnim, 1, walkAnimSpd, null, isWalking2);
        }
        if (this.baseAnim != null) {
            this.spr.get_anim().registerStateAnim(this.baseAnim, 0, this.baseAnimSpd, null);
        }
        var spr4: HSprite = this.spr;
        var spr2: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot1: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot2: libs.heaps.slib.SpritePivot = spr2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX);
                iPoint.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = iPoint.x;
        spr2.rawTile.dy = iPoint.y;
        var rawTileInnerTex: h3d.mat.Texture = spr2.rawTile.innerTex;
        var innerTex: h3d.mat.Texture;
        if (this.copiedNrmShader == null) {
            var spr3: HSprite = this.spr;
            var iPoint2: h2d.col.IPoint;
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
                iPoint2 = new h2d.col.IPoint();
                var pivot5: libs.heaps.slib.SpritePivot = spr3.pivot;
                if (!pivot5.isUndefined && !pivot5.usingFactor) {
                    iPoint2.x = -Std.int(spr3.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    var pivot6: libs.heaps.slib.SpritePivot = spr3.pivot;
                    if (!pivot6.isUndefined && pivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = spr3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = spr3.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var pivot7: libs.heaps.slib.SpritePivot = spr3.pivot;
                if (!pivot7.isUndefined && !pivot7.usingFactor) {
                    iPoint2.x = -Std.int(spr3.pivot.coordX);
                    iPoint2.y = -Std.int(spr3.pivot.coordY);
                } else {
                    var pivot8: libs.heaps.slib.SpritePivot = spr3.pivot;
                    if (!pivot8.isUndefined && pivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = iPoint2.x;
            spr3.rawTile.dy = iPoint2.y;
            innerTex = spr3.rawTile.innerTex;
        } else {
            innerTex = this.copiedNrmShader.texture;
        }
        (cast spr4.addShader(new Ghost(rawTileInnerTex, innerTex)) : Ghost);
        var sprDataMob: en.Mob = this.sprData.mob;
        var value: Float = sprDataMob.sprScaleX + sprDataMob.sprScaleY;
        this.sprScaleX = this.sprScaleY = value * 0.5;
        this.spr.blendMode = h2d.BlendMode.Add;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.chargeInf = super.getOldSkillInfos("charge");
        this.charge = super.createOldMobSkill(this.chargeInf);
        this.cd.setF("noCharge", cast(this.chargeInf.props.triggerDelay, Float) * this.cd.baseFps, false);
        this.charge.interruptOnNoTarget = false;
        this.charge.canUse = () -> !this.cd.has("noCharge");
        this.charge.dynOnChargeStart = function() {
        var dist: Float;
        var distSq: Float;
        var cdInst: tool.Cooldown.ToolCdInst;
        var dir: Int;
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this.getDangerousMobs() : Array<en.Mob>));
        dh.score(function(element1) {
            var arg0Parent: Entity = this.parent;
            if (element1 == null) {
                dist = 99999.0;
            } else {
                if (element1 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = arg0Parent.cx + arg0Parent.xr - (element1.cx + element1.xr);
                    var arg0ParentCenterY: Float = arg0Parent.cy + arg0Parent.yr - 0.020833333333333332 * arg0Parent.hei - (element1.cy + element1.yr - 0.020833333333333332 * element1.hei);
                    distSq = dx * dx + arg0ParentCenterY * arg0ParentCenterY;
                }
                dist = Math.sqrt(distSq);
            }
            return -dist * 10.0;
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
        this.cd.setF("charging", 99999.0 * this.cd.baseFps, false);
        this.cd.setF("noContactExplosion", cast(this.chargeInf.props.triggerDelay2, Float) * this.cd.baseFps, false);
        this.chargeTarget.cd.setF("chargedByAdeleScytheGhost", cast(this.chargeInf.props.delay, Float) * this.chargeTarget.cd.baseFps, false);
        this.disableAllPhysics(true);
        this.frict = 1.0;
        var arg0ChargeTarget: en.Mob = this.chargeTarget;
        if (arg0ChargeTarget == null) {
            dir = this.dir;
        } else {
            dir = ((arg0ChargeTarget.cx + arg0ChargeTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        if (!this.hasChargedOnce) {
            this.dx = -this.dir * cast(this.chargeInf.props.bump, Float);
            this.dy = (-1.0 + Math.random() * 2.0) * cast(this.chargeInf.props.bump, Float);
        }
        this.hasChargedOnce = true;
    };
        this.charge.dynOnCharging = function(r: Float) {
        var angToTarget: Float;
        var arg0ChargeTarget: en.Mob = this.chargeTarget;
        var dir3: Int = (((arg0ChargeTarget == null ? this.dir : ((arg0ChargeTarget.cx + arg0ChargeTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1))) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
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
        var fn: ((Float) -> Void);
        if (this.destroyed) {
            return;
        }
        if (r > 0.0) {
            this.charge.prepare(null);
        }
        this.hasChargedOnce = false;
        this.cd.unset("charging");
        this.cd.unset("noContactExplosion");
        this.enableAllPhysics();
        this.baseWeight = 0.0;
        this.frict = 0.3;
        this.hasGravity = false;
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            this.tw.createS(this.spr.alpha, 0.0, this.teleportInf.charge);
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
        var cdInst4: tool.Cooldown.ToolCdInst;
        this.teleport.dynOnChargeStart = function() {
        this.teleportSpot = this.getTeleportSpot();
        if (this.teleportSpot == null) {
            this.teleport.interrupt();
            return;
        }
        this.teleport.playChargeSfx(null, null);
        if (this.tw != null && this.spr != null && this.teleportInf != null) {
            this.tw.createS(this.spr.alpha, 0.0, this.teleportInf.charge);
        }
    };
        this.teleport.dynOnChargeComplete = function() {
        var cdInst4: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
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
            this.tw.createS(this.spr.alpha, 1.0, this.teleportInf.charge);
        }
        this.cd.unset("noCharge");
        this.cd.unset("noCharge");
        this.cd.setF("noCharge", cast(this.chargeInf.props.triggerDelay, Float) * this.cd.baseFps, false);
    };
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("leavePf", 10.0 * this.cd.baseFps, false);
        super.fixedUpdate();
    }

    public function canMove(): Bool {
        return this.walkAnim != null;
    }

    public override function behaviourAi(): Void {
        if (this.parent == null || this.parent.life <= 0 || this.cd.has("teleporting") || this.cd.has("charging")) {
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
            if (!this._level.game.hasCinematic() && (this.cd == null || !this.cd.has("tempDeath")) && this.life > 0 && !this.destroyed && !super.aiLocked() && this.getDangerousMobs().length > 0) {
                if (this.affects[23].length <= 0 && this.charge.canUse()) {
                    this.charge.prepare(null);
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.has("charging") && e == this.chargeTarget && !this.cd.has("noContactExplosion")) {
            this.explosion.prepare(null);
        }
    }

    public function explode(): Void {
        var opponent: tool.Team.TeamIterator;
        var flag: Bool;
        var dist: Float;
        var distSq: Float;
        var explosionInfPower2: Float;
        var str: String;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.explosionInf.radius * 24.0, 16777215, 16777215);
        this._level.viewport.shakeS(1.2, 1.2, 0.2);
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2.0, null, null);
        var range: Float = this.explosionInf.radius;
        var fullDamageDist: Null<Int> = this.explosionInf.props.range;
        var minMul: Float = 0.6;
        var entitiesToHit: Array<Entity> = ([] : Array<Entity>);
        var canHitEntity: ((Entity) -> Bool) = (e) -> {
        var dist: Float;
        var distSq: Float;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var n: Int;
        var flag5: Bool;
        var flag6: Bool;
        var n2: Int;
        var flag7: Bool;
        var flag8: Bool;
        var list: Array<Int>;
        var n3: Int;
        var n4: Int;
        var str: Bool;
        var flag9: Bool;
        var n5: Int;
        var flag10: Bool;
        var list2: Array<Int>;
        var n7: Int;
        var n8: Int;
        var flag11: Bool;
        var flag12: Bool;
        var n9: Int;
        var sightCheck: Bool;
        var flag13: Bool;
        var flag14: Bool;
        var n10: Int;
        var flag15: Bool;
        var flag16: Bool;
        var n11: Int;
        var flag17: Bool;
        var flag18: Bool;
        var list3: Array<Int>;
        var n12: Int;
        var n13: Int;
        var flag19: Bool;
        var flag20: Bool;
        var n14: Int;
        var flag21: Bool;
        var list4: Array<Int>;
        var n15: Int;
        var n16: Int;
        var flag22: Bool;
        var flag23: Bool;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var hk0: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - hk0 * this.hei - (e.cy + e.yr - hk0 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var closeEnough: Bool = dist <= range;
        var canHit: Bool = e.canBeHitBy(this) && !Std.is(e, en.inter.door.MoneyDoor);
        if (e != this.chargeTarget) {
            var rtLimit0:Null<Int> = null;
            var this2: Entity = this;
            var rtOwner0:Entity = this;
            if ((Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle) ? (this._level == null ? null : this._level.map).hasColl(e.cx, e.cy) : false)) {
                flag2 = this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var infosFlagsProps3: Int = cx;
                    var n25: Int = centerCy;
                    var infosFlagsProps: Int = eCx;
                    var n26: Int = eCenterCy;
                    var levelMap2: LevelMap = (this2._level == null ? null : this2._level.map);
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        var levelMap: LevelMap = (this2._level == null ? null : this2._level.map);
                        if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                            if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                if (levelMap.hasColl(cx, centerCy + 1)) {
                                    var rtIndex = centerCy - 1;
                                    flag3 = cx >= 0 && cx < levelMap.wid && rtIndex >= 0 && rtIndex < levelMap.hei && levelMap.collisions[cx + (rtIndex) * levelMap.wid] & 512 != 0;
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    if (!flag3) {
                        var levelMap3: LevelMap = (this2._level == null ? null : this2._level.map);
                        var rtLimit: Int = cast(rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap3.wid;
                        if (cellIdx >= levelMap3.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap3.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        var levelMap4: LevelMap = (this2._level == null ? null : this2._level.map);
                        if (!(eCx >= 0 && eCx < levelMap4.wid && eCenterCy >= 0 && eCenterCy < levelMap4.hei) || levelMap4.hasColl(eCx, eCenterCy) && levelMap4.collisions[eCx + eCenterCy * levelMap4.wid] & 4 == 0) {
                            var levelMap5: LevelMap = (this2._level == null ? null : this2._level.map);
                            if (eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) {
                                if (levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 8 != 0) {
                                    if (levelMap5.hasColl(eCx, eCenterCy + 1)) {
                                        var rtIndex = eCenterCy - 1;
                                        flag5 = eCx >= 0 && eCx < levelMap5.wid && rtIndex >= 0 && rtIndex < levelMap5.hei && levelMap5.collisions[eCx + (rtIndex) * levelMap5.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        if (!flag5) {
                            var levelMap6: LevelMap = (this2._level == null ? null : this2._level.map);
                            var rtLimit2: Int = cast(rtLimit0, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap6.wid;
                            if (cellIdx >= levelMap6.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap6.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag7 = !flag6;
                    } else {
                        flag7 = true;
                    }
                    if (flag7) {
                        flag2 = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var flag24: Bool = (diff < 0 ? -diff : diff) > (diff2 < 0 ? -diff2 : diff2);
                        if (flag24) {
                            infosFlagsProps3 = centerCy;
                            n25 = cx;
                            infosFlagsProps = eCenterCy;
                            n26 = eCx;
                        }
                        if (infosFlagsProps < infosFlagsProps3) {
                            var infosFlagsProps2: Int = infosFlagsProps3;
                            infosFlagsProps3 = infosFlagsProps;
                            infosFlagsProps = infosFlagsProps2;
                            var n32: Int = n25;
                            n25 = n26;
                            n26 = n32;
                        }
                        var diff3: Int = infosFlagsProps - infosFlagsProps3;
                        var diff4: Int = n26 - n25;
                        var absDiff: Int = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                        var n36: Int = Math.floor(diff3 / 2.0);
                        var n37: Int = n25;
                        var n6: Int = (n25 < n26 ? 1 : -1);
                        var flag25: Bool = true;
                        if (flag24) {
                            for (i in infosFlagsProps3...(infosFlagsProps + 1)) {
                                var levelMap7: LevelMap = (this2._level == null ? null : this2._level.map);
                                if (!(n37 >= 0 && n37 < levelMap7.wid && i >= 0 && i < levelMap7.hei) || (n37 >= 0 && n37 < levelMap7.wid && i >= 0 && i < levelMap7.hei ? levelMap7.collisions[n37 + i * levelMap7.wid] & 1 != 0 : true) && levelMap7.collisions[n37 + i * levelMap7.wid] & 4 == 0) {
                                    var levelMap8: LevelMap = (this2._level == null ? null : this2._level.map);
                                    if (n37 >= 0 && n37 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        if (levelMap8.collisions[n37 + i * levelMap8.wid] & 8 != 0) {
                                            if (levelMap8.hasColl(n37, i + 1)) {
                                                var rtIndex = i - 1;
                                                str = n37 >= 0 && n37 < levelMap8.wid && rtIndex >= 0 && rtIndex < levelMap8.hei && levelMap8.collisions[n37 + (rtIndex) * levelMap8.wid] & 512 != 0;
                                            } else {
                                                str = true;
                                            }
                                        } else {
                                            str = false;
                                        }
                                    } else {
                                        str = false;
                                    }
                                } else {
                                    str = true;
                                }
                                if (!str) {
                                    var levelMap9: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var rtLimit3: Int = cast(rtLimit0, Int);
                                    var cellIdx: Int = n37 + i * levelMap9.wid;
                                    if (cellIdx >= levelMap9.fastSpots.length) {
                                        flag9 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap9.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                    }
                                } else {
                                    flag9 = true;
                                }
                                if (!flag9) {
                                    flag25 = false;
                                    break;
                                }
                                var diff: Int = n36 - absDiff;
                                n36 = diff;
                                if (diff < 0) {
                                    n37 += n6;
                                    n36 += diff3;
                                }
                            }
                        } else {
                            for (i2 in infosFlagsProps3...(infosFlagsProps + 1)) {
                                var levelMap10: LevelMap = (this2._level == null ? null : this2._level.map);
                                if (!(i2 >= 0 && i2 < levelMap10.wid && n37 >= 0 && n37 < levelMap10.hei) || (i2 >= 0 && i2 < levelMap10.wid && n37 >= 0 && n37 < levelMap10.hei ? levelMap10.collisions[i2 + n37 * levelMap10.wid] & 1 != 0 : true) && levelMap10.collisions[i2 + n37 * levelMap10.wid] & 4 == 0) {
                                    var levelMap11: LevelMap = (this2._level == null ? null : this2._level.map);
                                    if (i2 >= 0 && i2 < levelMap11.wid && n37 >= 0 && n37 < levelMap11.hei) {
                                        if (levelMap11.collisions[i2 + n37 * levelMap11.wid] & 8 != 0) {
                                            if (levelMap11.hasColl(i2, n37 + 1)) {
                                                var rtIndex = n37 - 1;
                                                flag11 = i2 >= 0 && i2 < levelMap11.wid && rtIndex >= 0 && rtIndex < levelMap11.hei && levelMap11.collisions[i2 + (rtIndex) * levelMap11.wid] & 512 != 0;
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    var levelMap12: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var rtLimit4: Int = cast(rtLimit0, Int);
                                    var cellIdx: Int = i2 + n37 * levelMap12.wid;
                                    if (cellIdx >= levelMap12.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap12.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag25 = false;
                                    break;
                                }
                                var diff: Int = n36 - absDiff;
                                n36 = diff;
                                if (diff < 0) {
                                    n37 += n6;
                                    n36 += diff3;
                                }
                            }
                        }
                        flag2 = flag25;
                    }
                } else {
                    var n42: Int = cx;
                    var n43: Int = centerCy;
                    var n44: Int = eCx;
                    var n45: Int = eCenterCy;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay2(cx, centerCy) && isPositionEmptyWithoutOneWay2(eCx, eCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var flag26: Bool = (diff < 0 ? -diff : diff) > (diff2 < 0 ? -diff2 : diff2);
                        if (flag26) {
                            n42 = centerCy;
                            n43 = cx;
                            n44 = eCenterCy;
                            n45 = eCx;
                        }
                        if (n44 < n42) {
                            var n48: Int = n42;
                            n42 = n44;
                            n44 = n48;
                            var n49: Int = n43;
                            n43 = n45;
                            n45 = n49;
                        }
                        var diff3: Int = n44 - n42;
                        var diff4: Int = n45 - n43;
                        var absDiff: Int = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                        var n53: Int = Math.floor(diff3 / 2.0);
                        var n54: Int = n43;
                        var n55: Int = (n43 < n45 ? 1 : -1);
                        var flag27: Bool = true;
                        if (flag26) {
                            for (i3 in n42...(n44 + 1)) {
                                if (!isPositionEmptyWithoutOneWay2(n54, i3)) {
                                    flag27 = false;
                                    break;
                                }
                                var diff: Int = n53 - absDiff;
                                n53 = diff;
                                if (diff < 0) {
                                    n54 += n55;
                                    n53 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n42...(n44 + 1)) {
                                if (!isPositionEmptyWithoutOneWay2(i4, n54)) {
                                    flag27 = false;
                                    break;
                                }
                                var diff: Int = n53 - absDiff;
                                n53 = diff;
                                if (diff < 0) {
                                    n54 += n55;
                                    n53 += diff3;
                                }
                            }
                        }
                        flag2 = flag27;
                    }
                }
            }
        } else {
            flag2 = true;
        }
        if (!flag2) {
            if (this.chargeTarget != null) {
                var chargeTarget: en.Mob = this.chargeTarget;
                var rtLimit1:Null<Int> = null;
                var rtOwner1:Entity = chargeTarget;
                if ((Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle) ? (chargeTarget._level == null ? null : chargeTarget._level.map).hasColl(e.cx, e.cy) : false)) {
                    sightCheck = chargeTarget.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || chargeTarget.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var chargeTargetCx: Int = Std.int((chargeTarget.cx + chargeTarget.xr) * 24.0 / 24.0);
                    var chargeTargetCenterCy: Int = Std.int(((chargeTarget.cy + chargeTarget.yr) * 24.0 - chargeTarget.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit1 != null) {
                        var n62: Int = chargeTargetCx;
                        var n63: Int = chargeTargetCenterCy;
                        var n64: Int = eCx;
                        var n65: Int = eCenterCy;
                        var levelMap13: LevelMap = (chargeTarget._level == null ? null : chargeTarget._level.map);
                        if (!(chargeTargetCx >= 0 && chargeTargetCx < levelMap13.wid && chargeTargetCenterCy >= 0 && chargeTargetCenterCy < levelMap13.hei) || levelMap13.hasColl(chargeTargetCx, chargeTargetCenterCy) && levelMap13.collisions[chargeTargetCx + chargeTargetCenterCy * levelMap13.wid] & 4 == 0) {
                            var levelMap14: LevelMap = (chargeTarget._level == null ? null : chargeTarget._level.map);
                            if (chargeTargetCx >= 0 && chargeTargetCx < levelMap14.wid && chargeTargetCenterCy >= 0 && chargeTargetCenterCy < levelMap14.hei) {
                                if (levelMap14.collisions[chargeTargetCx + chargeTargetCenterCy * levelMap14.wid] & 8 != 0) {
                                    if (levelMap14.hasColl(chargeTargetCx, chargeTargetCenterCy + 1)) {
                                        var rtIndex = chargeTargetCenterCy - 1;
                                        flag13 = chargeTargetCx >= 0 && chargeTargetCx < levelMap14.wid && rtIndex >= 0 && rtIndex < levelMap14.hei && levelMap14.collisions[chargeTargetCx + (rtIndex) * levelMap14.wid] & 512 != 0;
                                    } else {
                                        flag13 = true;
                                    }
                                } else {
                                    flag13 = false;
                                }
                            } else {
                                flag13 = false;
                            }
                        } else {
                            flag13 = true;
                        }
                        if (!flag13) {
                            var levelMap15: LevelMap = (chargeTarget._level == null ? null : chargeTarget._level.map);
                            var rtLimit5: Int = cast(rtLimit1, Int);
                            var cellIdx: Int = chargeTargetCx + chargeTargetCenterCy * levelMap15.wid;
                            if (cellIdx >= levelMap15.fastSpots.length) {
                                flag14 = false;
                            } else {
                                var fastSpot5: SpotFlags = levelMap15.fastSpots[cellIdx];
                                if (fastSpot5 != null && (rtLimit5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                            }
                        } else {
                            flag14 = true;
                        }
                        if (flag14) {
                            var levelMap16: LevelMap = (chargeTarget._level == null ? null : chargeTarget._level.map);
                            if (!(eCx >= 0 && eCx < levelMap16.wid && eCenterCy >= 0 && eCenterCy < levelMap16.hei) || levelMap16.hasColl(eCx, eCenterCy) && levelMap16.collisions[eCx + eCenterCy * levelMap16.wid] & 4 == 0) {
                                var levelMap17: LevelMap = (chargeTarget._level == null ? null : chargeTarget._level.map);
                                if (eCx >= 0 && eCx < levelMap17.wid && eCenterCy >= 0 && eCenterCy < levelMap17.hei) {
                                    if (levelMap17.collisions[eCx + eCenterCy * levelMap17.wid] & 8 != 0) {
                                        if (levelMap17.hasColl(eCx, eCenterCy + 1)) {
                                            var rtIndex = eCenterCy - 1;
                                            flag15 = eCx >= 0 && eCx < levelMap17.wid && rtIndex >= 0 && rtIndex < levelMap17.hei && levelMap17.collisions[eCx + (rtIndex) * levelMap17.wid] & 512 != 0;
                                        } else {
                                            flag15 = true;
                                        }
                                    } else {
                                        flag15 = false;
                                    }
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                flag15 = true;
                            }
                            if (!flag15) {
                                var levelMap18: LevelMap = (chargeTarget._level == null ? null : chargeTarget._level.map);
                                var rtLimit6: Int = cast(rtLimit1, Int);
                                var cellIdx: Int = eCx + eCenterCy * levelMap18.wid;
                                if (cellIdx >= levelMap18.fastSpots.length) {
                                    flag16 = false;
                                } else {
                                    var fastSpot6: SpotFlags = levelMap18.fastSpots[cellIdx];
                                    if (fastSpot6 != null && (rtLimit6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit6 != 0) { flag16 = true; } else { flag16 = false; }
                                }
                            } else {
                                flag16 = true;
                            }
                            flag17 = !flag16;
                        } else {
                            flag17 = true;
                        }
                        if (flag17) {
                            sightCheck = false;
                        } else {
                            var diff: Int = eCenterCy - chargeTargetCenterCy;
                            var diff2: Int = eCx - chargeTargetCx;
                            var flag28: Bool = (diff < 0 ? -diff : diff) > (diff2 < 0 ? -diff2 : diff2);
                            if (flag28) {
                                n62 = chargeTargetCenterCy;
                                n63 = chargeTargetCx;
                                n64 = eCenterCy;
                                n65 = eCx;
                            }
                            if (n64 < n62) {
                                var n70: Int = n62;
                                n62 = n64;
                                n64 = n70;
                                var n71: Int = n63;
                                n63 = n65;
                                n65 = n71;
                            }
                            var diff3: Int = n64 - n62;
                            var diff4: Int = n65 - n63;
                            var absDiff: Int = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                            var n75: Int = Math.floor(diff3 / 2.0);
                            var n76: Int = n63;
                            var n77: Int = (n63 < n65 ? 1 : -1);
                            var sightCheck2: Bool = true;
                            if (flag28) {
                                for (i5 in n62...(n64 + 1)) {
                                    var levelMap19: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    if (!(n76 >= 0 && n76 < levelMap19.wid && i5 >= 0 && i5 < levelMap19.hei) || (n76 >= 0 && n76 < levelMap19.wid && i5 >= 0 && i5 < levelMap19.hei ? levelMap19.collisions[n76 + i5 * levelMap19.wid] & 1 != 0 : true) && levelMap19.collisions[n76 + i5 * levelMap19.wid] & 4 == 0) {
                                        var levelMap20: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (n76 >= 0 && n76 < levelMap20.wid && i5 >= 0 && i5 < levelMap20.hei) {
                                            if (levelMap20.collisions[n76 + i5 * levelMap20.wid] & 8 != 0) {
                                                if (levelMap20.hasColl(n76, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag19 = n76 >= 0 && n76 < levelMap20.wid && rtIndex >= 0 && rtIndex < levelMap20.hei && levelMap20.collisions[n76 + (rtIndex) * levelMap20.wid] & 512 != 0;
                                                } else {
                                                    flag19 = true;
                                                }
                                            } else {
                                                flag19 = false;
                                            }
                                        } else {
                                            flag19 = false;
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                    if (!flag19) {
                                        var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        var rtLimit7: Int = cast(rtLimit1, Int);
                                        var cellIdx: Int = n76 + i5 * levelMap21.wid;
                                        if (cellIdx >= levelMap21.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpot7: SpotFlags = levelMap21.fastSpots[cellIdx];
                                            if (fastSpot7 != null && (rtLimit7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit7 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        sightCheck2 = false;
                                        break;
                                    }
                                    var diff: Int = n75 - absDiff;
                                    n75 = diff;
                                    if (diff < 0) {
                                        n76 += n77;
                                        n75 += diff3;
                                    }
                                }
                            } else {
                                for (i6 in n62...(n64 + 1)) {
                                    var levelMap22: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    if (!(i6 >= 0 && i6 < levelMap22.wid && n76 >= 0 && n76 < levelMap22.hei) || (i6 >= 0 && i6 < levelMap22.wid && n76 >= 0 && n76 < levelMap22.hei ? levelMap22.collisions[i6 + n76 * levelMap22.wid] & 1 != 0 : true) && levelMap22.collisions[i6 + n76 * levelMap22.wid] & 4 == 0) {
                                        var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        if (i6 >= 0 && i6 < levelMap23.wid && n76 >= 0 && n76 < levelMap23.hei) {
                                            if (levelMap23.collisions[i6 + n76 * levelMap23.wid] & 8 != 0) {
                                                if (levelMap23.hasColl(i6, n76 + 1)) {
                                                    var rtIndex = n76 - 1;
                                                    flag22 = i6 >= 0 && i6 < levelMap23.wid && rtIndex >= 0 && rtIndex < levelMap23.hei && levelMap23.collisions[i6 + (rtIndex) * levelMap23.wid] & 512 != 0;
                                                } else {
                                                    flag22 = true;
                                                }
                                            } else {
                                                flag22 = false;
                                            }
                                        } else {
                                            flag22 = false;
                                        }
                                    } else {
                                        flag22 = true;
                                    }
                                    if (!flag22) {
                                        var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                        var rtLimit8: Int = cast(rtLimit1, Int);
                                        var cellIdx: Int = i6 + n76 * levelMap24.wid;
                                        if (cellIdx >= levelMap24.fastSpots.length) {
                                            flag23 = false;
                                        } else {
                                            var fastSpot8: SpotFlags = levelMap24.fastSpots[cellIdx];
                                            if (fastSpot8 != null && (rtLimit8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit8 != 0) { flag23 = true; } else { flag23 = false; }
                                        }
                                    } else {
                                        flag23 = true;
                                    }
                                    if (!flag23) {
                                        sightCheck2 = false;
                                        break;
                                    }
                                    var diff: Int = n75 - absDiff;
                                    n75 = diff;
                                    if (diff < 0) {
                                        n76 += n77;
                                        n75 += diff3;
                                    }
                                }
                            }
                            sightCheck = sightCheck2;
                        }
                    } else {
                        var n82: Int = chargeTargetCx;
                        var n83: Int = chargeTargetCenterCy;
                        var n84: Int = eCx;
                        var n85: Int = eCenterCy;
                        var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool) = chargeTarget.isPositionEmptyWithoutOneWay;
                        if (!(isPositionEmptyWithoutOneWay3(chargeTargetCx, chargeTargetCenterCy) && isPositionEmptyWithoutOneWay3(eCx, eCenterCy))) {
                            sightCheck = false;
                        } else {
                            var diff: Int = eCenterCy - chargeTargetCenterCy;
                            var diff2: Int = eCx - chargeTargetCx;
                            var flag30: Bool = (diff < 0 ? -diff : diff) > (diff2 < 0 ? -diff2 : diff2);
                            if (flag30) {
                                n82 = chargeTargetCenterCy;
                                n83 = chargeTargetCx;
                                n84 = eCenterCy;
                                n85 = eCx;
                            }
                            if (n84 < n82) {
                                var n88: Int = n82;
                                n82 = n84;
                                n84 = n88;
                                var n89: Int = n83;
                                n83 = n85;
                                n85 = n89;
                            }
                            var diff3: Int = n84 - n82;
                            var diff4: Int = n85 - n83;
                            var absDiff: Int = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                            var n93: Int = Math.floor(diff3 / 2.0);
                            var n94: Int = n83;
                            var n95: Int = (n83 < n85 ? 1 : -1);
                            var sightCheck2: Bool = true;
                            if (flag30) {
                                for (i7 in n82...(n84 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay3(n94, i7)) {
                                        sightCheck2 = false;
                                        break;
                                    }
                                    var diff: Int = n93 - absDiff;
                                    n93 = diff;
                                    if (diff < 0) {
                                        n94 += n95;
                                        n93 += diff3;
                                    }
                                }
                            } else {
                                for (i8 in n82...(n84 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay3(i8, n94)) {
                                        sightCheck2 = false;
                                        break;
                                    }
                                    var diff: Int = n93 - absDiff;
                                    n93 = diff;
                                    if (diff < 0) {
                                        n94 += n95;
                                        n93 += diff3;
                                    }
                                }
                            }
                            sightCheck = sightCheck2;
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
            var team: tool.Team = this._team;
            opponent = team.opponentsIterator.reset(team);
        }
        while (opponent.hasNext()) {
            var opponent: Entity = opponent.next();
            if (canHitEntity(opponent)) {
                entitiesToHit.push(opponent);
            }
        }
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var gameplayBit: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var flags: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            flag = (genBit != null ? flags.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? flags.lootFlags & 1 << cast(lootBit, Int) != 0 : (gameplayBit != null ? flags.gameplayFlags & 1 << cast(gameplayBit, Int) != 0 : (metaBit != null ? flags.metaFlags & 1 << cast(metaBit, Int) != 0 : (visualBit != null ? flags.visualFlags & 1 << cast(visualBit, Int) != 0 : true)))));
        } else {
            flag = false;
        }
        if (flag) {
            for (entity in this._level.listCurrentQuadElements) {
                if (canHitEntity(entity)) {
                    entitiesToHit.push(entity);
                }
            }
        }
        for (target in entitiesToHit) {
            if (target == null) {
                dist = 99999.0;
            } else {
                if (target == null) {
                    distSq = 99999.0;
                } else {
                    var hk1: Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (target.cx + target.xr);
                    var levelMap2: Float = this.cy + this.yr - hk1 * this.hei - (target.cy + target.yr - hk1 * target.hei);
                    distSq = dx * dx + levelMap2 * levelMap2;
                }
                dist = Math.sqrt(distSq);
            }
            var dist: Float = dist - target.radius / 24.0;
            var ratio: Float = 1.0;
            if (cast(fullDamageDist, Int) < dist) {
                ratio = minMul + (1.0 - minMul : Float) * (1.0 - (dist - cast(fullDamageDist, Int)) / (this.explosionInf.radius - cast(fullDamageDist, Int)));
            }
            var explosionInfPower: Dynamic = this.explosionInf.power;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (explosionInfPower == null) {
                explosionInfPower2 = 0.0;
            } else {
                switch (Type.typeof(explosionInfPower)) {
                    case TInt, TFloat:
                        explosionInfPower2 = cast(explosionInfPower, Float);
                    case TBool:
                        explosionInfPower2 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var explosionInfPower3: Array<Float> = explosionInfPower;
                            if (explosionInfPower3.length == 1) {
                                if (rangeDeterministic || Cdb.NO_RANDOM) {
                                    explosionInfPower2 = explosionInfPower3[0];
                                } else {
                                    var explosionInfPower4: Float = explosionInfPower3[0];
                                    var value8: Float = (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                                    var value9: Float = explosionInfPower4 * value8;
                                    explosionInfPower2 = (Type.typeof(explosionInfPower3[0]) == Type.ValueType.TInt ? Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) : value9);
                                }
                            } else {
                                if (rangeDeterministic) {
                                    explosionInfPower2 = (explosionInfPower3[0] + explosionInfPower3[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var explosionInfPower5: Float = explosionInfPower3[0];
                                        var rangeUpper: Float = explosionInfPower3[1];
                                        explosionInfPower2 = explosionInfPower5 + Math.random() * (rangeUpper - explosionInfPower5);
                                    } else {
                                        var explosionInfPower6: Float = explosionInfPower3[0];
                                        explosionInfPower2 = explosionInfPower6 + rangeRng.rand() * (explosionInfPower3[1] - explosionInfPower6);
                                    }
                                }
                            }
                    case TClass(String):
                        explosionInfPower2 = cast(Std.parseInt("0x" + (explosionInfPower : String).substr(1, 999)), Int);
                    default:
                        explosionInfPower2 = 0.0;
                }
            }
            var dmg: Float = explosionInfPower2 * this.dmgMul * ratio;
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
        var reset: tool.Team.TeamMobIterator;
        if (parent2._team == null) {
            reset = null;
        } else {
            var team2: tool.Team = parent2._team;
            reset = team2.opponentMobsIterator.reset(team2);
        }
        while (true) {
            if (reset.team.opposingTeams == null) {
                break;
            }
            if (reset.teamIdx >= reset.team.opposingTeams.length) {
                break;
            }
            var teamOpposingTeams: Array<tool.Team>;
            teamOpposingTeams = cast reset.team.opposingTeams;
            if (teamOpposingTeams[reset.teamIdx] != null) {
                var team: tool.Team = reset.team;
                var teamOpposingTeams2: Array<tool.Team> = cast reset.team.opposingTeams;
                if (reset.memberIdx >= teamOpposingTeams2[reset.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = reset.next();
                var flag: Bool;
                if (e.life > 0 && !e.destroyed) {
                    var viewport: Viewport;
                    viewport = this._level.viewport;
                    var eCx: Float;
                    eCx = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var value: Float;
                    value = (eCx + e.xr) * 24.0;
                    var x2: Float;
                    x2 = viewport.x;
                    var diff: Float;
                    diff = value - viewport.x;
                    var absDiff: Float;
                    absDiff = (diff < 0.0 ? -diff : diff);
                    var wid5: Int;
                    wid5 = viewport.wid;
                    if (viewport.wid >> 1 >= absDiff) {
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var value4: Float;
                        value4 = (eCy2 + e.yr) * 24.0;
                        var eHei: Float;
                        eHei = e.hei;
                        var value5: Float;
                        value5 = value4 - e.hei * 0.5;
                        var y2: Float;
                        y2 = viewport.y;
                        var diff: Float;
                        diff = value5 - viewport.y;
                        var absDiff: Float;
                        absDiff = (diff < 0.0 ? -diff : diff);
                        var hei2: Int;
                        hei2 = viewport.hei;
                        flag = absDiff <= viewport.hei >> 1;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag && e.canBeHitBy(this.parent) && this.parent.isOpponent(e) && e.canBeDetected()) {
                    var parent3: Entity;
                    parent3 = this.parent;
                    var is2: Bool;
                    is2 = Std.is(e, en.inter.Door);
                    var flag3: Bool;
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        flag3 = false;
                    } else {
                        var levelMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < levelMap.wid && eCy3 >= 0 && eCy3 < levelMap.hei) {
                            var wid2: Int;
                            wid2 = levelMap.wid;
                            flag3 = levelMap.collisions[eCx3 + eCy3 * levelMap.wid] & 1 != 0;
                        } else {
                            flag3 = true;
                        }
                    }
                    if (flag3) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var leftECx: Int;
                        leftECx = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        flag2 = parent3.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || parent3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx2: Int;
                        cx2 = parent3.cx;
                        var cx3: Float;
                        cx3 = parent3.cx;
                        var xr2: Float;
                        xr2 = parent3.xr;
                        var x: Int;
                        x = Std.int((cx3 + parent3.xr) * 24.0 / 24.0);
                        var cy2: Int;
                        cy2 = parent3.cy;
                        var cy3: Float;
                        cy3 = parent3.cy;
                        var yr2: Float;
                        yr2 = parent3.yr;
                        var value8: Float;
                        value8 = (cy3 + parent3.yr) * 24.0;
                        var hei3: Float;
                        hei3 = parent3.hei;
                        var y: Int;
                        y = Std.int((value8 - parent3.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var x2: Int;
                        x2 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var value9: Float;
                        value9 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var y2: Int;
                        y2 = Std.int((value9 - e.hei * 0.5) / 24.0);
                        if (omitted != null) {
                            var n6: Int;
                            n6 = x;
                            var n7: Int;
                            n7 = y;
                            var n8: Int;
                            n8 = x2;
                            var n9: Int;
                            n9 = y2;
                            var levelMap2: LevelMap = (parent3._level == null ? null : parent3._level.map);
                            var levelMap3: LevelMap;
                            var n10: Int;
                            var wid: Int;
                            var n11: Int;
                            var flag4: Bool;
                            var fastSpots: Array<SpotFlags>;
                            var fastSpot: SpotFlags;
                            var n12: Int;
                            if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                var flag5: Bool;
                                if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                    var wid3: Int;
                                    wid3 = levelMap2.wid;
                                    flag5 = levelMap2.collisions[x + y * levelMap2.wid] & 1 != 0;
                                } else {
                                    flag5 = true;
                                }
                                if (flag5) {
                                    var wid6: Int;
                                    wid6 = levelMap2.wid;
                                    if (levelMap2.collisions[x + y * levelMap2.wid] & 4 == 0) {
                                        if (parent3._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = parent3._level.map;
                                        }
                                        n10 = cast(null, Int);
                                        wid = levelMap3.wid;
                                        n11 = x + y * wid;
                                        if (n11 >= levelMap3.fastSpots.length) {
                                            flag4 = false;
                                        } else {
                                            fastSpots = cast levelMap3.fastSpots;
                                            fastSpot = fastSpots[n11];
                                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                                        }
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                if (parent3._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = parent3._level.map;
                                }
                                n10 = cast(null, Int);
                                wid = levelMap3.wid;
                                n11 = x + y * wid;
                                if (n11 >= levelMap3.fastSpots.length) {
                                    flag4 = false;
                                } else {
                                    fastSpots = cast levelMap3.fastSpots;
                                    fastSpot = fastSpots[n11];
                                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                                }
                            }
                            var flag6: Bool;
                            if (flag4) {
                                var levelMap4: LevelMap = (parent3._level == null ? null : parent3._level.map);
                                var levelMap5: LevelMap;
                                var n13: Int;
                                var wid25: Int;
                                var n14: Int;
                                var flag7: Bool;
                                var fastSpots6: Array<SpotFlags>;
                                var fastSpot2: SpotFlags;
                                var n15: Int;
                                if (x2 >= 0 && x2 < levelMap4.wid && y2 >= 0 && y2 < levelMap4.hei) {
                                    var flag8: Bool;
                                    if (x2 >= 0 && x2 < levelMap4.wid && y2 >= 0 && y2 < levelMap4.hei) {
                                        var wid7: Int;
                                        wid7 = levelMap4.wid;
                                        flag8 = levelMap4.collisions[x2 + y2 * levelMap4.wid] & 1 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                    if (flag8) {
                                        var wid8: Int;
                                        wid8 = levelMap4.wid;
                                        if (levelMap4.collisions[x2 + y2 * levelMap4.wid] & 4 == 0) {
                                            if (parent3._level == null) {
                                                levelMap5 = null;
                                            } else {
                                                levelMap5 = parent3._level.map;
                                            }
                                            n13 = cast(null, Int);
                                            wid25 = levelMap5.wid;
                                            n14 = x2 + y2 * wid25;
                                            if (n14 >= levelMap5.fastSpots.length) {
                                                flag7 = false;
                                            } else {
                                                fastSpots6 = cast levelMap5.fastSpots;
                                                fastSpot2 = fastSpots6[n14];
                                                if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag7 = true; } else { flag7 = false; }
                                            }
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    if (parent3._level == null) {
                                        levelMap5 = null;
                                    } else {
                                        levelMap5 = parent3._level.map;
                                    }
                                    n13 = cast(null, Int);
                                    wid25 = levelMap5.wid;
                                    n14 = x2 + y2 * wid25;
                                    if (n14 >= levelMap5.fastSpots.length) {
                                        flag7 = false;
                                    } else {
                                        fastSpots6 = cast levelMap5.fastSpots;
                                        fastSpot2 = fastSpots6[n14];
                                        if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag7 = true; } else { flag7 = false; }
                                    }
                                }
                                flag6 = !flag7;
                            } else {
                                flag6 = true;
                            }
                            if (flag6) {
                                flag2 = false;
                            } else {
                                var dy: Int;
                                dy = y2 - y;
                                var dx: Int;
                                dx = x2 - x;
                                var absDy: Int;
                                absDy = (dy < 0 ? -dy : dy);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var steep: Bool;
                                steep = absDy > absDx;
                                if (steep) {
                                    n6 = y;
                                    n7 = x;
                                    n8 = y2;
                                    n9 = x2;
                                }
                                if (n8 < n6) {
                                    var n20: Int;
                                    n20 = n6;
                                    n6 = n8;
                                    n8 = n20;
                                    var n21: Int;
                                    n21 = n7;
                                    n7 = n9;
                                    n9 = n21;
                                }
                                var diff: Int;
                                diff = n8 - n6;
                                var diff2: Int;
                                diff2 = n9 - n7;
                                var absDiff2: Int;
                                var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
                                absDiff2 = Math.floor(absDiff);
                                var n26: Int;
                                n26 = Math.floor(diff / 2.0);
                                var n27: Int;
                                n27 = n7;
                                var n28: Int;
                                n28 = (n7 < n9 ? 1 : -1);
                                var flag10: Bool;
                                flag10 = true;
                                if (steep) {
                                    for (i in n6...n8 + 1) {
                                        var levelMap6: LevelMap = (parent3._level == null ? null : parent3._level.map);
                                        var levelMap7: LevelMap;
                                        var n29: Int;
                                        var wid26: Int;
                                        var n30: Int;
                                        var flag11: Bool;
                                        var fastSpots7: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags;
                                        var n31: Int;
                                        if (n27 >= 0 && n27 < levelMap6.wid && i >= 0 && i < levelMap6.hei) {
                                            var flag12: Bool;
                                            if (n27 >= 0 && n27 < levelMap6.wid && i >= 0 && i < levelMap6.hei) {
                                                var wid4: Int;
                                                wid4 = levelMap6.wid;
                                                flag12 = levelMap6.collisions[n27 + i * levelMap6.wid] & 1 != 0;
                                            } else {
                                                flag12 = true;
                                            }
                                            if (flag12) {
                                                var wid9: Int;
                                                wid9 = levelMap6.wid;
                                                if (levelMap6.collisions[n27 + i * levelMap6.wid] & 4 == 0) {
                                                    if (parent3._level == null) {
                                                        levelMap7 = null;
                                                    } else {
                                                        levelMap7 = parent3._level.map;
                                                    }
                                                    n29 = cast(null, Int);
                                                    wid26 = levelMap7.wid;
                                                    n30 = n27 + i * wid26;
                                                    if (n30 >= levelMap7.fastSpots.length) {
                                                        flag11 = false;
                                                    } else {
                                                        fastSpots7 = cast levelMap7.fastSpots;
                                                        fastSpot3 = fastSpots7[n30];
                                                        if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag11 = true; } else { flag11 = false; }
                                                    }
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            if (parent3._level == null) {
                                                levelMap7 = null;
                                            } else {
                                                levelMap7 = parent3._level.map;
                                            }
                                            n29 = cast(null, Int);
                                            wid26 = levelMap7.wid;
                                            n30 = n27 + i * wid26;
                                            if (n30 >= levelMap7.fastSpots.length) {
                                                flag11 = false;
                                            } else {
                                                fastSpots7 = cast levelMap7.fastSpots;
                                                fastSpot3 = fastSpots7[n30];
                                                if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag11 = true; } else { flag11 = false; }
                                            }
                                        }
                                        if (!flag11) {
                                            flag10 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n26 - absDiff2;
                                        n26 = diff2;
                                        if (diff2 < 0) {
                                            n27 += n28;
                                            n26 += diff;
                                        }
                                    }
                                } else {
                                    for (i2 in n6...n8 + 1) {
                                        var levelMap8: LevelMap = (parent3._level == null ? null : parent3._level.map);
                                        var levelMap9: LevelMap;
                                        var n33: Int;
                                        var wid27: Int;
                                        var n34: Int;
                                        var flag13: Bool;
                                        var fastSpots8: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags;
                                        var n35: Int;
                                        if (i2 >= 0 && i2 < levelMap8.wid && n27 >= 0 && n27 < levelMap8.hei) {
                                            var flag14: Bool;
                                            if (i2 >= 0 && i2 < levelMap8.wid && n27 >= 0 && n27 < levelMap8.hei) {
                                                var wid10: Int;
                                                wid10 = levelMap8.wid;
                                                flag14 = levelMap8.collisions[i2 + n27 * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag14 = true;
                                            }
                                            if (flag14) {
                                                var wid11: Int;
                                                wid11 = levelMap8.wid;
                                                if (levelMap8.collisions[i2 + n27 * levelMap8.wid] & 4 == 0) {
                                                    if (parent3._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = parent3._level.map;
                                                    }
                                                    n33 = cast(null, Int);
                                                    wid27 = levelMap9.wid;
                                                    n34 = i2 + n27 * wid27;
                                                    if (n34 >= levelMap9.fastSpots.length) {
                                                        flag13 = false;
                                                    } else {
                                                        fastSpots8 = cast levelMap9.fastSpots;
                                                        fastSpot4 = fastSpots8[n34];
                                                        if (fastSpot4 != null && (n33 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n33 != 0) { flag13 = true; } else { flag13 = false; }
                                                    }
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            if (parent3._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = parent3._level.map;
                                            }
                                            n33 = cast(null, Int);
                                            wid27 = levelMap9.wid;
                                            n34 = i2 + n27 * wid27;
                                            if (n34 >= levelMap9.fastSpots.length) {
                                                flag13 = false;
                                            } else {
                                                fastSpots8 = cast levelMap9.fastSpots;
                                                fastSpot4 = fastSpots8[n34];
                                                if (fastSpot4 != null && (n33 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n33 != 0) { flag13 = true; } else { flag13 = false; }
                                            }
                                        }
                                        if (!flag13) {
                                            flag10 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n26 - absDiff2;
                                        n26 = diff2;
                                        if (diff2 < 0) {
                                            n27 += n28;
                                            n26 += diff;
                                        }
                                    }
                                }
                                flag2 = flag10;
                            }
                        } else {
                            var n37: Int;
                            n37 = x;
                            var n38: Int;
                            n38 = y;
                            var n39: Int;
                            n39 = x2;
                            var n40: Int;
                            n40 = y2;
                            var isPositionEmpty: ((Int, Int) -> Bool);
                            isPositionEmpty = parent3.isPositionEmpty;
                            if (isPositionEmpty(x, y) && isPositionEmpty(x2, y2)) {
                                var dy: Int;
                                dy = y2 - y;
                                var dx: Int;
                                dx = x2 - x;
                                var absDy: Int;
                                absDy = (dy < 0 ? -dy : dy);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var steep: Bool;
                                steep = absDy > absDx;
                                if (steep) {
                                    n37 = y;
                                    n38 = x;
                                    n39 = y2;
                                    n40 = x2;
                                }
                                if (n39 < n37) {
                                    var n45: Int;
                                    n45 = n37;
                                    n37 = n39;
                                    n39 = n45;
                                    var n46: Int;
                                    n46 = n38;
                                    n38 = n40;
                                    n40 = n46;
                                }
                                var diff: Int;
                                diff = n39 - n37;
                                var diff2: Int;
                                diff2 = n40 - n38;
                                var absDiff2: Int;
                                var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
                                absDiff2 = Math.floor(absDiff);
                                var n51: Int;
                                n51 = Math.floor(diff / 2.0);
                                var n52: Int;
                                n52 = n38;
                                var n53: Int;
                                n53 = (n38 < n40 ? 1 : -1);
                                var flag16: Bool;
                                flag16 = true;
                                if (steep) {
                                    for (i3 in n37...n39 + 1) {
                                        var isPositionEmpty3: Bool;
                                        isPositionEmpty3 = isPositionEmpty(n52, i3);
                                        if (!isPositionEmpty3) {
                                            flag16 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n51 - absDiff2;
                                        n51 = diff2;
                                        if (diff2 < 0) {
                                            n52 += n53;
                                            n51 += diff;
                                        }
                                    }
                                } else {
                                    for (i4 in n37...n39 + 1) {
                                        var isPositionEmpty4: Bool;
                                        isPositionEmpty4 = isPositionEmpty(i4, n52);
                                        if (!isPositionEmpty4) {
                                            flag16 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n51 - absDiff2;
                                        n51 = diff2;
                                        if (diff2 < 0) {
                                            n52 += n53;
                                            n51 += diff;
                                        }
                                    }
                                }
                                flag2 = flag16;
                            } else {
                                flag2 = false;
                            }
                        }
                    }
                } else {
                    flag2 = false;
                }
                var flag17: Bool;
                if (flag2) {
                    var is3: Bool;
                    is3 = Std.is(e, en.inter.Door);
                    var flag18: Bool;
                    if (!is3 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        flag18 = false;
                    } else {
                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                        var eCx7: Int;
                        eCx7 = e.cx;
                        var eCy7: Int;
                        eCy7 = e.cy;
                        if (eCx7 >= 0 && eCx7 < levelMap10.wid && eCy7 >= 0 && eCy7 < levelMap10.hei) {
                            var wid12: Int;
                            wid12 = levelMap10.wid;
                            flag18 = levelMap10.collisions[eCx7 + eCy7 * levelMap10.wid] & 1 != 0;
                        } else {
                            flag18 = true;
                        }
                    }
                    if (flag18) {
                        var eCx8: Int;
                        eCx8 = e.cx;
                        var leftECx: Int;
                        leftECx = e.cx - 1;
                        var eCy8: Int;
                        eCy8 = e.cy;
                        flag17 = super.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var n57: Int;
                        n57 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var value10: Float;
                        value10 = (cy5 + this.yr) * 24.0;
                        var hei4: Float;
                        hei4 = this.hei;
                        var y: Int;
                        y = Std.int((value10 - this.hei * 0.5) / 24.0);
                        var eCx9: Int;
                        eCx9 = e.cx;
                        var eCx10: Float;
                        eCx10 = e.cx;
                        var eXr3: Float;
                        eXr3 = e.xr;
                        var n59: Int;
                        n59 = Std.int((eCx10 + e.xr) * 24.0 / 24.0);
                        var eCy9: Int;
                        eCy9 = e.cy;
                        var eCy10: Float;
                        eCy10 = e.cy;
                        var eYr3: Float;
                        eYr3 = e.yr;
                        var value11: Float;
                        value11 = (eCy10 + e.yr) * 24.0;
                        var eHei3: Float;
                        eHei3 = e.hei;
                        var y2: Int;
                        y2 = Std.int((value11 - e.hei * 0.5) / 24.0);
                        if (omitted != null) {
                            var n61: Int;
                            n61 = n57;
                            var n62: Int;
                            n62 = y;
                            var n63: Int;
                            n63 = n59;
                            var n64: Int;
                            n64 = y2;
                            var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap12: LevelMap;
                            var collisions: Array<Int>;
                            var wid28: Int;
                            var n65: Int;
                            var collision: Int;
                            var flag19: Bool;
                            if (n57 >= 0 && n57 < levelMap11.wid && y >= 0 && y < levelMap11.hei) {
                                var flag21: Bool;
                                if (n57 >= 0 && n57 < levelMap11.wid && y >= 0 && y < levelMap11.hei) {
                                    var wid13: Int;
                                    wid13 = levelMap11.wid;
                                    flag21 = levelMap11.collisions[n57 + y * levelMap11.wid] & 1 != 0;
                                } else {
                                    flag21 = true;
                                }
                                if (flag21) {
                                    var wid14: Int;
                                    wid14 = levelMap11.wid;
                                    if (levelMap11.collisions[n57 + y * levelMap11.wid] & 4 == 0) {
                                        if (this._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = this._level.map;
                                        }
                                        if (n57 >= 0 && n57 < levelMap12.wid && y >= 0 && y < levelMap12.hei) {
                                            collisions = cast levelMap12.collisions;
                                            wid28 = levelMap12.wid;
                                            n65 = n57 + y * wid28;
                                            collision = collisions[n65];
                                            if (collision & 8 != 0) {
                                                if (levelMap12.hasColl(n57, y + 1)) {
                                                    flag19 = n57 >= 0 && n57 < levelMap12.wid && y - 1 >= 0 && y - 1 < levelMap12.hei && levelMap12.collisions[n57 + (y - 1) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag19 = true;
                                                }
                                            } else {
                                                flag19 = false;
                                            }
                                        } else {
                                            flag19 = false;
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                } else {
                                    flag19 = true;
                                }
                            } else {
                                if (this._level == null) {
                                    levelMap12 = null;
                                } else {
                                    levelMap12 = this._level.map;
                                }
                                if (n57 >= 0 && n57 < levelMap12.wid && y >= 0 && y < levelMap12.hei) {
                                    collisions = cast levelMap12.collisions;
                                    wid28 = levelMap12.wid;
                                    n65 = n57 + y * wid28;
                                    collision = collisions[n65];
                                    if (collision & 8 != 0) {
                                        if (levelMap12.hasColl(n57, y + 1)) {
                                            flag19 = n57 >= 0 && n57 < levelMap12.wid && y - 1 >= 0 && y - 1 < levelMap12.hei && levelMap12.collisions[n57 + (y - 1) * levelMap12.wid] & 512 != 0;
                                        } else {
                                            flag19 = true;
                                        }
                                    } else {
                                        flag19 = false;
                                    }
                                } else {
                                    flag19 = false;
                                }
                            }
                            var flag22: Bool;
                            if (!flag19) {
                                var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                var n66: Int;
                                n66 = cast(null, Int);
                                var wid15: Int;
                                wid15 = levelMap13.wid;
                                var cellIdx: Int;
                                cellIdx = n57 + y * levelMap13.wid;
                                if (cellIdx >= levelMap13.fastSpots.length) {
                                    flag22 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap13.fastSpots;
                                    var fastSpot5: SpotFlags;
                                    fastSpot5 = levelMap13.fastSpots[cellIdx];
                                    if (fastSpot5 != null && (n66 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << n66 != 0) { flag22 = true; } else { flag22 = false; }
                                }
                            } else {
                                flag22 = true;
                            }
                            var flag24: Bool;
                            if (flag22) {
                                var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                                var levelMap15: LevelMap;
                                var collisions2: Array<Int>;
                                var wid29: Int;
                                var n68: Int;
                                var collision2: Int;
                                var flag25: Bool;
                                if (n59 >= 0 && n59 < levelMap14.wid && y2 >= 0 && y2 < levelMap14.hei) {
                                    var flag26: Bool;
                                    if (n59 >= 0 && n59 < levelMap14.wid && y2 >= 0 && y2 < levelMap14.hei) {
                                        var wid16: Int;
                                        wid16 = levelMap14.wid;
                                        flag26 = levelMap14.collisions[n59 + y2 * levelMap14.wid] & 1 != 0;
                                    } else {
                                        flag26 = true;
                                    }
                                    if (flag26) {
                                        var wid17: Int;
                                        wid17 = levelMap14.wid;
                                        if (levelMap14.collisions[n59 + y2 * levelMap14.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                levelMap15 = null;
                                            } else {
                                                levelMap15 = this._level.map;
                                            }
                                            if (n59 >= 0 && n59 < levelMap15.wid && y2 >= 0 && y2 < levelMap15.hei) {
                                                collisions2 = cast levelMap15.collisions;
                                                wid29 = levelMap15.wid;
                                                n68 = n59 + y2 * wid29;
                                                collision2 = collisions2[n68];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap15.hasColl(n59, y2 + 1)) {
                                                        flag25 = n59 >= 0 && n59 < levelMap15.wid && y2 - 1 >= 0 && y2 - 1 < levelMap15.hei && levelMap15.collisions[n59 + (y2 - 1) * levelMap15.wid] & 512 != 0;
                                                    } else {
                                                        flag25 = true;
                                                    }
                                                } else {
                                                    flag25 = false;
                                                }
                                            } else {
                                                flag25 = false;
                                            }
                                        } else {
                                            flag25 = true;
                                        }
                                    } else {
                                        flag25 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        levelMap15 = null;
                                    } else {
                                        levelMap15 = this._level.map;
                                    }
                                    if (n59 >= 0 && n59 < levelMap15.wid && y2 >= 0 && y2 < levelMap15.hei) {
                                        collisions2 = cast levelMap15.collisions;
                                        wid29 = levelMap15.wid;
                                        n68 = n59 + y2 * wid29;
                                        collision2 = collisions2[n68];
                                        if (collision2 & 8 != 0) {
                                            if (levelMap15.hasColl(n59, y2 + 1)) {
                                                flag25 = n59 >= 0 && n59 < levelMap15.wid && y2 - 1 >= 0 && y2 - 1 < levelMap15.hei && levelMap15.collisions[n59 + (y2 - 1) * levelMap15.wid] & 512 != 0;
                                            } else {
                                                flag25 = true;
                                            }
                                        } else {
                                            flag25 = false;
                                        }
                                    } else {
                                        flag25 = false;
                                    }
                                }
                                var flag27: Bool;
                                if (!flag25) {
                                    var levelMap16: LevelMap = (this._level == null ? null : this._level.map);
                                    var n69: Int;
                                    n69 = cast(null, Int);
                                    var wid18: Int;
                                    wid18 = levelMap16.wid;
                                    var cellIdx: Int;
                                    cellIdx = n59 + y2 * levelMap16.wid;
                                    if (cellIdx >= levelMap16.fastSpots.length) {
                                        flag27 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap16.fastSpots;
                                        var fastSpot6: SpotFlags;
                                        fastSpot6 = levelMap16.fastSpots[cellIdx];
                                        if (fastSpot6 != null && (n69 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << n69 != 0) { flag27 = true; } else { flag27 = false; }
                                    }
                                } else {
                                    flag27 = true;
                                }
                                flag24 = !flag27;
                            } else {
                                flag24 = true;
                            }
                            if (flag24) {
                                flag17 = false;
                            } else {
                                var dy: Int;
                                dy = y2 - y;
                                var diff: Int;
                                diff = n59 - n57;
                                var absDy: Int;
                                absDy = (dy < 0 ? -dy : dy);
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var flag28: Bool;
                                flag28 = absDy > absDiff;
                                if (flag28) {
                                    n61 = y;
                                    n62 = n57;
                                    n63 = y2;
                                    n64 = n59;
                                }
                                if (n63 < n61) {
                                    var n75: Int;
                                    n75 = n61;
                                    n61 = n63;
                                    n63 = n75;
                                    var n76: Int;
                                    n76 = n62;
                                    n62 = n64;
                                    n64 = n76;
                                }
                                var diff2: Int;
                                diff2 = n63 - n61;
                                var diff3: Int;
                                diff3 = n64 - n62;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n81: Int;
                                n81 = Math.floor(diff2 / 2.0);
                                var n82: Int;
                                n82 = n62;
                                var n83: Int;
                                n83 = (n62 < n64 ? 1 : -1);
                                var flag29: Bool;
                                flag29 = true;
                                if (flag28) {
                                    for (i5 in n61...n63 + 1) {
                                        var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap18: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid30: Int;
                                        var n84: Int;
                                        var collision3: Int;
                                        var flag20: Bool;
                                        if (n82 >= 0 && n82 < levelMap17.wid && i5 >= 0 && i5 < levelMap17.hei) {
                                            var flag30: Bool;
                                            if (n82 >= 0 && n82 < levelMap17.wid && i5 >= 0 && i5 < levelMap17.hei) {
                                                var wid19: Int;
                                                wid19 = levelMap17.wid;
                                                flag30 = levelMap17.collisions[n82 + i5 * levelMap17.wid] & 1 != 0;
                                            } else {
                                                flag30 = true;
                                            }
                                            if (flag30) {
                                                var wid20: Int;
                                                wid20 = levelMap17.wid;
                                                if (levelMap17.collisions[n82 + i5 * levelMap17.wid] & 4 == 0) {
                                                    if (this._level == null) {
                                                        levelMap18 = null;
                                                    } else {
                                                        levelMap18 = this._level.map;
                                                    }
                                                    if (n82 >= 0 && n82 < levelMap18.wid && i5 >= 0 && i5 < levelMap18.hei) {
                                                        collisions3 = cast levelMap18.collisions;
                                                        wid30 = levelMap18.wid;
                                                        n84 = n82 + i5 * wid30;
                                                        collision3 = collisions3[n84];
                                                        if (collision3 & 8 != 0) {
                                                            if (levelMap18.hasColl(n82, i5 + 1)) {
                                                                flag20 = n82 >= 0 && n82 < levelMap18.wid && i5 - 1 >= 0 && i5 - 1 < levelMap18.hei && levelMap18.collisions[n82 + (i5 - 1) * levelMap18.wid] & 512 != 0;
                                                            } else {
                                                                flag20 = true;
                                                            }
                                                        } else {
                                                            flag20 = false;
                                                        }
                                                    } else {
                                                        flag20 = false;
                                                    }
                                                } else {
                                                    flag20 = true;
                                                }
                                            } else {
                                                flag20 = true;
                                            }
                                        } else {
                                            if (this._level == null) {
                                                levelMap18 = null;
                                            } else {
                                                levelMap18 = this._level.map;
                                            }
                                            if (n82 >= 0 && n82 < levelMap18.wid && i5 >= 0 && i5 < levelMap18.hei) {
                                                collisions3 = cast levelMap18.collisions;
                                                wid30 = levelMap18.wid;
                                                n84 = n82 + i5 * wid30;
                                                collision3 = collisions3[n84];
                                                if (collision3 & 8 != 0) {
                                                    if (levelMap18.hasColl(n82, i5 + 1)) {
                                                        flag20 = n82 >= 0 && n82 < levelMap18.wid && i5 - 1 >= 0 && i5 - 1 < levelMap18.hei && levelMap18.collisions[n82 + (i5 - 1) * levelMap18.wid] & 512 != 0;
                                                    } else {
                                                        flag20 = true;
                                                    }
                                                } else {
                                                    flag20 = false;
                                                }
                                            } else {
                                                flag20 = false;
                                            }
                                        }
                                        var flag23: Bool;
                                        if (!flag20) {
                                            var levelMap19: LevelMap = (this._level == null ? null : this._level.map);
                                            var n85: Int;
                                            n85 = cast(null, Int);
                                            var wid21: Int;
                                            wid21 = levelMap19.wid;
                                            var cellIdx: Int;
                                            cellIdx = n82 + i5 * levelMap19.wid;
                                            if (cellIdx >= levelMap19.fastSpots.length) {
                                                flag23 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap19.fastSpots;
                                                var fastSpot7: SpotFlags;
                                                fastSpot7 = levelMap19.fastSpots[cellIdx];
                                                if (fastSpot7 != null && (n85 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << n85 != 0) { flag23 = true; } else { flag23 = false; }
                                            }
                                        } else {
                                            flag23 = true;
                                        }
                                        if (!flag23) {
                                            flag29 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n81 - absDiff3;
                                        n81 = diff;
                                        if (diff < 0) {
                                            n82 += n83;
                                            n81 += diff2;
                                        }
                                    }
                                } else {
                                    for (i6 in n61...n63 + 1) {
                                        var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap21: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid31: Int;
                                        var n88: Int;
                                        var collision4: Int;
                                        var flag31: Bool;
                                        if (i6 >= 0 && i6 < levelMap20.wid && n82 >= 0 && n82 < levelMap20.hei) {
                                            var flag32: Bool;
                                            if (i6 >= 0 && i6 < levelMap20.wid && n82 >= 0 && n82 < levelMap20.hei) {
                                                var wid22: Int;
                                                wid22 = levelMap20.wid;
                                                flag32 = levelMap20.collisions[i6 + n82 * levelMap20.wid] & 1 != 0;
                                            } else {
                                                flag32 = true;
                                            }
                                            if (flag32) {
                                                var wid23: Int;
                                                wid23 = levelMap20.wid;
                                                if (levelMap20.collisions[i6 + n82 * levelMap20.wid] & 4 == 0) {
                                                    if (this._level == null) {
                                                        levelMap21 = null;
                                                    } else {
                                                        levelMap21 = this._level.map;
                                                    }
                                                    if (i6 >= 0 && i6 < levelMap21.wid && n82 >= 0 && n82 < levelMap21.hei) {
                                                        collisions4 = cast levelMap21.collisions;
                                                        wid31 = levelMap21.wid;
                                                        n88 = i6 + n82 * wid31;
                                                        collision4 = collisions4[n88];
                                                        if (collision4 & 8 != 0) {
                                                            if (levelMap21.hasColl(i6, n82 + 1)) {
                                                                flag31 = i6 >= 0 && i6 < levelMap21.wid && n82 - 1 >= 0 && n82 - 1 < levelMap21.hei && levelMap21.collisions[i6 + (n82 - 1) * levelMap21.wid] & 512 != 0;
                                                            } else {
                                                                flag31 = true;
                                                            }
                                                        } else {
                                                            flag31 = false;
                                                        }
                                                    } else {
                                                        flag31 = false;
                                                    }
                                                } else {
                                                    flag31 = true;
                                                }
                                            } else {
                                                flag31 = true;
                                            }
                                        } else {
                                            if (this._level == null) {
                                                levelMap21 = null;
                                            } else {
                                                levelMap21 = this._level.map;
                                            }
                                            if (i6 >= 0 && i6 < levelMap21.wid && n82 >= 0 && n82 < levelMap21.hei) {
                                                collisions4 = cast levelMap21.collisions;
                                                wid31 = levelMap21.wid;
                                                n88 = i6 + n82 * wid31;
                                                collision4 = collisions4[n88];
                                                if (collision4 & 8 != 0) {
                                                    if (levelMap21.hasColl(i6, n82 + 1)) {
                                                        flag31 = i6 >= 0 && i6 < levelMap21.wid && n82 - 1 >= 0 && n82 - 1 < levelMap21.hei && levelMap21.collisions[i6 + (n82 - 1) * levelMap21.wid] & 512 != 0;
                                                    } else {
                                                        flag31 = true;
                                                    }
                                                } else {
                                                    flag31 = false;
                                                }
                                            } else {
                                                flag31 = false;
                                            }
                                        }
                                        var flag33: Bool;
                                        if (!flag31) {
                                            var levelMap22: LevelMap = (this._level == null ? null : this._level.map);
                                            var n89: Int;
                                            n89 = cast(null, Int);
                                            var wid24: Int;
                                            wid24 = levelMap22.wid;
                                            var cellIdx: Int;
                                            cellIdx = i6 + n82 * levelMap22.wid;
                                            if (cellIdx >= levelMap22.fastSpots.length) {
                                                flag33 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap22.fastSpots;
                                                var fastSpot8: SpotFlags;
                                                fastSpot8 = levelMap22.fastSpots[cellIdx];
                                                if (fastSpot8 != null && (n89 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << n89 != 0) { flag33 = true; } else { flag33 = false; }
                                            }
                                        } else {
                                            flag33 = true;
                                        }
                                        if (!flag33) {
                                            flag29 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n81 - absDiff3;
                                        n81 = diff;
                                        if (diff < 0) {
                                            n82 += n83;
                                            n81 += diff2;
                                        }
                                    }
                                }
                                flag17 = flag29;
                            }
                        } else {
                            var n92: Int;
                            n92 = n57;
                            var n93: Int;
                            n93 = y;
                            var n94: Int;
                            n94 = n59;
                            var n95: Int;
                            n95 = y2;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                            if (isPositionEmptyWithoutOneWay(n57, y) && isPositionEmptyWithoutOneWay(n59, y2)) {
                                var dy: Int;
                                dy = y2 - y;
                                var diff: Int;
                                diff = n59 - n57;
                                var absDy: Int;
                                absDy = (dy < 0 ? -dy : dy);
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var flag34: Bool;
                                flag34 = absDy > absDiff;
                                if (flag34) {
                                    n92 = y;
                                    n93 = n57;
                                    n94 = y2;
                                    n95 = n59;
                                }
                                if (n94 < n92) {
                                    var n100: Int;
                                    n100 = n92;
                                    n92 = n94;
                                    n94 = n100;
                                    var n101: Int;
                                    n101 = n93;
                                    n93 = n95;
                                    n95 = n101;
                                }
                                var diff2: Int;
                                diff2 = n94 - n92;
                                var diff3: Int;
                                diff3 = n95 - n93;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n106: Int;
                                n106 = Math.floor(diff2 / 2.0);
                                var n107: Int;
                                n107 = n93;
                                var n108: Int;
                                n108 = (n93 < n95 ? 1 : -1);
                                var flag35: Bool;
                                flag35 = true;
                                if (flag34) {
                                    for (i7 in n92...n94 + 1) {
                                        var isPositionEmptyWithoutOneWay3: Bool;
                                        isPositionEmptyWithoutOneWay3 = isPositionEmptyWithoutOneWay(n107, i7);
                                        if (!isPositionEmptyWithoutOneWay3) {
                                            flag35 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n106 - absDiff3;
                                        n106 = diff;
                                        if (diff < 0) {
                                            n107 += n108;
                                            n106 += diff2;
                                        }
                                    }
                                } else {
                                    for (i8 in n92...n94 + 1) {
                                        var isPositionEmptyWithoutOneWay4: Bool;
                                        isPositionEmptyWithoutOneWay4 = isPositionEmptyWithoutOneWay(i8, n107);
                                        if (!isPositionEmptyWithoutOneWay4) {
                                            flag35 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n106 - absDiff3;
                                        n106 = diff;
                                        if (diff < 0) {
                                            n107 += n108;
                                            n106 += diff2;
                                        }
                                    }
                                }
                                flag17 = flag35;
                            } else {
                                flag17 = false;
                            }
                        }
                    }
                } else {
                    flag17 = false;
                }
                if (flag17 && (this.hasChargedOnce || !e.cd.has("chargedByAdeleScytheGhost"))) {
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
        var list: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        for (point in this.parent.get_pf().getPoints()) {
            list.push({ x: point.cx, y: point.cy });
        }
        var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper(list);
        dh.score(function(element1) {
            var pad: Int = 100;
            var viewport: Viewport = this._level.viewport;
            var value: Float = element1.x * 24 - viewport.x;
            var flag: Bool;
            if ((value < 0.0 ? -value : value) <= ((viewport.wid >> 1) + pad : Float)) {
                var value2: Float = element1.y * 24 - viewport.y;
                flag = (value2 < 0.0 ? -value2 : value2) <= ((viewport.hei >> 1) + pad : Float);
            } else {
                flag = false;
            }
            return flag ? 500.0 : 0.0;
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
}
