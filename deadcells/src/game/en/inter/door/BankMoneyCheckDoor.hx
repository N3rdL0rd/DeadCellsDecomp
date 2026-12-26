// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import ui.Tooltip;

class BankMoneyCheckDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.BankMoneyCheckDoor);
    public static var __eclids: Array<Int> = [34025, 30924, 47977, 38538];

    public var baseMoneyValue: Int;
    public var totalRepaidAmount: Int;
    public var repaymentSound: hxd.res.Sound;
    public var fullyRepayedSound: hxd.res.Sound;
    public var cantRepayedSound: hxd.res.Sound;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.totalRepaidAmount = 0;
        super(lvl, x, y);
        this.hei = 96.0;
        this.radius = 24.0;
        super.initLife(Const.scaleMobLifeToTier((cast 290) * 1.5, this._level.map.mobDmgTier), null);
        super.set_closed(true);
        super.set_breakable(true);
        this.autoClose = false;
        this.baseMoneyValue = Std.int(cast 2000);
    }

    public function get_allATMs(): Array<en.inter.BankATMButton> {
        return (cast pr.Level.inlineL41(this._level.entitiesByClass, 1036) : Array<en.inter.BankATMButton>);
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_gold.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.repaymentSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.fullyRepayedSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_shield_block2.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.cantRepayedSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin((this.broken ? "goldExitDoorBroken" : "goldExitDoor"), "goldExitDoorSide", "hingeBigDoors", null, 7, this._level.slib);
        this.openSideId = "goldExitDoorSideOpen";
        super.enableBar(13336905, true);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (!this._closed) {
            return;
        }
        if (this._level.game.data.debt > 0) {
            var e: Tooltip = super.createLargeTip(null);
            var frameNull: Null<Int> = null;
            e.iconText(Assets.fx.getTile("iconGold", frameNull), GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_PAY ::moneyLeftToPay::", { _moneyLeftToPay: this._level.game.data.debt }), 11607601, null);
        } else {
            var e1: LightTip = super.createLightTip(null);
            e1.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function onDie(): Void {
        super.onDie();
        var face2: HSprite = this.face;
                face2.set(null, "goldExitDoorBroken");
        var moneyLeftToPay: Int = this._level.game.data.debt;
        if (moneyLeftToPay > 0) {
            this._level.game.hero.curse(Std.int(moneyLeftToPay * 0.005), null);
        }
        this.onResolve();
        this._level.game.hud.setDebtCountVisibility(false);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var previousTotal: Int = this.totalRepaidAmount;
        var moneyLeftToPay: Int = this.takeMoneyBack();
        if (moneyLeftToPay > 0) {
            var unchanged: Bool = previousTotal == this.totalRepaidAmount;
            if (unchanged) {
                super.popError(GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_REFUSAL", null), null);
                this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this._level.lAudio.playEvent(this.cantRepayedSound, null, null, null);
            } else {
                var fx2: Fx;
                fx2 = this._level.fx;
                var get2: Int;
                get2 = cast(Text.COLORS.get("GO"), Int);
                var var86: Null<Float>;
                var86 = 0.025;
                var var88: Null<Float>;
                var88 = 0.05;
                if (var88 == null) {
                    var88 = 0.1;
                }
                if (var86 == null) {
                    var86 = 0.35;
                }
                fx2.customMask(get2, cast(var86, Float), 0.04, cast(var88, Float), cast(var88, Float) * 1.5, null);
                this._level.lAudio.playEvent(this.repaymentSound, null, null, null);
            }
            return;
        }
        if ((this.totalRepaidAmount : UInt) > (0 : UInt)) {
            this._level.lAudio.playEvent(this.fullyRepayedSound, null, null, null);
            super.popText(GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_FINALPAY", null), cast(Text.COLORS.get("GO"), Int));
            var var125: Null<Float> = 0.2;
            var var127: Null<Float> = 0.3;
            if (var127 == null) {
                var127 = 0.1;
            }
            if (var125 == null) {
                var125 = 0.35;
            }
            this._level.fx.customMask(15979416, cast(var125, Float), 0.04, cast(var127, Float), cast(var127, Float) * 1.5, null);
        }
        this.locked = false;
        super.open(((by.cx + by.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1), 400, 0.8);
        this.onResolve();
        this._level.game.hud.setDebtCountVisibility(false);
        super.disableBar();
}

    public function takeMoneyBack(): Int {
        var debt: Int = this._level.game.data.debt;
        if (debt <= 0) {
            return 0;
        }
        var valueToRetrieve: Int = Std.int(Math.min(debt, (this.baseMoneyValue : UInt)));
        var moneyRetrieved: Int = this._level.game.hero.tryToSubstractMoney(valueToRetrieve);
        var newTotal: Int = this.totalRepaidAmount + moneyRetrieved;
        this.totalRepaidAmount = newTotal;
        this._level.game.hero.substractDebt(moneyRetrieved);
        return debt - moneyRetrieved;
    }

    public function onResolve(): Void {
        for (atm in this.get_allATMs()) {
            atm.inactivate();
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.BankMoneyCheckDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var baseMoneyValue2: Int = this.baseMoneyValue;
        if (baseMoneyValue2 >= 0 && baseMoneyValue2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = baseMoneyValue2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), baseMoneyValue2);
            @:privateAccess out4.pos += 4;
        }
        var totalRepaidAmount2: Int = this.totalRepaidAmount;
        if (totalRepaidAmount2 >= 0 && totalRepaidAmount2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = totalRepaidAmount2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), totalRepaidAmount2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("baseMoneyValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("totalRepaidAmount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.BankMoneyCheckDoor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.totalRepaidAmount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.baseMoneyValue = var9;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.totalRepaidAmount = var20;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BankMoneyCheckDoor.__eclids;
    }
}
