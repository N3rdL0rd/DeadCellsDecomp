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

    @:s public var rotDir: Int;
    public var retinas: Array<HSprite>;
    public var itemInf: Rows.ItemRow2;
    @:s public var otherSickle: en.bu.GardenerSickleBullet;
    @:s public var deathCount: Int;
    @:s public var hitCount: Int;
    @:s public var deathCountAchievementUnlock: Int;
    @:s public var pickupWidth: Float;
    public var baseAtk: tool.atk.AttackData;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int) {
        super(from, atk, ang, spd, null);
        var baseAtk: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        baseAtk.carrier = atk.carrier;
        baseAtk.lastHitTarget = atk.lastHitTarget;
        baseAtk.rawFinalDmg = atk.rawFinalDmg;
        baseAtk.dmgBonusMul = atk.dmgBonusMul;
        baseAtk.dmgScaledAdd = atk.dmgScaledAdd;
        baseAtk.breachBonus = atk.breachBonus;
        baseAtk.targetFreezeCast = atk.targetFreezeCast;
        baseAtk.dmgMultiplier = atk.dmgMultiplier;
        baseAtk.useHeroScaling = atk.useHeroScaling;
        baseAtk.critMul = atk.critMul;
        baseAtk.hitResult = atk.hitResult;
        baseAtk.dmgType = atk.dmgType;
        baseAtk.affixes = atk.affixes;
        baseAtk.sourceTier = atk.sourceTier;
        baseAtk.onHit = atk.onHit;
        baseAtk.volleyDmg = atk.volleyDmg;
        baseAtk.inflictedDmg = atk.inflictedDmg;
        baseAtk.tags = atk.tags.copy();
        baseAtk.sourceItem = atk.sourceItem;
        baseAtk.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = baseAtk;
        this.itemInf = Data.item.byId.get("GardenerSickles");
        this.deathCountAchievementUnlock = cast(this.itemInf.commonProps.reqUnlocks, Int);
        this.radius = 28.799999999999997;
        this.frict = cast(this.itemInf.props.frict, Float);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.hitFrequency = cast(this.itemInf.props.tick, Float);
        this.hitCount = 0;
        this.deathCount = 0;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public function setOtherSickle(sickle: en.bu.GardenerSickleBullet): Void {
        this.otherSickle = sickle;
    }

    public override function playBlockSound(): Void {
        var lAudio: LevelAudio = this._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEventAt(loader.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function init(): Void {
        this.itemInf = Data.item.byId.get("GardenerSickles");
        this.pickupWidth = cast(this.itemInf.props.width, Float) * 24.0;
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventOn((cast loader.loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
        super.init();
        if (this.atk == null) {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "spin", 0.5, 0.5, null, true, (dpForeground : Float), ImageExtender.toNormalMap((cast loader.loadCache("atlas/Gardener_Sickle_Bullet0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("spin", null, null).loop(null);
        this.sprScaleX = this.sprScaleY = 0.75;
        var retinas: Array<HSprite> = ([] : Array<HSprite>);
        retinas[2] = cast null;
        this.retinas = retinas;
        var groupInfo: LibGroup = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas").groups.get("spin");
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var get3: SpriteLib;
            get3 = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas");
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var e: HSprite;
            e = new HSprite(get3, "spin", n);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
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
        super.setGlowColor(inner, outer, power, sspr);
        if (this.retinas != null) {
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: inner, outer: outer };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            for (retina in this.retinas) {
                var glowShader: GlowKey;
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
        var baseAtk: tool.atk.AttackData = this.baseAtk;
        var atk3: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk.source, baseAtk.baseDmg, baseAtk.sourceTier);
        atk3.carrier = baseAtk.carrier;
        atk3.lastHitTarget = baseAtk.lastHitTarget;
        atk3.rawFinalDmg = baseAtk.rawFinalDmg;
        atk3.dmgBonusMul = baseAtk.dmgBonusMul;
        atk3.dmgScaledAdd = baseAtk.dmgScaledAdd;
        atk3.breachBonus = baseAtk.breachBonus;
        atk3.targetFreezeCast = baseAtk.targetFreezeCast;
        atk3.dmgMultiplier = baseAtk.dmgMultiplier;
        atk3.useHeroScaling = baseAtk.useHeroScaling;
        atk3.critMul = baseAtk.critMul;
        atk3.hitResult = baseAtk.hitResult;
        atk3.dmgType = baseAtk.dmgType;
        atk3.affixes = baseAtk.affixes;
        atk3.sourceTier = baseAtk.sourceTier;
        atk3.onHit = baseAtk.onHit;
        atk3.volleyDmg = baseAtk.volleyDmg;
        atk3.inflictedDmg = baseAtk.inflictedDmg;
        atk3.tags = baseAtk.tags.copy();
        atk3.sourceItem = baseAtk.sourceItem;
        atk3.sourceWeapon = baseAtk.sourceWeapon;
        this.atk = atk3;
        var hitCount: Int = this.hitCount;
        var propsCount: Int = cast(this.itemInf.props.count, Int);
        var atk: tool.atk.AttackData = this.atk;
        var dmgMultiplier: Float = atk.dmgMultiplier;
        var hitCount3: Int = (hitCount < propsCount ? hitCount : propsCount);
        atk.dmgMultiplier = dmgMultiplier + hitCount3 * cast(this.itemInf.props.buff, Float);
        this.atk.critMul = 1.0;
        this.atk.setTag(2, this.hitCount >= cast(this.itemInf.props.count, Int));
    }

    public function getAppropriateGlowColor(): Int {
        var propsColor: Int = cast(this.itemInf.props.color, Int);
        var propsColor2: Int = cast(this.itemInf.props.color2, Int);
        var hitRatio: Float = this.getHitRatio();
        var value: Float = ((propsColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((propsColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((propsColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((propsColor2 >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((propsColor2 >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((propsColor2 & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, hitRatio));
        var rf: Float = value + (value4 - value) * min;
        var gf: Float = value2 + (value5 - value2) * min;
        var bf: Float = value3 + (value6 - value3) * min;
        return Std.int(rf * 255.0) << 16 | Std.int(gf * 255.0) << 8 | Std.int(bf * 255.0);
    }

    public function setAppropriateGlowColor(): Void {
        var col: Int = this.getAppropriateGlowColor();
        this.setGlowColor(col, null, null, null);
        this.tail = en.BulletTail.Line(col, 0.7, null);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(col, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public function getHitRatio(): Float {
        var value: Float = this.hitCount / cast(this.itemInf.props.count, Int);
        if (value < 0.0) {
            return 0.0;
        }
        return (value > 1.0 ? 1.0 : value);
    }

    public override function block(byEntity: Bool): Void {
    }

    public override function createFakeBulletSprite(): HSprite {
        var s: HSprite = super.createFakeBulletSprite();
        var glowShader: GlowKey = (cast s.getShader(GlowKey) : GlowKey);
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: -16772864 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        if (glowShader == null) {
            glowShader = new GlowKey(colorsData);
            (cast s.addShader(glowShader) : GlowKey);
        }
        return s;
    }

    public override function updateDir(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.rotation = 0.0;
        var spr3: HSprite = this.spr;
        spr3.scaleX = this.dir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        for (retina in this.retinas) {
            retina.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
            retina.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
            var anim: AnimManager = retina.get_anim();
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var inst: AnimInstance = anim.stack[anim.stack.length - 1];
                inst.speed = anim2.genSpeed * (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[anim2.stack.length - 1].speed : 1.0);
            }
            retina.scaleX = this.dir * ((this.sprScaleX + this.sprScaleY) * 0.5);
            retina.scaleY = (this.sprScaleX + this.sprScaleY) * 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.accelerateTowardParent();
        this.checkTouchParent();
    }

    public function accelerateTowardParent(): Void {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var propsFrict2: Float;
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        var speedVector: h2d.col.Point = new h2d.col.Point((parent2.cx + parent2.xr) * 24.0 - (this.cx + this.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
        speedVector.x *= 0.01;
        speedVector.y *= 0.01;
        var parent4: Entity = this.parent;
        if (parent4 == null) {
            value = 99999.0;
        } else {
            if (parent4 == null) {
                value2 = 99999.0;
            } else {
                value3 = this.cx + this.xr - (parent4.cx + parent4.xr);
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var value5: Float = value / cast(this.itemInf.props.distance, Float);
        var ratio: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
        var propsFrict: Float = cast(this.itemInf.props.frict, Float);
        var value6: Float = 1.0 - ratio;
        if (propsFrict < 1.0) {
            propsFrict2 = 1.0;
        } else {
            if (value6 < propsFrict) {
                propsFrict2 = value6;
            } else {
                propsFrict2 = propsFrict;
            }
        }
        this.frict = propsFrict2;
        var speedVectorX: Float = speedVector.x;
        speedVector.x = this.dx + speedVectorX * cast(this.itemInf.props.speed, Float);
        var speedVectorY: Float = speedVector.y;
        speedVector.y = this.dy + speedVectorY * cast(this.itemInf.props.speed2, Float);
        var dx2: Float = this.dx;
        var dy2: Float = this.dy;
        var speedLimit: Float = Math.max(cast(this.itemInf.props.limit, Float), Math.sqrt(dx2 * dx2 + dy2 * dy2));
        var value7: Float = Math.sqrt(speedVector.x * speedVector.x + speedVector.y * speedVector.y);
        if (speedLimit < value7) {
            speedVector.normalize();
            speedVector.x *= speedLimit;
            speedVector.y *= speedLimit;
        }
        this.dx = speedVector.x;
        this.dy = speedVector.y;
    }

    public function checkTouchParent(): Void {
        var flag: Bool;
        if (this.parent != null) {
            var parent5: Entity = this.parent;
            flag = !(parent5.life > 0 && !parent5.destroyed);
        } else {
            flag = true;
        }
        if (!flag && !this.cd.fastCheck.exists(-1998585856)) {
            if (this.parent.affects[3].length > 0) {
                return;
            }
            var parent6: Entity;
            parent6 = this.parent;
            var value: Float;
            value = (this.cx + this.xr) * 24.0 - (parent6.cx + parent6.xr) * 24.0;
            var parent2: Entity;
            parent2 = this.parent;
            var value2: Float;
            value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
            if (Math.sqrt(value * value + value2 * value2) < this.parent.radius + this.pickupWidth) {
                this._level.fx.shieldParryStart(this.parent, this.getAppropriateGlowColor(), (this.dx > 0.0 ? -1 : 1));
                var lAudio: LevelAudio;
                lAudio = this._level.lAudio;
                var loadCache: hxd.res.Sound;
                loadCache = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_sickle_grab.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var parent8: Entity;
                parent8 = this.parent;
                var parent3: Entity;
                parent3 = this.parent;
                var parent4: Entity;
                parent4 = this.parent;
                lAudio.playEventAt(loadCache, (parent8.cx + parent8.xr) * 24.0 + ((this.cx + this.xr) * 24.0 < (parent3.cx + parent3.xr) * 24.0 ? -1 : 1) * 10, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5, null, null, null);
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.GardenerSickleBullet.__eclids;
    }
}
