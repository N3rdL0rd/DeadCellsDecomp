// This file has been completely decompiled.
package tool.weap;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.__ClosureCtx_22661;
import tool.Cooldown.__ClosureCtx_22664;
import tool.Cooldown.Weapon;
import en.Active;

class BaseShield extends tool.Cooldown.Weapon {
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
        this.canBeHeld = this.wInfos.strikeChain[0].dynamicCharge == 1;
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
                var value2: Float;
                value2 = values[0];
                var value3: Float;
                if (rtRand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rtRand.seed * 16807.0) % 2147483647.0;
                    rtRand.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value4: Float;
                value4 = value2 * value3;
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
                var value6: Float;
                value6 = values[0];
                var rtUpper = values[1];
                value = value6 + Math.random() * (rtUpper - value6);
            } else {
                var value7: Float;
                value7 = values[0];
                var seed2: Float;
                seed2 = (rtRand.seed * 16807.0) % 2147483647.0;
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
            ang += 0.3 * dir;
        }
        ang += Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var speed: Float = (cBullet.isHeavy ? 1.5 : 1.0);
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

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
        var chargeS: Float = chainInf.charge;
        var partialPct: Float = this.item.getShieldAbsorb();
        this.totalParryDurationS = chargeS;
        var preShortPressParryDurationS: Float = 0.2;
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
                this.owner.setAffectS(99, chargeS + 0.1, (cast Data.affix.byId.get("ShieldBulletAbsorb") : Rows.AffixRow).props.prct, null);
            }
        }
        var reverse: AnimManager = this.owner.spr.get_anim().playCustomSequence(this.parryAnimId, 0, 4, null).reverse();
        reverse.play(this.holdAnimId, 1, true);
        reverse.stopOnLastFrame();
        this.onShieldChargeStart();
        return;
    };
        s.dynOnCharging = function(rtElapsed:Float): Void {
            if (this.canBeHeld) {
                this.onShieldHolding(rtElapsed);
            }
            if (this.canBeHeld && rtElapsed >= 1.0) {
                this.executeAffixes();
                this.owner.spr.get_anim().play(this.holdAnimId, null, null).stopOnLastFrame();
                this.owner.setAffectS(98, 0.3, partialPct, null);
                if (this.item.hasAffix("ShieldBulletAbsorb")) {
                    this.owner.setAffectS(99, 0.3, (cast Data.affix.byId.get("ShieldBulletAbsorb") : Rows.AffixRow).props.prct, null);
                }
            }
            if (!this.canBeHeld && rtElapsed >= 0.5) {
                this.executeAffixes();
            }
            if (!this.canBeHeld && rtElapsed >= 0.5) {
                var playedNonHeldParryAnim2: Bool = playedNonHeldParryAnim;
                if (!playedNonHeldParryAnim2) {
                    playedNonHeldParryAnim = true;
                    var elapsedS: Float;
                    elapsedS = (pr.Game.ME.ftime - this.startTimeF) / 60.0;
                    var parryDurationS: Float;
                    parryDurationS = this.totalParryDurationS * (Main.ME.options.assistMode.easyParry ? 2 : 1) - elapsedS;
                    this.owner.spr.get_anim().stopWithStateAnims();
                    var play: AnimManager;
                    play = this.owner.spr.get_anim().play(this.parryAnimId, null, null);
                    var sprLib: SpriteLib;
                    sprLib = this.owner.spr.lib;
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
        s.dynOnInterrupt = function(rtElapsed:Float): Void {
            onShortPress(rtElapsed);
            var permanentId: Int = this.item.permanentId;
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._unsetK(1344274432);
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
        var value: Float = 0.5 - elapsedS;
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
            ownerCd._setF(1348468736, 0.6 * this.owner.cd.baseFps, false);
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
        for (grenade in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            var flag: Bool;
            if (grenade.life > 0 && !grenade.destroyed && grenade.parent != null && grenade.parent.isOpponent(this.owner)) {
                if (grenade.life > 0 && !grenade.destroyed) {
                    if (grenade.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                var cx2: Int;
                                cx2 = areaRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = areaRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = areaRelativeTo2.xr;
                                var value2: Float;
                                value2 = (cx3 + areaRelativeTo2.xr) * 24.0;
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                value = value2 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx: Int;
                            grenadeCx = grenade.cx;
                            var grenadeCx2: Float;
                            grenadeCx2 = grenade.cx;
                            var grenadeXr: Float;
                            grenadeXr = grenade.xr;
                            var value3: Float;
                            value3 = (grenadeCx2 + grenade.xr) * 24.0;
                            var grenadeRadius: Float;
                            grenadeRadius = grenade.radius;
                            var value4: Float;
                            value4 = value3 - grenade.radius;
                            var areaWidPx: Float;
                            areaWidPx = area.widPx;
                            var flag2: Bool;
                            if (value >= value4 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value5: Float;
                                if (area.relativeTo == null) {
                                    value5 = area.x;
                                } else {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    var cx4: Int;
                                    cx4 = areaRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = areaRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = areaRelativeTo3.xr;
                                    var value6: Float;
                                    value6 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    value5 = value6 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx3: Int;
                                grenadeCx3 = grenade.cx;
                                var grenadeCx4: Float;
                                grenadeCx4 = grenade.cx;
                                var grenadeXr2: Float;
                                grenadeXr2 = grenade.xr;
                                var value7: Float;
                                value7 = (grenadeCx4 + grenade.xr) * 24.0;
                                var grenadeRadius2: Float;
                                grenadeRadius2 = grenade.radius;
                                var value8: Float;
                                value8 = value7 + grenade.radius;
                                var areaWidPx2: Float;
                                areaWidPx2 = area.widPx;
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
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo6: Entity;
                                        areaRelativeTo6 = area.relativeTo;
                                        var cy2: Int;
                                        cy2 = areaRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = areaRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = areaRelativeTo6.yr;
                                        var value10: Float;
                                        value10 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        var areaRelativeTo7: Entity;
                                        areaRelativeTo7 = area.relativeTo;
                                        value9 = value10 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo8: Entity;
                                        areaRelativeTo8 = area.relativeTo;
                                        var cy4: Int;
                                        cy4 = areaRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = areaRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = areaRelativeTo8.yr;
                                        var value11: Float;
                                        value11 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = areaRelativeTo8.hei;
                                        value9 = value11 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy: Int;
                                grenadeCy = grenade.cy;
                                var grenadeCy2: Float;
                                grenadeCy2 = grenade.cy;
                                var grenadeYr: Float;
                                grenadeYr = grenade.yr;
                                var value12: Float;
                                value12 = (grenadeCy2 + grenade.yr) * 24.0;
                                var grenadeHei: Float;
                                grenadeHei = grenade.hei;
                                var value13: Float;
                                value13 = value12 - grenade.hei * 0.5;
                                var grenadeHei2: Float;
                                grenadeHei2 = grenade.hei;
                                var value14: Float;
                                value14 = value13 - grenade.hei * 0.5;
                                var areaWidPx3: Float;
                                areaWidPx3 = area.widPx;
                                flag3 = value9 >= value14 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value15: Float;
                                if (area.relativeTo == null) {
                                    value15 = area.y;
                                } else {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo10: Entity;
                                        areaRelativeTo10 = area.relativeTo;
                                        var cy6: Int;
                                        cy6 = areaRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = areaRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = areaRelativeTo10.yr;
                                        var value16: Float;
                                        value16 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        var areaRelativeTo11: Entity;
                                        areaRelativeTo11 = area.relativeTo;
                                        value15 = value16 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity;
                                        areaRelativeTo12 = area.relativeTo;
                                        var cy8: Int;
                                        cy8 = areaRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = areaRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = areaRelativeTo12.yr;
                                        var value17: Float;
                                        value17 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = areaRelativeTo12.hei;
                                        value15 = value17 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy3: Int;
                                grenadeCy3 = grenade.cy;
                                var grenadeCy4: Float;
                                grenadeCy4 = grenade.cy;
                                var grenadeYr2: Float;
                                grenadeYr2 = grenade.yr;
                                var value19: Float;
                                value19 = (grenadeCy4 + grenade.yr) * 24.0;
                                var grenadeHei3: Float;
                                grenadeHei3 = grenade.hei;
                                var value20: Float;
                                value20 = value19 - grenade.hei * 0.5;
                                var grenadeHei4: Float;
                                grenadeHei4 = grenade.hei;
                                var value21: Float;
                                value21 = value20 + grenade.hei * 0.5;
                                var areaWidPx4: Float;
                                areaWidPx4 = area.widPx;
                                flag = value15 < value21 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value22: Float;
                            if (area.relativeTo == null) {
                                value22 = area.x;
                            } else {
                                var areaRelativeTo13: Entity;
                                areaRelativeTo13 = area.relativeTo;
                                var cx6: Int;
                                cx6 = areaRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = areaRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = areaRelativeTo13.xr;
                                var value23: Float;
                                value23 = (cx7 + areaRelativeTo13.xr) * 24.0;
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                value22 = value23 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx5: Int;
                            grenadeCx5 = grenade.cx;
                            var grenadeCx6: Float;
                            grenadeCx6 = grenade.cx;
                            var grenadeXr3: Float;
                            grenadeXr3 = grenade.xr;
                            var value24: Float;
                            value24 = (grenadeCx6 + grenade.xr) * 24.0;
                            var grenadeRadius3: Float;
                            grenadeRadius3 = grenade.radius;
                            var value25: Float;
                            value25 = value24 - grenade.radius;
                            var areaWidPx5: Float;
                            areaWidPx5 = area.widPx;
                            var flag4: Bool;
                            if (value22 >= value25 - area.widPx * 0.5) {
                                var value26: Float;
                                if (area.relativeTo == null) {
                                    value26 = area.x;
                                } else {
                                    var areaRelativeTo15: Entity;
                                    areaRelativeTo15 = area.relativeTo;
                                    var cx8: Int;
                                    cx8 = areaRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = areaRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = areaRelativeTo15.xr;
                                    var value27: Float;
                                    value27 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    var areaRelativeTo16: Entity;
                                    areaRelativeTo16 = area.relativeTo;
                                    value26 = value27 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx7: Int;
                                grenadeCx7 = grenade.cx;
                                var grenadeCx8: Float;
                                grenadeCx8 = grenade.cx;
                                var grenadeXr4: Float;
                                grenadeXr4 = grenade.xr;
                                var value28: Float;
                                value28 = (grenadeCx8 + grenade.xr) * 24.0;
                                var grenadeRadius4: Float;
                                grenadeRadius4 = grenade.radius;
                                var value29: Float;
                                value29 = value28 + grenade.radius;
                                var areaWidPx6: Float;
                                areaWidPx6 = area.widPx;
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
                                    var areaRelativeTo17: Entity;
                                    areaRelativeTo17 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo18: Entity;
                                        areaRelativeTo18 = area.relativeTo;
                                        var cy10: Int;
                                        cy10 = areaRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = areaRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = areaRelativeTo18.yr;
                                        var value31: Float;
                                        value31 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        var areaRelativeTo19: Entity;
                                        areaRelativeTo19 = area.relativeTo;
                                        value30 = value31 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo20: Entity;
                                        areaRelativeTo20 = area.relativeTo;
                                        var cy12: Int;
                                        cy12 = areaRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = areaRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = areaRelativeTo20.yr;
                                        var value32: Float;
                                        value32 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = areaRelativeTo20.hei;
                                        value30 = value32 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy5: Int;
                                grenadeCy5 = grenade.cy;
                                var grenadeCy6: Float;
                                grenadeCy6 = grenade.cy;
                                var grenadeYr3: Float;
                                grenadeYr3 = grenade.yr;
                                var value33: Float;
                                value33 = (grenadeCy6 + grenade.yr) * 24.0;
                                var grenadeHei5: Float;
                                grenadeHei5 = grenade.hei;
                                var value34: Float;
                                value34 = value33 - grenade.hei * 0.5;
                                var grenadeHei6: Float;
                                grenadeHei6 = grenade.hei;
                                var value35: Float;
                                value35 = value34 - grenade.hei * 0.5;
                                var areaHeiPx: Float;
                                areaHeiPx = area.heiPx;
                                flag5 = value30 >= value35 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value36: Float;
                                if (area.relativeTo == null) {
                                    value36 = area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo22: Entity;
                                        areaRelativeTo22 = area.relativeTo;
                                        var cy14: Int;
                                        cy14 = areaRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = areaRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = areaRelativeTo22.yr;
                                        var value37: Float;
                                        value37 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        var areaRelativeTo23: Entity;
                                        areaRelativeTo23 = area.relativeTo;
                                        value36 = value37 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo24: Entity;
                                        areaRelativeTo24 = area.relativeTo;
                                        var cy16: Int;
                                        cy16 = areaRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = areaRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = areaRelativeTo24.yr;
                                        var value38: Float;
                                        value38 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = areaRelativeTo24.hei;
                                        value36 = value38 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy7: Int;
                                grenadeCy7 = grenade.cy;
                                var grenadeCy8: Float;
                                grenadeCy8 = grenade.cy;
                                var grenadeYr4: Float;
                                grenadeYr4 = grenade.yr;
                                var value39: Float;
                                value39 = (grenadeCy8 + grenade.yr) * 24.0;
                                var grenadeHei7: Float;
                                grenadeHei7 = grenade.hei;
                                var value40: Float;
                                value40 = value39 - grenade.hei * 0.5;
                                var grenadeHei8: Float;
                                grenadeHei8 = grenade.hei;
                                var value41: Float;
                                value41 = value40 + grenade.hei * 0.5;
                                var areaHeiPx2: Float;
                                areaHeiPx2 = area.heiPx;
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
                                var areaRelativeTo25: Entity;
                                areaRelativeTo25 = area.relativeTo;
                                var cx10: Int;
                                cx10 = areaRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = areaRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = areaRelativeTo25.xr;
                                var value42: Float;
                                value42 = cx11 + areaRelativeTo25.xr;
                                var areaRelativeTo26: Entity;
                                areaRelativeTo26 = area.relativeTo;
                                value18 = value42 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value43: Float;
                            if (area.relativeTo == null) {
                                value43 = area.y;
                            } else {
                                var areaRelativeTo27: Entity;
                                areaRelativeTo27 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo28: Entity;
                                    areaRelativeTo28 = area.relativeTo;
                                    var cy18: Int;
                                    cy18 = areaRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = areaRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = areaRelativeTo28.yr;
                                    var value44: Float;
                                    value44 = cy19 + areaRelativeTo28.yr;
                                    var areaRelativeTo29: Entity;
                                    areaRelativeTo29 = area.relativeTo;
                                    value43 = value44 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo30: Entity;
                                    areaRelativeTo30 = area.relativeTo;
                                    var cy20: Int;
                                    cy20 = areaRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = areaRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = areaRelativeTo30.yr;
                                    var value45: Float;
                                    value45 = cy21 + areaRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = areaRelativeTo30.hei;
                                    value43 = value45 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            var grenadeCx9: Int;
                            grenadeCx9 = grenade.cx;
                            var grenadeCx10: Float;
                            grenadeCx10 = grenade.cx;
                            var grenadeXr5: Float;
                            grenadeXr5 = grenade.xr;
                            var value46: Float;
                            value46 = (grenadeCx10 + grenade.xr) * 24.0;
                            var grenadeCy9: Int;
                            grenadeCy9 = grenade.cy;
                            var grenadeCy10: Float;
                            grenadeCy10 = grenade.cy;
                            var grenadeYr5: Float;
                            grenadeYr5 = grenade.yr;
                            var value47: Float;
                            value47 = (grenadeCy10 + grenade.yr) * 24.0;
                            var grenadeHei9: Float;
                            grenadeHei9 = grenade.hei;
                            var value48: Float;
                            value48 = value47 - grenade.hei * 0.5;
                            var areaWidPx7: Float;
                            areaWidPx7 = area.widPx;
                            var value49: Float;
                            value49 = area.widPx / 24.0 * 24.0 * 0.5;
                            var grenadeRadius5: Float;
                            grenadeRadius5 = grenade.radius;
                            var value50: Float;
                            value50 = value49 + grenade.radius;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var value51: Float;
                            value51 = area.widPx / 24.0;
                            var grenadeRadius6: Float;
                            grenadeRadius6 = grenade.radius;
                            flag = (value18 - value46) * (value18 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + grenade.radius);
                        } else {
                            var value52: Float;
                            if (area.relativeTo == null) {
                                value52 = area.x;
                            } else {
                                var areaRelativeTo31: Entity;
                                areaRelativeTo31 = area.relativeTo;
                                var cx12: Int;
                                cx12 = areaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = areaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = areaRelativeTo31.xr;
                                var value53: Float;
                                value53 = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity;
                                areaRelativeTo32 = area.relativeTo;
                                value52 = value53 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx11: Int;
                            grenadeCx11 = grenade.cx;
                            var grenadeCx12: Float;
                            grenadeCx12 = grenade.cx;
                            var grenadeXr6: Float;
                            grenadeXr6 = grenade.xr;
                            var value54: Float;
                            value54 = (grenadeCx12 + grenade.xr) * 24.0;
                            var areaWidPx9: Float;
                            areaWidPx9 = area.widPx;
                            var value55: Float;
                            value55 = value52 - area.widPx * 0.5;
                            var grenadeRadius7: Float;
                            grenadeRadius7 = grenade.radius;
                            var flag6: Bool;
                            if (value54 >= value55 - grenade.radius * 0.75) {
                                var value56: Float;
                                if (area.relativeTo == null) {
                                    value56 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity;
                                    areaRelativeTo33 = area.relativeTo;
                                    var cx14: Int;
                                    cx14 = areaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = areaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = areaRelativeTo33.xr;
                                    var value57: Float;
                                    value57 = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity;
                                    areaRelativeTo34 = area.relativeTo;
                                    value56 = value57 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx13: Int;
                                grenadeCx13 = grenade.cx;
                                var grenadeCx14: Float;
                                grenadeCx14 = grenade.cx;
                                var grenadeXr7: Float;
                                grenadeXr7 = grenade.xr;
                                var value58: Float;
                                value58 = grenadeCx14 + grenade.xr;
                                var areaWidPx10: Float;
                                areaWidPx10 = area.widPx;
                                var value59: Float;
                                value59 = value56 + area.widPx * 0.5;
                                var grenadeRadius8: Float;
                                grenadeRadius8 = grenade.radius;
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
                                    var areaRelativeTo35: Entity;
                                    areaRelativeTo35 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo36: Entity;
                                        areaRelativeTo36 = area.relativeTo;
                                        var cy22: Int;
                                        cy22 = areaRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = areaRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = areaRelativeTo36.yr;
                                        var value61: Float;
                                        value61 = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity;
                                        areaRelativeTo37 = area.relativeTo;
                                        value60 = value61 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity;
                                        areaRelativeTo38 = area.relativeTo;
                                        var cy24: Int;
                                        cy24 = areaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = areaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = areaRelativeTo38.yr;
                                        var value62: Float;
                                        value62 = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = areaRelativeTo38.hei;
                                        value60 = value62 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy11: Int;
                                grenadeCy11 = grenade.cy;
                                var grenadeCy12: Float;
                                grenadeCy12 = grenade.cy;
                                var grenadeYr6: Float;
                                grenadeYr6 = grenade.yr;
                                var value63: Float;
                                value63 = (grenadeCy12 + grenade.yr) * 24.0;
                                var grenadeHei10: Float;
                                grenadeHei10 = grenade.hei;
                                var value64: Float;
                                value64 = value63 - grenade.hei * 0.5;
                                var areaHeiPx3: Float;
                                areaHeiPx3 = area.heiPx;
                                var value65: Float;
                                value65 = value60 - area.heiPx * 0.5;
                                var grenadeRadius9: Float;
                                grenadeRadius9 = grenade.radius;
                                flag7 = value64 >= value65 - grenade.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value66: Float;
                                if (area.relativeTo == null) {
                                    value66 = area.y;
                                } else {
                                    var areaRelativeTo39: Entity;
                                    areaRelativeTo39 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo40: Entity;
                                        areaRelativeTo40 = area.relativeTo;
                                        var cy26: Int;
                                        cy26 = areaRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = areaRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = areaRelativeTo40.yr;
                                        var value67: Float;
                                        value67 = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity;
                                        areaRelativeTo41 = area.relativeTo;
                                        value66 = value67 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity;
                                        areaRelativeTo42 = area.relativeTo;
                                        var cy28: Int;
                                        cy28 = areaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = areaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = areaRelativeTo42.yr;
                                        var value68: Float;
                                        value68 = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = areaRelativeTo42.hei;
                                        value66 = value68 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy13: Int;
                                grenadeCy13 = grenade.cy;
                                var grenadeCy14: Float;
                                grenadeCy14 = grenade.cy;
                                var grenadeYr7: Float;
                                grenadeYr7 = grenade.yr;
                                var value69: Float;
                                value69 = (grenadeCy14 + grenade.yr) * 24.0;
                                var grenadeHei11: Float;
                                grenadeHei11 = grenade.hei;
                                var value70: Float;
                                value70 = value69 - grenade.hei * 0.5;
                                var areaHeiPx4: Float;
                                areaHeiPx4 = area.heiPx;
                                var value71: Float;
                                value71 = value66 + area.heiPx * 0.5;
                                var grenadeRadius10: Float;
                                grenadeRadius10 = grenade.radius;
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
        for (bullet in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var flag8: Bool;
            if (bullet.life > 0 && !bullet.destroyed && bullet.parent != null && bullet.parent.isOpponent(this.owner)) {
                if (bullet.life > 0 && !bullet.destroyed) {
                    if (bullet.useRectHitbox) {
                        if (area.isCircle) {
                            var value72: Float;
                            if (area.relativeTo == null) {
                                value72 = area.x;
                            } else {
                                var areaRelativeTo43: Entity;
                                areaRelativeTo43 = area.relativeTo;
                                var cx16: Int;
                                cx16 = areaRelativeTo43.cx;
                                var cx17: Float;
                                cx17 = areaRelativeTo43.cx;
                                var xr9: Float;
                                xr9 = areaRelativeTo43.xr;
                                var value73: Float;
                                value73 = (cx17 + areaRelativeTo43.xr) * 24.0;
                                var areaRelativeTo44: Entity;
                                areaRelativeTo44 = area.relativeTo;
                                value72 = value73 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx: Int;
                            bulletCx = bullet.cx;
                            var bulletCx2: Float;
                            bulletCx2 = bullet.cx;
                            var bulletXr: Float;
                            bulletXr = bullet.xr;
                            var value74: Float;
                            value74 = (bulletCx2 + bullet.xr) * 24.0;
                            var bulletRadius: Float;
                            bulletRadius = bullet.radius;
                            var value75: Float;
                            value75 = value74 - bullet.radius;
                            var areaWidPx11: Float;
                            areaWidPx11 = area.widPx;
                            var flag9: Bool;
                            if (value72 >= value75 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value76: Float;
                                if (area.relativeTo == null) {
                                    value76 = area.x;
                                } else {
                                    var areaRelativeTo45: Entity;
                                    areaRelativeTo45 = area.relativeTo;
                                    var cx18: Int;
                                    cx18 = areaRelativeTo45.cx;
                                    var cx19: Float;
                                    cx19 = areaRelativeTo45.cx;
                                    var xr10: Float;
                                    xr10 = areaRelativeTo45.xr;
                                    var value77: Float;
                                    value77 = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    var areaRelativeTo46: Entity;
                                    areaRelativeTo46 = area.relativeTo;
                                    value76 = value77 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx3: Int;
                                bulletCx3 = bullet.cx;
                                var bulletCx4: Float;
                                bulletCx4 = bullet.cx;
                                var bulletXr2: Float;
                                bulletXr2 = bullet.xr;
                                var value78: Float;
                                value78 = (bulletCx4 + bullet.xr) * 24.0;
                                var bulletRadius2: Float;
                                bulletRadius2 = bullet.radius;
                                var value79: Float;
                                value79 = value78 + bullet.radius;
                                var areaWidPx12: Float;
                                areaWidPx12 = area.widPx;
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
                                    var areaRelativeTo47: Entity;
                                    areaRelativeTo47 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo48: Entity;
                                        areaRelativeTo48 = area.relativeTo;
                                        var cy30: Int;
                                        cy30 = areaRelativeTo48.cy;
                                        var cy31: Float;
                                        cy31 = areaRelativeTo48.cy;
                                        var yr16: Float;
                                        yr16 = areaRelativeTo48.yr;
                                        var value81: Float;
                                        value81 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        var areaRelativeTo49: Entity;
                                        areaRelativeTo49 = area.relativeTo;
                                        value80 = value81 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo50: Entity;
                                        areaRelativeTo50 = area.relativeTo;
                                        var cy32: Int;
                                        cy32 = areaRelativeTo50.cy;
                                        var cy33: Float;
                                        cy33 = areaRelativeTo50.cy;
                                        var yr17: Float;
                                        yr17 = areaRelativeTo50.yr;
                                        var value82: Float;
                                        value82 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        var hei9: Float;
                                        hei9 = areaRelativeTo50.hei;
                                        value80 = value82 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy: Int;
                                bulletCy = bullet.cy;
                                var bulletCy2: Float;
                                bulletCy2 = bullet.cy;
                                var bulletYr: Float;
                                bulletYr = bullet.yr;
                                var value83: Float;
                                value83 = (bulletCy2 + bullet.yr) * 24.0;
                                var bulletHei: Float;
                                bulletHei = bullet.hei;
                                var value84: Float;
                                value84 = value83 - bullet.hei * 0.5;
                                var bulletHei2: Float;
                                bulletHei2 = bullet.hei;
                                var value85: Float;
                                value85 = value84 - bullet.hei * 0.5;
                                var areaWidPx13: Float;
                                areaWidPx13 = area.widPx;
                                flag10 = value80 >= value85 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag10 = false;
                            }
                            if (flag10) {
                                var value86: Float;
                                if (area.relativeTo == null) {
                                    value86 = area.y;
                                } else {
                                    var areaRelativeTo51: Entity;
                                    areaRelativeTo51 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo52: Entity;
                                        areaRelativeTo52 = area.relativeTo;
                                        var cy34: Int;
                                        cy34 = areaRelativeTo52.cy;
                                        var cy35: Float;
                                        cy35 = areaRelativeTo52.cy;
                                        var yr18: Float;
                                        yr18 = areaRelativeTo52.yr;
                                        var value87: Float;
                                        value87 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        var areaRelativeTo53: Entity;
                                        areaRelativeTo53 = area.relativeTo;
                                        value86 = value87 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo54: Entity;
                                        areaRelativeTo54 = area.relativeTo;
                                        var cy36: Int;
                                        cy36 = areaRelativeTo54.cy;
                                        var cy37: Float;
                                        cy37 = areaRelativeTo54.cy;
                                        var yr19: Float;
                                        yr19 = areaRelativeTo54.yr;
                                        var value88: Float;
                                        value88 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        var hei10: Float;
                                        hei10 = areaRelativeTo54.hei;
                                        value86 = value88 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy3: Int;
                                bulletCy3 = bullet.cy;
                                var bulletCy4: Float;
                                bulletCy4 = bullet.cy;
                                var bulletYr2: Float;
                                bulletYr2 = bullet.yr;
                                var value89: Float;
                                value89 = (bulletCy4 + bullet.yr) * 24.0;
                                var bulletHei3: Float;
                                bulletHei3 = bullet.hei;
                                var value90: Float;
                                value90 = value89 - bullet.hei * 0.5;
                                var bulletHei4: Float;
                                bulletHei4 = bullet.hei;
                                var value91: Float;
                                value91 = value90 + bullet.hei * 0.5;
                                var areaWidPx14: Float;
                                areaWidPx14 = area.widPx;
                                flag8 = value86 < value91 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag8 = false;
                            }
                        } else {
                            var value92: Float;
                            if (area.relativeTo == null) {
                                value92 = area.x;
                            } else {
                                var areaRelativeTo55: Entity;
                                areaRelativeTo55 = area.relativeTo;
                                var cx20: Int;
                                cx20 = areaRelativeTo55.cx;
                                var cx21: Float;
                                cx21 = areaRelativeTo55.cx;
                                var xr11: Float;
                                xr11 = areaRelativeTo55.xr;
                                var value93: Float;
                                value93 = (cx21 + areaRelativeTo55.xr) * 24.0;
                                var areaRelativeTo56: Entity;
                                areaRelativeTo56 = area.relativeTo;
                                value92 = value93 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx5: Int;
                            bulletCx5 = bullet.cx;
                            var bulletCx6: Float;
                            bulletCx6 = bullet.cx;
                            var bulletXr3: Float;
                            bulletXr3 = bullet.xr;
                            var value94: Float;
                            value94 = (bulletCx6 + bullet.xr) * 24.0;
                            var bulletRadius3: Float;
                            bulletRadius3 = bullet.radius;
                            var value95: Float;
                            value95 = value94 - bullet.radius;
                            var areaWidPx15: Float;
                            areaWidPx15 = area.widPx;
                            var flag11: Bool;
                            if (value92 >= value95 - area.widPx * 0.5) {
                                var value96: Float;
                                if (area.relativeTo == null) {
                                    value96 = area.x;
                                } else {
                                    var areaRelativeTo57: Entity;
                                    areaRelativeTo57 = area.relativeTo;
                                    var cx22: Int;
                                    cx22 = areaRelativeTo57.cx;
                                    var cx23: Float;
                                    cx23 = areaRelativeTo57.cx;
                                    var xr12: Float;
                                    xr12 = areaRelativeTo57.xr;
                                    var value97: Float;
                                    value97 = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    var areaRelativeTo58: Entity;
                                    areaRelativeTo58 = area.relativeTo;
                                    value96 = value97 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx7: Int;
                                bulletCx7 = bullet.cx;
                                var bulletCx8: Float;
                                bulletCx8 = bullet.cx;
                                var bulletXr4: Float;
                                bulletXr4 = bullet.xr;
                                var value98: Float;
                                value98 = (bulletCx8 + bullet.xr) * 24.0;
                                var bulletRadius4: Float;
                                bulletRadius4 = bullet.radius;
                                var value99: Float;
                                value99 = value98 + bullet.radius;
                                var areaWidPx16: Float;
                                areaWidPx16 = area.widPx;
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
                                    var areaRelativeTo59: Entity;
                                    areaRelativeTo59 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo60: Entity;
                                        areaRelativeTo60 = area.relativeTo;
                                        var cy38: Int;
                                        cy38 = areaRelativeTo60.cy;
                                        var cy39: Float;
                                        cy39 = areaRelativeTo60.cy;
                                        var yr20: Float;
                                        yr20 = areaRelativeTo60.yr;
                                        var value101: Float;
                                        value101 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        var areaRelativeTo61: Entity;
                                        areaRelativeTo61 = area.relativeTo;
                                        value100 = value101 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo62: Entity;
                                        areaRelativeTo62 = area.relativeTo;
                                        var cy40: Int;
                                        cy40 = areaRelativeTo62.cy;
                                        var cy41: Float;
                                        cy41 = areaRelativeTo62.cy;
                                        var yr21: Float;
                                        yr21 = areaRelativeTo62.yr;
                                        var value102: Float;
                                        value102 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = areaRelativeTo62.hei;
                                        value100 = value102 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy5: Int;
                                bulletCy5 = bullet.cy;
                                var bulletCy6: Float;
                                bulletCy6 = bullet.cy;
                                var bulletYr3: Float;
                                bulletYr3 = bullet.yr;
                                var value103: Float;
                                value103 = (bulletCy6 + bullet.yr) * 24.0;
                                var bulletHei5: Float;
                                bulletHei5 = bullet.hei;
                                var value104: Float;
                                value104 = value103 - bullet.hei * 0.5;
                                var bulletHei6: Float;
                                bulletHei6 = bullet.hei;
                                var value105: Float;
                                value105 = value104 - bullet.hei * 0.5;
                                var areaHeiPx5: Float;
                                areaHeiPx5 = area.heiPx;
                                flag12 = value100 >= value105 - area.heiPx * 0.5;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                var value106: Float;
                                if (area.relativeTo == null) {
                                    value106 = area.y;
                                } else {
                                    var areaRelativeTo63: Entity;
                                    areaRelativeTo63 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo64: Entity;
                                        areaRelativeTo64 = area.relativeTo;
                                        var cy42: Int;
                                        cy42 = areaRelativeTo64.cy;
                                        var cy43: Float;
                                        cy43 = areaRelativeTo64.cy;
                                        var yr22: Float;
                                        yr22 = areaRelativeTo64.yr;
                                        var value107: Float;
                                        value107 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        var areaRelativeTo65: Entity;
                                        areaRelativeTo65 = area.relativeTo;
                                        value106 = value107 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo66: Entity;
                                        areaRelativeTo66 = area.relativeTo;
                                        var cy44: Int;
                                        cy44 = areaRelativeTo66.cy;
                                        var cy45: Float;
                                        cy45 = areaRelativeTo66.cy;
                                        var yr23: Float;
                                        yr23 = areaRelativeTo66.yr;
                                        var value108: Float;
                                        value108 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        var hei12: Float;
                                        hei12 = areaRelativeTo66.hei;
                                        value106 = value108 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy7: Int;
                                bulletCy7 = bullet.cy;
                                var bulletCy8: Float;
                                bulletCy8 = bullet.cy;
                                var bulletYr4: Float;
                                bulletYr4 = bullet.yr;
                                var value109: Float;
                                value109 = (bulletCy8 + bullet.yr) * 24.0;
                                var bulletHei7: Float;
                                bulletHei7 = bullet.hei;
                                var value110: Float;
                                value110 = value109 - bullet.hei * 0.5;
                                var bulletHei8: Float;
                                bulletHei8 = bullet.hei;
                                var value111: Float;
                                value111 = value110 + bullet.hei * 0.5;
                                var areaHeiPx6: Float;
                                areaHeiPx6 = area.heiPx;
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
                                var areaRelativeTo67: Entity;
                                areaRelativeTo67 = area.relativeTo;
                                var cx24: Int;
                                cx24 = areaRelativeTo67.cx;
                                var cx25: Float;
                                cx25 = areaRelativeTo67.cx;
                                var xr13: Float;
                                xr13 = areaRelativeTo67.xr;
                                var value113: Float;
                                value113 = cx25 + areaRelativeTo67.xr;
                                var areaRelativeTo68: Entity;
                                areaRelativeTo68 = area.relativeTo;
                                value112 = value113 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value114: Float;
                            if (area.relativeTo == null) {
                                value114 = area.y;
                            } else {
                                var areaRelativeTo69: Entity;
                                areaRelativeTo69 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo70: Entity;
                                    areaRelativeTo70 = area.relativeTo;
                                    var cy46: Int;
                                    cy46 = areaRelativeTo70.cy;
                                    var cy47: Float;
                                    cy47 = areaRelativeTo70.cy;
                                    var yr24: Float;
                                    yr24 = areaRelativeTo70.yr;
                                    var value115: Float;
                                    value115 = cy47 + areaRelativeTo70.yr;
                                    var areaRelativeTo71: Entity;
                                    areaRelativeTo71 = area.relativeTo;
                                    value114 = value115 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo72: Entity;
                                    areaRelativeTo72 = area.relativeTo;
                                    var cy48: Int;
                                    cy48 = areaRelativeTo72.cy;
                                    var cy49: Float;
                                    cy49 = areaRelativeTo72.cy;
                                    var yr25: Float;
                                    yr25 = areaRelativeTo72.yr;
                                    var value116: Float;
                                    value116 = cy49 + areaRelativeTo72.yr;
                                    var hei13: Float;
                                    hei13 = areaRelativeTo72.hei;
                                    value114 = value116 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            var bulletCx9: Int;
                            bulletCx9 = bullet.cx;
                            var bulletCx10: Float;
                            bulletCx10 = bullet.cx;
                            var bulletXr5: Float;
                            bulletXr5 = bullet.xr;
                            var value117: Float;
                            value117 = (bulletCx10 + bullet.xr) * 24.0;
                            var bulletCy9: Int;
                            bulletCy9 = bullet.cy;
                            var bulletCy10: Float;
                            bulletCy10 = bullet.cy;
                            var bulletYr5: Float;
                            bulletYr5 = bullet.yr;
                            var value118: Float;
                            value118 = (bulletCy10 + bullet.yr) * 24.0;
                            var bulletHei9: Float;
                            bulletHei9 = bullet.hei;
                            var value119: Float;
                            value119 = value118 - bullet.hei * 0.5;
                            var areaWidPx17: Float;
                            areaWidPx17 = area.widPx;
                            var value120: Float;
                            value120 = area.widPx / 24.0 * 24.0 * 0.5;
                            var bulletRadius5: Float;
                            bulletRadius5 = bullet.radius;
                            var value121: Float;
                            value121 = value120 + bullet.radius;
                            var areaWidPx18: Float;
                            areaWidPx18 = area.widPx;
                            var value122: Float;
                            value122 = area.widPx / 24.0;
                            var bulletRadius6: Float;
                            bulletRadius6 = bullet.radius;
                            flag8 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (value122 * 24.0 * 0.5 + bullet.radius);
                        } else {
                            var value123: Float;
                            if (area.relativeTo == null) {
                                value123 = area.x;
                            } else {
                                var areaRelativeTo73: Entity;
                                areaRelativeTo73 = area.relativeTo;
                                var cx26: Int;
                                cx26 = areaRelativeTo73.cx;
                                var cx27: Float;
                                cx27 = areaRelativeTo73.cx;
                                var xr14: Float;
                                xr14 = areaRelativeTo73.xr;
                                var value124: Float;
                                value124 = cx27 + areaRelativeTo73.xr;
                                var areaRelativeTo74: Entity;
                                areaRelativeTo74 = area.relativeTo;
                                value123 = value124 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx11: Int;
                            bulletCx11 = bullet.cx;
                            var bulletCx12: Float;
                            bulletCx12 = bullet.cx;
                            var bulletXr6: Float;
                            bulletXr6 = bullet.xr;
                            var value125: Float;
                            value125 = (bulletCx12 + bullet.xr) * 24.0;
                            var areaWidPx19: Float;
                            areaWidPx19 = area.widPx;
                            var value126: Float;
                            value126 = value123 - area.widPx * 0.5;
                            var bulletRadius7: Float;
                            bulletRadius7 = bullet.radius;
                            var flag13: Bool;
                            if (value125 >= value126 - bullet.radius * 0.75) {
                                var value127: Float;
                                if (area.relativeTo == null) {
                                    value127 = area.x;
                                } else {
                                    var areaRelativeTo75: Entity;
                                    areaRelativeTo75 = area.relativeTo;
                                    var cx28: Int;
                                    cx28 = areaRelativeTo75.cx;
                                    var cx29: Float;
                                    cx29 = areaRelativeTo75.cx;
                                    var xr15: Float;
                                    xr15 = areaRelativeTo75.xr;
                                    var value128: Float;
                                    value128 = cx29 + areaRelativeTo75.xr;
                                    var areaRelativeTo76: Entity;
                                    areaRelativeTo76 = area.relativeTo;
                                    value127 = value128 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx13: Int;
                                bulletCx13 = bullet.cx;
                                var bulletCx14: Float;
                                bulletCx14 = bullet.cx;
                                var bulletXr7: Float;
                                bulletXr7 = bullet.xr;
                                var value129: Float;
                                value129 = bulletCx14 + bullet.xr;
                                var areaWidPx20: Float;
                                areaWidPx20 = area.widPx;
                                var value130: Float;
                                value130 = value127 + area.widPx * 0.5;
                                var bulletRadius8: Float;
                                bulletRadius8 = bullet.radius;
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
                                    var areaRelativeTo77: Entity;
                                    areaRelativeTo77 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo78: Entity;
                                        areaRelativeTo78 = area.relativeTo;
                                        var cy50: Int;
                                        cy50 = areaRelativeTo78.cy;
                                        var cy51: Float;
                                        cy51 = areaRelativeTo78.cy;
                                        var yr26: Float;
                                        yr26 = areaRelativeTo78.yr;
                                        var value132: Float;
                                        value132 = cy51 + areaRelativeTo78.yr;
                                        var areaRelativeTo79: Entity;
                                        areaRelativeTo79 = area.relativeTo;
                                        value131 = value132 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo80: Entity;
                                        areaRelativeTo80 = area.relativeTo;
                                        var cy52: Int;
                                        cy52 = areaRelativeTo80.cy;
                                        var cy53: Float;
                                        cy53 = areaRelativeTo80.cy;
                                        var yr27: Float;
                                        yr27 = areaRelativeTo80.yr;
                                        var value133: Float;
                                        value133 = cy53 + areaRelativeTo80.yr;
                                        var hei14: Float;
                                        hei14 = areaRelativeTo80.hei;
                                        value131 = value133 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy11: Int;
                                bulletCy11 = bullet.cy;
                                var bulletCy12: Float;
                                bulletCy12 = bullet.cy;
                                var bulletYr6: Float;
                                bulletYr6 = bullet.yr;
                                var value134: Float;
                                value134 = (bulletCy12 + bullet.yr) * 24.0;
                                var bulletHei10: Float;
                                bulletHei10 = bullet.hei;
                                var value135: Float;
                                value135 = value134 - bullet.hei * 0.5;
                                var areaHeiPx7: Float;
                                areaHeiPx7 = area.heiPx;
                                var value136: Float;
                                value136 = value131 - area.heiPx * 0.5;
                                var bulletRadius9: Float;
                                bulletRadius9 = bullet.radius;
                                flag14 = value135 >= value136 - bullet.radius * 0.75;
                            } else {
                                flag14 = false;
                            }
                            if (flag14) {
                                var value137: Float;
                                if (area.relativeTo == null) {
                                    value137 = area.y;
                                } else {
                                    var areaRelativeTo81: Entity;
                                    areaRelativeTo81 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo82: Entity;
                                        areaRelativeTo82 = area.relativeTo;
                                        var cy54: Int;
                                        cy54 = areaRelativeTo82.cy;
                                        var cy55: Float;
                                        cy55 = areaRelativeTo82.cy;
                                        var yr28: Float;
                                        yr28 = areaRelativeTo82.yr;
                                        var value138: Float;
                                        value138 = cy55 + areaRelativeTo82.yr;
                                        var areaRelativeTo83: Entity;
                                        areaRelativeTo83 = area.relativeTo;
                                        value137 = value138 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo84: Entity;
                                        areaRelativeTo84 = area.relativeTo;
                                        var cy56: Int;
                                        cy56 = areaRelativeTo84.cy;
                                        var cy57: Float;
                                        cy57 = areaRelativeTo84.cy;
                                        var yr29: Float;
                                        yr29 = areaRelativeTo84.yr;
                                        var value139: Float;
                                        value139 = cy57 + areaRelativeTo84.yr;
                                        var hei15: Float;
                                        hei15 = areaRelativeTo84.hei;
                                        value137 = value139 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy13: Int;
                                bulletCy13 = bullet.cy;
                                var bulletCy14: Float;
                                bulletCy14 = bullet.cy;
                                var bulletYr7: Float;
                                bulletYr7 = bullet.yr;
                                var value140: Float;
                                value140 = (bulletCy14 + bullet.yr) * 24.0;
                                var bulletHei11: Float;
                                bulletHei11 = bullet.hei;
                                var value141: Float;
                                value141 = value140 - bullet.hei * 0.5;
                                var areaHeiPx8: Float;
                                areaHeiPx8 = area.heiPx;
                                var value142: Float;
                                value142 = value137 + area.heiPx * 0.5;
                                var bulletRadius10: Float;
                                bulletRadius10 = bullet.radius;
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
                var bulletAtk: tool.atk.AttackData;
                bulletAtk = bullet.atk;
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
        var enumParam: String;
        switch (this.item.kind) {
            case Weapon(enumParam197):
                enumParam = enumParam197;
            case Active(enumParam198):
                enumParam = enumParam198;
            case Talisman(enumParam199):
                enumParam = enumParam199;
            case BagItem(enumParam200):
                enumParam = enumParam200;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam201):
                enumParam = enumParam201;
            case PreciousLoot(enumParam202):
                enumParam = enumParam202;
            case Meta(enumParam203):
                enumParam = enumParam203;
            case Perk(enumParam204):
                enumParam = enumParam204;
            case Skin(enumParam205):
                enumParam = enumParam205;
            case Head(enumParam206):
                enumParam = enumParam206;
            case Aspect(enumParam207):
                enumParam = enumParam207;
            case BossRushStatueUnlock(enumParam208):
                enumParam = enumParam208;
        }
        var enumParam2: String;
        var flag: Bool;
        if (enumParam != "HoldShield") {
            switch (this.item.kind) {
                case Weapon(enumParam209):
                    enumParam2 = enumParam209;
                case Active(enumParam210):
                    enumParam2 = enumParam210;
                case Talisman(enumParam211):
                    enumParam2 = enumParam211;
                case BagItem(enumParam212):
                    enumParam2 = enumParam212;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam213):
                    enumParam2 = enumParam213;
                case PreciousLoot(enumParam214):
                    enumParam2 = enumParam214;
                case Meta(enumParam215):
                    enumParam2 = enumParam215;
                case Perk(enumParam216):
                    enumParam2 = enumParam216;
                case Skin(enumParam217):
                    enumParam2 = enumParam217;
                case Head(enumParam218):
                    enumParam2 = enumParam218;
                case Aspect(enumParam219):
                    enumParam2 = enumParam219;
                case BossRushStatueUnlock(enumParam220):
                    enumParam2 = enumParam220;
            }
            flag = enumParam2 != "AlucardShield";
        } else {
            flag = false;
        }
        if (flag) {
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
                if (this.owner.cd.fastCheck.exists(0)) {
                    var cd: tool.Cooldown = this.owner.cd;
                    cd._unsetK(0);
                    this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast((cast Data.item.byId.get("P_Backpack_Shield") : Rows.ItemRow2).props.cooldown, Float));
                }
            }
        } else {
            if (this.owner.cd.fastCheck.exists(0)) {
                var cd: tool.Cooldown = this.owner.cd;
                cd._unsetK(0);
                this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast((cast Data.item.byId.get("P_Backpack_Shield") : Rows.ItemRow2).props.cooldown, Float));
            }
        }
        var flag2: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            flag2 = false;
        } else {
            var aSource: Entity;
            aSource = a.source;
            flag2 = aSource.life > 0 && !aSource.destroyed;
        }
        if (flag2) {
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
            var is3: Bool;
            is3 = Std.is(carrier, en.Bullet);
            if (is3) {
                var carrier2: Entity = (a.carrier != null ? a.carrier : a.source);
                this.counterBullet(a, (cast carrier2 : en.Bullet), false);
            }
        }
        var flag3: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            flag3 = false;
        } else {
            var aSource2: Entity;
            aSource2 = a.source;
            flag3 = aSource2.life > 0 && !aSource2.destroyed;
        }
        if (flag3) {
            this.shieldCounterAttack(a, false);
        }
    }
}

    public function triggerParryFeedbacks(): Void {
        this.owner.popText(GetText.inlineL113(Lang.t, "Parade !", null), 65535);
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
