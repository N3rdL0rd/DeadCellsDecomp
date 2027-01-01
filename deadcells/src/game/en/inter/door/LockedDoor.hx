// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.HUD;
import level.LevelDisp;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import ui.icon.Icon;
import tool.Weapon;
import en.Active;

class LockedDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [13827, 30924, 47977, 38538];

    @:s public var keyKind: String;
    @:s public var unlockId: String;

    public function new(lvl: pr.Level, cx: Int, cy: Int, key: String, customId: String) {
        super(lvl, cx, cy);
        this.hei = 96.0;
        this.radius = 24.0;
        var dir: Int = (this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.keyKind = "GenericKey";
        this.autoClose = false;
        (new en.inter.door.LockedDoor.LockedDoorButton(this._level, cx - 1, cy - 1, this)).init();
        (new en.inter.door.LockedDoor.LockedDoorButton(this._level, cx + 1, cy - 1, this)).init();
        super.set_closed(true);
        this.locked = true;
        if (key != null) {
            this.keyKind = key;
        }
        if (customId == "opened") {
            super.set_closed(false);
        } else {
            if (customId != null && customId.length > 0 && StringTools.startsWith(customId, "unlockId-")) {
                this.unlockId = customId.substring("unlockId-".length, null);
                var userStory: tool.StoryManager;
                userStory = this._level.game.user.story;
                var str: String;
                str = "unlockKeyDoors-" + this.unlockId;
                var counter: Null<Int> = (userStory.counters.exists(str) ? userStory.counters.get(str) : 0);
                if (counter == 1) {
                    super.set_closed(false);
                }
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = hxd.Res.sfx.inter.door_iron1;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.keyKind == "DistilleryKey") {
            super.initDoorSkin("keyDoorDistillery", "keyDoorSideDistillery", "hingeBigDoors", null, null, null);
        } else {
            super.initDoorSkin("keyDoor", "keyDoorSide", "hingeBigDoors", null, null, null);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.locked) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (!levelMap.hasMarker("NoMinimap", this.cx, this.cy)) {
                HUD.ME.minimap.track(this, 16711680, "minimapLockDoor", null, null, null, null, null);
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this._closed && this.locked && !this.cd.hasSetF("shine", 1.6 * this.cd.baseFps, false)) {
            this._level.fx.doorShine(this, 3342335, 0.8, 1.0);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.LockedDoor.__eclids;
    }
}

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
        var color: Int = n | Std.int(clamp3 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerAmbientLight.y;
        var clamp4: Float = clamp(y2);
        var n3: Int = color | Std.int(clamp4 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerAmbientLight.z;
        var clamp5: Float = clamp(z2);
        var n4: Int = n3 | Std.int(clamp5 * 255.0 + 0.499) & 16777215;
        var scrollerFogColor: h3d.Vector = lDisp.level.scroller.fogColor;
        var w3: Float = scrollerFogColor.w;
        var clamp6: Float = clamp(w3);
        var n5: Int = Std.int(clamp6 * 255.0 + 0.499) << 24;
        var x3: Float = scrollerFogColor.x;
        var clamp7: Float = clamp(x3);
        var color2: Int = n5 | Std.int(clamp7 * 255.0 + 0.499) << 16;
        var y3: Float = scrollerFogColor.y;
        var clamp8: Float = clamp(y3);
        var n7: Int = color2 | Std.int(clamp8 * 255.0 + 0.499) << 8;
        var z3: Float = scrollerFogColor.z;
        var clamp9: Float = clamp(z3);
        var n8: Int = n7 | Std.int(clamp9 * 255.0 + 0.499) & 16777215;
        var enumIndex: Int = Type.enumIndex(Type.typeof(n4));
        var n9: Int;
        switch (enumIndex) {
            case 1:
                var red: Float = ((n4 >>> 16 : UInt));
                var mixedRed: Float = red + ((((n8 >>> 16 : UInt))) - red) * 0.5;
                var green: Float = ((n4 >>> 8 & 255 : UInt));
                var mixedGreen: Float = green + ((((n8 >>> 8 & 255 : UInt))) - green) * 0.5;
                var value5: Float = (n4 & 255 : UInt);
                var value6: Float = value5 + (((n8 & 255 : UInt)) - value5) * 0.5;
                n9 = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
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
        var red: Float = ((n9 >>> 16) : UInt);
        var mixedRed: Float = red + ((((0 : UInt) >>> 16) : UInt) - red) * 0.6;
        var green: Float = ((n9 >>> 8 & 255) : UInt);
        var mixedGreen: Float = green + ((((0 : UInt) >>> 8 & 255) : UInt) - green) * 0.6;
        var value11: Float = ((n9 & 255) : UInt);
        var value12: Float = value11 + ((((0 : UInt) & 255) : UInt) - value11) * 0.6;
        super.colorize(Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))), 0.5);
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
            super.createLightTip(null).addActivate(Lang.t.get("Déverrouiller",null), null, this.hasKey() ? null : 16711680);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var frames: Float;
        var flag: Bool;
        var i: tool.InventItem;
        if (!this.hasKey()) {
            i = tool.InventItem.fromItem(this.door.keyKind, null);
            this._level.lAudio.playEventAt(hxd.Res.sfx.inter.door_lock1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
            var text: String = langT.get("Clé requise : ::name::",{ _name: rtResult917 });
            if (by.life > 0 && !by.destroyed) {
                by.say(text, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    frames = by.cd.getF("keepSaying");
                    byCd.setF("keepSaying", frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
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
            super.popText(langT2.get("Ouvert avec : ::key:: !",{ _key: rtResult2 }), 16768768);
            this._level.game.hero.inventory.removeOne(this.door.keyKind);
            var me: HUD = HUD.ME;
            me.keyStock.removeChildren();
            for (item in me.game.hero.inventory.items) {
                if (!item.hasTag("Key")) {
                    flag = item.getKindId() == "QuarterUp";
                } else {
                    flag = true;
                }
                if (flag) {
                    Icon.createItemIcon(item.getKindId(), me.keyStock);
                }
            }
            HUD.ME.minimap.stopTracking(this.door);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.LockedDoor.LockedDoorButton.__eclids;
    }
}
