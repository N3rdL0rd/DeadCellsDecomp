// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class HydraSpell extends tool.Cooldown.Weapon {
    public var fxCircle: HSprite;
    public var lastFxCircle: HSprite;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function get_maxCycle(): Int {
        var max: Int = 0;
        for (i in 1...this.skills.length) {
            if (1.0 - i * cast(this.itemInf.props.prct, Float) < this.owner.getLifeRatio()) {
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
        var owner: en.Hero = this.owner;
        var value: Null<Float> = 0.8 + Math.random() * 0.09999999999999998;
        if (value == null) {
            value = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner, atk, ang, value, "smallArrow");
        b.init();
        if (super.get_cycle() == 6) {
            b.spr.get_anim().play("shamanicIncenseProjectileEnd", null, null).loop(null);
            b.doExtraTail = this.doTail.bind(b, 2.0, 13369344);
        } else {
            if (super.get_curSkillInf().canCrit) {
                b.spr.get_anim().play("shamanicIncenseProjectileCrit", null, null).loop(null);
                b.doExtraTail = this.doTail.bind(b, 1.3);
            } else {
                b.spr.get_anim().play("shamanicIncenseProjectile", null, null).loop(null);
                b.doExtraTail = this.doTail.bind(b, 1.0);
            }
        }
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 1.25 * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        var value3: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * value3, 0.35);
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
            var fxCircle: HSprite = this.fxCircle;
            if (fxCircle != null && fxCircle.parent != null) {
                fxCircle.parent.removeChild(fxCircle);
            }
        }
        var assetsFxWeapon: SpriteLib = Assets.fxWeapon;
        var propsHitFx: String = super.get_curSkillInf().props.hitFx;
        var n: Null<Int> = 1;
        var isLastCycle: Null<Bool> = this.isLastCycle();
        var rtSmooth: Null<Bool> = null;
        var ownerSpr: h2d.Object = this.owner.spr;
        if (isLastCycle == null) {
            isLastCycle = false;
        }
        if (n == null) {
            n = 99999;
        }
        var hSprite: HSprite = new HSprite(assetsFxWeapon, propsHitFx, 0);
        if (ownerSpr != null) {
            ownerSpr.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSmooth != null) {
            hSprite.smooth = rtSmooth;
        }
        hSprite.get_anim().play(propsHitFx, n, null);
        if (cast(isLastCycle, Bool)) {
            hSprite.get_anim().killAfterPlay();
        }
        this.fxCircle = hSprite;
        var anim: AnimManager = this.fxCircle.get_anim();
        var speed: Float = super.get_curSkill().getCastSpeed() * 0.5;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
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
        this.lastFxCircle = this.fxCircle;
        this.lastFxCircle.blendMode = h2d.BlendMode.Add;
        if (instant) {
            var lastFxCircle: HSprite = this.lastFxCircle;
            if (lastFxCircle != null && lastFxCircle.parent != null) {
                lastFxCircle.parent.removeChild(lastFxCircle);
            }
        } else {
            this.owner._level.tw.create_(function(): Dynamic {
                return this.lastFxCircle.alpha;
            }, function(value: Dynamic): Void {
                this.lastFxCircle.alpha = cast(value, Float);
            }, null, 0.0, null, 250.0).end(function() {
                var circle = this.lastFxCircle;
                if (circle != null && circle.parent != null) {
                    circle.parent.removeChild(circle);
                }
            });
        }
    }
}
