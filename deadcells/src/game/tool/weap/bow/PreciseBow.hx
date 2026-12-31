// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class PreciseBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.autoFireTickS = cast(this.wInfos.strikeChain[0].props.tick, Float);
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        if (r >= 0.1 && !this.owner.cd._hasSetF(1533018112, 0.03 * this.owner.cd.baseFps, false)) {
            this.owner._level.fx.chargeSweetSpot(this.owner.dir, super.get_shootX() + this.owner.dir * (this.owner.affects[0].length > 0 ? 5 : 7), super.get_shootY(), super.getFullChargeRatio() >= cast(super.get_curSkillInf().props.scale, Float) - cast(super.get_curSkillInf().props.range, Float) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float), super.getFullChargeRatio() >= cast(super.get_curSkillInf().props.scale, Float) - cast(super.get_curSkillInf().props.range, Float) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) ? cast(super.get_curSkillInf().fxProps.fxOuterColor, Int) : cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        }
        if (super.getFullChargeRatio() >= cast(super.get_curSkillInf().props.scale, Float) - cast(super.get_curSkillInf().props.range, Float) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) && !this.owner.cd._hasSetF(1535115264, 0.3 * this.owner.cd.baseFps, false)) {
            if (this.owner.getSkinInfo().consoleCmdId == "sklaus") {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/xmas_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.consumeAmmo();
        var c: Null<Int>;
        c = (super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) ? super.get_curSkillInf().fxProps.fxOuterColor : super.get_curSkillInf().fxProps.fxInnerColor);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, (super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float)));
        var var103: Null<Float> = 1.1;
        if (var103 == null) {
            var103 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, (this.owner.dir == 1 ? 0.0 : 3.14), var103, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = ((super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) ? en.BulletTail.Line(cast(c, Int), 0.8 + Math.random() * 0.09999999999999998, cast 2) : en.BulletTail.Dots(cast(c, Int))));
        var bSpr: HSprite = b.spr;
        var slib: SpriteLib = null;
        var var162: String;
        var162 = (super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) ? "markArrow" : "smallBolt");
        var rnd: Int -> Int = Std.random;
        var lib2: SpriteLib = bSpr.lib;
        var fr: Int = 0;
        if (var162 == null || fr < 0 || !lib2.groups.exists(var162) || (lib2.groups.get(var162) : LibGroup).frames.length <= fr) {
            throw "Unknown group " + var162;
        }
                bSpr.set(slib, var162, ((rnd == null ? Std.random : rnd)(((var162 == null ? lib2.currentGroup : lib2.groups.get(var162))).frames.length)));
        var var261: Null<Float>;
        var261 = (super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) ? cast 2 : cast 1);
        if (var261 == null) {
            var261 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(cast(c, Int), 1.2 * cast(var261, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner.onInvisibilityBreakingAction();
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), (this.owner.dir == 1 ? 0.0 : 3.14), b.getTailColor());
        if (super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float)) {
            this.owner._level.fx.chargeStarFree(super.get_shootX() + this.owner.dir * 20, super.get_shootY(), 0.3, cast(c, Int));
        }
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null);
            if (super.getFullChargeRatio() >= (cast(super.get_curSkillInf().props.scale, Float)) - (cast(super.get_curSkillInf().props.range, Float)) && super.getFullChargeRatio() <= cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float)) {
                super.playHitSfx(null, null);
            }
        }
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.6);
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
    }
}
