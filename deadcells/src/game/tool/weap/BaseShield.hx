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
        var var39: Float;
        var var42: Float;
        var var14: Float;
        var var52: Float;
        var var64: Float;
        var var77: Float;
        var var80: Float;
        var var96: Float;
        var var104: Float;
        var ang: Float;
        var dir: Int;
        var var4: Array<Float> = [80.0];
        if (var4.length == 1) {
            if (Cdb.NO_RANDOM) {
                var39 = var4[0];
            } else {
                var42 = var4[0];
                if (null == null) {
                    var14 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var52 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var52;
                    var14 = 0.9 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var64 = var42 * var14;
                if (Type.typeof(var4[0]) == Type.ValueType.TInt) {
                    var77 = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0)));
                } else {
                    var77 = var64;
                }
                var39 = var77;
            }
        } else {
            if (null == null) {
                var80 = var4[0];
                var39 = var80 + Math.random() * (var4[1] - var80);
            } else {
                var96 = var4[0];
                var104 = (null.seed * 16807.0) % 2147483647.0;
                null.seed = var104;
                var39 = var96 + ((Std.int(var104) & 1073741823) : Int) % 10007 / 10007.0 * (var4[1] - var96);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, var39);
        atk.addTag(1);
        var source: Entity = sourceAtk.source;
        if (source != null) {
            ang = Math.atan2((source.cy + source.yr) * 24.0 - source.hei * 0.5 - ((cBullet.cy + cBullet.yr) * 24.0 - cBullet.hei * 0.5), (source.cx + source.xr) * 24.0 - (cBullet.cx + cBullet.xr) * 24.0);
        } else {
            ang = Math.atan2(cBullet.dy + cBullet.bdy, cBullet.dx + cBullet.bdx) + 3.14;
        }
        if (cBullet.isHeavy) {
            if (source != null) {
                dir = ((source.cx + source.xr) * 24.0 < (cBullet.cx + cBullet.xr) * 24.0 ? 1 : -1);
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
        var assistModeMultiplier: Array<Int> = [1];
        var playedNonHeldParryAnim: Array<Dynamic> = [false];
        s.dynOnChargeStart = () -> {
        var var50: Float;
        var var1: Array<Int> = assistModeMultiplier;
        var1[0] = (Main.ME.options.assistMode.easyParry ? 2 : 1);
        var var12: Array<Dynamic> = playedNonHeldParryAnim;
        var12[0] = false;
        this.startTimeF = pr.Game.ME.ftime;
        this.parriedSomething = false;
        var owner2: en.Hero = this.owner;
        if (this.canBeHeld) {
            var50 = preShortPressParryDurationS;
        } else {
            var50 = this.totalParryDurationS;
        }
        owner2.setAffectS(96, var50 * assistModeMultiplier[0], this.owner.getRelevantTierFor(this.item), null);
        this.owner.lastParryShield = this;
        if (this.canBeHeld) {
            this.owner.setAffectS(98, chargeS + 0.1, partialPct, null);
            if (this.item.hasAffix("ShieldBulletAbsorb")) {
                this.owner.setAffectS(99, chargeS + 0.1, (cast Data.affix.byId.get("ShieldBulletAbsorb") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, null);
            }
        }
        var reverse2: AnimManager = this.owner.spr.get_anim().playCustomSequence(this.parryAnimId, 0, 4, null).reverse();
        reverse2.play(this.holdAnimId, 1, true);
        reverse2.stopOnLastFrame();
        this.onShieldChargeStart();
        return;
    };
        s.dynOnCharging = function(__lam0: Float): Void { __anon_36148(__ClosureCtx_22661.Ctx(partialPct, playedNonHeldParryAnim, this), __lam0); };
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
        if (this.canBeHeld && !(ratio < 1.0)) {
            this.owner.removeAllAffects(98);
            this.owner.removeAllAffects(99);
            this.owner.spr.get_anim().stopWithStateAnims();
        } else {
            this.startParry();
        }
    };
        s.dynOnChargeComplete = () -> {
        if (!this.canBeHeld) {
            onShortPress(1.0);
        }
        return;
    };
        s.dynOnInterrupt = function(__lam0: Float): Void { __anon_36151(__ClosureCtx_22664.Ctx(this, onShortPress), __lam0); };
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
        var var27: LibGroup;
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
        if (parryAnimId2 == null) {
            var27 = sprLib.currentGroup;
        } else {
            var27 = sprLib.groups.get(parryAnimId2);
        }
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
        var cdInst: tool.Cooldown.CdInst;
        var chargeF2: Float = super.get_curSkill().chargeF;
        if (!(0.0 < chargeF2) && !this.parriedSomething) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var23: Float = Math.ffloor(0.6 * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1348468736);
            if (get2 == null || !(var23 < get2.frames) || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1348468736, var23);
                        ownerCd.fastCheck.set(1348468736, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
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
        var var26: Int;
        var repelled: Array<Entity> = cast source.counter(this.item, this.owner.getRelevantTierFor(this.item));
        for (e in repelled) {
            e.addAllAffixesFrom(this.item);
        }
        super.interrupt();
        this.requireRelease = true;
        this.owner.unlockControls();
        var owner2: Entity = this.owner;
        var owner3: en.Hero = this.owner;
        if (owner2 == null) {
            var26 = source.dir;
        } else {
            var26 = ((owner2.cx + owner2.xr) * 24.0 < (source.cx + source.xr) * 24.0 ? -1 : 1);
        }
        owner3.recoil(var26 * 7);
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
        var var20: Float;
        var areaRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var52: Float;
        var areaRelativeTo: Entity;
        var grenadeCx: Int;
        var grenadeCx2: Float;
        var grenadeXr: Float;
        var var61: Float;
        var grenadeRadius: Float;
        var var63: Float;
        var areaWidPx: Float;
        var var74: Float;
        var areaRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var81: Float;
        var areaRelativeTo4: Entity;
        var grenadeCx3: Int;
        var grenadeCx4: Float;
        var grenadeXr2: Float;
        var var92: Float;
        var grenadeRadius2: Float;
        var var94: Float;
        var areaWidPx2: Float;
        var var25: Bool;
        var var105: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var120: Float;
        var areaRelativeTo7: Entity;
        var areaRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var133: Float;
        var hei2: Float;
        var grenadeCy: Int;
        var grenadeCy2: Float;
        var grenadeYr: Float;
        var var144: Float;
        var grenadeHei: Float;
        var var148: Float;
        var grenadeHei2: Float;
        var var152: Float;
        var areaWidPx3: Float;
        var var27: Bool;
        var var164: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var180: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var193: Float;
        var hei3: Float;
        var grenadeCy3: Int;
        var grenadeCy4: Float;
        var grenadeYr2: Float;
        var var204: Float;
        var grenadeHei3: Float;
        var var208: Float;
        var grenadeHei4: Float;
        var var212: Float;
        var areaWidPx4: Float;
        var var43: Bool;
        var var226: Float;
        var areaRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var233: Float;
        var areaRelativeTo14: Entity;
        var grenadeCx5: Int;
        var grenadeCx6: Float;
        var grenadeXr3: Float;
        var var244: Float;
        var grenadeRadius3: Float;
        var var246: Float;
        var areaWidPx5: Float;
        var var252: Float;
        var areaRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var259: Float;
        var areaRelativeTo16: Entity;
        var grenadeCx7: Int;
        var grenadeCx8: Float;
        var grenadeXr4: Float;
        var var270: Float;
        var grenadeRadius4: Float;
        var var272: Float;
        var areaWidPx6: Float;
        var var277: Bool;
        var var279: Float;
        var areaRelativeTo17: Entity;
        var areaRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var295: Float;
        var areaRelativeTo19: Entity;
        var areaRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var308: Float;
        var hei4: Float;
        var grenadeCy5: Int;
        var grenadeCy6: Float;
        var grenadeYr3: Float;
        var var319: Float;
        var grenadeHei5: Float;
        var var323: Float;
        var grenadeHei6: Float;
        var var327: Float;
        var areaHeiPx: Float;
        var var332: Bool;
        var var334: Float;
        var areaRelativeTo21: Entity;
        var areaRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var350: Float;
        var areaRelativeTo23: Entity;
        var areaRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var363: Float;
        var hei5: Float;
        var grenadeCy7: Int;
        var grenadeCy8: Float;
        var grenadeYr4: Float;
        var var374: Float;
        var grenadeHei7: Float;
        var var378: Float;
        var grenadeHei8: Float;
        var var382: Float;
        var areaHeiPx2: Float;
        var var19: Float;
        var areaRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var396: Float;
        var areaRelativeTo26: Entity;
        var var407: Float;
        var areaRelativeTo27: Entity;
        var areaRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var421: Float;
        var areaRelativeTo29: Entity;
        var areaRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var435: Float;
        var hei6: Float;
        var grenadeCx9: Int;
        var grenadeCx10: Float;
        var grenadeXr5: Float;
        var var449: Float;
        var grenadeCy9: Int;
        var grenadeCy10: Float;
        var grenadeYr5: Float;
        var var455: Float;
        var grenadeHei9: Float;
        var var459: Float;
        var areaWidPx7: Float;
        var var472: Float;
        var grenadeRadius5: Float;
        var var474: Float;
        var areaWidPx8: Float;
        var var476: Float;
        var grenadeRadius6: Float;
        var var487: Float;
        var areaRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var492: Float;
        var areaRelativeTo32: Entity;
        var grenadeCx11: Int;
        var grenadeCx12: Float;
        var grenadeXr6: Float;
        var var506: Float;
        var areaWidPx9: Float;
        var var510: Float;
        var grenadeRadius7: Float;
        var var517: Float;
        var areaRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var522: Float;
        var areaRelativeTo34: Entity;
        var grenadeCx13: Int;
        var grenadeCx14: Float;
        var grenadeXr7: Float;
        var var534: Float;
        var areaWidPx10: Float;
        var var540: Float;
        var grenadeRadius8: Float;
        var var545: Bool;
        var var548: Float;
        var areaRelativeTo35: Entity;
        var areaRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var562: Float;
        var areaRelativeTo37: Entity;
        var areaRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var576: Float;
        var hei7: Float;
        var grenadeCy11: Int;
        var grenadeCy12: Float;
        var grenadeYr6: Float;
        var var590: Float;
        var grenadeHei10: Float;
        var var594: Float;
        var areaHeiPx3: Float;
        var var598: Float;
        var grenadeRadius9: Float;
        var var603: Bool;
        var var606: Float;
        var areaRelativeTo39: Entity;
        var areaRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var620: Float;
        var areaRelativeTo41: Entity;
        var areaRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var634: Float;
        var hei8: Float;
        var grenadeCy13: Int;
        var grenadeCy14: Float;
        var grenadeYr7: Float;
        var var648: Float;
        var grenadeHei11: Float;
        var var652: Float;
        var areaHeiPx4: Float;
        var var656: Float;
        var grenadeRadius10: Float;
        var var690: Float;
        var areaRelativeTo43: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var697: Float;
        var areaRelativeTo44: Entity;
        var bulletCx: Int;
        var bulletCx2: Float;
        var bulletXr: Float;
        var var708: Float;
        var bulletRadius: Float;
        var var710: Float;
        var areaWidPx11: Float;
        var var722: Float;
        var areaRelativeTo45: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var729: Float;
        var areaRelativeTo46: Entity;
        var bulletCx3: Int;
        var bulletCx4: Float;
        var bulletXr2: Float;
        var var740: Float;
        var bulletRadius2: Float;
        var var742: Float;
        var areaWidPx12: Float;
        var var753: Bool;
        var var755: Float;
        var areaRelativeTo47: Entity;
        var areaRelativeTo48: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var771: Float;
        var areaRelativeTo49: Entity;
        var areaRelativeTo50: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var784: Float;
        var hei9: Float;
        var bulletCy: Int;
        var bulletCy2: Float;
        var bulletYr: Float;
        var var795: Float;
        var bulletHei: Float;
        var var799: Float;
        var bulletHei2: Float;
        var var803: Float;
        var areaWidPx13: Float;
        var var814: Bool;
        var var816: Float;
        var areaRelativeTo51: Entity;
        var areaRelativeTo52: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var832: Float;
        var areaRelativeTo53: Entity;
        var areaRelativeTo54: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var845: Float;
        var hei10: Float;
        var bulletCy3: Int;
        var bulletCy4: Float;
        var bulletYr2: Float;
        var var856: Float;
        var bulletHei3: Float;
        var var860: Float;
        var bulletHei4: Float;
        var var864: Float;
        var areaWidPx14: Float;
        var var686: Bool;
        var var878: Float;
        var areaRelativeTo55: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var885: Float;
        var areaRelativeTo56: Entity;
        var bulletCx5: Int;
        var bulletCx6: Float;
        var bulletXr3: Float;
        var var896: Float;
        var bulletRadius3: Float;
        var var898: Float;
        var areaWidPx15: Float;
        var var904: Float;
        var areaRelativeTo57: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var911: Float;
        var areaRelativeTo58: Entity;
        var bulletCx7: Int;
        var bulletCx8: Float;
        var bulletXr4: Float;
        var var922: Float;
        var bulletRadius4: Float;
        var var924: Float;
        var areaWidPx16: Float;
        var var929: Bool;
        var var931: Float;
        var areaRelativeTo59: Entity;
        var areaRelativeTo60: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var947: Float;
        var areaRelativeTo61: Entity;
        var areaRelativeTo62: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var960: Float;
        var hei11: Float;
        var bulletCy5: Int;
        var bulletCy6: Float;
        var bulletYr3: Float;
        var var971: Float;
        var bulletHei5: Float;
        var var975: Float;
        var bulletHei6: Float;
        var var979: Float;
        var areaHeiPx5: Float;
        var var984: Bool;
        var var986: Float;
        var areaRelativeTo63: Entity;
        var areaRelativeTo64: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1002: Float;
        var areaRelativeTo65: Entity;
        var areaRelativeTo66: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1015: Float;
        var hei12: Float;
        var bulletCy7: Int;
        var bulletCy8: Float;
        var bulletYr4: Float;
        var var1026: Float;
        var bulletHei7: Float;
        var var1030: Float;
        var bulletHei8: Float;
        var var1034: Float;
        var areaHeiPx6: Float;
        var var1044: Float;
        var areaRelativeTo67: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1049: Float;
        var areaRelativeTo68: Entity;
        var var1060: Float;
        var areaRelativeTo69: Entity;
        var areaRelativeTo70: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1074: Float;
        var areaRelativeTo71: Entity;
        var areaRelativeTo72: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1088: Float;
        var hei13: Float;
        var bulletCx9: Int;
        var bulletCx10: Float;
        var bulletXr5: Float;
        var var1102: Float;
        var bulletCy9: Int;
        var bulletCy10: Float;
        var bulletYr5: Float;
        var var1108: Float;
        var bulletHei9: Float;
        var var1112: Float;
        var areaWidPx17: Float;
        var var1126: Float;
        var bulletRadius5: Float;
        var var1128: Float;
        var areaWidPx18: Float;
        var var1131: Float;
        var bulletRadius6: Float;
        var var1142: Float;
        var areaRelativeTo73: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1147: Float;
        var areaRelativeTo74: Entity;
        var bulletCx11: Int;
        var bulletCx12: Float;
        var bulletXr6: Float;
        var var1161: Float;
        var areaWidPx19: Float;
        var var1165: Float;
        var bulletRadius7: Float;
        var var1172: Float;
        var areaRelativeTo75: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1177: Float;
        var areaRelativeTo76: Entity;
        var bulletCx13: Int;
        var bulletCx14: Float;
        var bulletXr7: Float;
        var var1189: Float;
        var areaWidPx20: Float;
        var var1195: Float;
        var bulletRadius8: Float;
        var var1200: Bool;
        var var1203: Float;
        var areaRelativeTo77: Entity;
        var areaRelativeTo78: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1217: Float;
        var areaRelativeTo79: Entity;
        var areaRelativeTo80: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1231: Float;
        var hei14: Float;
        var bulletCy11: Int;
        var bulletCy12: Float;
        var bulletYr6: Float;
        var var1245: Float;
        var bulletHei10: Float;
        var var1249: Float;
        var areaHeiPx7: Float;
        var var1253: Float;
        var bulletRadius9: Float;
        var var1258: Bool;
        var var1261: Float;
        var areaRelativeTo81: Entity;
        var areaRelativeTo82: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1275: Float;
        var areaRelativeTo83: Entity;
        var areaRelativeTo84: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1289: Float;
        var hei15: Float;
        var bulletCy13: Int;
        var bulletCy14: Float;
        var bulletYr7: Float;
        var var1303: Float;
        var bulletHei11: Float;
        var var1307: Float;
        var areaHeiPx8: Float;
        var var1311: Float;
        var bulletRadius10: Float;
        var bulletAtk: tool.atk.AttackData;
        var needParryFeedbacks: Bool = false;
        for (grenade in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (grenade.life > 0 && !grenade.destroyed && grenade.parent != null && grenade.parent.isOpponent(this.owner)) {
                if (grenade.life > 0 && !grenade.destroyed) {
                    if (grenade.useRectHitbox) {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var20 = area.x;
                            } else {
                                areaRelativeTo2 = area.relativeTo;
                                cx2 = areaRelativeTo2.cx;
                                cx3 = areaRelativeTo2.cx;
                                xr2 = areaRelativeTo2.xr;
                                var52 = (cx3 + areaRelativeTo2.xr) * 24.0;
                                areaRelativeTo = area.relativeTo;
                                var20 = var52 + area.x * area.relativeTo.dir;
                            }
                            grenadeCx = grenade.cx;
                            grenadeCx2 = grenade.cx;
                            grenadeXr = grenade.xr;
                            var61 = (grenadeCx2 + grenade.xr) * 24.0;
                            grenadeRadius = grenade.radius;
                            var63 = var61 - grenade.radius;
                            areaWidPx = area.widPx;
                            if (var20 >= var63 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area.relativeTo == null) {
                                    var74 = area.x;
                                } else {
                                    areaRelativeTo3 = area.relativeTo;
                                    cx4 = areaRelativeTo3.cx;
                                    cx5 = areaRelativeTo3.cx;
                                    xr3 = areaRelativeTo3.xr;
                                    var81 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    areaRelativeTo4 = area.relativeTo;
                                    var74 = var81 + area.x * area.relativeTo.dir;
                                }
                                grenadeCx3 = grenade.cx;
                                grenadeCx4 = grenade.cx;
                                grenadeXr2 = grenade.xr;
                                var92 = (grenadeCx4 + grenade.xr) * 24.0;
                                grenadeRadius2 = grenade.radius;
                                var94 = var92 + grenade.radius;
                                areaWidPx2 = area.widPx;
                                var25 = var74 < var94 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                if (area.relativeTo == null) {
                                    var105 = area.y;
                                } else {
                                    areaRelativeTo5 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo6 = area.relativeTo;
                                        cy2 = areaRelativeTo6.cy;
                                        cy3 = areaRelativeTo6.cy;
                                        yr2 = areaRelativeTo6.yr;
                                        var120 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        areaRelativeTo7 = area.relativeTo;
                                        var105 = var120 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo8 = area.relativeTo;
                                        cy4 = areaRelativeTo8.cy;
                                        cy5 = areaRelativeTo8.cy;
                                        yr3 = areaRelativeTo8.yr;
                                        var133 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        hei2 = areaRelativeTo8.hei;
                                        var105 = var133 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                grenadeCy = grenade.cy;
                                grenadeCy2 = grenade.cy;
                                grenadeYr = grenade.yr;
                                var144 = (grenadeCy2 + grenade.yr) * 24.0;
                                grenadeHei = grenade.hei;
                                var148 = var144 - grenade.hei * 0.5;
                                grenadeHei2 = grenade.hei;
                                var152 = var148 - grenade.hei * 0.5;
                                areaWidPx3 = area.widPx;
                                var27 = var105 >= var152 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var27 = false;
                            }
                            if (var27) {
                                if (area.relativeTo == null) {
                                    var164 = area.y;
                                } else {
                                    areaRelativeTo9 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo10 = area.relativeTo;
                                        cy6 = areaRelativeTo10.cy;
                                        cy7 = areaRelativeTo10.cy;
                                        yr4 = areaRelativeTo10.yr;
                                        var180 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        areaRelativeTo11 = area.relativeTo;
                                        var164 = var180 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo12 = area.relativeTo;
                                        cy8 = areaRelativeTo12.cy;
                                        cy9 = areaRelativeTo12.cy;
                                        yr5 = areaRelativeTo12.yr;
                                        var193 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        hei3 = areaRelativeTo12.hei;
                                        var164 = var193 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                grenadeCy3 = grenade.cy;
                                grenadeCy4 = grenade.cy;
                                grenadeYr2 = grenade.yr;
                                var204 = (grenadeCy4 + grenade.yr) * 24.0;
                                grenadeHei3 = grenade.hei;
                                var208 = var204 - grenade.hei * 0.5;
                                grenadeHei4 = grenade.hei;
                                var212 = var208 + grenade.hei * 0.5;
                                areaWidPx4 = area.widPx;
                                var43 = var164 < var212 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var43 = false;
                            }
                        } else {
                            if (area.relativeTo == null) {
                                var226 = area.x;
                            } else {
                                areaRelativeTo13 = area.relativeTo;
                                cx6 = areaRelativeTo13.cx;
                                cx7 = areaRelativeTo13.cx;
                                xr4 = areaRelativeTo13.xr;
                                var233 = (cx7 + areaRelativeTo13.xr) * 24.0;
                                areaRelativeTo14 = area.relativeTo;
                                var226 = var233 + area.x * area.relativeTo.dir;
                            }
                            grenadeCx5 = grenade.cx;
                            grenadeCx6 = grenade.cx;
                            grenadeXr3 = grenade.xr;
                            var244 = (grenadeCx6 + grenade.xr) * 24.0;
                            grenadeRadius3 = grenade.radius;
                            var246 = var244 - grenade.radius;
                            areaWidPx5 = area.widPx;
                            if (var226 >= var246 - area.widPx * 0.5) {
                                if (area.relativeTo == null) {
                                    var252 = area.x;
                                } else {
                                    areaRelativeTo15 = area.relativeTo;
                                    cx8 = areaRelativeTo15.cx;
                                    cx9 = areaRelativeTo15.cx;
                                    xr5 = areaRelativeTo15.xr;
                                    var259 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    areaRelativeTo16 = area.relativeTo;
                                    var252 = var259 + area.x * area.relativeTo.dir;
                                }
                                grenadeCx7 = grenade.cx;
                                grenadeCx8 = grenade.cx;
                                grenadeXr4 = grenade.xr;
                                var270 = (grenadeCx8 + grenade.xr) * 24.0;
                                grenadeRadius4 = grenade.radius;
                                var272 = var270 + grenade.radius;
                                areaWidPx6 = area.widPx;
                                var277 = var252 < var272 + area.widPx * 0.5;
                            } else {
                                var277 = false;
                            }
                            if (var277) {
                                if (area.relativeTo == null) {
                                    var279 = area.y;
                                } else {
                                    areaRelativeTo17 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo18 = area.relativeTo;
                                        cy10 = areaRelativeTo18.cy;
                                        cy11 = areaRelativeTo18.cy;
                                        yr6 = areaRelativeTo18.yr;
                                        var295 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        areaRelativeTo19 = area.relativeTo;
                                        var279 = var295 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo20 = area.relativeTo;
                                        cy12 = areaRelativeTo20.cy;
                                        cy13 = areaRelativeTo20.cy;
                                        yr7 = areaRelativeTo20.yr;
                                        var308 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        hei4 = areaRelativeTo20.hei;
                                        var279 = var308 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                grenadeCy5 = grenade.cy;
                                grenadeCy6 = grenade.cy;
                                grenadeYr3 = grenade.yr;
                                var319 = (grenadeCy6 + grenade.yr) * 24.0;
                                grenadeHei5 = grenade.hei;
                                var323 = var319 - grenade.hei * 0.5;
                                grenadeHei6 = grenade.hei;
                                var327 = var323 - grenade.hei * 0.5;
                                areaHeiPx = area.heiPx;
                                var332 = var279 >= var327 - area.heiPx * 0.5;
                            } else {
                                var332 = false;
                            }
                            if (var332) {
                                if (area.relativeTo == null) {
                                    var334 = area.y;
                                } else {
                                    areaRelativeTo21 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo22 = area.relativeTo;
                                        cy14 = areaRelativeTo22.cy;
                                        cy15 = areaRelativeTo22.cy;
                                        yr8 = areaRelativeTo22.yr;
                                        var350 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        areaRelativeTo23 = area.relativeTo;
                                        var334 = var350 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo24 = area.relativeTo;
                                        cy16 = areaRelativeTo24.cy;
                                        cy17 = areaRelativeTo24.cy;
                                        yr9 = areaRelativeTo24.yr;
                                        var363 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        hei5 = areaRelativeTo24.hei;
                                        var334 = var363 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                grenadeCy7 = grenade.cy;
                                grenadeCy8 = grenade.cy;
                                grenadeYr4 = grenade.yr;
                                var374 = (grenadeCy8 + grenade.yr) * 24.0;
                                grenadeHei7 = grenade.hei;
                                var378 = var374 - grenade.hei * 0.5;
                                grenadeHei8 = grenade.hei;
                                var382 = var378 + grenade.hei * 0.5;
                                areaHeiPx2 = area.heiPx;
                                var43 = var334 < var382 + area.heiPx * 0.5;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var19 = area.x;
                            } else {
                                areaRelativeTo25 = area.relativeTo;
                                cx10 = areaRelativeTo25.cx;
                                cx11 = areaRelativeTo25.cx;
                                xr6 = areaRelativeTo25.xr;
                                var396 = cx11 + areaRelativeTo25.xr;
                                areaRelativeTo26 = area.relativeTo;
                                var19 = var396 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                var407 = area.y;
                            } else {
                                areaRelativeTo27 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo28 = area.relativeTo;
                                    cy18 = areaRelativeTo28.cy;
                                    cy19 = areaRelativeTo28.cy;
                                    yr10 = areaRelativeTo28.yr;
                                    var421 = cy19 + areaRelativeTo28.yr;
                                    areaRelativeTo29 = area.relativeTo;
                                    var407 = var421 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo30 = area.relativeTo;
                                    cy20 = areaRelativeTo30.cy;
                                    cy21 = areaRelativeTo30.cy;
                                    yr11 = areaRelativeTo30.yr;
                                    var435 = cy21 + areaRelativeTo30.yr;
                                    hei6 = areaRelativeTo30.hei;
                                    var407 = var435 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            grenadeCx9 = grenade.cx;
                            grenadeCx10 = grenade.cx;
                            grenadeXr5 = grenade.xr;
                            var449 = (grenadeCx10 + grenade.xr) * 24.0;
                            grenadeCy9 = grenade.cy;
                            grenadeCy10 = grenade.cy;
                            grenadeYr5 = grenade.yr;
                            var455 = (grenadeCy10 + grenade.yr) * 24.0;
                            grenadeHei9 = grenade.hei;
                            var459 = var455 - grenade.hei * 0.5;
                            areaWidPx7 = area.widPx;
                            var472 = area.widPx / 24.0 * 24.0 * 0.5;
                            grenadeRadius5 = grenade.radius;
                            var474 = var472 + grenade.radius;
                            areaWidPx8 = area.widPx;
                            var476 = area.widPx / 24.0;
                            grenadeRadius6 = grenade.radius;
                            var43 = (var19 - var449) * (var19 - var449) + (var407 - var459) * (var407 - var459) <= var474 * (var476 * 24.0 * 0.5 + grenade.radius);
                        } else {
                            if (area.relativeTo == null) {
                                var487 = area.x;
                            } else {
                                areaRelativeTo31 = area.relativeTo;
                                cx12 = areaRelativeTo31.cx;
                                cx13 = areaRelativeTo31.cx;
                                xr7 = areaRelativeTo31.xr;
                                var492 = cx13 + areaRelativeTo31.xr;
                                areaRelativeTo32 = area.relativeTo;
                                var487 = var492 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            grenadeCx11 = grenade.cx;
                            grenadeCx12 = grenade.cx;
                            grenadeXr6 = grenade.xr;
                            var506 = (grenadeCx12 + grenade.xr) * 24.0;
                            areaWidPx9 = area.widPx;
                            var510 = var487 - area.widPx * 0.5;
                            grenadeRadius7 = grenade.radius;
                            if (var506 >= var510 - grenade.radius * 0.75) {
                                if (area.relativeTo == null) {
                                    var517 = area.x;
                                } else {
                                    areaRelativeTo33 = area.relativeTo;
                                    cx14 = areaRelativeTo33.cx;
                                    cx15 = areaRelativeTo33.cx;
                                    xr8 = areaRelativeTo33.xr;
                                    var522 = cx15 + areaRelativeTo33.xr;
                                    areaRelativeTo34 = area.relativeTo;
                                    var517 = var522 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                grenadeCx13 = grenade.cx;
                                grenadeCx14 = grenade.cx;
                                grenadeXr7 = grenade.xr;
                                var534 = grenadeCx14 + grenade.xr;
                                areaWidPx10 = area.widPx;
                                var540 = var517 + area.widPx * 0.5;
                                grenadeRadius8 = grenade.radius;
                                var545 = var534 * 24.0 < var540 + grenade.radius * 0.75;
                            } else {
                                var545 = false;
                            }
                            if (var545) {
                                if (area.relativeTo == null) {
                                    var548 = area.y;
                                } else {
                                    areaRelativeTo35 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo36 = area.relativeTo;
                                        cy22 = areaRelativeTo36.cy;
                                        cy23 = areaRelativeTo36.cy;
                                        yr12 = areaRelativeTo36.yr;
                                        var562 = cy23 + areaRelativeTo36.yr;
                                        areaRelativeTo37 = area.relativeTo;
                                        var548 = var562 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo38 = area.relativeTo;
                                        cy24 = areaRelativeTo38.cy;
                                        cy25 = areaRelativeTo38.cy;
                                        yr13 = areaRelativeTo38.yr;
                                        var576 = cy25 + areaRelativeTo38.yr;
                                        hei7 = areaRelativeTo38.hei;
                                        var548 = var576 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                grenadeCy11 = grenade.cy;
                                grenadeCy12 = grenade.cy;
                                grenadeYr6 = grenade.yr;
                                var590 = (grenadeCy12 + grenade.yr) * 24.0;
                                grenadeHei10 = grenade.hei;
                                var594 = var590 - grenade.hei * 0.5;
                                areaHeiPx3 = area.heiPx;
                                var598 = var548 - area.heiPx * 0.5;
                                grenadeRadius9 = grenade.radius;
                                var603 = var594 >= var598 - grenade.radius * 0.75;
                            } else {
                                var603 = false;
                            }
                            if (var603) {
                                if (area.relativeTo == null) {
                                    var606 = area.y;
                                } else {
                                    areaRelativeTo39 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo40 = area.relativeTo;
                                        cy26 = areaRelativeTo40.cy;
                                        cy27 = areaRelativeTo40.cy;
                                        yr14 = areaRelativeTo40.yr;
                                        var620 = cy27 + areaRelativeTo40.yr;
                                        areaRelativeTo41 = area.relativeTo;
                                        var606 = var620 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo42 = area.relativeTo;
                                        cy28 = areaRelativeTo42.cy;
                                        cy29 = areaRelativeTo42.cy;
                                        yr15 = areaRelativeTo42.yr;
                                        var634 = cy29 + areaRelativeTo42.yr;
                                        hei8 = areaRelativeTo42.hei;
                                        var606 = var634 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                grenadeCy13 = grenade.cy;
                                grenadeCy14 = grenade.cy;
                                grenadeYr7 = grenade.yr;
                                var648 = (grenadeCy14 + grenade.yr) * 24.0;
                                grenadeHei11 = grenade.hei;
                                var652 = var648 - grenade.hei * 0.5;
                                areaHeiPx4 = area.heiPx;
                                var656 = var606 + area.heiPx * 0.5;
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
            if (bullet.life > 0 && !bullet.destroyed && bullet.parent != null && bullet.parent.isOpponent(this.owner)) {
                if (bullet.life > 0 && !bullet.destroyed) {
                    if (bullet.useRectHitbox) {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var690 = area.x;
                            } else {
                                areaRelativeTo43 = area.relativeTo;
                                cx16 = areaRelativeTo43.cx;
                                cx17 = areaRelativeTo43.cx;
                                xr9 = areaRelativeTo43.xr;
                                var697 = (cx17 + areaRelativeTo43.xr) * 24.0;
                                areaRelativeTo44 = area.relativeTo;
                                var690 = var697 + area.x * area.relativeTo.dir;
                            }
                            bulletCx = bullet.cx;
                            bulletCx2 = bullet.cx;
                            bulletXr = bullet.xr;
                            var708 = (bulletCx2 + bullet.xr) * 24.0;
                            bulletRadius = bullet.radius;
                            var710 = var708 - bullet.radius;
                            areaWidPx11 = area.widPx;
                            if (var690 >= var710 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area.relativeTo == null) {
                                    var722 = area.x;
                                } else {
                                    areaRelativeTo45 = area.relativeTo;
                                    cx18 = areaRelativeTo45.cx;
                                    cx19 = areaRelativeTo45.cx;
                                    xr10 = areaRelativeTo45.xr;
                                    var729 = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    areaRelativeTo46 = area.relativeTo;
                                    var722 = var729 + area.x * area.relativeTo.dir;
                                }
                                bulletCx3 = bullet.cx;
                                bulletCx4 = bullet.cx;
                                bulletXr2 = bullet.xr;
                                var740 = (bulletCx4 + bullet.xr) * 24.0;
                                bulletRadius2 = bullet.radius;
                                var742 = var740 + bullet.radius;
                                areaWidPx12 = area.widPx;
                                var753 = var722 < var742 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var753 = false;
                            }
                            if (var753) {
                                if (area.relativeTo == null) {
                                    var755 = area.y;
                                } else {
                                    areaRelativeTo47 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo48 = area.relativeTo;
                                        cy30 = areaRelativeTo48.cy;
                                        cy31 = areaRelativeTo48.cy;
                                        yr16 = areaRelativeTo48.yr;
                                        var771 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        areaRelativeTo49 = area.relativeTo;
                                        var755 = var771 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo50 = area.relativeTo;
                                        cy32 = areaRelativeTo50.cy;
                                        cy33 = areaRelativeTo50.cy;
                                        yr17 = areaRelativeTo50.yr;
                                        var784 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        hei9 = areaRelativeTo50.hei;
                                        var755 = var784 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                bulletCy = bullet.cy;
                                bulletCy2 = bullet.cy;
                                bulletYr = bullet.yr;
                                var795 = (bulletCy2 + bullet.yr) * 24.0;
                                bulletHei = bullet.hei;
                                var799 = var795 - bullet.hei * 0.5;
                                bulletHei2 = bullet.hei;
                                var803 = var799 - bullet.hei * 0.5;
                                areaWidPx13 = area.widPx;
                                var814 = var755 >= var803 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var814 = false;
                            }
                            if (var814) {
                                if (area.relativeTo == null) {
                                    var816 = area.y;
                                } else {
                                    areaRelativeTo51 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo52 = area.relativeTo;
                                        cy34 = areaRelativeTo52.cy;
                                        cy35 = areaRelativeTo52.cy;
                                        yr18 = areaRelativeTo52.yr;
                                        var832 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        areaRelativeTo53 = area.relativeTo;
                                        var816 = var832 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo54 = area.relativeTo;
                                        cy36 = areaRelativeTo54.cy;
                                        cy37 = areaRelativeTo54.cy;
                                        yr19 = areaRelativeTo54.yr;
                                        var845 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        hei10 = areaRelativeTo54.hei;
                                        var816 = var845 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                bulletCy3 = bullet.cy;
                                bulletCy4 = bullet.cy;
                                bulletYr2 = bullet.yr;
                                var856 = (bulletCy4 + bullet.yr) * 24.0;
                                bulletHei3 = bullet.hei;
                                var860 = var856 - bullet.hei * 0.5;
                                bulletHei4 = bullet.hei;
                                var864 = var860 + bullet.hei * 0.5;
                                areaWidPx14 = area.widPx;
                                var686 = var816 < var864 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var686 = false;
                            }
                        } else {
                            if (area.relativeTo == null) {
                                var878 = area.x;
                            } else {
                                areaRelativeTo55 = area.relativeTo;
                                cx20 = areaRelativeTo55.cx;
                                cx21 = areaRelativeTo55.cx;
                                xr11 = areaRelativeTo55.xr;
                                var885 = (cx21 + areaRelativeTo55.xr) * 24.0;
                                areaRelativeTo56 = area.relativeTo;
                                var878 = var885 + area.x * area.relativeTo.dir;
                            }
                            bulletCx5 = bullet.cx;
                            bulletCx6 = bullet.cx;
                            bulletXr3 = bullet.xr;
                            var896 = (bulletCx6 + bullet.xr) * 24.0;
                            bulletRadius3 = bullet.radius;
                            var898 = var896 - bullet.radius;
                            areaWidPx15 = area.widPx;
                            if (var878 >= var898 - area.widPx * 0.5) {
                                if (area.relativeTo == null) {
                                    var904 = area.x;
                                } else {
                                    areaRelativeTo57 = area.relativeTo;
                                    cx22 = areaRelativeTo57.cx;
                                    cx23 = areaRelativeTo57.cx;
                                    xr12 = areaRelativeTo57.xr;
                                    var911 = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    areaRelativeTo58 = area.relativeTo;
                                    var904 = var911 + area.x * area.relativeTo.dir;
                                }
                                bulletCx7 = bullet.cx;
                                bulletCx8 = bullet.cx;
                                bulletXr4 = bullet.xr;
                                var922 = (bulletCx8 + bullet.xr) * 24.0;
                                bulletRadius4 = bullet.radius;
                                var924 = var922 + bullet.radius;
                                areaWidPx16 = area.widPx;
                                var929 = var904 < var924 + area.widPx * 0.5;
                            } else {
                                var929 = false;
                            }
                            if (var929) {
                                if (area.relativeTo == null) {
                                    var931 = area.y;
                                } else {
                                    areaRelativeTo59 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo60 = area.relativeTo;
                                        cy38 = areaRelativeTo60.cy;
                                        cy39 = areaRelativeTo60.cy;
                                        yr20 = areaRelativeTo60.yr;
                                        var947 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        areaRelativeTo61 = area.relativeTo;
                                        var931 = var947 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo62 = area.relativeTo;
                                        cy40 = areaRelativeTo62.cy;
                                        cy41 = areaRelativeTo62.cy;
                                        yr21 = areaRelativeTo62.yr;
                                        var960 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        hei11 = areaRelativeTo62.hei;
                                        var931 = var960 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                bulletCy5 = bullet.cy;
                                bulletCy6 = bullet.cy;
                                bulletYr3 = bullet.yr;
                                var971 = (bulletCy6 + bullet.yr) * 24.0;
                                bulletHei5 = bullet.hei;
                                var975 = var971 - bullet.hei * 0.5;
                                bulletHei6 = bullet.hei;
                                var979 = var975 - bullet.hei * 0.5;
                                areaHeiPx5 = area.heiPx;
                                var984 = var931 >= var979 - area.heiPx * 0.5;
                            } else {
                                var984 = false;
                            }
                            if (var984) {
                                if (area.relativeTo == null) {
                                    var986 = area.y;
                                } else {
                                    areaRelativeTo63 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo64 = area.relativeTo;
                                        cy42 = areaRelativeTo64.cy;
                                        cy43 = areaRelativeTo64.cy;
                                        yr22 = areaRelativeTo64.yr;
                                        var1002 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        areaRelativeTo65 = area.relativeTo;
                                        var986 = var1002 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo66 = area.relativeTo;
                                        cy44 = areaRelativeTo66.cy;
                                        cy45 = areaRelativeTo66.cy;
                                        yr23 = areaRelativeTo66.yr;
                                        var1015 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        hei12 = areaRelativeTo66.hei;
                                        var986 = var1015 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                bulletCy7 = bullet.cy;
                                bulletCy8 = bullet.cy;
                                bulletYr4 = bullet.yr;
                                var1026 = (bulletCy8 + bullet.yr) * 24.0;
                                bulletHei7 = bullet.hei;
                                var1030 = var1026 - bullet.hei * 0.5;
                                bulletHei8 = bullet.hei;
                                var1034 = var1030 + bullet.hei * 0.5;
                                areaHeiPx6 = area.heiPx;
                                var686 = var986 < var1034 + area.heiPx * 0.5;
                            } else {
                                var686 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var1044 = area.x;
                            } else {
                                areaRelativeTo67 = area.relativeTo;
                                cx24 = areaRelativeTo67.cx;
                                cx25 = areaRelativeTo67.cx;
                                xr13 = areaRelativeTo67.xr;
                                var1049 = cx25 + areaRelativeTo67.xr;
                                areaRelativeTo68 = area.relativeTo;
                                var1044 = var1049 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                var1060 = area.y;
                            } else {
                                areaRelativeTo69 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo70 = area.relativeTo;
                                    cy46 = areaRelativeTo70.cy;
                                    cy47 = areaRelativeTo70.cy;
                                    yr24 = areaRelativeTo70.yr;
                                    var1074 = cy47 + areaRelativeTo70.yr;
                                    areaRelativeTo71 = area.relativeTo;
                                    var1060 = var1074 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo72 = area.relativeTo;
                                    cy48 = areaRelativeTo72.cy;
                                    cy49 = areaRelativeTo72.cy;
                                    yr25 = areaRelativeTo72.yr;
                                    var1088 = cy49 + areaRelativeTo72.yr;
                                    hei13 = areaRelativeTo72.hei;
                                    var1060 = var1088 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            bulletCx9 = bullet.cx;
                            bulletCx10 = bullet.cx;
                            bulletXr5 = bullet.xr;
                            var1102 = (bulletCx10 + bullet.xr) * 24.0;
                            bulletCy9 = bullet.cy;
                            bulletCy10 = bullet.cy;
                            bulletYr5 = bullet.yr;
                            var1108 = (bulletCy10 + bullet.yr) * 24.0;
                            bulletHei9 = bullet.hei;
                            var1112 = var1108 - bullet.hei * 0.5;
                            areaWidPx17 = area.widPx;
                            var1126 = area.widPx / 24.0 * 24.0 * 0.5;
                            bulletRadius5 = bullet.radius;
                            var1128 = var1126 + bullet.radius;
                            areaWidPx18 = area.widPx;
                            var1131 = area.widPx / 24.0;
                            bulletRadius6 = bullet.radius;
                            var686 = (var1044 - var1102) * (var1044 - var1102) + (var1060 - var1112) * (var1060 - var1112) <= var1128 * (var1131 * 24.0 * 0.5 + bullet.radius);
                        } else {
                            if (area.relativeTo == null) {
                                var1142 = area.x;
                            } else {
                                areaRelativeTo73 = area.relativeTo;
                                cx26 = areaRelativeTo73.cx;
                                cx27 = areaRelativeTo73.cx;
                                xr14 = areaRelativeTo73.xr;
                                var1147 = cx27 + areaRelativeTo73.xr;
                                areaRelativeTo74 = area.relativeTo;
                                var1142 = var1147 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            bulletCx11 = bullet.cx;
                            bulletCx12 = bullet.cx;
                            bulletXr6 = bullet.xr;
                            var1161 = (bulletCx12 + bullet.xr) * 24.0;
                            areaWidPx19 = area.widPx;
                            var1165 = var1142 - area.widPx * 0.5;
                            bulletRadius7 = bullet.radius;
                            if (var1161 >= var1165 - bullet.radius * 0.75) {
                                if (area.relativeTo == null) {
                                    var1172 = area.x;
                                } else {
                                    areaRelativeTo75 = area.relativeTo;
                                    cx28 = areaRelativeTo75.cx;
                                    cx29 = areaRelativeTo75.cx;
                                    xr15 = areaRelativeTo75.xr;
                                    var1177 = cx29 + areaRelativeTo75.xr;
                                    areaRelativeTo76 = area.relativeTo;
                                    var1172 = var1177 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                bulletCx13 = bullet.cx;
                                bulletCx14 = bullet.cx;
                                bulletXr7 = bullet.xr;
                                var1189 = bulletCx14 + bullet.xr;
                                areaWidPx20 = area.widPx;
                                var1195 = var1172 + area.widPx * 0.5;
                                bulletRadius8 = bullet.radius;
                                var1200 = var1189 * 24.0 < var1195 + bullet.radius * 0.75;
                            } else {
                                var1200 = false;
                            }
                            if (var1200) {
                                if (area.relativeTo == null) {
                                    var1203 = area.y;
                                } else {
                                    areaRelativeTo77 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo78 = area.relativeTo;
                                        cy50 = areaRelativeTo78.cy;
                                        cy51 = areaRelativeTo78.cy;
                                        yr26 = areaRelativeTo78.yr;
                                        var1217 = cy51 + areaRelativeTo78.yr;
                                        areaRelativeTo79 = area.relativeTo;
                                        var1203 = var1217 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo80 = area.relativeTo;
                                        cy52 = areaRelativeTo80.cy;
                                        cy53 = areaRelativeTo80.cy;
                                        yr27 = areaRelativeTo80.yr;
                                        var1231 = cy53 + areaRelativeTo80.yr;
                                        hei14 = areaRelativeTo80.hei;
                                        var1203 = var1231 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                bulletCy11 = bullet.cy;
                                bulletCy12 = bullet.cy;
                                bulletYr6 = bullet.yr;
                                var1245 = (bulletCy12 + bullet.yr) * 24.0;
                                bulletHei10 = bullet.hei;
                                var1249 = var1245 - bullet.hei * 0.5;
                                areaHeiPx7 = area.heiPx;
                                var1253 = var1203 - area.heiPx * 0.5;
                                bulletRadius9 = bullet.radius;
                                var1258 = var1249 >= var1253 - bullet.radius * 0.75;
                            } else {
                                var1258 = false;
                            }
                            if (var1258) {
                                if (area.relativeTo == null) {
                                    var1261 = area.y;
                                } else {
                                    areaRelativeTo81 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo82 = area.relativeTo;
                                        cy54 = areaRelativeTo82.cy;
                                        cy55 = areaRelativeTo82.cy;
                                        yr28 = areaRelativeTo82.yr;
                                        var1275 = cy55 + areaRelativeTo82.yr;
                                        areaRelativeTo83 = area.relativeTo;
                                        var1261 = var1275 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo84 = area.relativeTo;
                                        cy56 = areaRelativeTo84.cy;
                                        cy57 = areaRelativeTo84.cy;
                                        yr29 = areaRelativeTo84.yr;
                                        var1289 = cy57 + areaRelativeTo84.yr;
                                        hei15 = areaRelativeTo84.hei;
                                        var1261 = var1289 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                bulletCy13 = bullet.cy;
                                bulletCy14 = bullet.cy;
                                bulletYr7 = bullet.yr;
                                var1303 = (bulletCy14 + bullet.yr) * 24.0;
                                bulletHei11 = bullet.hei;
                                var1307 = var1303 - bullet.hei * 0.5;
                                areaHeiPx8 = area.heiPx;
                                var1311 = var1261 + area.heiPx * 0.5;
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
        var var17: String;
        var itemKind2: tool.InventItemKind;
        var var20: Bool;
        var var98: Entity;
        var is2: Bool;
        var var101: Entity;
        var var108: tool.Cooldown;
        var var28: tool.Cooldown.CdInst;
        var var133: Bool;
        var aSource: Entity;
        var var174: Entity;
        var is3: Bool;
        var var178: Entity;
        var var194: Bool;
        var aSource2: Entity;
        var owner2: en.Hero = this.owner;
        if ((owner2.life > 0 && !owner2.destroyed && this.owner.lastParryShield == this && a.hitResult == HitResult.Block || this.owner.get_isRollParry() && this.owner.inventory != null && this.owner.inventory.getBackpackWeapon() == this.item) && !a.hasTag(7)) {
            this.triggerParryFeedbacks();
            this.applyStunAndBumpFromParry(a);
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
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
            var var18: String = "HoldShield";
            if (var17 != "HoldShield") {
                itemKind2 = this.item.kind;
                switch (itemKind2) {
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
                if (a.carrier != null) {
                    var98 = a.carrier;
                } else {
                    var98 = a.source;
                }
                is2 = Std.is(var98, en.Bullet);
                if (is2) {
                    if (a.carrier != null) {
                        var101 = a.carrier;
                    } else {
                        var101 = a.source;
                    }
                    this.counterBullet(a, (cast var101 : en.Bullet), true);
                } else {
                    if (this.owner.cd.fastCheck.exists(0)) {
                        var108 = this.owner.cd;
                        var28 = var108.fastCheck.get(0);
                        if (var28 != null) {
                            var108.cdList.remove(var28);
                            var28.frames = 0.0;
                            var108.fastCheck.remove(var28.k);
                        }
                        this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast((cast Data.item.byId.get("P_Backpack_Shield") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.cooldown, Float));
                    }
                }
            } else {
                if (this.owner.cd.fastCheck.exists(0)) {
                    var108 = this.owner.cd;
                    var28 = var108.fastCheck.get(0);
                    if (var28 != null) {
                        var108.cdList.remove(var28);
                        var28.frames = 0.0;
                        var108.fastCheck.remove(var28.k);
                    }
                    this.owner.setPerkCooldownS(null, "P_Backpack_Shield", cast((cast Data.item.byId.get("P_Backpack_Shield") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.cooldown, Float));
                }
            }
            if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                var133 = false;
            } else {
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
                if (a.carrier != null) {
                    var174 = a.carrier;
                } else {
                    var174 = a.source;
                }
                is3 = Std.is(var174, en.Bullet);
                if (is3) {
                    if (a.carrier != null) {
                        var178 = a.carrier;
                    } else {
                        var178 = a.source;
                    }
                    this.counterBullet(a, (cast var178 : en.Bullet), false);
                }
            }
            if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                var194 = false;
            } else {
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
        var var73: Array<Dynamic>;
        var elapsedS: Float;
        var parryDurationS: Float;
        var play2: AnimManager;
        var sprLib: SpriteLib;
        var parryAnimId2: String;
        var var37: LibGroup;
        if ((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld) {
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).onShieldHolding(playedNonHeldParryAnim);
        }
        if ((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld && playedNonHeldParryAnim >= 1.0) {
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).executeAffixes();
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).holdAnimId, null, null).stopOnLastFrame();
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.setAffectS(98, 0.3, (switch (partialPct) { case __ClosureCtx_22661.Ctx(__param, _, _): __param; }), null);
            if ((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).item.hasAffix("ShieldBulletAbsorb")) {
                (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.setAffectS(99, 0.3, (cast Data.affix.byId.get("ShieldBulletAbsorb") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, null);
            }
        }
        if (!(switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld && playedNonHeldParryAnim >= 0.5) {
            (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).executeAffixes();
        }
        if (!(switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).canBeHeld && playedNonHeldParryAnim >= 0.5) {
            var var71: Bool = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, __param, _): __param; })[0];
            if (!var71) {
                var73 = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, __param, _): __param; });
                var73[0] = true;
                elapsedS = (pr.Game.ME.ftime - (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).startTimeF) / 60.0;
                parryDurationS = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).totalParryDurationS * (Main.ME.options.assistMode.easyParry ? 2 : 1) - elapsedS;
                (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.get_anim().stopWithStateAnims();
                play2 = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).parryAnimId, null, null);
                sprLib = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).owner.spr.lib;
                parryAnimId2 = (switch (partialPct) { case __ClosureCtx_22661.Ctx(_, _, __param): __param; }).parryAnimId;
                if (parryAnimId2 == null) {
                    var37 = sprLib.currentGroup;
                } else {
                    var37 = sprLib.groups.get(parryAnimId2);
                }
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
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1344274432);
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
    }
}
