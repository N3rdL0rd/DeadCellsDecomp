// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import level.Platform;

class MultiCrossBow extends tool.weap.BaseBow {
    public var angDir: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.angDir = Std.random(2) * 2 - 1;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function playShootAnim(): Void {
        var sprLib: SpriteLib = this.owner.spr.lib;
        var shootAnimId: String = super.getShootAnimId();
        var currentGroup: LibGroup = (shootAnimId == null ? sprLib.currentGroup : sprLib.groups.get(shootAnimId));
        var a: Array<Int> = currentGroup.anim;
        this.owner.spr.get_anim().playCustomSequence(super.getShootAnimId(), a[a.length - (4 + Std.random(3))], a[a.length - 1], null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        if (!super.consumeAmmo()) {
            return;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.onHit = function(b: Entity, e: Entity) {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var eCx: Int;
        var n: Int;
        var eYr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var n2: Int;
        var n3: Int;
        e.setAffectS(9, e.getDiminishingFactor(30, 10, 30, null) * 0.06);
        var propsBump: Float = cast(this.get_curSkillInf().props.bump, Float);
        if (propsBump > 0.0) {
            var value2: Float = b.dir * cast(this.get_curSkillInf().props.bump, Float);
            var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
            flag = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var value4: Float = value2 * rand * (flag ? 1.0 : 1.4) * e.getDiminishingFactor(31, 30, 90, null);
            e.bump(value4, 0.0, null);
        }
    };
        var value: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var angDir: Int = this.angDir;
        var propsBump2: Float = cast(super.get_curSkillInf().props.bump, Float);
        var a: Float = value + angDir * (Math.random() * propsBump2);
        var spd: Null<Float> = cast 1;
        if (spd == null) {
            spd = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, a, spd, "smallArrow");
        b.init();
        b.shootFromWeapon(this, 0, -2);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), 0.1 + Math.random() * 0.30000000000000004, null);
        var bSpr: HSprite = b.spr;
        var ctlGroup: SpriteLib = null;
        var ctlRandom = Std.random;
        var lib: SpriteLib = bSpr.lib;
        var ctlFrame = 0;
        if (ctlFrame < 0 || !lib.groups.exists("smallBolt") || (lib.groups.get("smallBolt") : LibGroup).frames.length <= ctlFrame) {
            throw "Unknown group " + "smallBolt";
        }
        var n4: Int = (ctlRandom == null ? Std.random : ctlRandom)((lib.groups.get("smallBolt") : LibGroup).frames.length);
                bSpr.set(ctlGroup, "smallBolt", n4);
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value6: Null<Float> = 1.5;
        if (value6 == null) {
            value6 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value6, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.beforeHit = (e, a) -> a.setTag(2, e.affects[15].length > 0);
        this.owner.onInvisibilityBreakingAction();
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), a, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null);
        }
        super.executeAffixes();
        this.affixesDone = false;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.4);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
        this.angDir *= -1;
    }
}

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
        atk.onHit = function(b: Entity, e: Entity): Void {
            if (shouldRoot && atk.isSuccess() && Std.is(e, en.Mob) && e.life > 0) {
                rootDuration *= e.getDiminishingFactor(32, 2, 5, null);
                e.setAffectS(15, cast(rootDuration, Float));
                var trueRootDuration: Float = e.getHighestAffectDurationS(15);
                if (!e.cd.hasSetF("repeaterRootFx", e.cd.baseFps, false)) {
                    this.owner._level.fx.groundRoot((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 5211568, trueRootDuration);
                }
                var dpsValue: Float = Const.scaleHeroValueToTier(this.itemInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
                e.setAffectS(102, trueRootDuration, dpsValue, null);
                e.dx *= 0.5;
                e.dy *= 0.5;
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
            var mainWeapon: tool.Weapon = super.getMainWeapon();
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
                var absDiff: Float;
                if (owner.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float = owner.cx + owner.xr;
                    var left: Int;
                    if (n2 == -1) {
                        left = owner.get_pf().left;
                    } else {
                        var pf: Platform = owner.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value4 < absDiff) {
                    (cast owner : Entity).bump(value3, 0.0, true);
                }
            }
        }
    }
}
