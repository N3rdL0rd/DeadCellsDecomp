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
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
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
        atk.onHit = function(rtLiftedArg: Entity, rtLiftedArg1: Entity): Void {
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
            var speed2: Null<Float> = speed;
            if (speed2 == null) {
                speed2 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.owner, atk, a, speed2, "smallArrow");
            b.init();
            b.enableDefaultGravity(speed);
            b.shootFromWeapon(this, 3.0 - i * (1.0 + Math.random()));
            var mainWeapon: tool.Cooldown.Weapon = super.getMainWeapon();
            var item: tool.InventItem = mainWeapon.item;
            b.itemAmmoRef = item;
            b.maxDist = (cast 11) * 10.0 * 24.0;
            var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
            {
            var fxPropsFxInnerColor: Int = cast(curSkillInf.fxProps.fxInnerColor, Int);
            var line: en.BulletTail = en.BulletTail.Line(fxPropsFxInnerColor, 0.1 + Math.random() * 0.30000000000000004, null);
            b.tail = line;
            }
            var bSpr: HSprite = b.spr;
            var rpLib: SpriteLib = null;
            var rpRand = Std.random;
            var lib: SpriteLib = bSpr.lib;
            var rpIndex = 0;
            if (rpIndex < 0 || !lib.groups.exists("smallBolt") || (lib.groups.get("smallBolt") : LibGroup).frames .length <= rpIndex) {
                throw "Unknown group " + "smallBolt";
            }
            var rpRand2 = rpRand == null ? Std.random : rpRand;
            var value = rpRand2((lib.groups.get("smallBolt") : LibGroup).frames.length);
            bSpr.set(rpLib, "smallBolt", value);
            var curSkillInf2: Rows.StrikeRow = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf2.glowColor;
            var glowColor3: Int = cast(glowColor2, Int);
            var value2: Null<Float> = cast 1;
            if (value2 == null) {
                value2 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(glowColor3, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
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
            var owner: en.Hero = this.owner;
            var value3: Float = -this.owner.dir * 0.3;
            if (owner.life > 0 && !owner.destroyed) {
                var n2: Int = (value3 > 0.0 ? 1 : -1);
                var value4: Float = 0.5 + (owner.dx + owner.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                var value5: Float;
                if (owner.get_pf() == null) {
                    value5 = 0.0;
                } else {
                    var value6: Float = owner.cx + owner.xr;
                    var left: Int;
                    if (n2 == -1) {
                        left = owner.get_pf().left;
                    } else {
                        var pf: Platform = owner.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value7: Float = value6 - left;
                    value5 = (value7 < 0.0 ? -value7 : value7);
                }
                if (value4 < value5) {
                    (cast owner : Entity).bump(value3, 0.0, true);
                }
            }
        }
    }
}
