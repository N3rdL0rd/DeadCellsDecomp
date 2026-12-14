// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_22903 {
    Ctx(arg0: ((en.Bullet, Float, ?Null<Int>) -> Void), arg1: en.Bullet);
}

class HydraSpell extends tool.Cooldown.Weapon {
    public var fxCircle: HSprite;
    public var lastFxCircle: HSprite;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function get_maxCycle(): Int {
        var var7: Float;
        var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var prct4: Null<Float>;
        var max: Int = 0;
        var skillsLength: Int = this.skills.length;
        for (i in 1...skillsLength) {
            var7 = i;
            itemInfProps = this.itemInf.props;
            prct4 = itemInfProps.prct;
            if (1.0 - var7 * cast(itemInfProps.prct, Float) < this.owner.getLifeRatio()) {
                return max;
            }
            max++;
        }
        return max;
    }

    public override function isLastCycle(): Bool {
        return this.skills != null && super.get_cycle() >= this.get_maxCycle();
    }

    public override function cancelChain(): Void {
        super.cancelChain();
        if (this.fxCircle != null) {
            this.deleteFxCircle();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.get_maxCycle() >= this.skills.length - 1) {
            super.setCritFeedback(cast 99999);
        } else {
            super.stopCritFeedback();
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        var ang: Float = super.getBowTargetAng(cast 11, 0.2, null);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        var owner2: en.Hero = this.owner;
        var var64: Null<Float> = 0.8 + Math.random() * 0.09999999999999998;
        if (var64 == null) {
            var64 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, atk, ang, var64, "smallArrow");
        b.init();
        if (super.get_cycle() == 6) {
            b.spr.get_anim().play("shamanicIncenseProjectileEnd", null, null).loop(null);
            b.doExtraTail = (__anon_36196).bind(__ClosureCtx_22903.Ctx(this.doTail, b));
        } else {
            if (super.get_curSkillInf().canCrit) {
                b.spr.get_anim().play("shamanicIncenseProjectileCrit", null, null).loop(null);
                b.doExtraTail = (__anon_36197).bind(__ClosureCtx_22903.Ctx(this.doTail, b));
            } else {
                b.spr.get_anim().play("shamanicIncenseProjectile", null, null).loop(null);
                b.doExtraTail = (__anon_36198).bind(__ClosureCtx_22903.Ctx(this.doTail, b));
            }
        }
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 1.25 * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var107: Null<Float> = cast 2;
        if (var107 == null) {
            var107 = 1.0;
        }
        b.removeAllLights(true);
        var var114: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var107, Float), 5.0 * var114, 0.35);
        b.removeAmmoDrop();
        b.canStickInWall = false;
        b.onBlock = (e) -> b.destroy();
        if (this.owner.dir < 0) {
            b.sprScaleY *= -1.0;
        }
        b.radius = 36.0;
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, 15297046);
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), 15297046, 48.0, 0.8, null, null);
        if (this.fxCircle != null) {
            var fxCircle2: HSprite = this.fxCircle;
            if (fxCircle2 != null && fxCircle2.parent != null) {
                fxCircle2.parent.removeChild(fxCircle2);
            }
        }
        var assetsFxWeapon: SpriteLib = Assets.fxWeapon;
        var propsHitFx: String = super.get_curSkillInf().props.hitFx;
        var var146: Null<Int> = 1;
        var var148: Null<Bool> = this.isLastCycle();
        var ownerSpr: h2d.Object<Dynamic> = this.owner.spr;
        if (var148 == null) {
            var148 = false;
        }
        if (var146 == null) {
            var146 = 99999;
        }
        var hSprite: HSprite = new HSprite(assetsFxWeapon, propsHitFx, 0, null);
        if (ownerSpr != null) {
            ownerSpr.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        hSprite.get_anim().play(propsHitFx, var146, null);
        if (cast(var148, Bool)) {
            hSprite.get_anim().killAfterPlay();
        }
        this.fxCircle = hSprite;
        var anim: AnimManager = this.fxCircle.get_anim();
        var var167: Float = super.get_curSkill().getCastSpeed() * 0.5;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var167;
        }
        var fxCirclePivot: SpritePivot = this.fxCircle.pivot;
        fxCirclePivot.centerFactorX = 0.5;
        fxCirclePivot.centerFactorY = 0.5;
        fxCirclePivot.usingFactor = true;
        fxCirclePivot.isUndefined = false;
        this.fxCircle.get_anim().stopOnLastFrame();
        if (this.isLastCycle()) {
            this.fxCircle.get_anim().onEnd(() -> this.deleteFxCircle());
        }
        return false;
    }

    public override function dispose(): Void {
        if (this.fxCircle != null) {
            this.deleteFxCircle(true);
        }
        super.dispose();
    }

    public function doTail(b: en.Bullet, p: Float, col: Int = 11665093): Void {
        if (this.destroyed) {
            return;
        }
        this.owner._level.fx.hydraSpellTail(b, col, p);
    }

    public function deleteFxCircle(instant: Bool = false): Void {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        this.lastFxCircle = this.fxCircle;
        this.lastFxCircle.blendMode = h2d.BlendMode.Add;
        if (instant) {
            var lastFxCircle2: HSprite = this.lastFxCircle;
            if (lastFxCircle2 != null && lastFxCircle2.parent != null) {
                lastFxCircle2.parent.removeChild(lastFxCircle2);
            }
        } else {
            var tw2: Tweenie = this.owner._level.tw;
            var var11: (Void -> Dynamic) = () -> this.lastFxCircle.alpha;
            if (var11 == null) {
                var12 = null;
            } else {
                var12 = () -> cast(var11(), Float);
            }
            var var13: ((Dynamic) -> Void) = (_setV) -> this.lastFxCircle.alpha = cast(_setV, Float);
            var14 = var13;
            var _tween: Tween = Tweenie.inlineL357(tw2, var12, var14, null, 0.0, 250.0);
            _tween.end(function() {
        var arg0LastFxCircle: HSprite = this.lastFxCircle;
        if (arg0LastFxCircle != null && arg0LastFxCircle.parent != null) {
            arg0LastFxCircle.parent.removeChild(arg0LastFxCircle);
        }
    });
        }
    }

    public static function __anon_36196(f: __ClosureCtx_22903): Void {
        var var2: ((en.Bullet, Float, ?Null<Int>) -> Void) = (switch (f) { case __ClosureCtx_22903.Ctx(__param, _): __param; });
        var var3: en.Bullet = (switch (f) { case __ClosureCtx_22903.Ctx(_, __param): __param; });
        var var5: Int = 13369344;
        var var6: hl.Ref<Int> = new hl.Ref(var5);
        var2(var3, 2.0, var5);
    }

    public static function __anon_36197(f: __ClosureCtx_22903): Void {
        (switch (f) { case __ClosureCtx_22903.Ctx(__param, _): __param; })((switch (f) { case __ClosureCtx_22903.Ctx(_, __param): __param; }), 1.3);
    }

    public static function __anon_36198(f: __ClosureCtx_22903): Void {
        (switch (f) { case __ClosureCtx_22903.Ctx(__param, _): __param; })((switch (f) { case __ClosureCtx_22903.Ctx(_, __param): __param; }), 1.0);
    }
}
