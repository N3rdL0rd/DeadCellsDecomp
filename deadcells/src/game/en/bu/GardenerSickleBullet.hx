// This file has been completely decompiled.
package en.bu;

import achievements.EAchievement;
import level.LevelAudio;
import level.LevelAudio.Event;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class GardenerSickleBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [5472, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.GardenerSickleBullet);

    public var rotDir: Int;
    public var retinas: Array<HSprite>;
    public var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var otherSickle: en.bu.GardenerSickleBullet;
    public var deathCount: Int;
    public var hitCount: Int;
    public var deathCountAchievementUnlock: Int;
    public var pickupWidth: Float;
    public var baseAtk: tool.atk.AttackData;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int) {
        super(from, atk, ang, spd, null);
        var var7: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        var7.carrier = atk.carrier;
        var7.lastHitTarget = atk.lastHitTarget;
        var7.rawFinalDmg = atk.rawFinalDmg;
        var7.dmgBonusMul = atk.dmgBonusMul;
        var7.dmgScaledAdd = atk.dmgScaledAdd;
        var7.breachBonus = atk.breachBonus;
        var7.targetFreezeCast = atk.targetFreezeCast;
        var7.dmgMultiplier = atk.dmgMultiplier;
        var7.useHeroScaling = atk.useHeroScaling;
        var7.critMul = atk.critMul;
        var7.hitResult = atk.hitResult;
        var7.dmgType = atk.dmgType;
        var7.affixes = atk.affixes;
        var7.sourceTier = atk.sourceTier;
        var7.onHit = atk.onHit;
        var7.volleyDmg = atk.volleyDmg;
        var7.inflictedDmg = atk.inflictedDmg;
        var7.tags = atk.tags.copy();
        var7.sourceItem = atk.sourceItem;
        var7.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = var7;
        this.itemInf = Data.item.byId.get("GardenerSickles");
        this.deathCountAchievementUnlock = cast(this.itemInf.commonProps.reqUnlocks, Int);
        this.radius = 28.799999999999997;
        this.frict = cast(this.itemInf.props.frict, Float);
        var var53: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var53) {
            this.onDirChange(var53);
        }
        this.dir = var53;
        this.hitFrequency = cast(this.itemInf.props.tick, Float);
        this.hitCount = 0;
        this.deathCount = 0;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public function setOtherSickle(sickle: en.bu.GardenerSickleBullet): Void {
        this.otherSickle = sickle;
    }

    public override function playBlockSound(): Void {
        var var10: Float;
        var var23: Float;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var10 = this.spr.x;
        } else {
            var10 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var10, var23, null, null, null);
    }

    public override function init(): Void {
        this.itemInf = Data.item.byId.get("GardenerSickles");
        this.pickupWidth = cast(this.itemInf.props.width, Float) * 24.0;
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
        super.init();
        if (this.atk == null) {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        var get3: SpriteLib;
        var var74: Null<Int>;
        var var76: Null<Float>;
        var var78: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "spin", 0.5, 0.5, null, true, (var6 : Float), ImageExtender.toNormalMap((cast loader.loadCache("atlas/Gardener_Sickle_Bullet0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("spin", null, null).loop(null);
        this.sprScaleX = this.sprScaleY = 0.75;
        var var25: Array<HSprite> = ([] : Array<HSprite>);
        var25[2] = cast null;
        this.retinas = var25;
        var groupInfo: LibGroup = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas").groups.get("spin");
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            get3 = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas");
            var74 = 0;
            var76 = 0.5;
            var78 = 0.5;
            if (var78 == null) {
                var78 = 0.0;
            }
            if (var76 == null) {
                var76 = 0.0;
            }
            if (var74 == null) {
                var74 = 0;
            }
            e = new HSprite(get3, "spin", var74, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var76, Float);
            ePivot.centerFactorY = cast(var78, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            e.get_anim().play("spin", null, null).loop(null);
            e.get_anim().suspendForF(2 + 2 * i);
            this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
            this.retinas[i] = e;
            e.alpha = 0.2 + 0.35 * (1.0 - i / (this.retinas.length - 1));
            e.blendMode = h2d.BlendMode.Alpha;
        }
        this.setAppropriateGlowColor();
    }

    public override function setGlowColor(inner: Int, outer: Null<Int>, power: Null<Float>, sspr: HSprite): Void {
        var glowShader: GlowKey;
        super.setGlowColor(inner, outer, power, sspr);
        if (this.retinas != null) {
            var var9: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var9[0] = cast { inner: inner, outer: outer };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var9);
            for (retina in this.retinas) {
                glowShader = (cast retina.getShader(GlowKey) : GlowKey);
                if (glowShader == null) {
                    glowShader = new GlowKey(null);
                    (cast retina.addShader(glowShader) : GlowKey);
                }
                glowShader.setGlowDatas(colorsData);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        this.addHitCount();
        if (this.otherSickle != null && !this.otherSickle.destroyed) {
            this.otherSickle.addHitCount();
        }
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public function addHitCount(): Void {
        var var24: Int;
        this.hitCount++;
        this.setAppropriateGlowColor();
        if (this.atk == null || this.baseAtk == null) {
            return;
        }
        if (this.atk.lastHitTarget != null && this.atk.lastHitTarget.life <= 0 && Std.is(this.atk.lastHitTarget, en.Mob)) {
            this.deathCount++;
            if (this.deathCount >= this.deathCountAchievementUnlock) {
                Achievements.setAchievement(EAchievement.FEAT_COMBO_SICKLES);
            }
        }
        var baseAtk2: tool.atk.AttackData = this.baseAtk;
        var var11: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk2.source, baseAtk2.baseDmg, baseAtk2.sourceTier);
        var11.carrier = baseAtk2.carrier;
        var11.lastHitTarget = baseAtk2.lastHitTarget;
        var11.rawFinalDmg = baseAtk2.rawFinalDmg;
        var11.dmgBonusMul = baseAtk2.dmgBonusMul;
        var11.dmgScaledAdd = baseAtk2.dmgScaledAdd;
        var11.breachBonus = baseAtk2.breachBonus;
        var11.targetFreezeCast = baseAtk2.targetFreezeCast;
        var11.dmgMultiplier = baseAtk2.dmgMultiplier;
        var11.useHeroScaling = baseAtk2.useHeroScaling;
        var11.critMul = baseAtk2.critMul;
        var11.hitResult = baseAtk2.hitResult;
        var11.dmgType = baseAtk2.dmgType;
        var11.affixes = baseAtk2.affixes;
        var11.sourceTier = baseAtk2.sourceTier;
        var11.onHit = baseAtk2.onHit;
        var11.volleyDmg = baseAtk2.volleyDmg;
        var11.inflictedDmg = baseAtk2.inflictedDmg;
        var11.tags = baseAtk2.tags.copy();
        var11.sourceItem = baseAtk2.sourceItem;
        var11.sourceWeapon = baseAtk2.sourceWeapon;
        this.atk = var11;
        var hitCount2: Int = this.hitCount;
        var propsCount: Int = cast(this.itemInf.props.count, Int);
        var atk2: tool.atk.AttackData = this.atk;
        var dmgMultiplier2: Float = atk2.dmgMultiplier;
        if (hitCount2 < propsCount) {
            var24 = hitCount2;
        } else {
            var24 = propsCount;
        }
        atk2.dmgMultiplier = dmgMultiplier2 + var24 * cast(this.itemInf.props.buff, Float);
        this.atk.critMul = 1.0;
        this.atk.setTag(2, this.hitCount >= cast(this.itemInf.props.count, Int));
    }

    public function getAppropriateGlowColor(): Int {
        var propsColor: Int = cast(this.itemInf.props.color, Int);
        var propsColor2: Int = cast(this.itemInf.props.color2, Int);
        var hitRatio: Float = this.getHitRatio();
        var var29: Float = (propsColor >>> 16 & 255) / (cast 255);
        var var36: Float = (propsColor >>> 8 & 255) / (cast 255);
        var var41: Float = (propsColor & 255) / (cast 255);
        var var48: Float = (propsColor2 >>> 16 & 255) / (cast 255);
        var var55: Float = (propsColor2 >>> 8 & 255) / (cast 255);
        var var60: Float = (propsColor2 & 255) / (cast 255);
        var max2: Float = Math.max(0.0, hitRatio);
        var min2: Float = Math.min(1.0, max2);
        return Std.int((var29 + (var48 - var29) * min2) * 255.0) << 16 | Std.int((var36 + (var55 - var36) * min2) * 255.0) << 8 | Std.int((var41 + (var60 - var41) * min2) * 255.0);
    }

    public function setAppropriateGlowColor(): Void {
        var col: Int = this.getAppropriateGlowColor();
        this.setGlowColor(col, null, null, null);
        this.tail = en.BulletTail.Line(col, 0.7, null);
        var var19: Null<Float> = cast 2;
        if (var19 == null) {
            var19 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(col, 1.2 * cast(var19, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public function getHitRatio(): Float {
        var var9: Float = this.hitCount / cast(this.itemInf.props.count, Int);
        if (var9 < 0.0) {
            return 0.0;
        }
        return (var9 > 1.0 ? 1.0 : var9);
    }

    public override function block(byEntity: Bool): Void {
    }

    public override function createFakeBulletSprite(): HSprite {
        var s: HSprite = super.createFakeBulletSprite();
        var glowShader: GlowKey = (cast s.getShader(GlowKey) : GlowKey);
        var var7: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var7[0] = cast { inner: -16772864 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var7);
        if (glowShader == null) {
            glowShader = new GlowKey(colorsData);
            (cast s.addShader(glowShader) : GlowKey);
        }
        return s;
    }

    public override function updateDir(): Void {
    }

    public override function postUpdate(): Void {
        var var32: Float;
        var var40: Float;
        var anim: AnimManager;
        var anim2: AnimManager;
        var var19: AnimInstance;
        var genSpeed2: Float;
        var var69: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = 0.0;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX = this.dir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        for (retina in this.retinas) {
            retina.posChanged = true;
            if (this.spr != null) {
                var32 = this.spr.x;
            } else {
                var32 = (this.cx + this.xr) * 24.0;
            }
            retina.x = var32;
            retina.posChanged = true;
            if (this.spr != null) {
                var40 = this.spr.y;
            } else {
                var40 = (this.cy + this.yr) * 24.0;
            }
            retina.y = var40;
            anim = retina.get_anim();
            anim2 = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var19 = anim.stack[anim.stack.length - 1];
                genSpeed2 = anim2.genSpeed;
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    var69 = anim2.stack[anim2.stack.length - 1].speed;
                } else {
                    var69 = 1.0;
                }
                var19.speed = genSpeed2 * var69;
            }
            retina.posChanged = true;
            retina.scaleX = this.dir * ((this.sprScaleX + this.sprScaleY) * 0.5);
            retina.posChanged = true;
            retina.scaleY = (this.sprScaleX + this.sprScaleY) * 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.accelerateTowardParent();
        this.checkTouchParent();
    }

    public function accelerateTowardParent(): Void {
        var var57: Float;
        var var59: Float;
        var var66: Float;
        var var79: Float;
        var var95: Float;
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        var speedVector: h2d.col.Point = new h2d.col.Point((parent2.cx + parent2.xr) * 24.0 - (this.cx + this.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
        speedVector.x *= 0.01;
        speedVector.y *= 0.01;
        var parent4: Entity = this.parent;
        if (parent4 == null) {
            var57 = 99999.0;
        } else {
            if (parent4 == null) {
                var59 = 99999.0;
            } else {
                var66 = this.cx + this.xr - (parent4.cx + parent4.xr);
                var79 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei);
                var59 = var66 * var66 + var79 * var79;
            }
            var57 = Math.sqrt(var59);
        }
        var var85: Float = var57 / cast(this.itemInf.props.distance, Float);
        var ratio: Float = (var85 < 0.0 ? 0.0 : (var85 > 1.0 ? 1.0 : var85));
        var propsFrict: Float = cast(this.itemInf.props.frict, Float);
        var var93: Float = 1.0 - ratio;
        if (propsFrict < 1.0) {
            var95 = 1.0;
        } else {
            if (var93 < propsFrict) {
                var95 = var93;
            } else {
                var95 = propsFrict;
            }
        }
        this.frict = var95;
        var speedVectorX: Float = speedVector.x;
        speedVector.x = this.dx + speedVectorX * cast(this.itemInf.props.speed, Float);
        var speedVectorY: Float = speedVector.y;
        speedVector.y = this.dy + speedVectorY * cast(this.itemInf.props.speed2, Float);
        var dx2: Float = this.dx;
        var dy2: Float = this.dy;
        var speedLimit: Float = Math.max(cast(this.itemInf.props.limit, Float), Math.sqrt(dx2 * dx2 + dy2 * dy2));
        var var126: Float = Math.sqrt(speedVector.x * speedVector.x + speedVector.y * speedVector.y);
        if (speedLimit < var126) {
            speedVector.normalize();
            speedVector.x *= speedLimit;
            speedVector.y *= speedLimit;
        }
        this.dx = speedVector.x;
        this.dy = speedVector.y;
    }

    public function checkTouchParent(): Void {
        var var35: Bool;
        var parent6: Entity;
        var var54: Float;
        var parent2: Entity;
        var var73: Float;
        var fx2: Fx;
        var parent7: Entity;
        var appropriateGlowColor: Int;
        var var20: Null<Int>;
        var lAudio2: LevelAudio;
        var loadCache2: hxd.res.Sound;
        var parent8: Entity;
        var parent3: Entity;
        var parent4: Entity;
        if (this.parent != null) {
            var parent5: Entity = this.parent;
            var35 = !(parent5.life > 0 && !parent5.destroyed);
        } else {
            var35 = true;
        }
        if (!var35 && !this.cd.fastCheck.exists(-1998585856)) {
            if (this.parent.affects[3].length <= 0) {
                parent6 = this.parent;
                var54 = (this.cx + this.xr) * 24.0 - (parent6.cx + parent6.xr) * 24.0;
                parent2 = this.parent;
                var73 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
                if (Math.sqrt(var54 * var54 + var73 * var73) < this.parent.radius + this.pickupWidth) {
                    fx2 = this._level.fx;
                    parent7 = this.parent;
                    appropriateGlowColor = this.getAppropriateGlowColor();
                    if (this.dx > 0.0) {
                        var20 = -1;
                    } else {
                        var20 = 1;
                    }
                    fx2.shieldParryStart(parent7, appropriateGlowColor, var20);
                    lAudio2 = this._level.lAudio;
                    loadCache2 = (cast hxd.Res.get_loader().loadCache("sfx/active/active_sickle_grab.wav", hxd.res.Sound) : hxd.res.Sound);
                    parent8 = this.parent;
                    parent3 = this.parent;
                    parent4 = this.parent;
                    lAudio2.playEventAt(loadCache2, (parent8.cx + parent8.xr) * 24.0 + ((this.cx + this.xr) * 24.0 < (parent3.cx + parent3.xr) * 24.0 ? -1 : 1) * 10, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5, null, null, null);
                    super.destroy();
                }
                return;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.GardenerSickleBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.GardenerSickleBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rotDir2: Int = this.rotDir;
        if (rotDir2 >= 0 && rotDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rotDir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rotDir2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.otherSickle);
        var deathCount2: Int = this.deathCount;
        if (deathCount2 >= 0 && deathCount2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = deathCount2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), deathCount2);
            @:privateAccess out7.pos += 4;
        }
        var hitCount2: Int = this.hitCount;
        if (hitCount2 >= 0 && hitCount2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = hitCount2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), hitCount2);
            @:privateAccess out10.pos += 4;
        }
        var deathCountAchievementUnlock2: Int = this.deathCountAchievementUnlock;
        if (deathCountAchievementUnlock2 >= 0 && deathCountAchievementUnlock2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out11.b);
            var pos8: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos8 + 1;
            b8[pos8] = deathCountAchievementUnlock2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), deathCountAchievementUnlock2);
            @:privateAccess out13.pos += 4;
        }
        var pickupWidth2: Float = this.pickupWidth;
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
            (@:privateAccess out14.__expand(0));
        }
        if ((@:privateAccess out14.pos) & 3 == 0) {
            (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), pickupWidth2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, pickupWidth2);
            ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out14.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rotDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("otherSickle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.GardenerSickleBullet"));
        schema.fieldsNames.push("deathCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hitCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("deathCountAchievementUnlock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("pickupWidth");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.GardenerSickleBullet.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var16: Int = input2.get(inPos2);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rotDir = var16;
        this.otherSickle = (cast __ctx.getRef(en.bu.GardenerSickleBullet, en.bu.GardenerSickleBullet.__clid) : en.bu.GardenerSickleBullet);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var26: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var28: Int = input3.get(inPos3);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathCount = var28;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var37: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var39: Int = input4.get(inPos4);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hitCount = var39;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var48: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var50: Int = input5.get(inPos5);
        if (var50 == 128) {
            var50 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deathCountAchievementUnlock = var50;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.pickupWidth = float;
    }
}
