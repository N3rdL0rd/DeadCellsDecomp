// This file has been completely decompiled.
package tool.weap.sh;

import ui.HUD;
import tool.Cooldown.Weapon;
import en.Active;

class HoldShield extends tool.weap.BaseShield {
    public var shieldFrames: Float;
    public var parriedOnce: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item: tool.InventItem = this.item;
        this.shieldFrames = cast(item.getItemData().props.duration, Float) * 30.0;
        this.holdAnimId = "blockHoldShield";
        this.parryAnimId = "blockEndHoldShield";
        this.addFrames(0.0);
    }

    public override function onShieldChargeStart(): Void {
        super.onShieldChargeStart();
        this.parriedOnce = false;
        var item: tool.InventItem = this.item;
        var inf = item.getItemData();
        this.owner.cd.unset("holdShieldOnce");
        this.owner.cd.setF("holdShieldCharging", cast(inf.props.castTime, Float) * this.owner.cd.baseFps, false);
    }

    public override function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        super.onOwnerAttackResultReceived(a);
        var flag: Bool;
        if (a.hitResult == HitResult.Block && this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && !this.owner.cd.hasSetF("holdShieldHitSfx", 0.1 * this.owner.cd.baseFps, false)) {
            super.playHitSfx(null, null);
            if (!this.parriedOnce) {
                this.owner._level.fx.shieldWarning(this.owner, 26367, 1.0);
            }
            this.parriedOnce = true;
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var item: tool.InventItem = this.item;
            this.addFrames(cast(item.getItemData().props.bonus, Float) * 30.0);
        }
    }

    public override function dynOnFxFrame(cinf2: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
    }

    public function getRatioLoss(): Float {
        if (this.parriedOnce) {
            return 1.0;
        }
        return cast(this.itemInf.props.prct, Float);
    }

    public override function onShieldHolding(ratio: Float): Void {
        super.onShieldHolding(ratio);
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = !(owner.life > 0 && !owner.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (ratio >= 0.4 && this.owner.cd.has("holdShieldCharging") && !this.owner.cd.hasSetF("holdShieldFx", 0.03 * this.owner.cd.baseFps, false)) {
            this.owner._level.fx.chargeCaster(this.owner, 1.0 - this.owner.cd._getRatio(this.owner.cd.key("holdShieldCharging")), 2137311);
        }
        if (!this.owner.cd.has("holdShieldCharging")) {
            if (this.shieldFrames > 0.0) {
                var item: tool.InventItem;
                item = this.item;
                var inf = item.getItemData();
                if (!this.owner.cd.hasSetF("holdShieldOnce", 99999.0 * this.owner.cd.baseFps, false)) {
                    super.playReleaseSfx(null, null);
                }
                this.owner.setAffectS(28, 0.1);
                this.addFrames(-1.0 * ((pr.Game.ME == null ? 1.0 : pr.Game.ME.tmod)) * this.getRatioLoss());
                this.owner.cd.setF("refillLock", cast(inf.props.lock, Float) * this.owner.cd.baseFps, false);
                this.owner.onInvisibilityBreakingAction();
                var value: Float;
                value = this.shieldFrames / 30.0;
                var int: Float;
                int = 1.0 - (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                if (int > 0.0 && !this.owner.cd.hasSetF("holdShieldWarn", (0.15 - int * 0.09) * this.owner.cd.baseFps, false)) {
                    var value2: Float;
                    value2 = (((2080480 : UInt) >>> 16) : UInt);
                    var value3: Float;
                    value3 = value2 + ((((16711680 : UInt) >>> 16) : UInt) - value2) * int;
                    var value4: Float;
                    value4 = (((2080480 : UInt) >>> 8 & 255) : UInt);
                    var value5: Float;
                    value5 = value4 + ((((16711680 : UInt) >>> 8 & 255) : UInt) - value4) * int;
                    var value6: Float;
                    value6 = (((2080480 : UInt) & 255) : UInt);
                    var value7: Float;
                    value7 = value6 + ((((16711680 : UInt) & 255) : UInt) - value6) * int;
                    this.owner._level.fx.shieldWarning(this.owner, Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))), int);
                }
            } else {
                this.owner.cd.setF("refillLock", 0.2 * this.owner.cd.baseFps, true);
            }
        }
    }

    public function addFrames(f: Float): Void {
        var value: Float = this.shieldFrames += f;
        var item2: tool.InventItem = this.item;
        var value2: Float = cast(item2.getItemData().props.duration, Float) * 30.0;
        shieldFrames = value < 0.0 ? 0.0 : (value2 < value ? value2 : value);
        var item3: tool.InventItem = this.item;
        var shieldFrames2: Float = this.shieldFrames;
        var item4: tool.InventItem = this.item;
        var value3: Float = shieldFrames2 / (cast(item4.getItemData().props.duration, Float) * 30.0) * this.item.getMaxAmmo();
        var n: Int;
        if (value3 > 0.0) {
            var n2: Int = Std.int(value3 + 0.5);
            n = (n2 < value3 ? n2 + 1 : n2);
        } else {
            if (value3 < 0.0) {
                var n3: Int;
                n3 = Std.int(value3 - 0.5);
                n = (n3 < value3 ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var flag: Bool;
        if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)) {
            flag = item3.getKindId() != null;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = item3.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo2: Int;
        if (flag2) {
            var maxAmmo: Int = item3.getMaxAmmo();
            maxAmmo2 = n < 0 ? 0 : (maxAmmo < n ? maxAmmo : n);
        } else {
            maxAmmo2 = n;
        }
        @:bypassAccessor item3.ammo = maxAmmo2;
        HUD.ME.updateAmmo(this.item);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var shieldFrames: Float = this.shieldFrames;
        var item3: tool.InventItem = this.item;
        var value: Float = cast(item3.getItemData().props.duration, Float) * 30.0;
        if (shieldFrames < value && !this.owner.cd.has("refillLock")) {
            var item4: tool.InventItem = this.item;
            var inf: Rows.ItemRow2 = item4.getItemData();
            this.addFrames(cast(inf.props.duration, Float) / cast(inf.props.effectCharge, Float));
        }
    }
}
