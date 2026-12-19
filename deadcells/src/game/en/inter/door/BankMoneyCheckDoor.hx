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
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_gold.wav", hxd.res.Sound) : hxd.res.Sound);
        this.repaymentSound = (cast hxd.Res.get_loader().loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound);
        this.fullyRepayedSound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_shield_block2.wav", hxd.res.Sound) : hxd.res.Sound);
        this.cantRepayedSound = (cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound);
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
            e.iconText(Assets.fx.getTile("iconGold", frameNull, (null : libs.heaps.slib.TileFlipMode)), GetText.inlineL113(Lang.t, "U28_MONEY_CHECKDOOR_PAY ::moneyLeftToPay::", { _moneyLeftToPay: this._level.game.data.debt }), 11607601, null);
        } else {
            var e1: LightTip = super.createLightTip(null);
            e1.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function onDie(): Void {
        super.onDie();
        var face2: HSprite = this.face;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (face2.allocated && face2.lib != null) {
                face2.lib.removeChild(face2);
            }
            face2.lib = null;
            if (face2.allocated) {
                face2.lib.addChild(face2);
            }
            var pivotIsUndefined: Bool = face2.pivot.isUndefined;
            if (pivotIsUndefined) {
                var pivot2: SpritePivot;
                pivot2 = face2.pivot;
                pivot2.centerFactorX = face2.lib.defaultCenterX;
                pivot2.centerFactorY = face2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (face2.groupName != "goldExitDoorBroken") {
            face2.groupName = "goldExitDoorBroken";
        }
        if (!face2.destroyed && face2.lib != null && face2.groupName != null) {
            var lib3: SpriteLib = face2.lib;
            var groupName2: String = face2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            face2.group = var16;
            var lib2: SpriteLib = face2.lib;
            var groupName3: String = face2.groupName;
            var var53: LibGroup;
            if (groupName3 == null) {
                var53 = lib2.currentGroup;
            } else {
                var53 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var53 == null) {
                var21 = null;
            } else {
                var21 = var53.frames[0];
            }
            face2.frameData = var21;
            if (face2.frameData == null) {
                throw 'Unknown frame: ${face2.groupName}(${0})';
            }
            if (face2.rawTile == null) {
                face2.rawTile = face2.lib.pages[face2.frameData.page].clone();
            } else {
                face2.rawTile.setTexture(face2.lib.pages[face2.frameData.page].innerTex);
            }
            if (face2.lastPage != face2.frameData.page && face2.onPageChange != null) {
                face2.onPageChange();
            }
            face2.lastPage = face2.frameData.page;
            face2.setFrame(0);
        } else {
            face2.setEmptyTexture();
        }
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
            if (previousTotal == this.totalRepaidAmount) {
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
        if ((0 : UInt) < (this.totalRepaidAmount : UInt)) {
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
        super.open(((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1), 400, 0.8);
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
        this.totalRepaidAmount = this.totalRepaidAmount + moneyRetrieved;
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
