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
        super.setAffectS(31, 99999.0);
        this.door = door;
    }

    public override function initGfx(): Void {
        super.initGfx();
        inline function clamp(f: Float): Float {
            var min: Float = 0.0;
            var max: Float = 1.0;
            return f < min ? min : (f > max ? max : f);
        }
        super.initSprite(Assets.common, "lock", 0.5, 1.0, Const.DP_ROOM_WALLS, null, null, null);
        this._level.lDisp.applyLayerConf(this.spr, "MainProps", true);
        var lDisp2: LevelDisp = this._level.lDisp;
        var scrollerAmbientLight: h3d.Vector = lDisp2.level.scroller.ambientLight;
        var w2: Float = scrollerAmbientLight.w;
        var var25: Float = clamp(w2);
        var var90: Int = Std.int(var25 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerAmbientLight.x;
        var var30: Float = clamp(x2);
        var var96: Int = var90 | Std.int(var30 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerAmbientLight.y;
        var var36: Float = clamp(y2);
        var var103: Int = var96 | Std.int(var36 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerAmbientLight.z;
        var var41: Float = clamp(z2);
        var var111: Int = var103 | Std.int(var41 * 255.0 + 0.499) & 16777215;
        var scrollerFogColor: h3d.Vector = lDisp2.level.scroller.fogColor;
        var w3: Float = scrollerFogColor.w;
        var var45: Float = clamp(w3);
        var var119: Int = Std.int(var45 * 255.0 + 0.499) << 24;
        var x3: Float = scrollerFogColor.x;
        var var50: Float = clamp(x3);
        var var125: Int = var119 | Std.int(var50 * 255.0 + 0.499) << 16;
        var y3: Float = scrollerFogColor.y;
        var var56: Float = clamp(y3);
        var var132: Int = var125 | Std.int(var56 * 255.0 + 0.499) << 8;
        var z3: Float = scrollerFogColor.z;
        var var61: Float = clamp(z3);
        var var140: Int = var132 | Std.int(var61 * 255.0 + 0.499) & 16777215;
        var var141: Int = Type.enumIndex(Type.typeof(var111));
        var var189: Int;
        switch (var141) {
            case 1:
                var var143: Float = ((var111 >>> 16 : UInt));
                var var68: Float = var143 + ((((var140 >>> 16 : UInt))) - var143) * 0.5;
                var var152: Float = ((var111 >>> 8 & 255 : UInt));
                var var159: Float = var152 + ((((var140 >>> 8 & 255 : UInt))) - var152) * 0.5;
                var var162: Float = (var111 & 255 : UInt);
                var var167: Float = var162 + (((var140 & 255 : UInt)) - var162) * 0.5;
                var189 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0))) << 16 | Std.int((var159 > 0.0 ? var159 + 0.5 : (var159 < 0.0 ? var159 - 0.5 : 0.0))) << 8 | Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0)));
            case 4:
                var var77: { var b: Int; var g: Int; var r: Int; } = cast var111;
                var var78: { var b: Int; var g: Int; var r: Int; } = cast var140;
                var var192: Float = clamp(0.5);
                var var194: Float = var192;
                var var202: Int = Std.int(var77.r + (var78.r - var77.r) * var192);
                var var211: Int = Std.int(var77.g + (var78.g - var77.g) * var192);
                var189 = cast({ r: var202, g: var211, b: Std.int(var77.b + (var78.b - var77.b) * var192) }, Int);
            default:
                throw "error";
        }
        var var223: Float = ((var189 >>> 16) : UInt);
        var var231: Float = var223 + ((((0 : UInt) >>> 16) : UInt) - var223) * 0.6;
        var var236: Float = ((var189 >>> 8 & 255) : UInt);
        var var246: Float = var236 + ((((0 : UInt) >>> 8 & 255) : UInt) - var236) * 0.6;
        var var249: Float = ((var189 & 255) : UInt);
        var var257: Float = var249 + ((((0 : UInt) & 255) : UInt) - var249) * 0.6;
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
        super.onFocus();
        if (this.door._closed && this.door.locked) {
            super.createLightTip(null).addActivate(GetText.inlineL113(Lang.t, "Déverrouiller", null), null, this.hasKey() ? null : 16711680);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {

        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var226: Float;
        var kind2: tool.InventItemKind;
        var var85: Bool;
        var kind3: tool.InventItemKind;
        var i: tool.InventItem;
        if (!this.hasKey()) {
            i = tool.InventItem.fromItem(this.door.keyKind, null);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_lock1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            i = tool.InventItem.fromItem(this.door.keyKind, null);
            var langT: GetText = Lang.t;
            var rtNeutral2015: Bool = false;
            var iKind: tool.InventItemKind = i.kind;
            var rtResult917: String;
            switch (iKind) {
                case Weapon(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult917 = "";
                case Consumable(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = i.getOnlyName(rtNeutral2015);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult917 = (rtName : LocaleString).add(rtSuffix);
            }
            var var221: String = GetText.inlineL113(langT, "Clé requise : ::name::", { _name: rtResult917 });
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
                    byCd._setF(226492416, var226 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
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
            var rtNeutral7166: Bool = false;
            var iKind2: tool.InventItemKind = i.kind;
            var rtResult6652: String;
            switch (iKind2) {
                case Weapon(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    rtResult6652 = "";
                case Consumable(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = i.getOnlyName(rtNeutral7166);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    rtResult6652 = (rtName : LocaleString).add(rtSuffix);
            }
            var var398: String = rtResult6652;
            var var32 = rtResult6652;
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
