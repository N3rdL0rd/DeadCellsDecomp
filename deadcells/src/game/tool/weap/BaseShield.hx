// This file has been completely decompiled.
package tool.weap;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Weapon;
import en.Active;

class BaseShield extends tool.Weapon {
    public var holdAnimId: String;
    public var parryAnimId: String;
    public var canBeHeld: Bool;
    public var parriedSomething: Bool;
    public var startTimeF: Float;
    public var totalParryDurationS: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.totalParryDurationS = 0.0;
        this.startTimeF = 0.0;
        super(o, i);
        this.holdAnimId = "block";
        this.parryAnimId = "blockEnd";
        this.canBeHeld = this.wInfos.strikeChain[0].dynamicCharge == Data.Weapon_strikeChain_dynamicCharge.Holded;
        this.parriedSomething = false;
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public static function createCounterBullet(owner: en.Hero, item: tool.InventItem, sourceAtk: tool.atk.AttackData, cBullet: en.Bullet): en.Bullet {
        var values: Array<Float> = [80.0];
        var rtRand:libs.Rand = null;
        var value: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                var value2: Float = values[0];
                var value3: Float;
                if (rtRand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rtRand.seed * 16807.0) % 2147483647.0;
                    rtRand.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value4: Float = value2 * value3;
                var value5: Float;
                if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                    value5 = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0)));
                } else {
                    value5 = value4;
                }
                value = value5;
            }
        } else {
            if (rtRand == null) {
                var value6: Float = values[0];
                var rtUpper = values[1];
                value = value6 + Math.random() * (rtUpper - value6);
            } else {
                var value7: Float = values[0];
                var seed2: Float = (rtRand.seed * 16807.0) % 2147483647.0;
                rtRand.seed = seed2;
                value = value7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value7);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, value);
        atk.addTag(1);
        var source: Entity = sourceAtk.source;
        var ang: Float;
        if (source != null) {
            ang = Math.atan2((source.cy + source.yr) * 24.0 - source.hei * 0.5 - ((cBullet.cy + cBullet.yr) * 24.0 - cBullet.hei * 0.5), (source.cx + source.xr) * 24.0 - (cBullet.cx + cBullet.xr) * 24.0);
        } else {
            ang = Math.atan2(cBullet.dy + cBullet.bdy, cBullet.dx + cBullet.bdx) + 3.14;
        }
        if (cBullet.isHeavy) {
            var dir: Int;
            if (source != null) {
                dir = ((cBullet.cx + cBullet.xr) * 24.0 > (source.cx + source.xr) * 24.0 ? 1 : -1);
            } else {
                dir = (cBullet.dx > 0.0 ? 1 : -1);
            }
            ang += Const.value0("CounteredRock") * dir;
        }
        ang += Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var speed: Float = (cBullet.isHeavy ? Const.value1("CounteredRock") : 1.0);
        var color: Int = (cBullet.isHeavy ? 16754944 : (cBullet.ignoreWalls ? 685301 : 2219619));
        var b: en.bu.CounteredBullet = new en.bu.CounteredBullet(owner, cBullet, atk, ang, speed, color);
        b.init();
        b.ignoreWalls = cBullet.ignoreWalls;
        b.ignoreOneWays = cBullet.ignoreOneWays;
        b.ignoreGround = cBullet.ignoreGround;
        if (cBullet.isHeavy) {
            b.isHeavy = true;
            b.enableDefaultGravity(null);
        }
        b.pierceCount += 1;
        return b;
    }

    public override function initSkill(idx: Int, chainInf: Data.Weapon_strikeChain, s: tool.Weapon.WeaponSkill): Void {
        var chargeS: Float = chainInf.charge;
        var partialPct: Float = this.item.getShieldAbsorb();
        this.totalParryDurationS = chargeS;
        var preShortPressParryDurationS: Float = Const.value0("ShieldPreShortPressParryDuration");
        var assistModeMultiplier: Int = 1;
        var playedNonHeldParryAnim: Bool = false;
        s.dynOnChargeStart = () -> {
        var value: Float;

        assistModeMultiplier = (Main.ME.options.assistMode.easyParry ? 2 : 1);
        playedNonHeldParryAnim = false;
        this.startTimeF = pr.Game.ME.ftime;
        this.parriedSomething = false;
        var owner: en.Hero = this.owner;
        owner.setAffectS(96, (this.canBeHeld ? preShortPressParryDurationS : this.totalParryDurationS) * assistModeMultiplier, this.owner.getRelevantTierFor(this.item), null);
        this.owner.lastParryShield = this;
        if (this.canBeHeld) {
            this.owner.setAffectS(98, chargeS + 0.1, partialPct, null);
            if (this.item.hasAffix("ShieldBulletAbsorb")) {
                this.owner.setAffectS(99, chargeS + 0.1, Data.affix.byId.get("ShieldBulletAbsorb").props.prct, null);
            }
        }
        var reverse: AnimManager = this.owner.spr.get_anim().playCustomSequence(this.parryAnimId, 0, 4, null).reverse();
        reverse.play(this.holdAnimId, 1, true);
        reverse.stopOnLastFrame();
        this.onShieldChargeStart();
        return;
    };
        s.dynOnCharging = function(r:Float): Void {
            if (this.canBeHeld) {
                this.onShieldHolding(r);
            }
            if (this.canBeHeld && r >= 1.0) {
                this.executeAffixes();
                this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
                this.owner.setAffectS(98, 0.3, partialPct, null);
                if (this.item.hasAffix("ShieldBulletAbsorb")) {
                    this.owner.setAffectS(99, 0.3, Data.affix.byId.get("ShieldBulletAbsorb").props.prct, null);
                }
            }
            if (!this.canBeHeld && r >= 0.5) {
                this.executeAffixes();
            }
            if (!this.canBeHeld && r >= 0.5) {
                var playedNonHeldParryAnim2: Bool = playedNonHeldParryAnim;
                if (!playedNonHeldParryAnim2) {
                    playedNonHeldParryAnim = true;
                    var elapsedS: Float = (pr.Game.ME.ftime - this.startTimeF) / 60.0;
                    var parryDurationS: Float = this.totalParryDurationS * (Main.ME.options.assistMode.easyParry ? 2 : 1) - elapsedS;
                    this.owner.spr.get_anim().stopWithStateAnims();
                    var play: AnimManager;
                    play = this.owner.spr.get_anim().play(this.parryAnimId, null, null);
                    var sprLib: SpriteLib = this.owner.spr.lib;
                    var parryAnimId: String;
                    parryAnimId = this.parryAnimId;
                    var currentGroup: LibGroup = (parryAnimId == null ? sprLib.currentGroup : sprLib.groups.get(parryAnimId));
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = currentGroup.anim.length / (parryDurationS * 30.0);
                    }
                }
            }
        };
        var onShortPress: ((Float) -> Void) = function(ratio: Float) {
        if (pr.Game.ME == null) {
            return;
        }
        this.onShieldReleased();
        if (this.owner.affects[3].length > 0) {
            this.owner.removeAllAffects(98);
            this.owner.removeAllAffects(96);
            return;
        }
        if (!this.canBeHeld || ratio < 1.0) {
            this.startParry();
        } else {
            this.owner.removeAllAffects(98);
            this.owner.removeAllAffects(99);
            this.owner.spr.get_anim().stopWithStateAnims();
        }
    };
        s.dynOnChargeComplete = () -> {
        if (!this.canBeHeld) {
            onShortPress(1.0);
        }
        return;
    };
        s.dynOnInterrupt = function(r:Float): Void {
            onShortPress(r);
            var permanentId: Int = this.item.permanentId;
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.unset("pressToggleShield$permanentId");
        };
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        if (!this.canBeHeld) {
            return false;
        }
        return super.tryToCancel(byWeapon);
    }

    public function onShieldChargeStart(): Void {
    }

    public function onShieldReleased(): Void {
    }

    public function startParry(): Void {
        var elapsedS: Float = (pr.Game.ME.ftime - this.startTimeF) / 60.0;
        var parryDurationS: Float = this.totalParryDurationS * (Main.ME.options.assistMode.easyParry ? 2 : 1) - elapsedS;
        super.executeAffixes();
        this.owner.removeAllAffects(98);
        this.owner.removeAllAffects(99);
        this.owner._level.fx.shieldParryStart(this.owner, 4480637, null);
        this.owner.setAffectS(96, parryDurationS, this.owner.getRelevantTierFor(this.item), null);
        this.owner.lastParryShield = this;
        var play: AnimManager = this.owner.spr.get_anim().play(this.parryAnimId, null, null);
        var sprLib: SpriteLib = this.owner.spr.lib;
        var parryAnimId: String = this.parryAnimId;
        var currentGroup: LibGroup = (parryAnimId == null ? sprLib.currentGroup : sprLib.groups.get(parryAnimId));
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = currentGroup.anim.length / (parryDurationS * 30.0);
        }
        var value: Float = Const.value0("ShieldControlLock") - elapsedS;
        this.owner.lockControlsS((value < 0.0 ? 0.0 : value));
        this.onShieldStartParry();
    }

    public function onShieldStartParry(): Void {
        var a: tool.Area = new tool.Area(31.200000000000003, null);
        a.setRelativePos(this.owner, a.widPx / 24.0 * 24.0 * 0.5, 0.0);
        this.owner.tryToKickGrenades(a, this.item, 0.95 + Math.random() * 0.10000000000000009, this.owner.getRelevantTierFor(this.item), this, null);
    }

    public function onShieldEndParry(): Void {
        var chargeF2: Float = super.get_curSkill().chargeF;
        if (!(0.0 < chargeF2) && !this.parriedSomething) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("shieldLockPenalty", Const.value0("ShieldMissPenalty") * this.owner.cd.baseFps, false);
        }
        this.parriedSomething = false;
    }

    public function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        this.parriedSomething = true;
        if (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            en.loot.Ammo.dropFromEntity(sourceAtk.source, null, true);
        }
    }

    public function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
    }

    public function onShieldHolding(ratio: Float): Void {
    }

    public function beforeCounterAttackHit(sourceAtk: tool.atk.AttackData, counter: tool.atk.AttackData, fullParry: Bool): Void {
    }

    public function shieldCounterAttack(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var ar: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        ar.addTag(13);
        ar.setTag(25, fullParry);
        ar.setTag(1, fullParry);
        ar.setTag(2, fullParry);
        this.beforeCounterAttackHit(sourceAtk, ar, fullParry);
        tool.atk.AttackUtils.hit(ar, sourceAtk.source);
        if (ar.isSuccess()) {
            this.onShieldCounterSuccessful(sourceAtk, fullParry);
        }
    }

    public function counterGrenade(source: en.Grenade): Void {
        var repelled: Array<Entity> = cast source.counter(this.item, this.owner.getRelevantTierFor(this.item));
        for (e in repelled) {
            e.addAllAffixesFrom(this.item);
        }
        super.interrupt();
        this.requireRelease = true;
        this.owner.unlockControls();
        var owner: Entity = this.owner;
        this.owner.recoil(((owner == null ? source.dir : ((source.cx + source.xr) * 24.0 > (owner.cx + owner.xr) * 24.0 ? -1 : 1))) * 7);
        this.onShieldBlock(null, true);
    }

    public function counterBullet(sourceAtk: tool.atk.AttackData, cBullet: en.Bullet, fullParry: Bool): en.Bullet {
        if (cBullet.noParry) {
            return null;
        }
        cBullet.onCountered();
        if (cBullet.noCounterBullet) {
            return null;
        }
        this.parriedSomething = true;
        return tool.weap.BaseShield.createCounterBullet(this.owner, this.item, sourceAtk, cBullet);
    }

    public function parryInArea(area: tool.Area, fullParry: Bool): Void {
        var needParryFeedbacks: Bool = false;
        for (grenade in this.owner._level.getEntities(en.Grenade)) {
            var flag: Bool;
            if (grenade.life > 0 && !grenade.destroyed && grenade.parent != null && grenade.parent.isOpponent(this.owner)) {
                if (grenade.life > 0 && !grenade.destroyed) {
                    if (grenade.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var areaRelativeTo2: Entity = area.relativeTo;
                                var cx2: Int = areaRelativeTo2.cx;
                                var cx3: Float = areaRelativeTo2.cx;
                                var xr2: Float = areaRelativeTo2.xr;
                                var value2: Float = (cx3 + areaRelativeTo2.xr) * 24.0;
                                var areaRelativeTo: Entity = area.relativeTo;
                                value = value2 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx: Int = grenade.cx;
                            var grenadeCx2: Float = grenade.cx;
                            var grenadeXr: Float = grenade.xr;
                            var value3: Float = (grenadeCx2 + grenade.xr) * 24.0;
                            var grenadeRadius: Float = grenade.radius;
                            var diff: Float = value3 - grenade.radius;
                            var areaWidPx: Float = area.widPx;
                            var flag2: Bool;
                            if (value >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value5: Float;
                                if (area.relativeTo == null) {
                                    value5 = area.x;
                                } else {
                                    var areaRelativeTo3: Entity = area.relativeTo;
                                    var cx4: Int = areaRelativeTo3.cx;
                                    var cx5: Float = areaRelativeTo3.cx;
                                    var xr3: Float = areaRelativeTo3.xr;
                                    var value6: Float = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    var areaRelativeTo4: Entity = area.relativeTo;
                                    value5 = value6 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx3: Int = grenade.cx;
                                var grenadeCx4: Float = grenade.cx;
                                var grenadeXr2: Float = grenade.xr;
                                var value7: Float = (grenadeCx4 + grenade.xr) * 24.0;
                                var grenadeRadius2: Float = grenade.radius;
                                var value8: Float = value7 + grenade.radius;
                                var areaWidPx2: Float = area.widPx;
                                flag2 = value5 < value8 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.y;
                                } else {
                                    var areaRelativeTo5: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo6: Entity = area.relativeTo;
                                        var cy2: Int = areaRelativeTo6.cy;
                                        var cy3: Float = areaRelativeTo6.cy;
                                        var yr2: Float = areaRelativeTo6.yr;
                                        var value10: Float = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        var areaRelativeTo7: Entity = area.relativeTo;
                                        value9 = value10 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo8: Entity = area.relativeTo;
                                        var cy4: Int = areaRelativeTo8.cy;
                                        var cy5: Float = areaRelativeTo8.cy;
                                        var yr3: Float = areaRelativeTo8.yr;
                                        var value11: Float = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        var hei2: Float = areaRelativeTo8.hei;
                                        value9 = value11 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy: Int = grenade.cy;
                                var grenadeCy2: Float = grenade.cy;
                                var grenadeYr: Float = grenade.yr;
                                var value12: Float = (grenadeCy2 + grenade.yr) * 24.0;
                                var grenadeHei: Float = grenade.hei;
                                var value13: Float = value12 - grenade.hei * 0.5;
                                var grenadeHei2: Float = grenade.hei;
                                var value14: Float = value13 - grenade.hei * 0.5;
                                var areaWidPx3: Float = area.widPx;
                                flag3 = value9 >= value14 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value15: Float;
                                if (area.relativeTo == null) {
                                    value15 = area.y;
                                } else {
                                    var areaRelativeTo9: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo10: Entity = area.relativeTo;
                                        var cy6: Int = areaRelativeTo10.cy;
                                        var cy7: Float = areaRelativeTo10.cy;
                                        var yr4: Float = areaRelativeTo10.yr;
                                        var value16: Float = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        var areaRelativeTo11: Entity = area.relativeTo;
                                        value15 = value16 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity = area.relativeTo;
                                        var cy8: Int = areaRelativeTo12.cy;
                                        var cy9: Float = areaRelativeTo12.cy;
                                        var yr5: Float = areaRelativeTo12.yr;
                                        var value17: Float = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        var hei3: Float = areaRelativeTo12.hei;
                                        value15 = value17 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy3: Int = grenade.cy;
                                var grenadeCy4: Float = grenade.cy;
                                var grenadeYr2: Float = grenade.yr;
                                var value19: Float = (grenadeCy4 + grenade.yr) * 24.0;
                                var grenadeHei3: Float = grenade.hei;
                                var value20: Float = value19 - grenade.hei * 0.5;
                                var grenadeHei4: Float = grenade.hei;
                                var value21: Float = value20 + grenade.hei * 0.5;
                                var areaWidPx4: Float = area.widPx;
                                flag = value15 < value21 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value22: Float;
                            if (area.relativeTo == null) {
                                value22 = area.x;
                            } else {
                                var areaRelativeTo13: Entity = area.relativeTo;
                                var cx6: Int = areaRelativeTo13.cx;
                                var cx7: Float = areaRelativeTo13.cx;
                                var xr4: Float = areaRelativeTo13.xr;
                                var value23: Float = (cx7 + areaRelativeTo13.xr) * 24.0;
                                var areaRelativeTo14: Entity = area.relativeTo;
                                value22 = value23 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx5: Int = grenade.cx;
                            var grenadeCx6: Float = grenade.cx;
                            var grenadeXr3: Float = grenade.xr;
                            var value24: Float = (grenadeCx6 + grenade.xr) * 24.0;
                            var grenadeRadius3: Float = grenade.radius;
                            var diff: Float = value24 - grenade.radius;
                            var areaWidPx5: Float = area.widPx;
                            var flag4: Bool;
                            if (value22 >= diff - area.widPx * 0.5) {
                                var value26: Float;
                                if (area.relativeTo == null) {
                                    value26 = area.x;
                                } else {
                                    var areaRelativeTo15: Entity = area.relativeTo;
                                    var cx8: Int = areaRelativeTo15.cx;
                                    var cx9: Float = areaRelativeTo15.cx;
                                    var xr5: Float = areaRelativeTo15.xr;
                                    var value27: Float = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    var areaRelativeTo16: Entity = area.relativeTo;
                                    value26 = value27 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx7: Int = grenade.cx;
                                var grenadeCx8: Float = grenade.cx;
                                var grenadeXr4: Float = grenade.xr;
                                var value28: Float = (grenadeCx8 + grenade.xr) * 24.0;
                                var grenadeRadius4: Float = grenade.radius;
                                var value29: Float = value28 + grenade.radius;
                                var areaWidPx6: Float = area.widPx;
                                flag4 = value26 < value29 + area.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value30: Float;
                                if (area.relativeTo == null) {
                                    value30 = area.y;
                                } else {
                                    var areaRelativeTo17: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo18: Entity = area.relativeTo;
                                        var cy10: Int = areaRelativeTo18.cy;
                                        var cy11: Float = areaRelativeTo18.cy;
                                        var yr6: Float = areaRelativeTo18.yr;
                                        var value31: Float = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        var areaRelativeTo19: Entity = area.relativeTo;
                                        value30 = value31 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo20: Entity = area.relativeTo;
                                        var cy12: Int = areaRelativeTo20.cy;
                                        var cy13: Float = areaRelativeTo20.cy;
                                        var yr7: Float = areaRelativeTo20.yr;
                                        var value32: Float = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        var hei4: Float = areaRelativeTo20.hei;
                                        value30 = value32 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy5: Int = grenade.cy;
                                var grenadeCy6: Float = grenade.cy;
                                var grenadeYr3: Float = grenade.yr;
                                var value33: Float = (grenadeCy6 + grenade.yr) * 24.0;
                                var grenadeHei5: Float = grenade.hei;
                                var value34: Float = value33 - grenade.hei * 0.5;
                                var grenadeHei6: Float = grenade.hei;
                                var value35: Float = value34 - grenade.hei * 0.5;
                                var areaHeiPx: Float = area.heiPx;
                                flag5 = value30 >= value35 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value36: Float;
                                if (area.relativeTo == null) {
                                    value36 = area.y;
                                } else {
                                    var areaRelativeTo21: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo22: Entity = area.relativeTo;
                                        var cy14: Int = areaRelativeTo22.cy;
                                        var cy15: Float = areaRelativeTo22.cy;
                                        var yr8: Float = areaRelativeTo22.yr;
                                        var value37: Float = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        var areaRelativeTo23: Entity = area.relativeTo;
                                        value36 = value37 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo24: Entity = area.relativeTo;
                                        var cy16: Int = areaRelativeTo24.cy;
                                        var cy17: Float = areaRelativeTo24.cy;
                                        var yr9: Float = areaRelativeTo24.yr;
                                        var value38: Float = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        var hei5: Float = areaRelativeTo24.hei;
                                        value36 = value38 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy7: Int = grenade.cy;
                                var grenadeCy8: Float = grenade.cy;
                                var grenadeYr4: Float = grenade.yr;
                                var value39: Float = (grenadeCy8 + grenade.yr) * 24.0;
                                var grenadeHei7: Float = grenade.hei;
                                var value40: Float = value39 - grenade.hei * 0.5;
                                var grenadeHei8: Float = grenade.hei;
                                var value41: Float = value40 + grenade.hei * 0.5;
                                var areaHeiPx2: Float = area.heiPx;
                                flag = value36 < value41 + area.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value18: Float;
                            if (area.relativeTo == null) {
                                value18 = area.x;
                            } else {
                                var areaRelativeTo25: Entity = area.relativeTo;
                                var cx10: Int = areaRelativeTo25.cx;
                                var cx11: Float = areaRelativeTo25.cx;
                                var xr6: Float = areaRelativeTo25.xr;
                                var value42: Float = cx11 + areaRelativeTo25.xr;
                                var areaRelativeTo26: Entity = area.relativeTo;
                                value18 = value42 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value43: Float;
                            if (area.relativeTo == null) {
                                value43 = area.y;
                            } else {
                                var areaRelativeTo27: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo28: Entity = area.relativeTo;
                                    var cy18: Int = areaRelativeTo28.cy;
                                    var cy19: Float = areaRelativeTo28.cy;
                                    var yr10: Float = areaRelativeTo28.yr;
                                    var value44: Float = cy19 + areaRelativeTo28.yr;
                                    var areaRelativeTo29: Entity = area.relativeTo;
                                    value43 = value44 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo30: Entity = area.relativeTo;
                                    var cy20: Int = areaRelativeTo30.cy;
                                    var cy21: Float = areaRelativeTo30.cy;
                                    var yr11: Float = areaRelativeTo30.yr;
                                    var value45: Float = cy21 + areaRelativeTo30.yr;
                                    var hei6: Float = areaRelativeTo30.hei;
                                    value43 = value45 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            var grenadeCx9: Int = grenade.cx;
                            var grenadeCx10: Float = grenade.cx;
                            var grenadeXr5: Float = grenade.xr;
                            var value46: Float = (grenadeCx10 + grenade.xr) * 24.0;
                            var grenadeCy9: Int = grenade.cy;
                            var grenadeCy10: Float = grenade.cy;
                            var grenadeYr5: Float = grenade.yr;
                            var value47: Float = (grenadeCy10 + grenade.yr) * 24.0;
                            var grenadeHei9: Float = grenade.hei;
                            var value48: Float = value47 - grenade.hei * 0.5;
                            var areaWidPx7: Float = area.widPx;
                            var value49: Float = area.widPx / 24.0 * 24.0 * 0.5;
                            var grenadeRadius5: Float = grenade.radius;
                            var value50: Float = value49 + grenade.radius;
                            var areaWidPx8: Float = area.widPx;
                            var wid: Float = area.widPx / 24.0;
                            var grenadeRadius6: Float = grenade.radius;
                            flag = (value18 - value46) * (value18 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + grenade.radius);
                        } else {
                            var value52: Float;
                            if (area.relativeTo == null) {
                                value52 = area.x;
                            } else {
                                var areaRelativeTo31: Entity = area.relativeTo;
                                var cx12: Int = areaRelativeTo31.cx;
                                var cx13: Float = areaRelativeTo31.cx;
                                var xr7: Float = areaRelativeTo31.xr;
                                var value53: Float = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity = area.relativeTo;
                                value52 = value53 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx11: Int = grenade.cx;
                            var grenadeCx12: Float = grenade.cx;
                            var grenadeXr6: Float = grenade.xr;
                            var value54: Float = (grenadeCx12 + grenade.xr) * 24.0;
                            var areaWidPx9: Float = area.widPx;
                            var value55: Float = value52 - area.widPx * 0.5;
                            var grenadeRadius7: Float = grenade.radius;
                            var flag6: Bool;
                            if (value54 >= value55 - grenade.radius * 0.75) {
                                var value56: Float;
                                if (area.relativeTo == null) {
                                    value56 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity = area.relativeTo;
                                    var cx14: Int = areaRelativeTo33.cx;
                                    var cx15: Float = areaRelativeTo33.cx;
                                    var xr8: Float = areaRelativeTo33.xr;
                                    var value57: Float = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity = area.relativeTo;
                                    value56 = value57 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx13: Int = grenade.cx;
                                var grenadeCx14: Float = grenade.cx;
                                var grenadeXr7: Float = grenade.xr;
                                var value58: Float = grenadeCx14 + grenade.xr;
                                var areaWidPx10: Float = area.widPx;
                                var value59: Float = value56 + area.widPx * 0.5;
                                var grenadeRadius8: Float = grenade.radius;
                                flag6 = value58 * 24.0 < value59 + grenade.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value60: Float;
                                if (area.relativeTo == null) {
                                    value60 = area.y;
                                } else {
                                    var areaRelativeTo35: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo36: Entity = area.relativeTo;
                                        var cy22: Int = areaRelativeTo36.cy;
                                        var cy23: Float = areaRelativeTo36.cy;
                                        var yr12: Float = areaRelativeTo36.yr;
                                        var value61: Float = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity = area.relativeTo;
                                        value60 = value61 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity = area.relativeTo;
                                        var cy24: Int = areaRelativeTo38.cy;
                                        var cy25: Float = areaRelativeTo38.cy;
                                        var yr13: Float = areaRelativeTo38.yr;
                                        var value62: Float = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float = areaRelativeTo38.hei;
                                        value60 = value62 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy11: Int = grenade.cy;
                                var grenadeCy12: Float = grenade.cy;
                                var grenadeYr6: Float = grenade.yr;
                                var value63: Float = (grenadeCy12 + grenade.yr) * 24.0;
                                var grenadeHei10: Float = grenade.hei;
                                var value64: Float = value63 - grenade.hei * 0.5;
                                var areaHeiPx3: Float = area.heiPx;
                                var value65: Float = value60 - area.heiPx * 0.5;
                                var grenadeRadius9: Float = grenade.radius;
                                flag7 = value64 >= value65 - grenade.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value66: Float;
                                if (area.relativeTo == null) {
                                    value66 = area.y;
                                } else {
                                    var areaRelativeTo39: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo40: Entity = area.relativeTo;
                                        var cy26: Int = areaRelativeTo40.cy;
                                        var cy27: Float = areaRelativeTo40.cy;
                                        var yr14: Float = areaRelativeTo40.yr;
                                        var value67: Float = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity = area.relativeTo;
                                        value66 = value67 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity = area.relativeTo;
                                        var cy28: Int = areaRelativeTo42.cy;
                                        var cy29: Float = areaRelativeTo42.cy;
                                        var yr15: Float = areaRelativeTo42.yr;
                                        var value68: Float = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float = areaRelativeTo42.hei;
                                        value66 = value68 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy13: Int = grenade.cy;
                                var grenadeCy14: Float = grenade.cy;
                                var grenadeYr7: Float = grenade.yr;
                                var value69: Float = (grenadeCy14 + grenade.yr) * 24.0;
                                var grenadeHei11: Float = grenade.hei;
                                var value70: Float = value69 - grenade.hei * 0.5;
                                var areaHeiPx4: Float = area.heiPx;
                                var value71: Float = value66 + area.heiPx * 0.5;
                                var grenadeRadius10: Float = grenade.radius;
                                flag = value70 < value71 + grenade.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                this.counterGrenade(grenade);
            }
        }
        for (bullet in this.owner._level.getEntities(en.Bullet)) {
            var flag8: Bool;
            if (bullet.life > 0 && !bullet.destroyed && bullet.parent != null && bullet.parent.isOpponent(this.owner)) {
                if (bullet.life > 0 && !bullet.destroyed) {
                    if (bullet.useRectHitbox) {
                        if (area.isCircle) {
                            var value72: Float;
                            if (area.relativeTo == null) {
                                value72 = area.x;
                            } else {
                                var areaRelativeTo43: Entity = area.relativeTo;
                                var cx16: Int = areaRelativeTo43.cx;
                                var cx17: Float = areaRelativeTo43.cx;
                                var xr9: Float = areaRelativeTo43.xr;
                                var value73: Float = (cx17 + areaRelativeTo43.xr) * 24.0;
                                var areaRelativeTo44: Entity = area.relativeTo;
                                value72 = value73 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx: Int = bullet.cx;
                            var bulletCx2: Float = bullet.cx;
                            var bulletXr: Float = bullet.xr;
                            var value74: Float = (bulletCx2 + bullet.xr) * 24.0;
                            var bulletRadius: Float = bullet.radius;
                            var diff: Float = value74 - bullet.radius;
                            var areaWidPx11: Float = area.widPx;
                            var flag9: Bool;
                            if (value72 >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value76: Float;
                                if (area.relativeTo == null) {
                                    value76 = area.x;
                                } else {
                                    var areaRelativeTo45: Entity = area.relativeTo;
                                    var cx18: Int = areaRelativeTo45.cx;
                                    var cx19: Float = areaRelativeTo45.cx;
                                    var xr10: Float = areaRelativeTo45.xr;
                                    var value77: Float = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    var areaRelativeTo46: Entity = area.relativeTo;
                                    value76 = value77 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx3: Int = bullet.cx;
                                var bulletCx4: Float = bullet.cx;
                                var bulletXr2: Float = bullet.xr;
                                var value78: Float = (bulletCx4 + bullet.xr) * 24.0;
                                var bulletRadius2: Float = bullet.radius;
                                var value79: Float = value78 + bullet.radius;
                                var areaWidPx12: Float = area.widPx;
                                flag9 = value76 < value79 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                            var flag10: Bool;
                            if (flag9) {
                                var value80: Float;
                                if (area.relativeTo == null) {
                                    value80 = area.y;
                                } else {
                                    var areaRelativeTo47: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo48: Entity = area.relativeTo;
                                        var cy30: Int = areaRelativeTo48.cy;
                                        var cy31: Float = areaRelativeTo48.cy;
                                        var yr16: Float = areaRelativeTo48.yr;
                                        var value81: Float = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        var areaRelativeTo49: Entity = area.relativeTo;
                                        value80 = value81 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo50: Entity = area.relativeTo;
                                        var cy32: Int = areaRelativeTo50.cy;
                                        var cy33: Float = areaRelativeTo50.cy;
                                        var yr17: Float = areaRelativeTo50.yr;
                                        var value82: Float = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        var hei9: Float = areaRelativeTo50.hei;
                                        value80 = value82 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy: Int = bullet.cy;
                                var bulletCy2: Float = bullet.cy;
                                var bulletYr: Float = bullet.yr;
                                var value83: Float = (bulletCy2 + bullet.yr) * 24.0;
                                var bulletHei: Float = bullet.hei;
                                var value84: Float = value83 - bullet.hei * 0.5;
                                var bulletHei2: Float = bullet.hei;
                                var value85: Float = value84 - bullet.hei * 0.5;
                                var areaWidPx13: Float = area.widPx;
                                flag10 = value80 >= value85 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag10 = false;
                            }
                            if (flag10) {
                                var value86: Float;
                                if (area.relativeTo == null) {
                                    value86 = area.y;
                                } else {
                                    var areaRelativeTo51: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo52: Entity = area.relativeTo;
                                        var cy34: Int = areaRelativeTo52.cy;
                                        var cy35: Float = areaRelativeTo52.cy;
                                        var yr18: Float = areaRelativeTo52.yr;
                                        var value87: Float = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        var areaRelativeTo53: Entity = area.relativeTo;
                                        value86 = value87 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo54: Entity = area.relativeTo;
                                        var cy36: Int = areaRelativeTo54.cy;
                                        var cy37: Float = areaRelativeTo54.cy;
                                        var yr19: Float = areaRelativeTo54.yr;
                                        var value88: Float = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        var hei10: Float = areaRelativeTo54.hei;
                                        value86 = value88 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy3: Int = bullet.cy;
                                var bulletCy4: Float = bullet.cy;
                                var bulletYr2: Float = bullet.yr;
                                var value89: Float = (bulletCy4 + bullet.yr) * 24.0;
                                var bulletHei3: Float = bullet.hei;
                                var value90: Float = value89 - bullet.hei * 0.5;
                                var bulletHei4: Float = bullet.hei;
                                var value91: Float = value90 + bullet.hei * 0.5;
                                var areaWidPx14: Float = area.widPx;
                                flag8 = value86 < value91 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag8 = false;
                            }
                        } else {
                            var value92: Float;
                            if (area.relativeTo == null) {
                                value92 = area.x;
                            } else {
                                var areaRelativeTo55: Entity = area.relativeTo;
                                var cx20: Int = areaRelativeTo55.cx;
                                var cx21: Float = areaRelativeTo55.cx;
                                var xr11: Float = areaRelativeTo55.xr;
                                var value93: Float = (cx21 + areaRelativeTo55.xr) * 24.0;
                                var areaRelativeTo56: Entity = area.relativeTo;
                                value92 = value93 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx5: Int = bullet.cx;
                            var bulletCx6: Float = bullet.cx;
                            var bulletXr3: Float = bullet.xr;
                            var value94: Float = (bulletCx6 + bullet.xr) * 24.0;
                            var bulletRadius3: Float = bullet.radius;
                            var diff: Float = value94 - bullet.radius;
                            var areaWidPx15: Float = area.widPx;
                            var flag11: Bool;
                            if (value92 >= diff - area.widPx * 0.5) {
                                var value96: Float;
                                if (area.relativeTo == null) {
                                    value96 = area.x;
                                } else {
                                    var areaRelativeTo57: Entity = area.relativeTo;
                                    var cx22: Int = areaRelativeTo57.cx;
                                    var cx23: Float = areaRelativeTo57.cx;
                                    var xr12: Float = areaRelativeTo57.xr;
                                    var value97: Float = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    var areaRelativeTo58: Entity = area.relativeTo;
                                    value96 = value97 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx7: Int = bullet.cx;
                                var bulletCx8: Float = bullet.cx;
                                var bulletXr4: Float = bullet.xr;
                                var value98: Float = (bulletCx8 + bullet.xr) * 24.0;
                                var bulletRadius4: Float = bullet.radius;
                                var value99: Float = value98 + bullet.radius;
                                var areaWidPx16: Float = area.widPx;
                                flag11 = value96 < value99 + area.widPx * 0.5;
                            } else {
                                flag11 = false;
                            }
                            var flag12: Bool;
                            if (flag11) {
                                var value100: Float;
                                if (area.relativeTo == null) {
                                    value100 = area.y;
                                } else {
                                    var areaRelativeTo59: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo60: Entity = area.relativeTo;
                                        var cy38: Int = areaRelativeTo60.cy;
                                        var cy39: Float = areaRelativeTo60.cy;
                                        var yr20: Float = areaRelativeTo60.yr;
                                        var value101: Float = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        var areaRelativeTo61: Entity = area.relativeTo;
                                        value100 = value101 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo62: Entity = area.relativeTo;
                                        var cy40: Int = areaRelativeTo62.cy;
                                        var cy41: Float = areaRelativeTo62.cy;
                                        var yr21: Float = areaRelativeTo62.yr;
                                        var value102: Float = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        var hei11: Float = areaRelativeTo62.hei;
                                        value100 = value102 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy5: Int = bullet.cy;
                                var bulletCy6: Float = bullet.cy;
                                var bulletYr3: Float = bullet.yr;
                                var value103: Float = (bulletCy6 + bullet.yr) * 24.0;
                                var bulletHei5: Float = bullet.hei;
                                var value104: Float = value103 - bullet.hei * 0.5;
                                var bulletHei6: Float = bullet.hei;
                                var value105: Float = value104 - bullet.hei * 0.5;
                                var areaHeiPx5: Float = area.heiPx;
                                flag12 = value100 >= value105 - area.heiPx * 0.5;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                var value106: Float;
                                if (area.relativeTo == null) {
                                    value106 = area.y;
                                } else {
                                    var areaRelativeTo63: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo64: Entity = area.relativeTo;
                                        var cy42: Int = areaRelativeTo64.cy;
                                        var cy43: Float = areaRelativeTo64.cy;
                                        var yr22: Float = areaRelativeTo64.yr;
                                        var value107: Float = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        var areaRelativeTo65: Entity = area.relativeTo;
                                        value106 = value107 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo66: Entity = area.relativeTo;
                                        var cy44: Int = areaRelativeTo66.cy;
                                        var cy45: Float = areaRelativeTo66.cy;
                                        var yr23: Float = areaRelativeTo66.yr;
                                        var value108: Float = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        var hei12: Float = areaRelativeTo66.hei;
                                        value106 = value108 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy7: Int = bullet.cy;
                                var bulletCy8: Float = bullet.cy;
                                var bulletYr4: Float = bullet.yr;
                                var value109: Float = (bulletCy8 + bullet.yr) * 24.0;
                                var bulletHei7: Float = bullet.hei;
                                var value110: Float = value109 - bullet.hei * 0.5;
                                var bulletHei8: Float = bullet.hei;
                                var value111: Float = value110 + bullet.hei * 0.5;
                                var areaHeiPx6: Float = area.heiPx;
                                flag8 = value106 < value111 + area.heiPx * 0.5;
                            } else {
                                flag8 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value112: Float;
                            if (area.relativeTo == null) {
                                value112 = area.x;
                            } else {
                                var areaRelativeTo67: Entity = area.relativeTo;
                                var cx24: Int = areaRelativeTo67.cx;
                                var cx25: Float = areaRelativeTo67.cx;
                                var xr13: Float = areaRelativeTo67.xr;
                                var value113: Float = cx25 + areaRelativeTo67.xr;
                                var areaRelativeTo68: Entity = area.relativeTo;
                                value112 = value113 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value114: Float;
                            if (area.relativeTo == null) {
                                value114 = area.y;
                            } else {
                                var areaRelativeTo69: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo70: Entity = area.relativeTo;
                                    var cy46: Int = areaRelativeTo70.cy;
                                    var cy47: Float = areaRelativeTo70.cy;
                                    var yr24: Float = areaRelativeTo70.yr;
                                    var value115: Float = cy47 + areaRelativeTo70.yr;
                                    var areaRelativeTo71: Entity = area.relativeTo;
                                    value114 = value115 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo72: Entity = area.relativeTo;
                                    var cy48: Int = areaRelativeTo72.cy;
                                    var cy49: Float = areaRelativeTo72.cy;
                                    var yr25: Float = areaRelativeTo72.yr;
                                    var value116: Float = cy49 + areaRelativeTo72.yr;
                                    var hei13: Float = areaRelativeTo72.hei;
                                    value114 = value116 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            var bulletCx9: Int = bullet.cx;
                            var bulletCx10: Float = bullet.cx;
                            var bulletXr5: Float = bullet.xr;
                            var value117: Float = (bulletCx10 + bullet.xr) * 24.0;
                            var bulletCy9: Int = bullet.cy;
                            var bulletCy10: Float = bullet.cy;
                            var bulletYr5: Float = bullet.yr;
                            var value118: Float = (bulletCy10 + bullet.yr) * 24.0;
                            var bulletHei9: Float = bullet.hei;
                            var value119: Float = value118 - bullet.hei * 0.5;
                            var areaWidPx17: Float = area.widPx;
                            var value120: Float = area.widPx / 24.0 * 24.0 * 0.5;
                            var bulletRadius5: Float = bullet.radius;
                            var value121: Float = value120 + bullet.radius;
                            var areaWidPx18: Float = area.widPx;
                            var wid: Float = area.widPx / 24.0;
                            var bulletRadius6: Float = bullet.radius;
                            flag8 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (wid * 24.0 * 0.5 + bullet.radius);
                        } else {
                            var value123: Float;
                            if (area.relativeTo == null) {
                                value123 = area.x;
                            } else {
                                var areaRelativeTo73: Entity = area.relativeTo;
                                var cx26: Int = areaRelativeTo73.cx;
                                var cx27: Float = areaRelativeTo73.cx;
                                var xr14: Float = areaRelativeTo73.xr;
                                var value124: Float = cx27 + areaRelativeTo73.xr;
                                var areaRelativeTo74: Entity = area.relativeTo;
                                value123 = value124 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx11: Int = bullet.cx;
                            var bulletCx12: Float = bullet.cx;
                            var bulletXr6: Float = bullet.xr;
                            var value125: Float = (bulletCx12 + bullet.xr) * 24.0;
                            var areaWidPx19: Float = area.widPx;
                            var value126: Float = value123 - area.widPx * 0.5;
                            var bulletRadius7: Float = bullet.radius;
                            var flag13: Bool;
                            if (value125 >= value126 - bullet.radius * 0.75) {
                                var value127: Float;
                                if (area.relativeTo == null) {
                                    value127 = area.x;
                                } else {
                                    var areaRelativeTo75: Entity = area.relativeTo;
                                    var cx28: Int = areaRelativeTo75.cx;
                                    var cx29: Float = areaRelativeTo75.cx;
                                    var xr15: Float = areaRelativeTo75.xr;
                                    var value128: Float = cx29 + areaRelativeTo75.xr;
                                    var areaRelativeTo76: Entity = area.relativeTo;
                                    value127 = value128 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx13: Int = bullet.cx;
                                var bulletCx14: Float = bullet.cx;
                                var bulletXr7: Float = bullet.xr;
                                var value129: Float = bulletCx14 + bullet.xr;
                                var areaWidPx20: Float = area.widPx;
                                var value130: Float = value127 + area.widPx * 0.5;
                                var bulletRadius8: Float = bullet.radius;
                                flag13 = value129 * 24.0 < value130 + bullet.radius * 0.75;
                            } else {
                                flag13 = false;
                            }
                            var flag14: Bool;
                            if (flag13) {
                                var value131: Float;
                                if (area.relativeTo == null) {
                                    value131 = area.y;
                                } else {
                                    var areaRelativeTo77: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo78: Entity = area.relativeTo;
                                        var cy50: Int = areaRelativeTo78.cy;
                                        var cy51: Float = areaRelativeTo78.cy;
                                        var yr26: Float = areaRelativeTo78.yr;
                                        var value132: Float = cy51 + areaRelativeTo78.yr;
                                        var areaRelativeTo79: Entity = area.relativeTo;
                                        value131 = value132 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo80: Entity = area.relativeTo;
                                        var cy52: Int = areaRelativeTo80.cy;
                                        var cy53: Float = areaRelativeTo80.cy;
                                        var yr27: Float = areaRelativeTo80.yr;
                                        var value133: Float = cy53 + areaRelativeTo80.yr;
                                        var hei14: Float = areaRelativeTo80.hei;
                                        value131 = value133 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy11: Int = bullet.cy;
                                var bulletCy12: Float = bullet.cy;
                                var bulletYr6: Float = bullet.yr;
                                var value134: Float = (bulletCy12 + bullet.yr) * 24.0;
                                var bulletHei10: Float = bullet.hei;
                                var value135: Float = value134 - bullet.hei * 0.5;
                                var areaHeiPx7: Float = area.heiPx;
                                var value136: Float = value131 - area.heiPx * 0.5;
                                var bulletRadius9: Float = bullet.radius;
                                flag14 = value135 >= value136 - bullet.radius * 0.75;
                            } else {
                                flag14 = false;
                            }
                            if (flag14) {
                                var value137: Float;
                                if (area.relativeTo == null) {
                                    value137 = area.y;
                                } else {
                                    var areaRelativeTo81: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo82: Entity = area.relativeTo;
                                        var cy54: Int = areaRelativeTo82.cy;
                                        var cy55: Float = areaRelativeTo82.cy;
                                        var yr28: Float = areaRelativeTo82.yr;
                                        var value138: Float = cy55 + areaRelativeTo82.yr;
                                        var areaRelativeTo83: Entity = area.relativeTo;
                                        value137 = value138 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo84: Entity = area.relativeTo;
                                        var cy56: Int = areaRelativeTo84.cy;
                                        var cy57: Float = areaRelativeTo84.cy;
                                        var yr29: Float = areaRelativeTo84.yr;
                                        var value139: Float = cy57 + areaRelativeTo84.yr;
                                        var hei15: Float = areaRelativeTo84.hei;
                                        value137 = value139 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy13: Int = bullet.cy;
                                var bulletCy14: Float = bullet.cy;
                                var bulletYr7: Float = bullet.yr;
                                var value140: Float = (bulletCy14 + bullet.yr) * 24.0;
                                var bulletHei11: Float = bullet.hei;
                                var value141: Float = value140 - bullet.hei * 0.5;
                                var areaHeiPx8: Float = area.heiPx;
                                var value142: Float = value137 + area.heiPx * 0.5;
                                var bulletRadius10: Float = bullet.radius;
                                flag8 = value141 < value142 + bullet.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                        }
                    }
                } else {
                    flag8 = false;
                }
            } else {
                flag8 = false;
            }
            if (flag8 && !bullet.noParry && bullet.atk != null && !bullet.atk.hasTag(7)) {
                var bulletAtk: tool.atk.AttackData = bullet.atk;
                this.counterBullet(bullet.atk, bullet, fullParry);
                bullet.block(true);
                needParryFeedbacks = true;
            }
        }
        if (needParryFeedbacks) {
            this.triggerParryFeedbacks();
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
    var owner2: en.Hero = this.owner;
    if ((owner2.life > 0 && !owner2.destroyed && this.owner.lastParryShield == this && a.hitResult == HitResult.Block || this.owner.get_isRollParry() && this.owner.inventory != null && this.owner.inventory.getBackpackWeapon() == this.item) && !a.hasTag(7)) {
        this.triggerParryFeedbacks();
        this.applyStunAndBumpFromParry(a);
        var kindId: String = this.item.getKindId();
        if (kindId != "HoldShield" && this.item.getKindId() != "AlucardShield") {
            super.interrupt();
            this.requireRelease = true;
        }
        this.owner.unlockControls();
        this.owner.recoil(a.dirSourceToTarget() * 7);
        this.onShieldBlock(a, true);
        if (a.carrier != null) {
            if (Std.is((a.carrier != null ? a.carrier : a.source), en.Bullet)) {
                this.counterBullet(a, (cast (a.carrier != null ? a.carrier : a.source) : en.Bullet), true);
            } else {
                if (this.owner.cd.has("BackPack_Shield_Active")) {
                    var cd: tool.Cooldown = this.owner.cd;
                    cd.unset("BackPack_Shield_Active");
                    this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast(Data.item.byId.get("P_Backpack_Shield").props.cooldown, Float));
                }
            }
        } else {
            if (this.owner.cd.has("BackPack_Shield_Active")) {
                var cd: tool.Cooldown = this.owner.cd;
                cd.unset("BackPack_Shield_Active");
                this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast(Data.item.byId.get("P_Backpack_Shield").props.cooldown, Float));
            }
        }
        var aSourceAlive: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            aSourceAlive = false;
        } else {
            var aSource: Entity = a.source;
            aSourceAlive = aSource.life > 0 && !aSource.destroyed;
        }
        if (aSourceAlive) {
            this.shieldCounterAttack(a, true);
        }
    }
    if (a.hitResult == HitResult.Partial && !a.hasTag(7) && super.get_curSkill() != null && super.get_curSkill().chargeF > 0.0) {
        this.applyStunAndBumpFromParry(a);
        this.owner.spr.get_anim().playCustomSequence(this.parryAnimId, 0, 4, null);
        this.owner.recoil(a.dirSourceToTarget() * 7);
        var owner4: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.hitLines((owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.owner.dir, 16777215, null);
        super.playHitSfx(null, null);
        this.onShieldBlock(a, false);
        if (a.carrier != null) {
            var carrier: Entity = (a.carrier != null ? a.carrier : a.source);
            var is3: Bool = Std.is(carrier, en.Bullet);
            if (is3) {
                var carrier2: Entity = (a.carrier != null ? a.carrier : a.source);
                this.counterBullet(a, (cast carrier2 : en.Bullet), false);
            }
        }
        var aSourceAlive: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            aSourceAlive = false;
        } else {
            var aSource2: Entity = a.source;
            aSourceAlive = aSource2.life > 0 && !aSource2.destroyed;
        }
        if (aSourceAlive) {
            this.shieldCounterAttack(a, false);
        }
    }
}

    public function triggerParryFeedbacks(): Void {
        this.owner.popText(Lang.t._("Parade !"), 65535);
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.1;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this.owner._level.fx.customMask(9353156, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this.owner._level.fx.frontShieldHit(this.owner, 6921449);
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
        super.playHitSfx(null, null);
    }

    public function applyStunAndBumpFromParry(a: tool.atk.AttackData): Void {
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var aSource: Entity = a.source;
            aSource.dx *= 0.5;
            var aSource2: Entity = a.source;
            aSource2.dy *= 0.5;
            a.source.bump(this.owner.dir * 0.05, 0.0, null);
            if (!a.hasTag(22)) {
                a.source.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float));
            }
        }
    }
}
