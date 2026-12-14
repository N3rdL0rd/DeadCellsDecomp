// This file has been completely decompiled.
package en.inter;

import cine.BankAtm;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;
class BankATMButton extends en.Interactive {
    public static var __eclids: Array<Int> = [1036, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BankATMButton);

    public var baseMoneyValue: Int;
    public var useLeft: Int;
    public var borrowSound: hxd.res.Sound;
    public var maxBorrowSound: hxd.res.Sound;
    public var locked: Bool;
    public var onShop: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, onShop: Bool) {
        this.onShop = false;
        this.locked = false;
        super(lvl, x, y);
        this.onShop = onShop;
        this.baseMoneyValue = Std.int(cast 2000);
        this.useLeft = Std.int(cast 10);
    }

    public override function init(): Void {
        super.init();
        this.borrowSound = (cast hxd.Res.get_loader().loadCache("sfx/inter/bank_atm_withdraw.wav", hxd.res.Sound) : hxd.res.Sound);
        this.maxBorrowSound = (cast hxd.Res.get_loader().loadCache("sfx/inter/bank_atm_error.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "givingMachine", null, null, null, null, null, null);
    }

    public override function onFocus(): Void {
        if (this.locked) {
            return;
        }
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "U28_MONEY_MACHINE_PROMPT ::amountGet:: || Prompt on the money where you can lend money", { _amountGet: cast 2000 }), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var userStory: tool.StoryManager;
        var var13: Null<Int>;
        var var53: Bool;
        var banker: en.inter.npc.Banker;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var40: Float;
        var var95: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.locked) {
            return;
        }
        if (super.canBeActivated(by) && (0 : UInt) < (this.useLeft : UInt)) {
            super.onActivate(by, lp);
            if (!this.onShop) {
                userStory = this._level.game.user.story;
                if (userStory.counters.exists("BankAtmFirstTimeInteract")) {
                    var13 = userStory.counters.get("BankAtmFirstTimeInteract");
                } else {
                    var13 = 0;
                }
                var53 = var13 != 1;
            } else {
                var53 = false;
            }
            if (var53) {
                banker = (pr.Level.inlineL41(this._level.entitiesByClass, 37380) : Array<Dynamic>)[0];
                if (banker != null) {
                    new BankAtm(by, banker, this);
                    return;
                }
            }
            this._level.lAudio.playEvent(this.borrowSound, null, null, null);
            this._level.game.hud.setDebtCountVisibility();
            this.giveMoney();
            this.reduceUseLeft();
            return;
        }
        this._level.lAudio.playEvent(this.maxBorrowSound, null, null, null);
        var var73: String = GetText.inlineL113(Lang.t, "U28_ATM_LIMIT", null);
        var var76: Null<Int> = Text.COLORS.get("BR");
        if (var76 == null) {
            var76 = 16777215;
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(var73, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var40 = 0.0;
                } else {
                    var40 = get2.frames;
                }
                var95 = Math.ffloor(var40 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var95 >= get3.frames || !false) {
                    if (var95 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var95;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var95);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(cast(var76, Int));
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var18: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var53: LibGroup;
        var var23: FrameData;
        super.onCooldownEnd(k, subIndex);
        if (k == "giveMoney") {
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (spr2.groupName != "givingMachine") {
                spr2.groupName = "givingMachine";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var18 = lib3.currentGroup;
                } else {
                    var18 = lib3.groups.get(groupName2);
                }
                spr2.group = var18;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var53 = lib2.currentGroup;
                } else {
                    var53 = lib2.groups.get(groupName3);
                }
                if (var53 == null) {
                    var23 = null;
                } else {
                    var23 = var53.frames[0];
                }
                spr2.frameData = var23;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
        }
    }

    public function giveMoney(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var57: String;
        var cd4: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var65: Float;
        var var77: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var104: String;
        var cd5: tool.Cooldown;
        var cd6: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var var119: Float;
        var var131: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var160: String;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var175: Float;
        var var187: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var216: String;
        var cd9: tool.Cooldown;
        var cd10: tool.Cooldown;
        var get9: tool.Cooldown.CdInst;
        var var231: Float;
        var var243: Float;
        var get10: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var var272: String;
        var cd11: tool.Cooldown;
        var cd12: tool.Cooldown;
        var get11: tool.Cooldown.CdInst;
        var var287: Float;
        var var299: Float;
        var get12: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var35: Float = 0.3 * this.cd.baseFps;
        if (cd2.fastCheck.exists(618659840)) {
            var9 = true;
        } else {
            var var38: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(618659840);
            if (get2 == null || var38 >= get2.frames || !false) {
                if (var38 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var38;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(618659840, var38);
                        cd2.fastCheck.set(618659840, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var random2: Int = Std.random(4);
            switch (random2) {
                case 0:
                    var104 = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var104, null, null, null);
                        if (this.lastSay != null) {
                            cd5 = this.cd;
                            cd6 = this.cd;
                            get5 = this.cd.fastCheck.get(226492416);
                            if (get5 == null) {
                                var119 = 0.0;
                            } else {
                                var119 = get5.frames;
                            }
                            var131 = Math.ffloor(var119 / this.cd.baseFps * 0.7 * cd6.baseFps * 1000.0) / 1000.0;
                            get6 = cd5.fastCheck.get(226492416);
                            if (get6 == null || var131 >= get6.frames || !false) {
                                if (var131 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        cd5.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        cd5.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var131;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(226492416, var131);
                                        cd5.fastCheck.set(226492416, cdInst3);
                                        cd5.cdList.push(cdInst3);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 1:
                    var160 = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_2", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var160, null, null, null);
                        if (this.lastSay != null) {
                            cd7 = this.cd;
                            cd8 = this.cd;
                            get7 = this.cd.fastCheck.get(226492416);
                            if (get7 == null) {
                                var175 = 0.0;
                            } else {
                                var175 = get7.frames;
                            }
                            var187 = Math.ffloor(var175 / this.cd.baseFps * 0.7 * cd8.baseFps * 1000.0) / 1000.0;
                            get8 = cd7.fastCheck.get(226492416);
                            if (get8 == null || var187 >= get8.frames || !false) {
                                if (var187 <= 0.0 && get8 != null) {
                                    if (get8 != null) {
                                        cd7.cdList.remove(get8);
                                        get8.frames = 0.0;
                                        cd7.fastCheck.remove(get8.k);
                                    }
                                } else {
                                    if (get8 != null) {
                                        get8.frames = var187;
                                    } else {
                                        cdInst4 = new tool.Cooldown.CdInst(226492416, var187);
                                        cd7.fastCheck.set(226492416, cdInst4);
                                        cd7.cdList.push(cdInst4);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 2:
                    var216 = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_3", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var216, null, null, null);
                        if (this.lastSay != null) {
                            cd9 = this.cd;
                            cd10 = this.cd;
                            get9 = this.cd.fastCheck.get(226492416);
                            if (get9 == null) {
                                var231 = 0.0;
                            } else {
                                var231 = get9.frames;
                            }
                            var243 = Math.ffloor(var231 / this.cd.baseFps * 0.7 * cd10.baseFps * 1000.0) / 1000.0;
                            get10 = cd9.fastCheck.get(226492416);
                            if (get10 == null || var243 >= get10.frames || !false) {
                                if (var243 <= 0.0 && get10 != null) {
                                    if (get10 != null) {
                                        cd9.cdList.remove(get10);
                                        get10.frames = 0.0;
                                        cd9.fastCheck.remove(get10.k);
                                    }
                                } else {
                                    if (get10 != null) {
                                        get10.frames = var243;
                                    } else {
                                        cdInst5 = new tool.Cooldown.CdInst(226492416, var243);
                                        cd9.fastCheck.set(226492416, cdInst5);
                                        cd9.cdList.push(cdInst5);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 3:
                    var272 = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_4", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var272, null, null, null);
                        if (this.lastSay != null) {
                            cd11 = this.cd;
                            cd12 = this.cd;
                            get11 = this.cd.fastCheck.get(226492416);
                            if (get11 == null) {
                                var287 = 0.0;
                            } else {
                                var287 = get11.frames;
                            }
                            var299 = Math.ffloor(var287 / this.cd.baseFps * 0.7 * cd12.baseFps * 1000.0) / 1000.0;
                            get12 = cd11.fastCheck.get(226492416);
                            if (get12 == null || var299 >= get12.frames || !false) {
                                if (var299 <= 0.0 && get12 != null) {
                                    if (get12 != null) {
                                        cd11.cdList.remove(get12);
                                        get12.frames = 0.0;
                                        cd11.fastCheck.remove(get12.k);
                                    }
                                } else {
                                    if (get12 != null) {
                                        get12.frames = var299;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(226492416, var299);
                                        cd11.fastCheck.set(226492416, cdInst6);
                                        cd11.cdList.push(cdInst6);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                default:
                    var57 = GetText.inlineL113(Lang.t, "U28_ATM_GIVE_MONEY_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var57, null, null, null);
                        if (this.lastSay != null) {
                            cd4 = this.cd;
                            cd3 = this.cd;
                            get3 = this.cd.fastCheck.get(226492416);
                            if (get3 == null) {
                                var65 = 0.0;
                            } else {
                                var65 = get3.frames;
                            }
                            var77 = Math.ffloor(var65 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                            get4 = cd4.fastCheck.get(226492416);
                            if (get4 == null || var77 >= get4.frames || !false) {
                                if (var77 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        cd4.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        cd4.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var77;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(226492416, var77);
                                        cd4.fastCheck.set(226492416, cdInst2);
                                        cd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                    return;
            }
        }
        this._level.game.hero.addDebt(this.baseMoneyValue);
        this._level.game.hero.addMoney(this.baseMoneyValue);
        if (!this.cd.fastCheck.exists(620756992)) {
            this.spr.get_anim().play("givingMachineActive", null, null);
            var cd13: tool.Cooldown = this.cd;
            var var345: Float = Math.ffloor(this.spr.get_anim().getDurationF() * 1000.0) / 1000.0;
            var get13: tool.Cooldown.CdInst = cd13.fastCheck.get(620756992);
            if (get13 == null || var345 >= get13.frames || !false) {
                if (var345 <= 0.0 && get13 != null) {
                    if (get13 != null) {
                        cd13.cdList.remove(get13);
                        get13.frames = 0.0;
                        cd13.fastCheck.remove(get13.k);
                    }
                } else {
                    if (get13 != null) {
                        get13.frames = var345;
                    } else {
                        cdInst7 = new tool.Cooldown.CdInst(620756992, var345);
                        cd13.fastCheck.set(620756992, cdInst7);
                        cd13.cdList.push(cdInst7);
                    }
                }
            }
        }
    }

    public function reduceUseLeft(): Void {
        for (atm in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1036) : Array<en.inter.BankATMButton>)) {
            atm.useLeft--;
        }
    }

    public function inactivate(): Void {
        this.useLeft = 0;
        this.locked = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankATMButton.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BankATMButton.__clid;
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
        var useLeft2: Int = this.useLeft;
        if (useLeft2 >= 0 && useLeft2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = useLeft2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), useLeft2);
            @:privateAccess out7.pos += 4;
        }
        var var66: Int = (this.locked ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var66;
        var var76: Int = (this.onShop ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out9.b);
        var pos7: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos7 + 1;
        b7[pos7] = var76;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("baseMoneyValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("useLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("locked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("onShop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BankATMButton.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.locked = false;
        this.onShop = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var10: Int = input2.get(inPos2);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.baseMoneyValue = var10;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var19: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var21: Int = input3.get(inPos3);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.useLeft = var21;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.locked = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.onShop = input5.get(inPos5) != 0;
    }
}
