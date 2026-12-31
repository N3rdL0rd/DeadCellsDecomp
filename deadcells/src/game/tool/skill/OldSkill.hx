// This file has been completely decompiled.
package tool.skill;

import libs.Process;
import level.LevelAudio.Event;

class OldSkill extends Process {
    public var id: String;
    public var owner: Entity;
    public var chargeF: Float;
    public var chargeMaxF: Float;
    public var chargeMul: Float;
    public var coolDownF: Float;
    public var coolDownMaxF: Float;
    public var cooldownSpeedMul: Float;
    public var lockControlsAfterUseS: Float;
    public var sfxCharge: hxd.res.Sound;
    public var sfxRelease: hxd.res.Sound;
    public var sfxHit: hxd.res.Sound;
    public var hitFrame: Int;
    public var fxStartFrame: Null<Int>;
    public var attackAnimDone: Bool;
    public var fxDone: Bool;
    public var fxAnimStartF: Float;
    public var hasDynamicCharge: Bool;
    public var canMoveDuringCharge: Bool;
    public var ignoreUnconsciousness: Bool;
    public var ignoreInterrupt: Bool;
    public var startCooldownAutomatically: Bool;
    public var data: Null<Int>;
    public var active: Bool;
    public var sfxCustom: hxd.res.Sound;

    public function new(id: String, e: Entity, cb: ((Float) -> Void)) {
        this.active = true;
        this.startCooldownAutomatically = true;
        this.ignoreInterrupt = false;
        this.ignoreUnconsciousness = false;
        this.canMoveDuringCharge = false;
        this.hasDynamicCharge = false;
        this.fxAnimStartF = 99.0;
        this.fxDone = false;
        this.attackAnimDone = false;
        this.hitFrame = 0;
        this.lockControlsAfterUseS = 0.0;
        this.cooldownSpeedMul = 1.0;
        this.coolDownMaxF = 0.0;
        this.coolDownF = 0.0;
        this.chargeMul = 1.0;
        this.chargeMaxF = -1.0;
        this.chargeF = -1.0;
        super(pr.Game.ME);
        this.id = id;
        this.owner = e;
        if (cb != null) {
            this.dynOnExecute = cb;
        }
    }

    public function useSoundsFromMob(inf: Rows.MobSkillRow): Void {
        if (inf.sfxCharge != null) {
            var load2: hxd.res.Any = hxd.Res.load(inf.sfxCharge);
            this.sfxCharge = load2.toSound();
        }
        if (inf.sfxRelease != null) {
            var load3: hxd.res.Any = hxd.Res.load(inf.sfxRelease);
            this.sfxRelease = load3.toSound();
        }
        if (inf.sfxHit != null) {
            var load4: hxd.res.Any = hxd.Res.load(inf.sfxHit);
            this.sfxHit = load4.toSound();
        }
    }

    public function useSoundsFromWeapon(inf: Rows.StrikeRow): Void {
        if (inf.sfxCharge != null) {
            var load2: hxd.res.Any = hxd.Res.load(inf.sfxCharge);
            this.sfxCharge = load2.toSound();
        }
        if (inf.sfxRelease != null) {
            var load3: hxd.res.Any = hxd.Res.load(inf.sfxRelease);
            this.sfxRelease = load3.toSound();
        }
        if (inf.sfxHit != null) {
            var load4: hxd.res.Any = hxd.Res.load(inf.sfxHit);
            this.sfxHit = load4.toSound();
        }
    }

    public override function toString(): String {
        return this.id;
    }

    public function setTimers(chargeSec: Float, cdSec: Float, lockAfter: Null<Float> = 0.0): Void {
        this.chargeF = -1.0;
        this.chargeMaxF = super.secToFrames(chargeSec);
        this.coolDownF = 0.0;
        this.coolDownMaxF = super.secToFrames(cdSec);
        this.lockControlsAfterUseS = cast(lockAfter, Float);
    }

    public function getTimersState(): { var chargeF: Float; var coolDownF: Float; } {
        return { chargeF: this.chargeF, coolDownF: this.coolDownF };
    }

    public function setTimersState(s: { var chargeF: Float; var coolDownF: Float; }): Void {
        if (s != null) {
            this.chargeF = s.chargeF;
            this.coolDownF = s.coolDownF;
        }
    }

    public function setChargeMul(mul: Float): Void {
        this.chargeMul = mul;
    }

    public function setCooldownMul(mul: Float): Void {
        this.cooldownSpeedMul = mul;
    }

    public function useWeaponSkillInfos(inf: Rows.StrikeRow): Void {
        if (inf == null) {
            return;
        }
        this.setTimers(inf.charge, inf.coolDown, inf.lockCtrlAfter);
        this.hitFrame = inf.hitFrame * 2;
        var var19: Null<Int> = (inf.fxProps != null && inf.fxProps.fxStartFrame != null ? (cast(inf.fxProps.fxStartFrame, Int) : Int) * 2 : this.hitFrame);
        this.fxStartFrame = var19;
        this.hasDynamicCharge = inf.dynamicCharge != 0;
        this.useSoundsFromWeapon(inf);
    }

    public function useMobSkillInfos(inf: Rows.MobSkillRow, speedMul: Float): Void {
        if (inf == null) {
            return;
        }
        this.id = inf.id;
        this.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
        this.hitFrame = inf.hitFrame * 2;
        this.useSoundsFromMob(inf);
    }

    public function useActiveItem(ii: tool.InventItem): Void {
        var var9: String;
        if (ii._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(enumParam78):
                    var9 = enumParam78;
                case Active(enumParam79):
                    var9 = enumParam79;
                case Talisman(enumParam80):
                    var9 = enumParam80;
                case BagItem(enumParam81):
                    var9 = enumParam81;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam82):
                    var9 = enumParam82;
                case PreciousLoot(enumParam83):
                    var9 = enumParam83;
                case Meta(enumParam84):
                    var9 = enumParam84;
                case Perk(enumParam85):
                    var9 = enumParam85;
                case Skin(enumParam86):
                    var9 = enumParam86;
                case Head(enumParam87):
                    var9 = enumParam87;
                case Aspect(enumParam88):
                    var9 = enumParam88;
                case BossRushStatueUnlock(enumParam89):
                    var9 = enumParam89;
            }
            ii._itemData = dataItem.byId.get(var9);
        }
        var inf: Rows.ItemRow2 = ii._itemData;
        if ((cast this.owner : en.Hero) != null && Std.is((cast this.owner : en.Hero), en.hero.Richter)) {
            this.setTimers(0.0, 0.0, null);
        } else {
            var var20: Bool;
            if ((cast this.owner : en.Hero) != null && (cast this.owner : en.Hero).inventory.hasItem("ASP_Tinker")) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var iiKind2: tool.InventItemKind;
                iiKind2 = ii.kind;
                switch (iiKind2) {
                    case Weapon(enumParam90):
                        var9 = enumParam90;
                    case Active(enumParam91):
                        var9 = enumParam91;
                    case Talisman(enumParam92):
                        var9 = enumParam92;
                    case BagItem(enumParam93):
                        var9 = enumParam93;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam94):
                        var9 = enumParam94;
                    case PreciousLoot(enumParam95):
                        var9 = enumParam95;
                    case Meta(enumParam96):
                        var9 = enumParam96;
                    case Perk(enumParam97):
                        var9 = enumParam97;
                    case Skin(enumParam98):
                        var9 = enumParam98;
                    case Head(enumParam99):
                        var9 = enumParam99;
                    case Aspect(enumParam100):
                        var9 = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        var9 = enumParam101;
                }
                var20 = (cast dataItem2.byId.get(var9) : Rows.ItemRow2).group == 0;
            } else {
                var20 = false;
            }
            if (var20) {
                this.setTimers(0.0, 1.0, null);
            } else {
                this.setTimers(0.0, ii.getActiveCooldown(this.owner.brutalityTier, this.owner.tacticTier, this.owner.survivalTier), null);
            }
        }
    }

    public function prepare(data: Null<Int>): Bool {
        if (!this.isReady()) {
            return false;
        }
        this.data = data;
        this.attackAnimDone = false;
        this.fxDone = false;
        this.fxAnimStartF = 999.0;
        if (this.chargeMaxF <= 0.0) {
            if (Std.is(this.owner, en.Mob)) {
                (cast this.owner : en.Mob).lockAiS(0.2);
            }
            this.dynOnChargeStart();
            this.execute(null);
        } else {
            this.chargeF = this.chargeMaxF * this.chargeMul;
            if (Std.is(this.owner, en.Mob)) {
                (cast this.owner : en.Mob).lockAiS(0.2);
            }
            this.dynOnChargeStart();
        }
        return true;
    }

    public function execute(ratio: Null<Float> = 1.0): Void {
        if (!this.attackAnimDone) {
            this.attackAnimDone = true;
            this.dynOnAttackAnim();
        }
        if (!this.fxDone) {
            this.fxDone = true;
            this.dynOnFxFrame();
        }
        this.resetCharge();
        if (this.startCooldownAutomatically) {
            this.startCooldown(null);
        }
        this.dynOnExecute(cast(ratio, Float));
        if (this.lockControlsAfterUseS > 0.0) {
            if (Std.is(this.owner, en.Hero)) {
                (cast this.owner : en.Hero).lockControlFromSkill(this.lockControlsAfterUseS);
            }
            if (Std.is(this.owner, en.Mob)) {
                (cast this.owner : en.Mob).lockAiS(this.lockControlsAfterUseS);
            }
        } else {
            if (Std.is(this.owner, en.Hero)) {
                (cast this.owner : en.Hero).cancelSkillControlLock();
            }
        }
    }

    public function interrupt(): Void {
        if (!(0.0 < this.chargeF) || this.ignoreInterrupt) {
            return;
        }
        var r: Float;
        if (this.chargeF <= 0.01) {
            r = 1.0;
        } else {
            var var24: Float = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
            r = (var24 < 0.0 ? 0.0 : (var24 > 1.0 ? 1.0 : var24));
        }
        this.resetCharge();
        this.startCooldown(null);
        if (this.owner != null && this.owner.spr != null) {
            if (this.owner.affects[23].length <= 0) {
                this.owner.spr.get_anim().stopWithStateAnims();
            }
        }
        this.dynOnInterrupt(r);
    }

    public function startCooldown(overrideSec: Null<Float> = -1.0): Void {
        var var7: Float = (cast(overrideSec, Float) > 0.0 ? super.secToFrames(cast(overrideSec, Float)) : this.coolDownMaxF);
        this.coolDownF = var7;
    }

    public function resetCoolDown(): Void {
        if (this.coolDownF > 0.0) {
            this.coolDownF = 0.0;
            this.dynOnCoolDownComplete();
        }
    }

    public function resetCharge(): Void {
        this.chargeF = -1.0;
    }

    public function playSfx(sfx: hxd.res.Sound, holdCond: (Void -> Bool), loop: Bool, fadeOutTime: Float, volume: Float, pitch: Null<Float>): Void {
        if (sfx == null) {
            return;
        }
        var var21: Bool;
        if (this.owner != null && !Std.is(this.owner, en.Hero)) {
            if (Std.is(this.owner, en.Mob)) {
                var owner2: en.Mob;
                owner2 = (cast this.owner : en.Mob);
                if (owner2._infos == null) {
                    owner2._infos = Data.mob.byId.get(owner2.type);
                }
                var21 = cast(owner2._infos.props.dontSpatialiseSounds, Bool);
            } else {
                var21 = false;
            }
        } else {
            var21 = true;
        }
        var e: Event;
        if (var21) {
            e = pr.Game.ME.curLevel.lAudio.playEvent(sfx, volume, pitch, null);
        } else {
            if (holdCond != null) {
                e = pr.Game.ME.curLevel.lAudio.playEventOn(sfx, this.owner, volume, pitch, null);
            } else {
                var owner4: Entity;
                owner4 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                e = pr.Game.ME.curLevel.lAudio.playEventAt(sfx, (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, volume, pitch, null);
            }
        }
        if (holdCond != null) {
            e.holdWhile(holdCond, loop, fadeOutTime, null);
        }
    }

    public function playChargeSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        if (holdCond == null && this.owner != null && Std.is(this.owner, en.Mob)) {
            holdCond = function(): Bool {
        var arg0Owner: Entity = this.owner;
        return arg0Owner.life > 0 && !arg0Owner.destroyed && this.chargeF > 0.0;
    };
            fadeOutTime = 0.1;
        }
        if (fadeOutTime == 0.0) {
            var var18: Float = (this.sfxCharge == null ? 0.0 : this.sfxCharge.getData().get_duration());
            fadeOutTime = var18;
        }
        this.playSfx(this.sfxCharge, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function playReleaseSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        this.playSfx(this.sfxRelease, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function playHitSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        this.playSfx(this.sfxHit, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function playCustomSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        this.playSfx(this.sfxCustom, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function isReady(): Bool {
        return (!this.dynHasCooldown() || !(0.0 < this.coolDownF)) && !(0.0 < this.chargeF) && this.active;
    }

    public function isCharging(): Bool {
        return this.chargeF > 0.0;
    }

    public override function update(): Void {
        super.update();
        if (this.owner.destroyed) {
            this.destroyed = true;
            return;
        }
        var var34: Bool;
        if (this.owner.life <= 0) {
            if (Std.is(this.owner, en.Mob)) {
                var owner2: en.Mob;
                owner2 = (cast this.owner : en.Mob);
                var34 = !(owner2.cd != null && owner2.cd.fastCheck.exists(46137344));
            } else {
                var34 = true;
            }
        } else {
            var34 = false;
        }
        if (var34) {
            this.resetCoolDown();
            this.resetCharge();
            return;
        }
        if (!this.ignoreUnconsciousness && this.owner.isUnconscious() && this.chargeF > 0.0) {
            this.interrupt();
            this.coolDownF *= 0.5;
        }
        if (this.chargeF > 0.0) {
            if (!this.canMoveDuringCharge) {
                if (Std.is(this.owner, en.Mob)) {
                    (cast this.owner : en.Mob).lockAiS(0.2);
                } else {
                    if (Std.is(this.owner, en.Hero)) {
                        (cast this.owner : en.Hero).lockControlFromSkill(0.085);
                    }
                }
            }
            if (this.owner.affects[9].length <= 0) {
                if (this.owner.affects[23].length <= 0) {
                    var s: OldSkill = this;
                    var oldCharge: Float;
                    oldCharge = s.chargeF - this.tmod * this.getCastSpeed();
                    s.chargeF = oldCharge;
                    if (!this.attackAnimDone && this.chargeF <= this.hitFrame) {
                        this.attackAnimDone = true;
                        this.dynOnAttackAnim();
                        var var79: Float;
                        var79 = this.chargeMaxF - this.chargeF;
                        var chargeMaxF2: Float;
                        chargeMaxF2 = this.chargeMaxF;
                        var var20: Float;
                        if (var79 < 0.0) {
                            var20 = 0.0;
                        } else {
                            if (chargeMaxF2 < var79) {
                                var20 = chargeMaxF2;
                            } else {
                                var20 = var79;
                            }
                        }
                        this.fxAnimStartF = var20;
                    }
                    if (this.fxStartFrame != null && !this.fxDone && this.chargeF <= this.hitFrame - (cast(this.fxStartFrame, Int) : Int)) {
                        this.fxDone = true;
                        this.dynOnFxFrame();
                    }
                    var var93: Float;
                    if (this.chargeF <= 0.01) {
                        var93 = 1.0;
                    } else {
                        var var99: Float;
                        var99 = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
                        var93 = (var99 < 0.0 ? 0.0 : (var99 > 1.0 ? 1.0 : var99));
                    }
                    this.dynOnCharging(var93);
                    if (this.chargeF <= 0.0 && oldCharge == this.chargeF) {
                        if (this.hasDynamicCharge) {
                            this.chargeF = 0.01;
                        } else {
                            this.dynOnChargeComplete();
                            this.execute(null);
                        }
                    }
                }
            }
        }
        if (this.coolDownF > 0.0) {
            this.coolDownF -= this.tmod * this.getCooldownSpeed();
            if (this.coolDownF < 0.0) {
                this.coolDownF = 0.0;
                this.dynOnCoolDownComplete();
            }
        }
    }

    public function getCastSpeed(): Float {
        var var1: Float;
        if (this.owner.affects[133].length > 0) {
            if (Std.is(this.owner, en.Mob)) {
                var1 = (cast this.owner : en.Mob).get_slowFactor();
            } else {
                var1 = 1.0;
            }
        } else {
            var1 = 1.0;
        }
        var var11: Float = (this.owner.affects[85].length > 0 && Std.is(this.owner, en.Mob) ? pow.Taunt.CASTSPEEDMULT : 1.0);
        var var30: Float = var1 * var11;
        var var41: Float = (this.owner.affects[10].length > 0 ? cast 2 : 1.0);
        return var30 / var41 * (this.owner.affects[24].length > 0 ? 0.05 : 1.0);
    }

    public function getCooldownSpeed(): Float {
        var var1: Float = (this.owner.affects[85].length > 0 && Std.is(this.owner, en.Mob) ? pow.Taunt.COOLDOWNSPEEDMULT : 1.0);
        return var1 * this.cooldownSpeedMul;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.dynOnChargeStart = null;
        this.dynOnCharging = null;
        this.dynOnChargeComplete = null;
        this.dynOnExecute = null;
        this.dynOnCoolDownComplete = null;
        this.dynOnAttackAnim = null;
        this.dynOnFxFrame = null;
        this.dynOnInterrupt = null;
    }

    public dynamic function dynOnChargeStart(): Void {
    }

    public dynamic function dynOnCharging(ratio: Float): Void {
    }

    public dynamic function dynOnChargeComplete(): Void {
    }

    public dynamic function dynOnExecute(ratio: Float): Void {
    }

    public dynamic function dynOnCoolDownComplete(): Void {
    }

    public dynamic function dynOnAttackAnim(): Void {
    }

    public dynamic function dynOnFxFrame(): Void {
    }

    public dynamic function dynOnInterrupt(ratio: Float): Void {
    }

    public dynamic function dynHasCooldown(): Bool {
        return true;
    }

    public dynamic function onSetCooldown(f: Float): Void {
    }
}
