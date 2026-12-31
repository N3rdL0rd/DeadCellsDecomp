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

    @:s public var door: en.inter.door.LockedDoor;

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
        var lDisp: LevelDisp = this._level.lDisp;
        var scrollerAmbientLight: h3d.Vector = lDisp.level.scroller.ambientLight;
        var w2: Float = scrollerAmbientLight.w;
        var clamp2: Float = clamp(w2);
        var n: Int = Std.int(clamp2 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerAmbientLight.x;
        var clamp3: Float = clamp(x2);
        var n2: Int = n | Std.int(clamp3 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerAmbientLight.y;
        var clamp4: Float = clamp(y2);
        var n3: Int = n2 | Std.int(clamp4 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerAmbientLight.z;
        var clamp5: Float = clamp(z2);
        var n4: Int = n3 | Std.int(clamp5 * 255.0 + 0.499) & 16777215;
        var scrollerFogColor: h3d.Vector = lDisp.level.scroller.fogColor;
        var w3: Float = scrollerFogColor.w;
        var clamp6: Float = clamp(w3);
        var n5: Int = Std.int(clamp6 * 255.0 + 0.499) << 24;
        var x3: Float = scrollerFogColor.x;
        var clamp7: Float = clamp(x3);
        var n6: Int = n5 | Std.int(clamp7 * 255.0 + 0.499) << 16;
        var y3: Float = scrollerFogColor.y;
        var clamp8: Float = clamp(y3);
        var n7: Int = n6 | Std.int(clamp8 * 255.0 + 0.499) << 8;
        var z3: Float = scrollerFogColor.z;
        var clamp9: Float = clamp(z3);
        var n8: Int = n7 | Std.int(clamp9 * 255.0 + 0.499) & 16777215;
        var enumIndex: Int = Type.enumIndex(Type.typeof(n4));
        var n9: Int;
        switch (enumIndex) {
            case 1:
                var value: Float = ((n4 >>> 16 : UInt));
                var value2: Float = value + ((((n8 >>> 16 : UInt))) - value) * 0.5;
                var value3: Float = ((n4 >>> 8 & 255 : UInt));
                var value4: Float = value3 + ((((n8 >>> 8 & 255 : UInt))) - value3) * 0.5;
                var value5: Float = (n4 & 255 : UInt);
                var value6: Float = value5 + (((n8 & 255 : UInt)) - value5) * 0.5;
                n9 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) << 16 | Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) << 8 | Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
            case 4:
                var info: { var b: Int; var g: Int; var r: Int; } = cast n4;
                var info2: { var b: Int; var g: Int; var r: Int; } = cast n8;
                var clamp10: Float = clamp(0.5);
                var clamp11: Float = clamp10;
                var n10: Int = Std.int(info.r + (info2.r - info.r) * clamp10);
                var n11: Int = Std.int(info.g + (info2.g - info.g) * clamp10);
                n9 = cast({ r: n10, g: n11, b: Std.int(info.b + (info2.b - info.b) * clamp10) }, Int);
            default:
                throw "error";
        }
        var value7: Float = ((n9 >>> 16) : UInt);
        var value8: Float = value7 + ((((0 : UInt) >>> 16) : UInt) - value7) * 0.6;
        var value9: Float = ((n9 >>> 8 & 255) : UInt);
        var value10: Float = value9 + ((((0 : UInt) >>> 8 & 255) : UInt) - value9) * 0.6;
        var value11: Float = ((n9 & 255) : UInt);
        var value12: Float = value11 + ((((0 : UInt) & 255) : UInt) - value11) * 0.6;
        super.colorize(Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) << 16 | Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) << 8 | Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))), 0.5);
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
        var get2: tool.Cooldown.ToolCdInst;
        var frames: Float;
        var kind2: tool.InventItemKind;
        var flag: Bool;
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
            var inlineL113: String = GetText.inlineL113(langT, "Clé requise : ::name::", { _name: rtResult917 });
            if (by.life > 0 && !by.destroyed) {
                by.say(inlineL113, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        frames = 0.0;
                    } else {
                        frames = get2.frames;
                    }
                    byCd._setF(226492416, frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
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
            var rtResult: String = rtResult6652;
            var rtResult2 = rtResult6652;
            super.popText(GetText.inlineL113(langT2, "Ouvert avec : ::key:: !", { _key: rtResult2 }), 16768768);
            this._level.game.hero.inventory.removeOne(this.door.keyKind);
            var me: HUD = HUD.ME;
            me.keyStock.removeChildren();
            for (item in me.game.hero.inventory.items) {
                if (!item.hasTag("Key")) {
                    kind2 = item.kind;
                    switch (kind2) {
                        case Weapon(enumParam449):
                            rtResult = enumParam449;
                        case Active(enumParam450):
                            rtResult = enumParam450;
                        case Talisman(enumParam451):
                            rtResult = enumParam451;
                        case BagItem(enumParam452):
                            rtResult = enumParam452;
                        case __D_Passive:
                            rtResult = null;
                        case Consumable(enumParam453):
                            rtResult = enumParam453;
                        case PreciousLoot(enumParam454):
                            rtResult = enumParam454;
                        case Meta(enumParam455):
                            rtResult = enumParam455;
                        case Perk(enumParam456):
                            rtResult = enumParam456;
                        case Skin(enumParam457):
                            rtResult = enumParam457;
                        case Head(enumParam458):
                            rtResult = enumParam458;
                        case Aspect(enumParam459):
                            rtResult = enumParam459;
                        case BossRushStatueUnlock(enumParam460):
                            rtResult = enumParam460;
                    }
                    flag = rtResult == "QuarterUp";
                } else {
                    flag = true;
                }
                if (flag) {
                    kind3 = item.kind;
                    switch (kind3) {
                        case Weapon(enumParam461):
                            rtResult = enumParam461;
                        case Active(enumParam462):
                            rtResult = enumParam462;
                        case Talisman(enumParam463):
                            rtResult = enumParam463;
                        case BagItem(enumParam464):
                            rtResult = enumParam464;
                        case __D_Passive:
                            rtResult = null;
                        case Consumable(enumParam465):
                            rtResult = enumParam465;
                        case PreciousLoot(enumParam466):
                            rtResult = enumParam466;
                        case Meta(enumParam467):
                            rtResult = enumParam467;
                        case Perk(enumParam468):
                            rtResult = enumParam468;
                        case Skin(enumParam469):
                            rtResult = enumParam469;
                        case Head(enumParam470):
                            rtResult = enumParam470;
                        case Aspect(enumParam471):
                            rtResult = enumParam471;
                        case BossRushStatueUnlock(enumParam472):
                            rtResult = enumParam472;
                    }
                    Icon.createItemIcon(rtResult, me.keyStock);
                }
            }
            HUD.ME.minimap.stopTracking(this.door);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.LockedDoorButton.__eclids;
    }
}
