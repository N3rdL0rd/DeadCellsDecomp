// This file has been completely decompiled.
package tool.weap.bow;

import level.Platform;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_23431;
class MultiCrossBowOffHand extends tool.weap.dual.OffHandRanged {
    public var minCYhit: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.minCYhit = 0;
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        if (super.getMainWeapon() == null || super.getMainWeapon().item.ammo <= 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo)) {
            super.interrupt();
        }
        this.minCYhit = this.owner.cy - 3;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 10, this.get_shootY(), 20.0, r, 14768158, null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var n: Null<Int> = super.get_curSkillInf().props.count;
        var i: Int = 0;
        var minAng: Float = cast(this.itemInf.props.ang, Float) - cast(this.itemInf.props.range, Float) / 2.0;
        var maxAng: Float = cast(this.itemInf.props.ang, Float) + cast(this.itemInf.props.range, Float) / 2.0;
        var diffAngMax: Float = (maxAng - minAng) / cast(n, Int);
        var diffAngMin: Float = diffAngMax * 0.75;
        var rootDuration: Null<Float> = this.itemInf.props.duration;
        var shouldRoot: Bool = cast(rootDuration, Float) > 0.0;
        var baseSpeed: Null<Float> = this.itemInf.props.speed;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.onHit = function(rtLiftedArg0: Entity, rtLiftedArg1: Entity): Void {
            if (shouldRoot && atk.isSuccess() && Std.is(rtLiftedArg1, en.Mob) && rtLiftedArg1.life > 0) {
                rootDuration *= rtLiftedArg1.getDiminishingFactor(32, 2, 5, null);
                rtLiftedArg1.setAffectS(15, cast(rootDuration, Float));
                var trueRootDuration: Float = rtLiftedArg1.getHighestAffectDurationS(15);
                if (!rtLiftedArg1.cd._hasSetF(1524629504, rtLiftedArg1.cd.baseFps, false)) {
                    this.owner._level.fx.groundRoot((rtLiftedArg1.cx + rtLiftedArg1.xr) * 24.0, (rtLiftedArg1.cy + rtLiftedArg1.yr) * 24.0 - rtLiftedArg1.hei * 0.5, 5211568, trueRootDuration);
                }
                var dpsValue: Float = Const.scaleHeroValueToTier(this.itemInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
                rtLiftedArg1.setAffectS(102, trueRootDuration, dpsValue, null);
                rtLiftedArg1.dx *= 0.5;
                rtLiftedArg1.dy *= 0.5;
            }
        };
        while (i < cast(n, Int) && super.consumeAmmo()) {
            var speed = cast(baseSpeed, Float) + cast(this.itemInf.props.buff, Float) * i;
            var a: Float = (this.owner.dir == 1 ? 0.0 : 3.14) - this.owner.dir * (minAng + i * (diffAngMin + Math.random() * (diffAngMax - diffAngMin)));
            var var123: Null<Float> = speed;
            if (var123 == null) {
                var123 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.owner, atk, a, var123, "smallArrow");
            b.init();
            b.enableDefaultGravity(speed);
            b.shootFromWeapon(this, 3.0 - i * (1.0 + Math.random()));
            var mainWeapon: tool.Cooldown.Weapon = super.getMainWeapon();
            var item3: tool.InventItem = mainWeapon.item;
            b.itemAmmoRef = item3;
            b.maxDist = (cast 11) * 10.0 * 24.0;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            {
            var fxPropsFxInnerColor: Int = cast(curSkillInf.fxProps.fxInnerColor, Int);
            var var45: en.BulletTail = en.BulletTail.Line(fxPropsFxInnerColor, 0.1 + Math.random() * 0.30000000000000004, null);
            b.tail = var45;
            }
            var bSpr: HSprite = b.spr;
            var rpLib: SpriteLib = null;
            var rpRand = Std.random;
            var lib2: SpriteLib = bSpr.lib;
            var rpIndex = 0;
            if (rpIndex < 0 || !lib2.groups.exists("smallBolt") || (lib2.groups.get("smallBolt") : LibGroup).frames .length <= rpIndex) {
                throw "Unknown group " + "smallBolt";
            }
            var var56 = rpRand == null ? Std.random : rpRand;
            var var160 = var56((lib2.groups.get("smallBolt") : LibGroup).frames.length);
            bSpr.set(rpLib, "smallBolt", var160);
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf2.glowColor;
            var glowColor3: Int = cast(glowColor2, Int);
            var var233: Null<Float> = cast 1;
            if (var233 == null) {
                var233 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(glowColor3, 1.2 * cast(var233, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
            this.owner.onInvisibilityBreakingAction();
            this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), a, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
            i++;
        }
        if (i > 0) {
            if (!this.disableSounds) {
                super.playReleaseSfx(null, null);
            }
            super.executeAffixes();
            this.affixesDone = false;
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.4 + i * 0.1);
            FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
            var owner2: en.Hero = this.owner;
            var var290: Float = -this.owner.dir * 0.3;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var295: Int = (var290 > 0.0 ? 1 : -1);
                var var305: Float = 0.5 + (owner2.dx + owner2.bdx + (var290 < 0.0 ? -var290 : var290)) * 5.0;
                var var307: Float;
                if (owner2.get_pf() == null) {
                    var307 = 0.0;
                } else {
                    var var311: Float = owner2.cx + owner2.xr;
                    var var314: Int;
                    if (var295 == -1) {
                        var314 = owner2.get_pf().left;
                    } else {
                        var pf: Platform = owner2.get_pf();
                        var314 = pf.left + pf.wid - 1 + 1;
                    }
                    var var323: Float = var311 - var314;
                    var307 = (var323 < 0.0 ? -var323 : var323);
                }
                if (var305 < var307) {
                    (cast owner2 : Entity).bump(var290, 0.0, true);
                }
            }
        }
    }

    public static function __anon_36345(rootDuration: __ClosureCtx_23431, shouldRoot: Entity, atk: Entity): Void {
        if ((switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, __param, _, _): __param; }) && (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, __param, _): __param; }).isSuccess() && Std.is(atk, en.Mob) && atk.life > 0) {
            var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast (switch (rootDuration) { case __ClosureCtx_23431.Ctx(__param, _, _, _): __param; }) : hl.types.ArrayObj<Dynamic>).array);
            var var12: Float = cast(array2[0], Float);
            var diminishingFactor: Float = atk.getDiminishingFactor(32, 2, 5, null);
            array2[0] = var12 * diminishingFactor;
            var var50: Float = cast((switch (rootDuration) { case __ClosureCtx_23431.Ctx(__param, _, _, _): __param; })[0], Float);
            atk.setAffectS(15, var50);
            var trueRootDuration: Float = atk.getHighestAffectDurationS(15);
            if (!atk.cd._hasSetF(1524629504, atk.cd.baseFps, false)) {
                (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).owner._level.fx.groundRoot((atk.cx + atk.xr) * 24.0, (atk.cy + atk.yr) * 24.0 - atk.hei * 0.5, 5211568, trueRootDuration);
            }
            var dpsValue: Float = Const.scaleHeroValueToTier((switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).itemInf.props.dps, (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).owner.getRelevantTierFor((switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).item)) * (1.0 + (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).item.getDamageBonus());
            atk.setAffectS(102, trueRootDuration, dpsValue, null);
            atk.dx *= 0.5;
            atk.dy *= 0.5;
        }
    }
}
