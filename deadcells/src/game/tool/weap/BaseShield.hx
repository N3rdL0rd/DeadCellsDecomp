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
        var var4: Array<Float> = [80.0];
        var rtRand:libs.Rand = null;
        var var39: Float;
        if (var4.length == 1) {
            if (Cdb.NO_RANDOM) {
                var39 = var4[0];
            } else {
                var var42: Float;
                var42 = var4[0];
                var var14: Float;
                if (rtRand == null) {
                    var14 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var52: Float;
                    var52 = (rtRand.seed * 16807.0) % 2147483647.0;
                    rtRand.seed = var52;
                    var14 = 0.9 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var64: Float;
                var64 = var42 * var14;
                var var77: Float;
                if (Type.typeof(var4[0]) == Type.ValueType.TInt) {
                    var77 = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0)));
                } else {
                    var77 = var64;
                }
                var39 = var77;
            }
        } else {
            if (rtRand == null) {
                var var80: Float;
                var80 = var4[0];
                var rtUpper = var4[1];
                var39 = var80 + Math.random() * (rtUpper - var80);
            } else {
                var var96: Float;
                var96 = var4[0];
                var var104: Float;
                var104 = (rtRand.seed * 16807.0) % 2147483647.0;
                rtRand.seed = var104;
                var39 = var96 + ((Std.int(var104) & 1073741823) : Int) % 10007 / 10007.0 * (var4[1] - var96);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, var39);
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

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        var chargeS: Float = chainInf.charge;
        var partialPct: Float = this.item.getShieldAbsorb();
        this.totalParryDurationS = chargeS;
        var preShortPressParryDurationS: Float = 0.2;
        var assistModeMultiplier: Int = 1;
        var playedNonHeldParryAnim: Bool = false;
        s.dynOnChargeStart = () -> {
        var var50: Float;
    
        assistModeMultiplier = (Main.ME.options.assistMode.easyParry ? 2 : 1);
        playedNonHeldParryAnim = false;
        this.startTimeF = pr.Game.ME.ftime;
        this.parriedSomething = false;
        var owner2: en.Hero = this.owner;
        owner2.setAffectS(96, (this.canBeHeld ? preShortPressParryDurationS : this.totalParryDurationS) * assistModeMultiplier, this.owner.getRelevantTierFor(this.item), null);
        this.owner.lastParryShield = this;
        if (this.canBeHeld) {
            this.owner.setAffectS(98, chargeS + 0.1, partialPct, null);
            if (this.item.hasAffix("ShieldBulletAbsorb")) {
                this.owner.setAffectS(99, chargeS + 0.1, (cast Data.affix.byId.get("ShieldBulletAbsorb") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, null);
            }
        }
        var reverse2: AnimManager = this.owner.spr.get_anim().playCustomSequence(this.parryAnimId, 0, 4, null).reverse();
        reverse2.play(this.holdAnimId, 1, true);
        reverse2.stopOnLastFrame();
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
                    this.owner.setAffectS(99, 0.3, (cast Data.affix.byId.get("ShieldBulletAbsorb") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, null);
                }
            }
            if (!this.canBeHeld && rtElapsed >= 0.5) {
                this.executeAffixes();
            }
            if (!this.canBeHeld && rtElapsed >= 0.5) {
                var var71: Bool = playedNonHeldParryAnim;
                if (!var71) {
                    playedNonHeldParryAnim = true;
                    var elapsedS: Float;
                    elapsedS = (pr.Game.ME.ftime - this.startTimeF) / 60.0;
                    var parryDurationS: Float;
                    parryDurationS = this.totalParryDurationS * (Main.ME.options.assistMode.easyParry ? 2 : 1) - elapsedS;
                    this.owner.spr.get_anim().stopWithStateAnims();
                    var play2: AnimManager;
                    play2 = this.owner.spr.get_anim().play(this.parryAnimId, null, null);
                    var sprLib: SpriteLib;
                    sprLib = this.owner.spr.lib;
                    var parryAnimId2: String;
                    parryAnimId2 = this.parryAnimId;
                    var var37: LibGroup = (parryAnimId2 == null ? sprLib.currentGroup : sprLib.groups.get(parryAnimId2));
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = var37.anim.length / (parryDurationS * 30.0);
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
        var play2: AnimManager = this.owner.spr.get_anim().play(this.parryAnimId, null, null);
        var sprLib: SpriteLib = this.owner.spr.lib;
        var parryAnimId2: String = this.parryAnimId;
        var var27: LibGroup = (parryAnimId2 == null ? sprLib.currentGroup : sprLib.groups.get(parryAnimId2));
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var27.anim.length / (parryDurationS * 30.0);
        }
        var var70: Float = 0.5 - elapsedS;
        this.owner.lockControlsS((var70 < 0.0 ? 0.0 : var70));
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
        var owner2: Entity = this.owner;
        this.owner.recoil(((owner2 == null ? source.dir : ((source.cx + source.xr) * 24.0 > (owner2.cx + owner2.xr) * 24.0 ? -1 : 1))) * 7);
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
            var var43: Bool;
            if (grenade.life > 0 && !grenade.destroyed && grenade.parent != null && grenade.parent.isOpponent(this.owner)) {
                if (grenade.life > 0 && !grenade.destroyed) {
                    if (grenade.useRectHitbox) {
                        if (area.isCircle) {
                            var var20: Float;
                            if (area.relativeTo == null) {
                                var20 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                var cx2: Int;
                                cx2 = areaRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = areaRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = areaRelativeTo2.xr;
                                var var52: Float;
                                var52 = (cx3 + areaRelativeTo2.xr) * 24.0;
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                var20 = var52 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx: Int;
                            grenadeCx = grenade.cx;
                            var grenadeCx2: Float;
                            grenadeCx2 = grenade.cx;
                            var grenadeXr: Float;
                            grenadeXr = grenade.xr;
                            var var61: Float;
                            var61 = (grenadeCx2 + grenade.xr) * 24.0;
                            var grenadeRadius: Float;
                            grenadeRadius = grenade.radius;
                            var var63: Float;
                            var63 = var61 - grenade.radius;
                            var areaWidPx: Float;
                            areaWidPx = area.widPx;
                            var var25: Bool;
                            if (var20 >= var63 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var74: Float;
                                if (area.relativeTo == null) {
                                    var74 = area.x;
                                } else {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    var cx4: Int;
                                    cx4 = areaRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = areaRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = areaRelativeTo3.xr;
                                    var var81: Float;
                                    var81 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    var74 = var81 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx3: Int;
                                grenadeCx3 = grenade.cx;
                                var grenadeCx4: Float;
                                grenadeCx4 = grenade.cx;
                                var grenadeXr2: Float;
                                grenadeXr2 = grenade.xr;
                                var var92: Float;
                                var92 = (grenadeCx4 + grenade.xr) * 24.0;
                                var grenadeRadius2: Float;
                                grenadeRadius2 = grenade.radius;
                                var var94: Float;
                                var94 = var92 + grenade.radius;
                                var areaWidPx2: Float;
                                areaWidPx2 = area.widPx;
                                var25 = var74 < var94 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            var var27: Bool;
                            if (var25) {
                                var var105: Float;
                                if (area.relativeTo == null) {
                                    var105 = area.y;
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
                                        var var120: Float;
                                        var120 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        var areaRelativeTo7: Entity;
                                        areaRelativeTo7 = area.relativeTo;
                                        var105 = var120 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo8: Entity;
                                        areaRelativeTo8 = area.relativeTo;
                                        var cy4: Int;
                                        cy4 = areaRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = areaRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = areaRelativeTo8.yr;
                                        var var133: Float;
                                        var133 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = areaRelativeTo8.hei;
                                        var105 = var133 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy: Int;
                                grenadeCy = grenade.cy;
                                var grenadeCy2: Float;
                                grenadeCy2 = grenade.cy;
                                var grenadeYr: Float;
                                grenadeYr = grenade.yr;
                                var var144: Float;
                                var144 = (grenadeCy2 + grenade.yr) * 24.0;
                                var grenadeHei: Float;
                                grenadeHei = grenade.hei;
                                var var148: Float;
                                var148 = var144 - grenade.hei * 0.5;
                                var grenadeHei2: Float;
                                grenadeHei2 = grenade.hei;
                                var var152: Float;
                                var152 = var148 - grenade.hei * 0.5;
                                var areaWidPx3: Float;
                                areaWidPx3 = area.widPx;
                                var27 = var105 >= var152 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var27 = false;
                            }
                            if (var27) {
                                var var164: Float;
                                if (area.relativeTo == null) {
                                    var164 = area.y;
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
                                        var var180: Float;
                                        var180 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        var areaRelativeTo11: Entity;
                                        areaRelativeTo11 = area.relativeTo;
                                        var164 = var180 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity;
                                        areaRelativeTo12 = area.relativeTo;
                                        var cy8: Int;
                                        cy8 = areaRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = areaRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = areaRelativeTo12.yr;
                                        var var193: Float;
                                        var193 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = areaRelativeTo12.hei;
                                        var164 = var193 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy3: Int;
                                grenadeCy3 = grenade.cy;
                                var grenadeCy4: Float;
                                grenadeCy4 = grenade.cy;
                                var grenadeYr2: Float;
                                grenadeYr2 = grenade.yr;
                                var var204: Float;
                                var204 = (grenadeCy4 + grenade.yr) * 24.0;
                                var grenadeHei3: Float;
                                grenadeHei3 = grenade.hei;
                                var var208: Float;
                                var208 = var204 - grenade.hei * 0.5;
                                var grenadeHei4: Float;
                                grenadeHei4 = grenade.hei;
                                var var212: Float;
                                var212 = var208 + grenade.hei * 0.5;
                                var areaWidPx4: Float;
                                areaWidPx4 = area.widPx;
                                var43 = var164 < var212 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var43 = false;
                            }
                        } else {
                            var var226: Float;
                            if (area.relativeTo == null) {
                                var226 = area.x;
                            } else {
                                var areaRelativeTo13: Entity;
                                areaRelativeTo13 = area.relativeTo;
                                var cx6: Int;
                                cx6 = areaRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = areaRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = areaRelativeTo13.xr;
                                var var233: Float;
                                var233 = (cx7 + areaRelativeTo13.xr) * 24.0;
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                var226 = var233 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx5: Int;
                            grenadeCx5 = grenade.cx;
                            var grenadeCx6: Float;
                            grenadeCx6 = grenade.cx;
                            var grenadeXr3: Float;
                            grenadeXr3 = grenade.xr;
                            var var244: Float;
                            var244 = (grenadeCx6 + grenade.xr) * 24.0;
                            var grenadeRadius3: Float;
                            grenadeRadius3 = grenade.radius;
                            var var246: Float;
                            var246 = var244 - grenade.radius;
                            var areaWidPx5: Float;
                            areaWidPx5 = area.widPx;
                            var var277: Bool;
                            if (var226 >= var246 - area.widPx * 0.5) {
                                var var252: Float;
                                if (area.relativeTo == null) {
                                    var252 = area.x;
                                } else {
                                    var areaRelativeTo15: Entity;
                                    areaRelativeTo15 = area.relativeTo;
                                    var cx8: Int;
                                    cx8 = areaRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = areaRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = areaRelativeTo15.xr;
                                    var var259: Float;
                                    var259 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    var areaRelativeTo16: Entity;
                                    areaRelativeTo16 = area.relativeTo;
                                    var252 = var259 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx7: Int;
                                grenadeCx7 = grenade.cx;
                                var grenadeCx8: Float;
                                grenadeCx8 = grenade.cx;
                                var grenadeXr4: Float;
                                grenadeXr4 = grenade.xr;
                                var var270: Float;
                                var270 = (grenadeCx8 + grenade.xr) * 24.0;
                                var grenadeRadius4: Float;
                                grenadeRadius4 = grenade.radius;
                                var var272: Float;
                                var272 = var270 + grenade.radius;
                                var areaWidPx6: Float;
                                areaWidPx6 = area.widPx;
                                var277 = var252 < var272 + area.widPx * 0.5;
                            } else {
                                var277 = false;
                            }
                            var var332: Bool;
                            if (var277) {
                                var var279: Float;
                                if (area.relativeTo == null) {
                                    var279 = area.y;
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
                                        var var295: Float;
                                        var295 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        var areaRelativeTo19: Entity;
                                        areaRelativeTo19 = area.relativeTo;
                                        var279 = var295 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo20: Entity;
                                        areaRelativeTo20 = area.relativeTo;
                                        var cy12: Int;
                                        cy12 = areaRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = areaRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = areaRelativeTo20.yr;
                                        var var308: Float;
                                        var308 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = areaRelativeTo20.hei;
                                        var279 = var308 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy5: Int;
                                grenadeCy5 = grenade.cy;
                                var grenadeCy6: Float;
                                grenadeCy6 = grenade.cy;
                                var grenadeYr3: Float;
                                grenadeYr3 = grenade.yr;
                                var var319: Float;
                                var319 = (grenadeCy6 + grenade.yr) * 24.0;
                                var grenadeHei5: Float;
                                grenadeHei5 = grenade.hei;
                                var var323: Float;
                                var323 = var319 - grenade.hei * 0.5;
                                var grenadeHei6: Float;
                                grenadeHei6 = grenade.hei;
                                var var327: Float;
                                var327 = var323 - grenade.hei * 0.5;
                                var areaHeiPx: Float;
                                areaHeiPx = area.heiPx;
                                var332 = var279 >= var327 - area.heiPx * 0.5;
                            } else {
                                var332 = false;
                            }
                            if (var332) {
                                var var334: Float;
                                if (area.relativeTo == null) {
                                    var334 = area.y;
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
                                        var var350: Float;
                                        var350 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        var areaRelativeTo23: Entity;
                                        areaRelativeTo23 = area.relativeTo;
                                        var334 = var350 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo24: Entity;
                                        areaRelativeTo24 = area.relativeTo;
                                        var cy16: Int;
                                        cy16 = areaRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = areaRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = areaRelativeTo24.yr;
                                        var var363: Float;
                                        var363 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = areaRelativeTo24.hei;
                                        var334 = var363 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy7: Int;
                                grenadeCy7 = grenade.cy;
                                var grenadeCy8: Float;
                                grenadeCy8 = grenade.cy;
                                var grenadeYr4: Float;
                                grenadeYr4 = grenade.yr;
                                var var374: Float;
                                var374 = (grenadeCy8 + grenade.yr) * 24.0;
                                var grenadeHei7: Float;
                                grenadeHei7 = grenade.hei;
                                var var378: Float;
                                var378 = var374 - grenade.hei * 0.5;
                                var grenadeHei8: Float;
                                grenadeHei8 = grenade.hei;
                                var var382: Float;
                                var382 = var378 + grenade.hei * 0.5;
                                var areaHeiPx2: Float;
                                areaHeiPx2 = area.heiPx;
                                var43 = var334 < var382 + area.heiPx * 0.5;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var var19: Float;
                            if (area.relativeTo == null) {
                                var19 = area.x;
                            } else {
                                var areaRelativeTo25: Entity;
                                areaRelativeTo25 = area.relativeTo;
                                var cx10: Int;
                                cx10 = areaRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = areaRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = areaRelativeTo25.xr;
                                var var396: Float;
                                var396 = cx11 + areaRelativeTo25.xr;
                                var areaRelativeTo26: Entity;
                                areaRelativeTo26 = area.relativeTo;
                                var19 = var396 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var var407: Float;
                            if (area.relativeTo == null) {
                                var407 = area.y;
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
                                    var var421: Float;
                                    var421 = cy19 + areaRelativeTo28.yr;
                                    var areaRelativeTo29: Entity;
                                    areaRelativeTo29 = area.relativeTo;
                                    var407 = var421 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo30: Entity;
                                    areaRelativeTo30 = area.relativeTo;
                                    var cy20: Int;
                                    cy20 = areaRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = areaRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = areaRelativeTo30.yr;
                                    var var435: Float;
                                    var435 = cy21 + areaRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = areaRelativeTo30.hei;
                                    var407 = var435 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            var grenadeCx9: Int;
                            grenadeCx9 = grenade.cx;
                            var grenadeCx10: Float;
                            grenadeCx10 = grenade.cx;
                            var grenadeXr5: Float;
                            grenadeXr5 = grenade.xr;
                            var var449: Float;
                            var449 = (grenadeCx10 + grenade.xr) * 24.0;
                            var grenadeCy9: Int;
                            grenadeCy9 = grenade.cy;
                            var grenadeCy10: Float;
                            grenadeCy10 = grenade.cy;
                            var grenadeYr5: Float;
                            grenadeYr5 = grenade.yr;
                            var var455: Float;
                            var455 = (grenadeCy10 + grenade.yr) * 24.0;
                            var grenadeHei9: Float;
                            grenadeHei9 = grenade.hei;
                            var var459: Float;
                            var459 = var455 - grenade.hei * 0.5;
                            var areaWidPx7: Float;
                            areaWidPx7 = area.widPx;
                            var var472: Float;
                            var472 = area.widPx / 24.0 * 24.0 * 0.5;
                            var grenadeRadius5: Float;
                            grenadeRadius5 = grenade.radius;
                            var var474: Float;
                            var474 = var472 + grenade.radius;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var var476: Float;
                            var476 = area.widPx / 24.0;
                            var grenadeRadius6: Float;
                            grenadeRadius6 = grenade.radius;
                            var43 = (var19 - var449) * (var19 - var449) + (var407 - var459) * (var407 - var459) <= var474 * (var476 * 24.0 * 0.5 + grenade.radius);
                        } else {
                            var var487: Float;
                            if (area.relativeTo == null) {
                                var487 = area.x;
                            } else {
                                var areaRelativeTo31: Entity;
                                areaRelativeTo31 = area.relativeTo;
                                var cx12: Int;
                                cx12 = areaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = areaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = areaRelativeTo31.xr;
                                var var492: Float;
                                var492 = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity;
                                areaRelativeTo32 = area.relativeTo;
                                var487 = var492 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var grenadeCx11: Int;
                            grenadeCx11 = grenade.cx;
                            var grenadeCx12: Float;
                            grenadeCx12 = grenade.cx;
                            var grenadeXr6: Float;
                            grenadeXr6 = grenade.xr;
                            var var506: Float;
                            var506 = (grenadeCx12 + grenade.xr) * 24.0;
                            var areaWidPx9: Float;
                            areaWidPx9 = area.widPx;
                            var var510: Float;
                            var510 = var487 - area.widPx * 0.5;
                            var grenadeRadius7: Float;
                            grenadeRadius7 = grenade.radius;
                            var var545: Bool;
                            if (var506 >= var510 - grenade.radius * 0.75) {
                                var var517: Float;
                                if (area.relativeTo == null) {
                                    var517 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity;
                                    areaRelativeTo33 = area.relativeTo;
                                    var cx14: Int;
                                    cx14 = areaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = areaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = areaRelativeTo33.xr;
                                    var var522: Float;
                                    var522 = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity;
                                    areaRelativeTo34 = area.relativeTo;
                                    var517 = var522 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var grenadeCx13: Int;
                                grenadeCx13 = grenade.cx;
                                var grenadeCx14: Float;
                                grenadeCx14 = grenade.cx;
                                var grenadeXr7: Float;
                                grenadeXr7 = grenade.xr;
                                var var534: Float;
                                var534 = grenadeCx14 + grenade.xr;
                                var areaWidPx10: Float;
                                areaWidPx10 = area.widPx;
                                var var540: Float;
                                var540 = var517 + area.widPx * 0.5;
                                var grenadeRadius8: Float;
                                grenadeRadius8 = grenade.radius;
                                var545 = var534 * 24.0 < var540 + grenade.radius * 0.75;
                            } else {
                                var545 = false;
                            }
                            var var603: Bool;
                            if (var545) {
                                var var548: Float;
                                if (area.relativeTo == null) {
                                    var548 = area.y;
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
                                        var var562: Float;
                                        var562 = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity;
                                        areaRelativeTo37 = area.relativeTo;
                                        var548 = var562 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity;
                                        areaRelativeTo38 = area.relativeTo;
                                        var cy24: Int;
                                        cy24 = areaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = areaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = areaRelativeTo38.yr;
                                        var var576: Float;
                                        var576 = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = areaRelativeTo38.hei;
                                        var548 = var576 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy11: Int;
                                grenadeCy11 = grenade.cy;
                                var grenadeCy12: Float;
                                grenadeCy12 = grenade.cy;
                                var grenadeYr6: Float;
                                grenadeYr6 = grenade.yr;
                                var var590: Float;
                                var590 = (grenadeCy12 + grenade.yr) * 24.0;
                                var grenadeHei10: Float;
                                grenadeHei10 = grenade.hei;
                                var var594: Float;
                                var594 = var590 - grenade.hei * 0.5;
                                var areaHeiPx3: Float;
                                areaHeiPx3 = area.heiPx;
                                var var598: Float;
                                var598 = var548 - area.heiPx * 0.5;
                                var grenadeRadius9: Float;
                                grenadeRadius9 = grenade.radius;
                                var603 = var594 >= var598 - grenade.radius * 0.75;
                            } else {
                                var603 = false;
                            }
                            if (var603) {
                                var var606: Float;
                                if (area.relativeTo == null) {
                                    var606 = area.y;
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
                                        var var620: Float;
                                        var620 = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity;
                                        areaRelativeTo41 = area.relativeTo;
                                        var606 = var620 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity;
                                        areaRelativeTo42 = area.relativeTo;
                                        var cy28: Int;
                                        cy28 = areaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = areaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = areaRelativeTo42.yr;
                                        var var634: Float;
                                        var634 = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = areaRelativeTo42.hei;
                                        var606 = var634 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var grenadeCy13: Int;
                                grenadeCy13 = grenade.cy;
                                var grenadeCy14: Float;
                                grenadeCy14 = grenade.cy;
                                var grenadeYr7: Float;
                                grenadeYr7 = grenade.yr;
                                var var648: Float;
                                var648 = (grenadeCy14 + grenade.yr) * 24.0;
                                var grenadeHei11: Float;
                                grenadeHei11 = grenade.hei;
                                var var652: Float;
                                var652 = var648 - grenade.hei * 0.5;
                                var areaHeiPx4: Float;
                                areaHeiPx4 = area.heiPx;
                                var var656: Float;
                                var656 = var606 + area.heiPx * 0.5;
                                var grenadeRadius10: Float;
                                grenadeRadius10 = grenade.radius;
                                var43 = var652 < var656 + grenade.radius * 0.75;
                            } else {
                                var43 = false;
                            }
                        }
                    }
                } else {
                    var43 = false;
                }
            } else {
                var43 = false;
            }
            if (var43) {
                this.counterGrenade(grenade);
            }
        }
        for (bullet in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var var686: Bool;
            if (bullet.life > 0 && !bullet.destroyed && bullet.parent != null && bullet.parent.isOpponent(this.owner)) {
                if (bullet.life > 0 && !bullet.destroyed) {
                    if (bullet.useRectHitbox) {
                        if (area.isCircle) {
                            var var690: Float;
                            if (area.relativeTo == null) {
                                var690 = area.x;
                            } else {
                                var areaRelativeTo43: Entity;
                                areaRelativeTo43 = area.relativeTo;
                                var cx16: Int;
                                cx16 = areaRelativeTo43.cx;
                                var cx17: Float;
                                cx17 = areaRelativeTo43.cx;
                                var xr9: Float;
                                xr9 = areaRelativeTo43.xr;
                                var var697: Float;
                                var697 = (cx17 + areaRelativeTo43.xr) * 24.0;
                                var areaRelativeTo44: Entity;
                                areaRelativeTo44 = area.relativeTo;
                                var690 = var697 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx: Int;
                            bulletCx = bullet.cx;
                            var bulletCx2: Float;
                            bulletCx2 = bullet.cx;
                            var bulletXr: Float;
                            bulletXr = bullet.xr;
                            var var708: Float;
                            var708 = (bulletCx2 + bullet.xr) * 24.0;
                            var bulletRadius: Float;
                            bulletRadius = bullet.radius;
                            var var710: Float;
                            var710 = var708 - bullet.radius;
                            var areaWidPx11: Float;
                            areaWidPx11 = area.widPx;
                            var var753: Bool;
                            if (var690 >= var710 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var722: Float;
                                if (area.relativeTo == null) {
                                    var722 = area.x;
                                } else {
                                    var areaRelativeTo45: Entity;
                                    areaRelativeTo45 = area.relativeTo;
                                    var cx18: Int;
                                    cx18 = areaRelativeTo45.cx;
                                    var cx19: Float;
                                    cx19 = areaRelativeTo45.cx;
                                    var xr10: Float;
                                    xr10 = areaRelativeTo45.xr;
                                    var var729: Float;
                                    var729 = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    var areaRelativeTo46: Entity;
                                    areaRelativeTo46 = area.relativeTo;
                                    var722 = var729 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx3: Int;
                                bulletCx3 = bullet.cx;
                                var bulletCx4: Float;
                                bulletCx4 = bullet.cx;
                                var bulletXr2: Float;
                                bulletXr2 = bullet.xr;
                                var var740: Float;
                                var740 = (bulletCx4 + bullet.xr) * 24.0;
                                var bulletRadius2: Float;
                                bulletRadius2 = bullet.radius;
                                var var742: Float;
                                var742 = var740 + bullet.radius;
                                var areaWidPx12: Float;
                                areaWidPx12 = area.widPx;
                                var753 = var722 < var742 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var753 = false;
                            }
                            var var814: Bool;
                            if (var753) {
                                var var755: Float;
                                if (area.relativeTo == null) {
                                    var755 = area.y;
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
                                        var var771: Float;
                                        var771 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        var areaRelativeTo49: Entity;
                                        areaRelativeTo49 = area.relativeTo;
                                        var755 = var771 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo50: Entity;
                                        areaRelativeTo50 = area.relativeTo;
                                        var cy32: Int;
                                        cy32 = areaRelativeTo50.cy;
                                        var cy33: Float;
                                        cy33 = areaRelativeTo50.cy;
                                        var yr17: Float;
                                        yr17 = areaRelativeTo50.yr;
                                        var var784: Float;
                                        var784 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        var hei9: Float;
                                        hei9 = areaRelativeTo50.hei;
                                        var755 = var784 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy: Int;
                                bulletCy = bullet.cy;
                                var bulletCy2: Float;
                                bulletCy2 = bullet.cy;
                                var bulletYr: Float;
                                bulletYr = bullet.yr;
                                var var795: Float;
                                var795 = (bulletCy2 + bullet.yr) * 24.0;
                                var bulletHei: Float;
                                bulletHei = bullet.hei;
                                var var799: Float;
                                var799 = var795 - bullet.hei * 0.5;
                                var bulletHei2: Float;
                                bulletHei2 = bullet.hei;
                                var var803: Float;
                                var803 = var799 - bullet.hei * 0.5;
                                var areaWidPx13: Float;
                                areaWidPx13 = area.widPx;
                                var814 = var755 >= var803 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var814 = false;
                            }
                            if (var814) {
                                var var816: Float;
                                if (area.relativeTo == null) {
                                    var816 = area.y;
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
                                        var var832: Float;
                                        var832 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        var areaRelativeTo53: Entity;
                                        areaRelativeTo53 = area.relativeTo;
                                        var816 = var832 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo54: Entity;
                                        areaRelativeTo54 = area.relativeTo;
                                        var cy36: Int;
                                        cy36 = areaRelativeTo54.cy;
                                        var cy37: Float;
                                        cy37 = areaRelativeTo54.cy;
                                        var yr19: Float;
                                        yr19 = areaRelativeTo54.yr;
                                        var var845: Float;
                                        var845 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        var hei10: Float;
                                        hei10 = areaRelativeTo54.hei;
                                        var816 = var845 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy3: Int;
                                bulletCy3 = bullet.cy;
                                var bulletCy4: Float;
                                bulletCy4 = bullet.cy;
                                var bulletYr2: Float;
                                bulletYr2 = bullet.yr;
                                var var856: Float;
                                var856 = (bulletCy4 + bullet.yr) * 24.0;
                                var bulletHei3: Float;
                                bulletHei3 = bullet.hei;
                                var var860: Float;
                                var860 = var856 - bullet.hei * 0.5;
                                var bulletHei4: Float;
                                bulletHei4 = bullet.hei;
                                var var864: Float;
                                var864 = var860 + bullet.hei * 0.5;
                                var areaWidPx14: Float;
                                areaWidPx14 = area.widPx;
                                var686 = var816 < var864 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var686 = false;
                            }
                        } else {
                            var var878: Float;
                            if (area.relativeTo == null) {
                                var878 = area.x;
                            } else {
                                var areaRelativeTo55: Entity;
                                areaRelativeTo55 = area.relativeTo;
                                var cx20: Int;
                                cx20 = areaRelativeTo55.cx;
                                var cx21: Float;
                                cx21 = areaRelativeTo55.cx;
                                var xr11: Float;
                                xr11 = areaRelativeTo55.xr;
                                var var885: Float;
                                var885 = (cx21 + areaRelativeTo55.xr) * 24.0;
                                var areaRelativeTo56: Entity;
                                areaRelativeTo56 = area.relativeTo;
                                var878 = var885 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx5: Int;
                            bulletCx5 = bullet.cx;
                            var bulletCx6: Float;
                            bulletCx6 = bullet.cx;
                            var bulletXr3: Float;
                            bulletXr3 = bullet.xr;
                            var var896: Float;
                            var896 = (bulletCx6 + bullet.xr) * 24.0;
                            var bulletRadius3: Float;
                            bulletRadius3 = bullet.radius;
                            var var898: Float;
                            var898 = var896 - bullet.radius;
                            var areaWidPx15: Float;
                            areaWidPx15 = area.widPx;
                            var var929: Bool;
                            if (var878 >= var898 - area.widPx * 0.5) {
                                var var904: Float;
                                if (area.relativeTo == null) {
                                    var904 = area.x;
                                } else {
                                    var areaRelativeTo57: Entity;
                                    areaRelativeTo57 = area.relativeTo;
                                    var cx22: Int;
                                    cx22 = areaRelativeTo57.cx;
                                    var cx23: Float;
                                    cx23 = areaRelativeTo57.cx;
                                    var xr12: Float;
                                    xr12 = areaRelativeTo57.xr;
                                    var var911: Float;
                                    var911 = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    var areaRelativeTo58: Entity;
                                    areaRelativeTo58 = area.relativeTo;
                                    var904 = var911 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx7: Int;
                                bulletCx7 = bullet.cx;
                                var bulletCx8: Float;
                                bulletCx8 = bullet.cx;
                                var bulletXr4: Float;
                                bulletXr4 = bullet.xr;
                                var var922: Float;
                                var922 = (bulletCx8 + bullet.xr) * 24.0;
                                var bulletRadius4: Float;
                                bulletRadius4 = bullet.radius;
                                var var924: Float;
                                var924 = var922 + bullet.radius;
                                var areaWidPx16: Float;
                                areaWidPx16 = area.widPx;
                                var929 = var904 < var924 + area.widPx * 0.5;
                            } else {
                                var929 = false;
                            }
                            var var984: Bool;
                            if (var929) {
                                var var931: Float;
                                if (area.relativeTo == null) {
                                    var931 = area.y;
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
                                        var var947: Float;
                                        var947 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        var areaRelativeTo61: Entity;
                                        areaRelativeTo61 = area.relativeTo;
                                        var931 = var947 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo62: Entity;
                                        areaRelativeTo62 = area.relativeTo;
                                        var cy40: Int;
                                        cy40 = areaRelativeTo62.cy;
                                        var cy41: Float;
                                        cy41 = areaRelativeTo62.cy;
                                        var yr21: Float;
                                        yr21 = areaRelativeTo62.yr;
                                        var var960: Float;
                                        var960 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = areaRelativeTo62.hei;
                                        var931 = var960 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy5: Int;
                                bulletCy5 = bullet.cy;
                                var bulletCy6: Float;
                                bulletCy6 = bullet.cy;
                                var bulletYr3: Float;
                                bulletYr3 = bullet.yr;
                                var var971: Float;
                                var971 = (bulletCy6 + bullet.yr) * 24.0;
                                var bulletHei5: Float;
                                bulletHei5 = bullet.hei;
                                var var975: Float;
                                var975 = var971 - bullet.hei * 0.5;
                                var bulletHei6: Float;
                                bulletHei6 = bullet.hei;
                                var var979: Float;
                                var979 = var975 - bullet.hei * 0.5;
                                var areaHeiPx5: Float;
                                areaHeiPx5 = area.heiPx;
                                var984 = var931 >= var979 - area.heiPx * 0.5;
                            } else {
                                var984 = false;
                            }
                            if (var984) {
                                var var986: Float;
                                if (area.relativeTo == null) {
                                    var986 = area.y;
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
                                        var var1002: Float;
                                        var1002 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        var areaRelativeTo65: Entity;
                                        areaRelativeTo65 = area.relativeTo;
                                        var986 = var1002 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo66: Entity;
                                        areaRelativeTo66 = area.relativeTo;
                                        var cy44: Int;
                                        cy44 = areaRelativeTo66.cy;
                                        var cy45: Float;
                                        cy45 = areaRelativeTo66.cy;
                                        var yr23: Float;
                                        yr23 = areaRelativeTo66.yr;
                                        var var1015: Float;
                                        var1015 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        var hei12: Float;
                                        hei12 = areaRelativeTo66.hei;
                                        var986 = var1015 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy7: Int;
                                bulletCy7 = bullet.cy;
                                var bulletCy8: Float;
                                bulletCy8 = bullet.cy;
                                var bulletYr4: Float;
                                bulletYr4 = bullet.yr;
                                var var1026: Float;
                                var1026 = (bulletCy8 + bullet.yr) * 24.0;
                                var bulletHei7: Float;
                                bulletHei7 = bullet.hei;
                                var var1030: Float;
                                var1030 = var1026 - bullet.hei * 0.5;
                                var bulletHei8: Float;
                                bulletHei8 = bullet.hei;
                                var var1034: Float;
                                var1034 = var1030 + bullet.hei * 0.5;
                                var areaHeiPx6: Float;
                                areaHeiPx6 = area.heiPx;
                                var686 = var986 < var1034 + area.heiPx * 0.5;
                            } else {
                                var686 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var var1044: Float;
                            if (area.relativeTo == null) {
                                var1044 = area.x;
                            } else {
                                var areaRelativeTo67: Entity;
                                areaRelativeTo67 = area.relativeTo;
                                var cx24: Int;
                                cx24 = areaRelativeTo67.cx;
                                var cx25: Float;
                                cx25 = areaRelativeTo67.cx;
                                var xr13: Float;
                                xr13 = areaRelativeTo67.xr;
                                var var1049: Float;
                                var1049 = cx25 + areaRelativeTo67.xr;
                                var areaRelativeTo68: Entity;
                                areaRelativeTo68 = area.relativeTo;
                                var1044 = var1049 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var var1060: Float;
                            if (area.relativeTo == null) {
                                var1060 = area.y;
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
                                    var var1074: Float;
                                    var1074 = cy47 + areaRelativeTo70.yr;
                                    var areaRelativeTo71: Entity;
                                    areaRelativeTo71 = area.relativeTo;
                                    var1060 = var1074 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo72: Entity;
                                    areaRelativeTo72 = area.relativeTo;
                                    var cy48: Int;
                                    cy48 = areaRelativeTo72.cy;
                                    var cy49: Float;
                                    cy49 = areaRelativeTo72.cy;
                                    var yr25: Float;
                                    yr25 = areaRelativeTo72.yr;
                                    var var1088: Float;
                                    var1088 = cy49 + areaRelativeTo72.yr;
                                    var hei13: Float;
                                    hei13 = areaRelativeTo72.hei;
                                    var1060 = var1088 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            var bulletCx9: Int;
                            bulletCx9 = bullet.cx;
                            var bulletCx10: Float;
                            bulletCx10 = bullet.cx;
                            var bulletXr5: Float;
                            bulletXr5 = bullet.xr;
                            var var1102: Float;
                            var1102 = (bulletCx10 + bullet.xr) * 24.0;
                            var bulletCy9: Int;
                            bulletCy9 = bullet.cy;
                            var bulletCy10: Float;
                            bulletCy10 = bullet.cy;
                            var bulletYr5: Float;
                            bulletYr5 = bullet.yr;
                            var var1108: Float;
                            var1108 = (bulletCy10 + bullet.yr) * 24.0;
                            var bulletHei9: Float;
                            bulletHei9 = bullet.hei;
                            var var1112: Float;
                            var1112 = var1108 - bullet.hei * 0.5;
                            var areaWidPx17: Float;
                            areaWidPx17 = area.widPx;
                            var var1126: Float;
                            var1126 = area.widPx / 24.0 * 24.0 * 0.5;
                            var bulletRadius5: Float;
                            bulletRadius5 = bullet.radius;
                            var var1128: Float;
                            var1128 = var1126 + bullet.radius;
                            var areaWidPx18: Float;
                            areaWidPx18 = area.widPx;
                            var var1131: Float;
                            var1131 = area.widPx / 24.0;
                            var bulletRadius6: Float;
                            bulletRadius6 = bullet.radius;
                            var686 = (var1044 - var1102) * (var1044 - var1102) + (var1060 - var1112) * (var1060 - var1112) <= var1128 * (var1131 * 24.0 * 0.5 + bullet.radius);
                        } else {
                            var var1142: Float;
                            if (area.relativeTo == null) {
                                var1142 = area.x;
                            } else {
                                var areaRelativeTo73: Entity;
                                areaRelativeTo73 = area.relativeTo;
                                var cx26: Int;
                                cx26 = areaRelativeTo73.cx;
                                var cx27: Float;
                                cx27 = areaRelativeTo73.cx;
                                var xr14: Float;
                                xr14 = areaRelativeTo73.xr;
                                var var1147: Float;
                                var1147 = cx27 + areaRelativeTo73.xr;
                                var areaRelativeTo74: Entity;
                                areaRelativeTo74 = area.relativeTo;
                                var1142 = var1147 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var bulletCx11: Int;
                            bulletCx11 = bullet.cx;
                            var bulletCx12: Float;
                            bulletCx12 = bullet.cx;
                            var bulletXr6: Float;
                            bulletXr6 = bullet.xr;
                            var var1161: Float;
                            var1161 = (bulletCx12 + bullet.xr) * 24.0;
                            var areaWidPx19: Float;
                            areaWidPx19 = area.widPx;
                            var var1165: Float;
                            var1165 = var1142 - area.widPx * 0.5;
                            var bulletRadius7: Float;
                            bulletRadius7 = bullet.radius;
                            var var1200: Bool;
                            if (var1161 >= var1165 - bullet.radius * 0.75) {
                                var var1172: Float;
                                if (area.relativeTo == null) {
                                    var1172 = area.x;
                                } else {
                                    var areaRelativeTo75: Entity;
                                    areaRelativeTo75 = area.relativeTo;
                                    var cx28: Int;
                                    cx28 = areaRelativeTo75.cx;
                                    var cx29: Float;
                                    cx29 = areaRelativeTo75.cx;
                                    var xr15: Float;
                                    xr15 = areaRelativeTo75.xr;
                                    var var1177: Float;
                                    var1177 = cx29 + areaRelativeTo75.xr;
                                    var areaRelativeTo76: Entity;
                                    areaRelativeTo76 = area.relativeTo;
                                    var1172 = var1177 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var bulletCx13: Int;
                                bulletCx13 = bullet.cx;
                                var bulletCx14: Float;
                                bulletCx14 = bullet.cx;
                                var bulletXr7: Float;
                                bulletXr7 = bullet.xr;
                                var var1189: Float;
                                var1189 = bulletCx14 + bullet.xr;
                                var areaWidPx20: Float;
                                areaWidPx20 = area.widPx;
                                var var1195: Float;
                                var1195 = var1172 + area.widPx * 0.5;
                                var bulletRadius8: Float;
                                bulletRadius8 = bullet.radius;
                                var1200 = var1189 * 24.0 < var1195 + bullet.radius * 0.75;
                            } else {
                                var1200 = false;
                            }
                            var var1258: Bool;
                            if (var1200) {
                                var var1203: Float;
                                if (area.relativeTo == null) {
                                    var1203 = area.y;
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
                                        var var1217: Float;
                                        var1217 = cy51 + areaRelativeTo78.yr;
                                        var areaRelativeTo79: Entity;
                                        areaRelativeTo79 = area.relativeTo;
                                        var1203 = var1217 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo80: Entity;
                                        areaRelativeTo80 = area.relativeTo;
                                        var cy52: Int;
                                        cy52 = areaRelativeTo80.cy;
                                        var cy53: Float;
                                        cy53 = areaRelativeTo80.cy;
                                        var yr27: Float;
                                        yr27 = areaRelativeTo80.yr;
                                        var var1231: Float;
                                        var1231 = cy53 + areaRelativeTo80.yr;
                                        var hei14: Float;
                                        hei14 = areaRelativeTo80.hei;
                                        var1203 = var1231 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy11: Int;
                                bulletCy11 = bullet.cy;
                                var bulletCy12: Float;
                                bulletCy12 = bullet.cy;
                                var bulletYr6: Float;
                                bulletYr6 = bullet.yr;
                                var var1245: Float;
                                var1245 = (bulletCy12 + bullet.yr) * 24.0;
                                var bulletHei10: Float;
                                bulletHei10 = bullet.hei;
                                var var1249: Float;
                                var1249 = var1245 - bullet.hei * 0.5;
                                var areaHeiPx7: Float;
                                areaHeiPx7 = area.heiPx;
                                var var1253: Float;
                                var1253 = var1203 - area.heiPx * 0.5;
                                var bulletRadius9: Float;
                                bulletRadius9 = bullet.radius;
                                var1258 = var1249 >= var1253 - bullet.radius * 0.75;
                            } else {
                                var1258 = false;
                            }
                            if (var1258) {
                                var var1261: Float;
                                if (area.relativeTo == null) {
                                    var1261 = area.y;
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
                                        var var1275: Float;
                                        var1275 = cy55 + areaRelativeTo82.yr;
                                        var areaRelativeTo83: Entity;
                                        areaRelativeTo83 = area.relativeTo;
                                        var1261 = var1275 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo84: Entity;
                                        areaRelativeTo84 = area.relativeTo;
                                        var cy56: Int;
                                        cy56 = areaRelativeTo84.cy;
                                        var cy57: Float;
                                        cy57 = areaRelativeTo84.cy;
                                        var yr29: Float;
                                        yr29 = areaRelativeTo84.yr;
                                        var var1289: Float;
                                        var1289 = cy57 + areaRelativeTo84.yr;
                                        var hei15: Float;
                                        hei15 = areaRelativeTo84.hei;
                                        var1261 = var1289 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                var bulletCy13: Int;
                                bulletCy13 = bullet.cy;
                                var bulletCy14: Float;
                                bulletCy14 = bullet.cy;
                                var bulletYr7: Float;
                                bulletYr7 = bullet.yr;
                                var var1303: Float;
                                var1303 = (bulletCy14 + bullet.yr) * 24.0;
                                var bulletHei11: Float;
                                bulletHei11 = bullet.hei;
                                var var1307: Float;
                                var1307 = var1303 - bullet.hei * 0.5;
                                var areaHeiPx8: Float;
                                areaHeiPx8 = area.heiPx;
                                var var1311: Float;
                                var1311 = var1261 + area.heiPx * 0.5;
                                var bulletRadius10: Float;
                                bulletRadius10 = bullet.radius;
                                var686 = var1307 < var1311 + bullet.radius * 0.75;
                            } else {
                                var686 = false;
                            }
                        }
                    }
                } else {
                    var686 = false;
                }
            } else {
                var686 = false;
            }
            if (var686 && !bullet.noParry && bullet.atk != null && !bullet.atk.hasTag(7)) {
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
        var var17: String;
        switch (this.item.kind) {
            case Weapon(enumParam197):
                var17 = enumParam197;
            case Active(enumParam198):
                var17 = enumParam198;
            case Talisman(enumParam199):
                var17 = enumParam199;
            case BagItem(enumParam200):
                var17 = enumParam200;
            case __D_Passive:
                var17 = null;
            case Consumable(enumParam201):
                var17 = enumParam201;
            case PreciousLoot(enumParam202):
                var17 = enumParam202;
            case Meta(enumParam203):
                var17 = enumParam203;
            case Perk(enumParam204):
                var17 = enumParam204;
            case Skin(enumParam205):
                var17 = enumParam205;
            case Head(enumParam206):
                var17 = enumParam206;
            case Aspect(enumParam207):
                var17 = enumParam207;
            case BossRushStatueUnlock(enumParam208):
                var17 = enumParam208;
        }
        var var18: String;
        var var20: Bool;
        if (var17 != "HoldShield") {
            switch (this.item.kind) {
                case Weapon(enumParam209):
                    var18 = enumParam209;
                case Active(enumParam210):
                    var18 = enumParam210;
                case Talisman(enumParam211):
                    var18 = enumParam211;
                case BagItem(enumParam212):
                    var18 = enumParam212;
                case __D_Passive:
                    var18 = null;
                case Consumable(enumParam213):
                    var18 = enumParam213;
                case PreciousLoot(enumParam214):
                    var18 = enumParam214;
                case Meta(enumParam215):
                    var18 = enumParam215;
                case Perk(enumParam216):
                    var18 = enumParam216;
                case Skin(enumParam217):
                    var18 = enumParam217;
                case Head(enumParam218):
                    var18 = enumParam218;
                case Aspect(enumParam219):
                    var18 = enumParam219;
                case BossRushStatueUnlock(enumParam220):
                    var18 = enumParam220;
            }
            var20 = var18 != "AlucardShield";
        } else {
            var20 = false;
        }
        if (var20) {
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
                    var var108: tool.Cooldown = this.owner.cd;
                    var108._unsetK(0);
                    this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast((cast Data.item.byId.get("P_Backpack_Shield") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.cooldown, Float));
                }
            }
        } else {
            if (this.owner.cd.fastCheck.exists(0)) {
                var var108: tool.Cooldown = this.owner.cd;
                var108._unsetK(0);
                this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast((cast Data.item.byId.get("P_Backpack_Shield") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.cooldown, Float));
            }
        }
        var var133: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            var133 = false;
        } else {
            var aSource: Entity;
            aSource = a.source;
            var133 = aSource.life > 0 && !aSource.destroyed;
        }
        if (var133) {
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
            var var174: Entity = (a.carrier != null ? a.carrier : a.source);
            var is3: Bool;
            is3 = Std.is(var174, en.Bullet);
            if (is3) {
                var var178: Entity = (a.carrier != null ? a.carrier : a.source);
                this.counterBullet(a, (cast var178 : en.Bullet), false);
            }
        }
        var var194: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            var194 = false;
        } else {
            var aSource2: Entity;
            aSource2 = a.source;
            var194 = aSource2.life > 0 && !aSource2.destroyed;
        }
        if (var194) {
            this.shieldCounterAttack(a, false);
        }
    }
}

    public function triggerParryFeedbacks(): Void {
        this.owner.popText(GetText.inlineL113(Lang.t, "Parade !", null), 65535);
        var var9: Null<Float> = 0.2;
        var var11: Null<Float> = 0.1;
        if (var11 == null) {
            var11 = 0.1;
        }
        if (var9 == null) {
            var9 = 0.35;
        }
        this.owner._level.fx.customMask(9353156, cast(var9, Float), 0.04, cast(var11, Float), cast(var11, Float) * 1.5, null);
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

    public static function __anon_36148(partialPct: __ClosureCtx_22661, playedNonHeldParryAnim: Float): Void {
        if ((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld) {
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).onShieldHolding(playedNonHeldParryAnim);
        }
        if ((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld && playedNonHeldParryAnim >= 1.0) {
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).executeAffixes();
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).holdAnimId, null, null).stopOnLastFrame();
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.setAffectS(98, 0.3, (switch (partialPct) { case __ClosureCtx_22661.Ctx(__param, _, _): __param; }), null);
            if ((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).item.hasAffix("ShieldBulletAbsorb")) {
                (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.setAffectS(99, 0.3, (cast Data.affix.byId.get("ShieldBulletAbsorb") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, null);
            }
        }
        if (!(switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld && playedNonHeldParryAnim >= 0.5) {
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).executeAffixes();
        }
        if (!(switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld && playedNonHeldParryAnim >= 0.5) {
            var var71: Bool = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, __param, _): __param; })[0];
            if (!var71) {
                var var73: Array<Dynamic>;
                var73 = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, __param, _): __param; });
                var73[0] = true;
                var elapsedS: Float;
                elapsedS = (pr.Game.ME.ftime - (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).startTimeF) / 60.0;
                var parryDurationS: Float;
                parryDurationS = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).totalParryDurationS * (Main.ME.options.assistMode.easyParry ? 2 : 1) - elapsedS;
                (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.get_anim().stopWithStateAnims();
                var play2: AnimManager;
                play2 = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).parryAnimId, null, null);
                var sprLib: SpriteLib;
                sprLib = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.lib;
                var parryAnimId2: String;
                parryAnimId2 = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).parryAnimId;
                var var37: LibGroup = (parryAnimId2 == null ? sprLib.currentGroup : sprLib.groups.get(parryAnimId2));
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = var37.anim.length / (parryDurationS * 30.0);
                }
            }
        }
    }

    public static function __anon_36151(arg0: __ClosureCtx_22664, onShortPress: Float): Void {
        (switch (arg0) { case __ClosureCtx_22664.Ctx(_, __param): __param; })(onShortPress);
        var permanentId: Int = (switch (arg0) { case __ClosureCtx_22664.Ctx(__param, _): __param; }).item.permanentId;
        var ownerCd: tool.Cooldown = (switch (arg0) { case __ClosureCtx_22664.Ctx(__param, _): __param; }).owner.cd;
        ownerCd._unsetK(1344274432);
    }
}
