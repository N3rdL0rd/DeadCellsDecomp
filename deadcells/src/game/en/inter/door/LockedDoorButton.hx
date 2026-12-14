// This file has been completely decompiled.
package en.inter.door;

import level.LevelDisp;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;
class LockedDoorButton extends en.Interactive {
    public static var __eclids: Array<Int> = [46440, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.LockedDoorButton);

    public var door: en.inter.door.LockedDoor;

    public function new(lvl: pr.Level, cx: Int, cy: Int, door: en.inter.door.LockedDoor) {
        super(lvl, cx, cy);
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        super.setAffectS(31, 99999.0, 0.0, null);
        this.door = door;
    }

    public override function initGfx(): Void {
        var var25: Float;
        var var30: Float;
        var var36: Float;
        var var41: Float;
        var var45: Float;
        var var50: Float;
        var var56: Float;
        var var61: Float;
        var var189: Int;
        super.initGfx();
        super.initSprite(Assets.common, "lock", 0.5, 1.0, Const.DP_ROOM_WALLS, null, null, null);
        this._level.lDisp.applyLayerConf(this.spr, "MainProps", true);
        var lDisp2: LevelDisp = this._level.lDisp;
        var scrollerAmbientLight: h3d.Vector = lDisp2.level.scroller.ambientLight;
        var w2: Float = scrollerAmbientLight.w;
        if (w2 < 0.0) {
            var25 = 0.0;
        } else {
            if (w2 > 1.0) {
                var25 = 1.0;
            } else {
                var25 = w2;
            }
        }
        var var90: Int = Std.int(var25 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerAmbientLight.x;
        if (x2 < 0.0) {
            var30 = 0.0;
        } else {
            if (x2 > 1.0) {
                var30 = 1.0;
            } else {
                var30 = x2;
            }
        }
        var var96: Int = var90 | Std.int(var30 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerAmbientLight.y;
        if (y2 < 0.0) {
            var36 = 0.0;
        } else {
            if (y2 > 1.0) {
                var36 = 1.0;
            } else {
                var36 = y2;
            }
        }
        var var103: Int = var96 | Std.int(var36 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerAmbientLight.z;
        if (z2 < 0.0) {
            var41 = 0.0;
        } else {
            if (z2 > 1.0) {
                var41 = 1.0;
            } else {
                var41 = z2;
            }
        }
        var var111: Int = var103 | Std.int(var41 * 255.0 + 0.499) & 16777215;
        var scrollerFogColor: h3d.Vector = lDisp2.level.scroller.fogColor;
        var w3: Float = scrollerFogColor.w;
        if (w3 < 0.0) {
            var45 = 0.0;
        } else {
            if (w3 > 1.0) {
                var45 = 1.0;
            } else {
                var45 = w3;
            }
        }
        var var119: Int = Std.int(var45 * 255.0 + 0.499) << 24;
        var x3: Float = scrollerFogColor.x;
        if (x3 < 0.0) {
            var50 = 0.0;
        } else {
            if (x3 > 1.0) {
                var50 = 1.0;
            } else {
                var50 = x3;
            }
        }
        var var125: Int = var119 | Std.int(var50 * 255.0 + 0.499) << 16;
        var y3: Float = scrollerFogColor.y;
        if (y3 < 0.0) {
            var56 = 0.0;
        } else {
            if (y3 > 1.0) {
                var56 = 1.0;
            } else {
                var56 = y3;
            }
        }
        var var132: Int = var125 | Std.int(var56 * 255.0 + 0.499) << 8;
        var z3: Float = scrollerFogColor.z;
        if (z3 < 0.0) {
            var61 = 0.0;
        } else {
            if (z3 > 1.0) {
                var61 = 1.0;
            } else {
                var61 = z3;
            }
        }
        var var140: Int = var132 | Std.int(var61 * 255.0 + 0.499) & 16777215;
        var var141: Int = Type.enumIndex(Type.typeof(var111));
        switch (var141) {
            case 1:
                var var143: Float = var111 >>> 16;
                var var68: Float = var143 + ((var140 >>> 16) - var143) * 0.5;
                var var152: Float = var111 >>> 8 & 255;
                var var159: Float = var152 + ((var140 >>> 8 & 255) - var152) * 0.5;
                var var162: Float = var111 & 255;
                var var167: Float = var162 + ((var140 & 255) - var162) * 0.5;
                var189 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0))) << 16 | Std.int((var159 > 0.0 ? var159 + 0.5 : (var159 < 0.0 ? var159 - 0.5 : 0.0))) << 8 | Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0)));
            case 4:
                var var77: { var b: Int; var g: Int; var r: Int; } = cast var111;
                var var78: { var b: Int; var g: Int; var r: Int; } = cast var140;
                var var192: Float = (0.5 < 0.0 ? 0.0 : (1.0 < 0.5 ? 1.0 : 0.5));
                var var194: Float = var192;
                var var202: Int = Std.int(var77.r + (var78.r - var77.r) * var192);
                var var211: Int = Std.int(var77.g + (var78.g - var77.g) * var192);
                var189 = cast({ r: var202, g: var211, b: Std.int(var77.b + (var78.b - var77.b) * var192) }, Int);
            default:
                throw "error";
        }
        var var223: Float = var189 >>> 16;
        var var231: Float = var223 + ((0 >>> 16) - var223) * 0.6;
        var var236: Float = var189 >>> 8 & 255;
        var var246: Float = var236 + ((0 >>> 8 & 255) - var236) * 0.6;
        var var249: Float = var189 & 255;
        var var257: Float = var249 + ((0 & 255) - var249) * 0.6;
        super.colorize(Std.int((var231 > 0.0 ? var231 + 0.5 : (var231 < 0.0 ? var231 - 0.5 : 0.0))) << 16 | Std.int((var246 > 0.0 ? var246 + 0.5 : (var246 < 0.0 ? var246 - 0.5 : 0.0))) << 8 | Std.int((var257 > 0.0 ? var257 + 0.5 : (var257 < 0.0 ? var257 - 0.5 : 0.0))), 0.5);
        super.set_sprAlpha(0.75);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (this.door.locked) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public function hasKey(): Bool {
        return this._level.game.hero.inventory.countItemKind(this.door.keyKind) > 0;
    }

    public override function onFocus(): Void {
        var var11: Null<Int>;
        super.onFocus();
        if (this.door._closed && this.door.locked) {
            var e: LightTip = super.createLightTip(null);
            var var15: String = GetText.inlineL113(Lang.t, "Déverrouiller", null);
            if (this.hasKey()) {
                var11 = null;
            } else {
                var11 = 16711680;
            }
            e.addActivate(var15, null, var11);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var i: tool.InventItem;
        var onlyName: String;
        var var33: String;
        var var32: String = "";
        var onlyName2: String;
        var var116: String;
        var onlyName3: String;
        var var126: String;
        var onlyName4: String;
        var var136: String;
        var onlyName5: String;
        var var147: String;
        var onlyName6: String;
        var var157: String;
        var onlyName7: String;
        var var167: String;
        var onlyName8: String;
        var var177: String;
        var onlyName9: String;
        var var187: String;
        var onlyName10: String;
        var var197: String;
        var onlyName11: String;
        var var207: String;
        var onlyName12: String;
        var var217: String;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var226: Float;
        var var238: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var onlyName13: String;
        var var283: String;
        var onlyName14: String;
        var var293: String;
        var onlyName15: String;
        var var303: String;
        var onlyName16: String;
        var var313: String;
        var onlyName17: String;
        var var324: String;
        var onlyName18: String;
        var var334: String;
        var onlyName19: String;
        var var344: String;
        var onlyName20: String;
        var var354: String;
        var onlyName21: String;
        var var364: String;
        var onlyName22: String;
        var var374: String;
        var onlyName23: String;
        var var384: String;
        var onlyName24: String;
        var var394: String;
        var kind2: tool.InventItemKind;
        var var85: Bool;
        var kind3: tool.InventItemKind;
        if (!this.hasKey()) {
            i = tool.InventItem.fromItem(this.door.keyKind, null);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            i = tool.InventItem.fromItem(this.door.keyKind, null);
            var langT: GetText = Lang.t;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(_):
                    onlyName = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var33 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var33 = "";
                    }
                    var32 = (onlyName : LocaleString).add(var33);
                case Active(_):
                    onlyName2 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var116 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var116 = "";
                    }
                    var32 = (onlyName2 : LocaleString).add(var116);
                case Talisman(_):
                    onlyName3 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var126 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var126 = "";
                    }
                    var32 = (onlyName3 : LocaleString).add(var126);
                case BagItem(_):
                    onlyName4 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var136 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var136 = "";
                    }
                    var32 = (onlyName4 : LocaleString).add(var136);
                case __D_Passive:
                    var32 = "";
                case Consumable(_):
                    onlyName5 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var147 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var147 = "";
                    }
                    var32 = (onlyName5 : LocaleString).add(var147);
                case PreciousLoot(_):
                    onlyName6 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var157 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var157 = "";
                    }
                    var32 = (onlyName6 : LocaleString).add(var157);
                case Meta(_):
                    onlyName7 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var167 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var167 = "";
                    }
                    var32 = (onlyName7 : LocaleString).add(var167);
                case Perk(_):
                    onlyName8 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var177 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var177 = "";
                    }
                    var32 = (onlyName8 : LocaleString).add(var177);
                case Skin(_):
                    onlyName9 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var187 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var187 = "";
                    }
                    var32 = (onlyName9 : LocaleString).add(var187);
                case Head(_):
                    onlyName10 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var197 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var197 = "";
                    }
                    var32 = (onlyName10 : LocaleString).add(var197);
                case Aspect(_):
                    onlyName11 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var207 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var207 = "";
                    }
                    var32 = (onlyName11 : LocaleString).add(var207);
                case BossRushStatueUnlock(_):
                    onlyName12 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var217 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var217 = "";
                    }
                    var32 = (onlyName12 : LocaleString).add(var217);
            }
            var var221: String = GetText.inlineL113(langT, "Clé requise : ::name::", { _name: var32 });
            if (by.life > 0 && !by.destroyed) {
                by.say(var221, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var226 = 0.0;
                    } else {
                        var226 = get2.frames;
                    }
                    var238 = Math.ffloor(var226 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                    get3 = byCd.fastCheck.get(226492416);
                    if (get3 == null || var238 >= get3.frames || !false) {
                        if (var238 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                byCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                byCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var238;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var238);
                                byCd.fastCheck.set(226492416, cdInst);
                                byCd.cdList.push(cdInst);
                            }
                        }
                    }
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        if (this.door._closed && this.hasKey()) {
            this.door.set_closed(false);
            this.door.locked = false;
            this.door.openWithAKick(by);
            i = tool.InventItem.fromItem(this.door.keyKind, null);
            var langT2: GetText = Lang.t;
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(_):
                    onlyName13 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var283 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var283 = "";
                    }
                    var32 = (onlyName13 : LocaleString).add(var283);
                case Active(_):
                    onlyName14 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var293 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var293 = "";
                    }
                    var32 = (onlyName14 : LocaleString).add(var293);
                case Talisman(_):
                    onlyName15 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var303 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var303 = "";
                    }
                    var32 = (onlyName15 : LocaleString).add(var303);
                case BagItem(_):
                    onlyName16 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var313 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var313 = "";
                    }
                    var32 = (onlyName16 : LocaleString).add(var313);
                case __D_Passive:
                    var32 = "";
                case Consumable(_):
                    onlyName17 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var324 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var324 = "";
                    }
                    var32 = (onlyName17 : LocaleString).add(var324);
                case PreciousLoot(_):
                    onlyName18 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var334 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var334 = "";
                    }
                    var32 = (onlyName18 : LocaleString).add(var334);
                case Meta(_):
                    onlyName19 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var344 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var344 = "";
                    }
                    var32 = (onlyName19 : LocaleString).add(var344);
                case Perk(_):
                    onlyName20 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var354 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var354 = "";
                    }
                    var32 = (onlyName20 : LocaleString).add(var354);
                case Skin(_):
                    onlyName21 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var364 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var364 = "";
                    }
                    var32 = (onlyName21 : LocaleString).add(var364);
                case Head(_):
                    onlyName22 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var374 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var374 = "";
                    }
                    var32 = (onlyName22 : LocaleString).add(var374);
                case Aspect(_):
                    onlyName23 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var384 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var384 = "";
                    }
                    var32 = (onlyName23 : LocaleString).add(var384);
                case BossRushStatueUnlock(_):
                    onlyName24 = i.getOnlyName(false);
                    if (i.hasLevels()) {
                        var394 = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        var394 = "";
                    }
                    var32 = (onlyName24 : LocaleString).add(var394);
            }
            var var398: String = var32;
            super.popText(GetText.inlineL113(langT2, "Ouvert avec : ::key:: !", { _key: var32 }), 16768768);
            this._level.game.hero.inventory.removeOne(this.door.keyKind);
            var var80: HUD = HUD.ME;
            var80.keyStock.removeChildren();
            for (var23 in var80.game.hero.inventory.items) {
                if (!var23.hasTag("Key")) {
                    kind2 = var23.kind;
                    switch (kind2) {
                        case Weapon(enumParam449):
                            var398 = enumParam449;
                        case Active(enumParam450):
                            var398 = enumParam450;
                        case Talisman(enumParam451):
                            var398 = enumParam451;
                        case BagItem(enumParam452):
                            var398 = enumParam452;
                        case __D_Passive:
                            var398 = null;
                        case Consumable(enumParam453):
                            var398 = enumParam453;
                        case PreciousLoot(enumParam454):
                            var398 = enumParam454;
                        case Meta(enumParam455):
                            var398 = enumParam455;
                        case Perk(enumParam456):
                            var398 = enumParam456;
                        case Skin(enumParam457):
                            var398 = enumParam457;
                        case Head(enumParam458):
                            var398 = enumParam458;
                        case Aspect(enumParam459):
                            var398 = enumParam459;
                        case BossRushStatueUnlock(enumParam460):
                            var398 = enumParam460;
                    }
                    var85 = var398 == "QuarterUp";
                } else {
                    var85 = true;
                }
                if (var85) {
                    kind3 = var23.kind;
                    switch (kind3) {
                        case Weapon(enumParam461):
                            var398 = enumParam461;
                        case Active(enumParam462):
                            var398 = enumParam462;
                        case Talisman(enumParam463):
                            var398 = enumParam463;
                        case BagItem(enumParam464):
                            var398 = enumParam464;
                        case __D_Passive:
                            var398 = null;
                        case Consumable(enumParam465):
                            var398 = enumParam465;
                        case PreciousLoot(enumParam466):
                            var398 = enumParam466;
                        case Meta(enumParam467):
                            var398 = enumParam467;
                        case Perk(enumParam468):
                            var398 = enumParam468;
                        case Skin(enumParam469):
                            var398 = enumParam469;
                        case Head(enumParam470):
                            var398 = enumParam470;
                        case Aspect(enumParam471):
                            var398 = enumParam471;
                        case BossRushStatueUnlock(enumParam472):
                            var398 = enumParam472;
                    }
                    Icon.createItemIcon(var398, var80.keyStock);
                }
            }
            HUD.ME.minimap.stopTracking(this.door);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.LockedDoorButton.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.door.LockedDoorButton.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.door);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("door");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.door.LockedDoor"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.LockedDoorButton.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.door = (cast __ctx.getRef(en.inter.door.LockedDoor, en.inter.door.LockedDoor.__clid) : en.inter.door.LockedDoor);
    }
}
