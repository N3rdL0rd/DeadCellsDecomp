// This file has been completely decompiled.
package en.inter;

import cine.TierItemFound;
import cine.TierItemFoundScoring;
import cine.TwitchUpItemFound;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Weapon;
import en.Active;

class UpgradeShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [17614, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var floatCpt: Float;
    @:s public var landed: Bool = false;
    @:s public var dr: Float = 0.0;
    @:s public var rspd: Float;
    @:s public var dxAfterFloat: Null<Float>;
    @:s public var dyAfterFloat: Null<Float>;
    public var glows: Array<HSprite>;
    public var icon: Icon;
    @:s public var brokenId: String;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        var kindId: String;
        var brokenId: String;
        this.item = i;
        super(lvl, x, y);
        this.xr = 0.5;
        this.floatCpt = 0.0;
        this.hei = 72.0;
        this.radius = 24.0;
        super.disableAllPhysics();
        this.rspd = (0.04 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        this.activationPriority = 1.0;
        kindId = this.item.getKindId();
        if (kindId == null) {
            brokenId = "steleLowBroken";
        } else {
            brokenId = switch (kindId) {
                case "AllUp", "AnyUp": "steleBroken";
                default: "steleLowBroken";
            }
        }
        this.brokenId = brokenId;
    }

    public override function initGfx(): Void {
        var kindId: String;
        super.initGfx();
        var k: String;
        if (this.item == null) {
            k = this.brokenId;
        } else {
            kindId = this.item.getKindId();
            if (kindId == null) {
                k = "steleLow";
            } else {
                k = switch (kindId) {
                    case "AllUp", "AnyUp": "stele";
                    default: "steleLow";
                }
            }
        }
        super.initSprite(Assets.gameElements, k, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.glows = ([] : Array<HSprite>);
        var e: HSprite = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1);
        this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.35;
        var color2: Int = this.getColor();
        var eColor: h3d.Vector = e.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | color2;
        eColor.x = (color >> 16 & 255) / 255.0;
        eColor.y = (color >> 8 & 255) / 255.0;
        eColor.z = (color & 255) / 255.0;
        eColor.w = (color >>> 24) / 255.0;
        this.glows.push(e);
        var e1: HSprite = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1);
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_BACK);
        e1.blendMode = h2d.BlendMode.Add;
        e1.alpha = 0.35;
        color = this.getColor();
        var e1Color: h3d.Vector = e1.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color4: Int = Std.int(cast(value2, Float) * 255.0) << 24 | color;
        e1Color.x = (color4 >> 16 & 255) / 255.0;
        e1Color.y = (color4 >> 8 & 255) / 255.0;
        e1Color.z = (color4 & 255) / 255.0;
        e1Color.w = (color4 >>> 24) / 255.0;
        this.glows.push(e1);
        var e11: HSprite = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1);
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_BACK);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.35;
        color4 = this.getColor();
        e11.colorize(color4);
        this.glows.push(e11);
        e = Assets.gameElements.h_get("steleGlow", 0, 0.5, 1);
        this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.35;
        var color3: Int = this.getColor();
        e.colorize(color3);
        this.glows.push(e);
        if (this.item != null) {
            kindId = this.item.getKindId();
            this.icon = Icon.createItemIcon(kindId, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
            super.createLight(this.getColor(), 2.5, cast 4, 0.6);
        }
        this._level.scroller.over(this.spr);
    }

    public function getColor(): Int {
        var kindId: String;
        if (this.item == null) {
            return 2386126;
        }
        kindId = this.item.getKindId();
        if (kindId == null) {
            return 2386126;
        }
        switch (kindId) {
            case "AllUp", "AnyUp":
                return 15167512;
            case "BSUp":
                return 9553754;
            case "BTUp":
                return 13521802;
            case "BrutalityUp":
                return 14231096;
            case "SurvivalUp":
                return 11258166;
            case "TSUp":
                return 5990828;
            case "TacticUp":
                return 3500490;
            default:
                return 2386126;
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.item != null) {
            var minimap: MiniMap = HUD.ME.minimap;
            var onlyName: String;
            var item3: h2d.Tile;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var9):
                    onlyName = var9;
                    item3 = Assets.getItem(var9);
                case Active(var39):
                    onlyName = var39;
                    item3 = Assets.getItem(var39);
                case Talisman(var41):
                    onlyName = var41;
                    item3 = Assets.getItem(var41);
                case BagItem(var43):
                    onlyName = var43;
                    item3 = Assets.getItem(var43);
                case __D_Passive:
                    item3 = null;
                case Consumable(var46):
                    onlyName = var46;
                    item3 = Assets.getItem(var46);
                case PreciousLoot(var48):
                    onlyName = var48;
                    item3 = Assets.getItem(var48);
                case Meta(var50):
                    onlyName = var50;
                    item3 = Assets.getItem(var50);
                case Perk(var52):
                    onlyName = var52;
                    item3 = Assets.getItem(var52);
                case Skin(var54):
                    onlyName = var54;
                    item3 = Assets.getItem(var54);
                case Head(var56):
                    onlyName = var56;
                    item3 = Assets.getItem(var56);
                case Aspect(var58):
                    onlyName = var58;
                    item3 = Assets.getItem(var58);
                case BossRushStatueUnlock(var60):
                    onlyName = var60;
                    item3 = Assets.getItem(var60);
            }
            var item: tool.InventItem = this.item;
            var kind: tool.InventItemKind = item.kind;
            var str: String;
            switch (kind) {
                case Weapon(_):
                    onlyName = item.getOnlyName(false);
                    var str2: String;
                    if (item.hasLevels()) {
                        str2 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str = (onlyName : LocaleString).add(str2);
                case Active(_):
                    onlyName = item.getOnlyName(false);
                    var str3: String;
                    if (item.hasLevels()) {
                        str3 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str3 = "";
                    }
                    str = (onlyName : LocaleString).add(str3);
                case Talisman(_):
                    onlyName = item.getOnlyName(false);
                    var str4: String;
                    if (item.hasLevels()) {
                        str4 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str4 = "";
                    }
                    str = (onlyName : LocaleString).add(str4);
                case BagItem(_):
                    onlyName = item.getOnlyName(false);
                    var str5: String;
                    if (item.hasLevels()) {
                        str5 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str5 = "";
                    }
                    str = (onlyName : LocaleString).add(str5);
                case __D_Passive:
                    onlyName = "";
                    str = "";
                case Consumable(_):
                    onlyName = item.getOnlyName(false);
                    var str6: String;
                    if (item.hasLevels()) {
                        str6 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str6 = "";
                    }
                    str = (onlyName : LocaleString).add(str6);
                case PreciousLoot(_):
                    onlyName = item.getOnlyName(false);
                    var str7: String;
                    if (item.hasLevels()) {
                        str7 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str7 = "";
                    }
                    str = (onlyName : LocaleString).add(str7);
                case Meta(_):
                    onlyName = item.getOnlyName(false);
                    var str8: String;
                    if (item.hasLevels()) {
                        str8 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str8 = "";
                    }
                    str = (onlyName : LocaleString).add(str8);
                case Perk(_):
                    onlyName = item.getOnlyName(false);
                    var str9: String;
                    if (item.hasLevels()) {
                        str9 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str9 = "";
                    }
                    str = (onlyName : LocaleString).add(str9);
                case Skin(_):
                    onlyName = item.getOnlyName(false);
                    var str10: String;
                    if (item.hasLevels()) {
                        str10 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str10 = "";
                    }
                    str = (onlyName : LocaleString).add(str10);
                case Head(_):
                    onlyName = item.getOnlyName(false);
                    var str11: String;
                    if (item.hasLevels()) {
                        str11 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str11 = "";
                    }
                    str = (onlyName : LocaleString).add(str11);
                case Aspect(_):
                    onlyName = item.getOnlyName(false);
                    var str12: String;
                    if (item.hasLevels()) {
                        str12 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str12 = "";
                    }
                    str = (onlyName : LocaleString).add(str12);
                case BossRushStatueUnlock(_):
                    onlyName = item.getOnlyName(false);
                    var str13: String;
                    if (item.hasLevels()) {
                        str13 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str13 = "";
                    }
                    str = (onlyName : LocaleString).add(str13);
            }
            onlyName = this.item.getKindId();
            minimap.track(this, null, null, null, null, item3, str, onlyName);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.item != null) {
            var e: Tooltip = super.createLargeTip(cast 20);
            var item: tool.InventItem = this.item;
            var onlyName: String;
            var str: String;
            var str2: String;
            switch (item.kind) {
                case Weapon(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Active(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Talisman(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case BagItem(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case __D_Passive:
                    str2 = "";
                case Consumable(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case PreciousLoot(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Meta(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Perk(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Skin(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Head(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Aspect(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case BossRushStatueUnlock(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
            }
            e.title(str2);
            e.text(this.item.getGameplayDesc(null), null, null);
            e.activate(Lang.t._("Prendre"), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.floatCpt += super.get_tmod();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            var sprX: Float = this.spr.x;
            var y: Float = this.spr.y - 27.0 + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            icon2.x = sprX;
            icon2.y = y;
            var icon3: Icon = this.icon;
            icon3.scaleX = this.spr.scaleX;
            var icon4: Icon = this.icon;
            icon4.scaleY = this.spr.scaleY;
            var icon5: Icon = this.icon;
            var rotation: Float = this.icon.rotation;
            while (rotation < -3.141592653589793) {
                rotation += 6.283185307179586;
            }
            while (rotation > 3.141592653589793) {
                rotation -= 6.283185307179586;
            }
            icon5.rotation = rotation;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            var e: HSprite = this.glows[i];
            if (this.item != null) {
                var scaleX: Float = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.04);
                e.scaleX = scaleX;
                var scaleY: Float = 0.8 + 0.3 * Math.sin(0.5 + 3.14 * i / this.glows.length + pr.Game.ME.ftime * 0.04);
                e.scaleY = scaleY;
            } else {
                e.scaleX *= 0.96;
                e.scaleY *= 0.94;
            }
            e.x = (this.cx + this.xr) * 24.0;
            e.y = (this.cy + this.yr) * 24.0 - 23.0;
        }
        if (this.item != null && !this.cd.hasSetS("fx", 0.06, false)) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 40.8, this.getColor());
        }
    }

    public function breakIt(): Void {
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_scroll_breakglass, null, null, null);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.icon.set_visible(false);
        if (HUD.ME != null && HUD.ME.minimap != null) {
            HUD.ME.minimap.stopTracking(this);
        }
        super.removeAllLights(false);
        this.item = null;
        this.spr.set(null, this.brokenId);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        this.icon = null;
        for (e in this.glows) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.glows = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var levelMap8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var levelMap22: LevelMap;
        var collision: Int;
        var flag: Bool = super.canBeActivated(by) && this.item != null && this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, (this.cy + 1)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var levelMap4: LevelMap = this.getLevelMap(); var cx: Int = this.cx; var cy: Int = this.cy; cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[cx + cy * levelMap4.wid] & 512 != 0; }));
        var flag2: Bool = flag && by._level != null && by.getLevelMap() != null && (by.getLevelMap().hasColl(by.cx, (by.cy + 1)) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0 || !by.ignoreSlopes && Math.abs(by.dy) < 0.1 && ({ var levelMap8: LevelMap = by.getLevelMap(); var cx2: Int = by.cx; var cy2: Int = by.cy; cx2 >= 0 && cx2 < levelMap8.wid && cy2 >= 0 && cy2 < levelMap8.hei && levelMap8.collisions[cx2 + cy2 * levelMap8.wid] & 512 != 0; }));
        if (flag2) {
            var flag3: Bool;
            flag3 = by.sightCheck(this);
        if (!flag3) {
            levelMap22 = this.getLevelMap();
        } else {
            return true;
        }
        var cx4: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx4 >= 0 && cx4 < levelMap22.wid && cy3 >= 0 && cy3 < levelMap22.hei) {
            collision = levelMap22.collisions[cx4 + cy3 * levelMap22.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
            }
        return false;
}

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var kindId: String;
        super.onActivate(by, lp);
        if (this._level.game.isScoring()) {
            new TierItemFoundScoring(by, this, this.item, this.icon.x, this.icon.y, null);
        } else {
            kindId = this.item.getKindId();
            var enumParam2: String = "TwitchAnyUp";
            if (kindId == "TwitchAnyUp"
                || this.item.getKindId() == "TwitchBTUp"
                || this.item.getKindId() == "TwitchBSUp"
                || this.item.getKindId() == "TwitchTSUp") {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            } else {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(this.item != null && this.isOnScreen && this.visible);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.UpgradeShrine.__eclids;
    }
}
