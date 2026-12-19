// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import level.LevelAudio.Event;
class MedusaHeadBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [42607, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(MedusaHeadBullet);

    public var weapon: tool.Cooldown.Weapon;
    public var weaponMedusaHead: tool.weap.MedusaHead;
    public var atkAoe: tool.atk.AttackData;
    public var owner: Entity;
    public var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var aoeSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
    public var hasReachedMaxDist: Bool;
    public var fakeOriginX: Float;
    public var fakeOriginY: Float;
    public var storedCoveredDist: Float;
    public var baseDx: Float;
    public var isMoving: Bool;
    public var DEATH_FX_DURATION: Float;
    public var DEATH_FX_DURATION_BEFORE_INVISIBLE: Float;
    public var DEATH_FX_DISAPPEAR_TWEEN_DURATION: Float;
    public var DEATH_FX_COLOR_1: Int;
    public var DEATH_FX_COLOR_2: Int;

    public function new(weapon: tool.Cooldown.Weapon, atkRoll: tool.atk.AttackData, atkAoe: tool.atk.AttackData) {
        this.DEATH_FX_COLOR_2 = 16723712;
        this.DEATH_FX_COLOR_1 = 16777215;
        this.DEATH_FX_DISAPPEAR_TWEEN_DURATION = 0.1;
        this.DEATH_FX_DURATION_BEFORE_INVISIBLE = 0.1;
        this.DEATH_FX_DURATION = 1.0;
        this.isMoving = true;
        this.weapon = weapon;
        this.weaponMedusaHead = Std.downcast(weapon, tool.weap.MedusaHead);
        this.atkAoe = atkAoe;
        this.owner = weapon.owner;
        this.itemInf = weapon.itemInf;
        this.aoeSkillInf = weapon.wInfos.strikeChain[1];
        super(this.owner, atkRoll, cast(this.itemInf.props.ang, Float), this.itemInf.props.speed, null);
        this.radius = cast(this.itemInf.props.size, Float) * 24.0;
        this.baseDx = this.dx;
        this.hitFrequency = cast(weapon.get_curSkillInf().props.tick, Float);
        this.hei = 12.0;
        var var49: Int = (this.owner.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var49) {
            this.onDirChange(var49);
        }
        this.dir = var49;
        this.dx *= this.dir;
        this.collisionMode = CollisionMode.Normal;
        this.ignoreOneWays = true;
        this.autoSetDir = false;
        this.switchToMagicOnPierce = false;
        this.useRectHitbox = true;
        this.pierceCount += 99999;
        this.maxDist = cast(this.itemInf.props.range, Float) * 24.0;
        super.enableDefaultGravity(null);
        this.isHeavy = true;
    }

    public override function initOrigin(x: Float, y: Float): Void {
        var var6: LevelMap;
        var var21: Bool;
        var var135: Bool;
        var var13: LevelMap;
        var var150: LevelMap;
        var var189: Bool;
        var var20: Bool;
        var var31: Bool;
        var var33: Bool;
        var var261: Bool;
        var var29: LevelMap;
        super.initOrigin(x, y);
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 >= 0 && cx2 < var6.wid && cy2 >= 0 && cy2 < var6.hei && var6.collisions[cx2 + cy2 * var6.wid] & 512 != 0) {
            var var17: Bool = cx2 >= 0 && cx2 < var6.wid && cy2 >= 0 && cy2 < var6.hei && var6.collisions[cx2 + cy2 * var6.wid] & 512 != 0;
            var var18: Bool = cx2 >= 0 && cx2 < var6.wid && cy2 + 1 >= 0 && cy2 + 1 < var6.hei && var6.collisions[cx2 + (cy2 + 1) * var6.wid] & 8 != 0;
            if (var17) {
                if (var6.collisions[cx2 + cy2 * var6.wid] & 1024 != 0) {
                    var21 = cx2 - 1 >= 0 && cx2 - 1 < var6.wid && cy2 >= 0 && cy2 < var6.hei && var6.collisions[cx2 - 1 + cy2 * var6.wid] & 8 != 0;
                } else {
                    var21 = cx2 + 1 >= 0 && cx2 + 1 < var6.wid && cy2 >= 0 && cy2 < var6.hei && var6.collisions[cx2 + 1 + cy2 * var6.wid] & 8 != 0;
                }
            } else {
                var21 = false;
            }
            var var23: Bool = var17 && (var18 || var21);
            var135 = !var23;
        } else {
            var135 = false;
        }
        if (var135) {
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            this.yr = var13.getGroundYr(this.cx, this.cy, this.xr, cast 0);
            super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        } else {
            if (this._level == null) {
                var150 = null;
            } else {
                var150 = this._level.map;
            }
            var cx3: Int = this.cx;
            var var155: Int = this.cy - 1;
            if (cx3 >= 0 && cx3 < var150.wid && var155 >= 0 && var155 < var150.hei && var150.collisions[cx3 + var155 * var150.wid] & 512 != 0) {
                var189 = cx3 >= 0 && cx3 < var150.wid && var155 >= 0 && var155 < var150.hei && var150.collisions[cx3 + var155 * var150.wid] & 512 != 0;
                var20 = cx3 >= 0 && cx3 < var150.wid && var155 + 1 >= 0 && var155 + 1 < var150.hei && var150.collisions[cx3 + (var155 + 1) * var150.wid] & 8 != 0;
                if (var189) {
                    if (var150.collisions[cx3 + var155 * var150.wid] & 1024 != 0) {
                        var31 = cx3 - 1 >= 0 && cx3 - 1 < var150.wid && var155 >= 0 && var155 < var150.hei && var150.collisions[cx3 - 1 + var155 * var150.wid] & 8 != 0;
                    } else {
                        var31 = cx3 + 1 >= 0 && cx3 + 1 < var150.wid && var155 >= 0 && var155 < var150.hei && var150.collisions[cx3 + 1 + var155 * var150.wid] & 8 != 0;
                    }
                } else {
                    var31 = false;
                }
                var33 = var189 && (var20 || var31);
                var261 = !var33;
            } else {
                var261 = false;
            }
            if (var261) {
                this.cy--;
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                this.yr = var29.getGroundYr(this.cx, this.cy, this.xr, cast 0);
                super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.fakeOriginX = this.ox;
        this.fakeOriginY = this.oy;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_pirate_balls_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.volume = 0.0;
        e.holdWhile(function(): Bool {
        if (this.life > 0 && !this.destroyed && !this.destroyed) {
            return this.isMoving;
        }
        return false;
    }, true, 0.1, function(chan: hxd.snd.Channel) {
        var var4: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        if (this._level != null) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                arg0Cx = this.cx;
                var30 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[arg0Cx + var30 * var28.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var10 = null;
                    } else {
                        var10 = this._level.map;
                    }
                    groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var20 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var20 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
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
        var target: Float = (var20 ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/MedusaHead.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/MedusaHead0_n.png", hxd.res.Image) : hxd.res.Image)));
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = 0.0;
        this.spr.get_anim().play("AtkMedusaSpinning", null, null).loop(null);
    }

    public override function setSpriteTransform(): Void {
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX) * this.dir;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.frict < 1.0 && this.isMoving) {
            var lerpVal: Float = Math.abs(this.dx) / this.baseDx;
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = lerpVal;
            }
        }
    }

    public override function getCoveredDistSqr(): Float {
        var var11: Float = (this.cx + this.xr) * 24.0;
        var var19: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var fakeOriginX2: Float = this.fakeOriginX;
        var fakeOriginY2: Float = this.fakeOriginY;
        return (var11 - fakeOriginX2) * (var11 - fakeOriginX2) + (var19 - fakeOriginY2) * (var19 - fakeOriginY2) + this.storedCoveredDist;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        if (!this.isMoving) {
            return;
        }
        if (this.weapon.item.hasAffix("UnstableHead")) {
            var bumpDir: Int;
            if (e == null) {
                bumpDir = this.dir;
            } else {
                bumpDir = ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
            }
            e.bump(bumpDir * cast(this.aoeSkillInf.props.bump, Float), -cast(this.aoeSkillInf.props.bump, Float) * 0.8, null);
        }
        this._level.viewport.shakeS(0.5, 0.5, 0.2);
        super.onTouchValidTarget(e);
    }

    public override function onTouchGround(): Void {
        this.dy = this.bdy = 0.0;
        var curFallHeight: Float = super.getCurFallHeight();
        var heightMul: Float = 1.0 + (curFallHeight < 0.0 ? 0.0 : (curFallHeight > 1.5 ? 1.5 : curFallHeight));
        this._level.viewport.shakeS(0.2 * heightMul, 0.6 * heightMul, 0.2 * heightMul);
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 9.600000000000001 * heightMul, 3355443, null, null);
    }

    public override function onTouchWall(wDir: Int): Void {
        var var14: Int = (-wDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var14) {
            this.onDirChange(var14);
        }
        this.dir = var14;
        var dx2: Float = this.dx;
        this.dx = (dx2 < 0.0 ? -dx2 : dx2) * this.dir;
        this.storedCoveredDist = this.getCoveredDistSqr();
        this.fakeOriginX = (this.cx + this.xr) * 24.0;
        this.fakeOriginY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -wDir, 1118481);
        this._level.viewport.shakeS(0.7, 0.3, 0.2);
    }

    public override function onHitWall(): Void {
        var self: MedusaHeadBullet = this;
        var var7: Int = (self.dir * -1 >= 0 ? 1 : -1);
        if (self.onDirChange != null && self.dir != var7) {
            self.onDirChange(var7);
        }
        self.dir = var7;
    }

    public override function reachMaxDist(): Void {
        if (!this.hasReachedMaxDist) {
            this.hasReachedMaxDist = true;
            this.frict = cast(this.itemInf.props.frict, Float);
            this.delayer.addS(null, this.trigger, cast(this.itemInf.props.duration, Float));
        }
    }

    public function forceTrigger(): Void {
        if (this.isMoving && !this.destroyed) {
            this.delayer.cancelEverything();
            this.trigger();
            return;
        }
    }

    public function trigger(): Void {
        var owner2: Entity = this.owner;
        if (owner2.life <= 0 || owner2.destroyed) {
            return;
        }
        this.delayer.addS(null, this.startVanish, cast(this.itemInf.props.duration2, Float));
        this.frict = 0.0;
        this.isMoving = false;
        var play2: AnimManager = this.spr.get_anim().play("AtkMedusaPetrification", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
        play2.stopOnLastFrame();
        var areaRadius: Float = 0.5 * this.aoeSkillInf.area.width * 24.0;
        var aoeArea: tool.Area = new tool.Area(areaRadius, null);
        aoeArea.setRelativePos(this, 0.0, 0.0);
        this._level.fx.kickShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, areaRadius, 12231073);
        this._level.viewport.shakeS(1.2, 1.2, 0.2);
        var var99: Null<Float> = 0.1;
        var var35: Null<Float> = 0.05;
        if (var35 == null) {
            var35 = 0.1;
        }
        if (var99 == null) {
            var99 = 0.35;
        }
        this._level.fx.customMask(12231073, cast(var99, Float), 0.04, cast(var35, Float), cast(var35, Float) * 1.5, null);
        Boot.ME.slowMo(0.05, 0.0, true, null);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12231073, 600.0, 2.2, 1.0, null);
        this.atkAoe.onHit = function(b: Entity, e: Entity) {
        var bumpDir: Int;
        if (!this.atkAoe.isSuccess()) {
            return;
        }
        if (e == null) {
            bumpDir = this.dir;
        } else {
            bumpDir = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        e.bump(bumpDir * cast(this.aoeSkillInf.props.bump, Float), -cast(this.aoeSkillInf.props.bump, Float) * 0.75, null);
    };
        this._level.lAudio.playEventAt(hxd.Res.load(this.aoeSkillInf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var owner3: Entity = this.owner;
        var var50: tool.Team.TeamMobIterator;
        if (owner3._team == null) {
            var50 = null;
        } else {
            var var163: tool.Team = owner3._team;
            var50 = var163.opponentMobsIterator.reset(var163);
        }
        while (var50.team.opposingTeams != null) {
            if (var50.teamIdx >= var50.team.opposingTeams.length) {
                break;
            }
            if (var50.team.opposingTeams[var50.teamIdx] != null) {
                if (var50.memberIdx >= var50.team.opposingTeams[var50.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = var50.next();
                var var191: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (aoeArea.isCircle) {
                            var var194: Float;
                            if (aoeArea.relativeTo == null) {
                                var194 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo: Entity;
                                aoeAreaRelativeTo = aoeArea.relativeTo;
                                var194 = (aoeAreaRelativeTo.cx + aoeAreaRelativeTo.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var var56: Bool;
                            if (var194 >= (e.cx + e.xr) * 24.0 - e.radius - aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var225: Float;
                                if (aoeArea.relativeTo == null) {
                                    var225 = aoeArea.x;
                                } else {
                                    var aoeAreaRelativeTo2: Entity;
                                    aoeAreaRelativeTo2 = aoeArea.relativeTo;
                                    var225 = (aoeAreaRelativeTo2.cx + aoeAreaRelativeTo2.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                                }
                                var56 = var225 < (e.cx + e.xr) * 24.0 + e.radius + aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var56 = false;
                            }
                            var var58: Bool;
                            if (var56) {
                                var var256: Float;
                                if (aoeArea.relativeTo == null) {
                                    var256 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo3: Entity;
                                        aoeAreaRelativeTo3 = aoeArea.relativeTo;
                                        var256 = (aoeAreaRelativeTo3.cy + aoeAreaRelativeTo3.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo4: Entity;
                                        aoeAreaRelativeTo4 = aoeArea.relativeTo;
                                        var256 = (aoeAreaRelativeTo4.cy + aoeAreaRelativeTo4.yr) * 24.0 - aoeAreaRelativeTo4.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                var58 = var256 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var58 = false;
                            }
                            if (var58) {
                                var var316: Float;
                                if (aoeArea.relativeTo == null) {
                                    var316 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo5: Entity;
                                        aoeAreaRelativeTo5 = aoeArea.relativeTo;
                                        var316 = (aoeAreaRelativeTo5.cy + aoeAreaRelativeTo5.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo6: Entity;
                                        aoeAreaRelativeTo6 = aoeArea.relativeTo;
                                        var316 = (aoeAreaRelativeTo6.cy + aoeAreaRelativeTo6.yr) * 24.0 - aoeAreaRelativeTo6.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                var191 = var316 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + aoeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var191 = false;
                            }
                        } else {
                            var var378: Float;
                            if (aoeArea.relativeTo == null) {
                                var378 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo7: Entity;
                                aoeAreaRelativeTo7 = aoeArea.relativeTo;
                                var378 = (aoeAreaRelativeTo7.cx + aoeAreaRelativeTo7.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var var429: Bool;
                            if (var378 >= (e.cx + e.xr) * 24.0 - e.radius - aoeArea.widPx * 0.5) {
                                var var404: Float;
                                if (aoeArea.relativeTo == null) {
                                    var404 = aoeArea.x;
                                } else {
                                    var aoeAreaRelativeTo8: Entity;
                                    aoeAreaRelativeTo8 = aoeArea.relativeTo;
                                    var404 = (aoeAreaRelativeTo8.cx + aoeAreaRelativeTo8.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                                }
                                var429 = var404 < (e.cx + e.xr) * 24.0 + e.radius + aoeArea.widPx * 0.5;
                            } else {
                                var429 = false;
                            }
                            var var484: Bool;
                            if (var429) {
                                var var431: Float;
                                if (aoeArea.relativeTo == null) {
                                    var431 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo9: Entity;
                                        aoeAreaRelativeTo9 = aoeArea.relativeTo;
                                        var431 = (aoeAreaRelativeTo9.cy + aoeAreaRelativeTo9.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo10: Entity;
                                        aoeAreaRelativeTo10 = aoeArea.relativeTo;
                                        var431 = (aoeAreaRelativeTo10.cy + aoeAreaRelativeTo10.yr) * 24.0 - aoeAreaRelativeTo10.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                var484 = var431 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - aoeArea.heiPx * 0.5;
                            } else {
                                var484 = false;
                            }
                            if (var484) {
                                var var486: Float;
                                if (aoeArea.relativeTo == null) {
                                    var486 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo11: Entity;
                                        aoeAreaRelativeTo11 = aoeArea.relativeTo;
                                        var486 = (aoeAreaRelativeTo11.cy + aoeAreaRelativeTo11.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo12: Entity;
                                        aoeAreaRelativeTo12 = aoeArea.relativeTo;
                                        var486 = (aoeAreaRelativeTo12.cy + aoeAreaRelativeTo12.yr) * 24.0 - aoeAreaRelativeTo12.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                var191 = var486 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + aoeArea.heiPx * 0.5;
                            } else {
                                var191 = false;
                            }
                        }
                    } else {
                        if (aoeArea.isCircle) {
                            var var544: Float;
                            if (aoeArea.relativeTo == null) {
                                var544 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo13: Entity;
                                aoeAreaRelativeTo13 = aoeArea.relativeTo;
                                var544 = (aoeAreaRelativeTo13.cx + aoeAreaRelativeTo13.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var var560: Float;
                            if (aoeArea.relativeTo == null) {
                                var560 = aoeArea.y;
                            } else {
                                if (aoeArea.relativeTo.affects[0].length > 0) {
                                    var aoeAreaRelativeTo14: Entity;
                                    aoeAreaRelativeTo14 = aoeArea.relativeTo;
                                    var560 = (aoeAreaRelativeTo14.cy + aoeAreaRelativeTo14.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                } else {
                                    var aoeAreaRelativeTo15: Entity;
                                    aoeAreaRelativeTo15 = aoeArea.relativeTo;
                                    var560 = (aoeAreaRelativeTo15.cy + aoeAreaRelativeTo15.yr) * 24.0 - aoeAreaRelativeTo15.hei * 0.5 + aoeArea.y;
                                }
                            }
                            var var602: Float;
                            var602 = (e.cx + e.xr) * 24.0;
                            var var612: Float;
                            var612 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            var191 = (var544 - var602) * (var544 - var602) + (var560 - var612) * (var560 - var612) <= (aoeArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (aoeArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var640: Float;
                            if (aoeArea.relativeTo == null) {
                                var640 = aoeArea.x;
                            } else {
                                var aoeAreaRelativeTo16: Entity;
                                aoeAreaRelativeTo16 = aoeArea.relativeTo;
                                var640 = (aoeAreaRelativeTo16.cx + aoeAreaRelativeTo16.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                            }
                            var var698: Bool;
                            if ((e.cx + e.xr) * 24.0 >= var640 - aoeArea.widPx * 0.5 - e.radius * 0.75) {
                                var var670: Float;
                                if (aoeArea.relativeTo == null) {
                                    var670 = aoeArea.x;
                                } else {
                                    var aoeAreaRelativeTo17: Entity;
                                    aoeAreaRelativeTo17 = aoeArea.relativeTo;
                                    var670 = (aoeAreaRelativeTo17.cx + aoeAreaRelativeTo17.xr) * 24.0 + aoeArea.x * aoeArea.relativeTo.dir;
                                }
                                var698 = (e.cx + e.xr) * 24.0 < var670 + aoeArea.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                var698 = false;
                            }
                            var var756: Bool;
                            if (var698) {
                                var var701: Float;
                                if (aoeArea.relativeTo == null) {
                                    var701 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo18: Entity;
                                        aoeAreaRelativeTo18 = aoeArea.relativeTo;
                                        var701 = (aoeAreaRelativeTo18.cy + aoeAreaRelativeTo18.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo19: Entity;
                                        aoeAreaRelativeTo19 = aoeArea.relativeTo;
                                        var701 = (aoeAreaRelativeTo19.cy + aoeAreaRelativeTo19.yr) * 24.0 - aoeAreaRelativeTo19.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                var756 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var701 - aoeArea.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                var756 = false;
                            }
                            if (var756) {
                                var var759: Float;
                                if (aoeArea.relativeTo == null) {
                                    var759 = aoeArea.y;
                                } else {
                                    if (aoeArea.relativeTo.affects[0].length > 0) {
                                        var aoeAreaRelativeTo20: Entity;
                                        aoeAreaRelativeTo20 = aoeArea.relativeTo;
                                        var759 = (aoeAreaRelativeTo20.cy + aoeAreaRelativeTo20.yr) * 24.0 - aoeArea.relativeTo.hei * 0.5 + aoeArea.y;
                                    } else {
                                        var aoeAreaRelativeTo21: Entity;
                                        aoeAreaRelativeTo21 = aoeArea.relativeTo;
                                        var759 = (aoeAreaRelativeTo21.cy + aoeAreaRelativeTo21.yr) * 24.0 - aoeAreaRelativeTo21.hei * 0.5 + aoeArea.y;
                                    }
                                }
                                var191 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var759 + aoeArea.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                var191 = false;
                            }
                        }
                    }
                } else {
                    var191 = false;
                }
                if (!var191) {
                    continue;
                }
                tool.atk.AttackUtils.hit(this.atkAoe, e);
            } else {
                break;
            }
        }
    }

    public function startVanish(): Void {
        this.delayer.addS(null, this.vanish, this.DEATH_FX_DURATION);
        this.delayer.addS(null, this.tweenDisappear, this.DEATH_FX_DURATION_BEFORE_INVISIBLE);
        var deathFx: HSprite = this._level.fx.playWeaponFx(this, "fxMedusaHeadFlamme", 1.0, null, this.DEATH_FX_COLOR_1, this.DEATH_FX_COLOR_2);
        var anim2: AnimManager = deathFx.get_anim();
        var var15: Float = this.DEATH_FX_DURATION;
        if (!anim2.destroyed && anim2.stack.length > 0) {
            var sprLib: SpriteLib = anim2.spr.lib;
            var group2: String = anim2.stack[0].group;
            var var24: LibGroup;
            if (group2 == null) {
                var24 = sprLib.currentGroup;
            } else {
                var24 = sprLib.groups.get(group2);
            }
            anim2.stack[anim2.stack.length - 1].speed = var24.anim.length * (1.0 / var15 / 30.0);
        }
        this.tryToResetWeapon();
    }

    public function tweenDisappear(): Void {
        var vec3: h3d.Vector = new h3d.Vector(1.0, 1.0, 1.0, 1.0);
        this.spr.blendMode = h2d.BlendMode.Add;
        var tween = this.tw.create_(
            function(): Dynamic { return vec3.w; },
            function(value: Dynamic): Void { vec3.w = cast(value, Float); },
            null, 0.0, null, this.DEATH_FX_DISAPPEAR_TWEEN_DURATION * 1000.0
        );
        tween.onUpdate = () -> {
            if (this.outlineShader != null) {
                this.outlineShader.color__.w = vec3.w;
            }
        };
        this.spr.color = vec3;
    }

    public function tryToResetWeapon(): Void {
        if (this.weaponMedusaHead != null && this.weaponMedusaHead.spawnedBullet == this) {
            this.weaponMedusaHead.reset();
        }
    }

    public override function destroy(): Void {
        this.tryToResetWeapon();
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return MedusaHeadBullet.__eclids;
    }

    public override function getCLID(): Int {
        return MedusaHeadBullet.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isMoving = true;
        this.DEATH_FX_DURATION = 1.0;
        this.DEATH_FX_DURATION_BEFORE_INVISIBLE = 0.1;
        this.DEATH_FX_DISAPPEAR_TWEEN_DURATION = 0.1;
        this.DEATH_FX_COLOR_1 = 16777215;
        this.DEATH_FX_COLOR_2 = 16723712;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
