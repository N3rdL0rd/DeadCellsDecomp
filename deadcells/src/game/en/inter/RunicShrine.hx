// This file has been completely decompiled.
package en.inter;

import cine.TierItemFound;
import cine.TwitchUpItemFound;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Weapon;
import en.Active;

class RunicShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [29284, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var floatCpt: Float;
    @:s public var neededRunes: Int;
    @:s public var isSealed: Bool;
    public var icon: Icon;
    public var glowingCells: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, neededRunes: Int) {
        this.item = i;
        super(lvl, x, y);
        this.xr = 0.5;
        this.floatCpt = 0.0;
        this.hei = 72.0;
        this.radius = 24.0;
        super.disableAllPhysics();
        this.activationPriority = 1.0;
        this.neededRunes = neededRunes;
        var user: User = this.getUser();
        this.isSealed = user.br_numActivated() < neededRunes;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var k: String = (this.neededRunes > 3 ? "altarScroll4" : "altarScroll3");
        super.initSprite(Assets.gameElements, k, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        if (this.isSealed) {
            this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        }
        if (this.item != null && !this.isSealed) {
            this.icon = Icon.createItemIcon(this.item.getKindId(), null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_MAIN_BACK);
            if (this.isSealed) {
                this._level.lDisp.applyLayerConf(this.icon, "MainBackWalls");
            } else {
                super.createLight(this.getColor(), 2.5, cast 4, 0.6);
            }
        }
        this._level.scroller.over(this.spr);
        var hSprite: HSprite = Assets.gameElements.h_get((this.neededRunes > 3 ? "altarScrollCells4" : "altarScrollCells3"), 0, 0.5, 0.5, __dcNs, __dcNp);
        this.glowingCells = hSprite;
        this._level.scroller.addChildAt(this.glowingCells, this.curLayer);
        this.glowingCells.blendMode = h2d.BlendMode.Add;
        this.glowingCells.set_visible(!this.isSealed);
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
        if (this.item != null && !this.isSealed) {
            var minimap:MiniMap = HUD.ME.minimap;
            var kind:String;
            var tile:h2d.Tile;
            var text:String;
            switch (this.item.kind) {
                case Weapon(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Active(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Talisman(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case BagItem(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case __D_Passive:
                    tile = null;
                case Consumable(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case PreciousLoot(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Meta(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Perk(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Skin(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Head(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Aspect(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case BossRushStatueUnlock(k):
                    kind = k;
                    tile = Assets.getItem(k);
            }
            var item:tool.InventItem = this.item;
            var neutral = false;
            var suffix:String;
            switch (item.kind) {
                case Weapon(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Active(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Talisman(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case BagItem(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case __D_Passive:
                    kind = "";
                    text = "";
                case Consumable(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case PreciousLoot(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Meta(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Perk(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Skin(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Head(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Aspect(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case BossRushStatueUnlock(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
            }
            switch (this.item.kind) {
                case Weapon(k):
                    kind = k;
                case Active(k):
                    kind = k;
                case Talisman(k):
                    kind = k;
                case BagItem(k):
                    kind = k;
                case __D_Passive:
                    kind = null;
                case Consumable(k):
                    kind = k;
                case PreciousLoot(k):
                    kind = k;
                case Meta(k):
                    kind = k;
                case Perk(k):
                    kind = k;
                case Skin(k):
                    kind = k;
                case Head(k):
                    kind = k;
                case Aspect(k):
                    kind = k;
                case BossRushStatueUnlock(k):
                    kind = k;
            }
            minimap.track(this, null, null, null, null, tile, text, kind);
        }
    }

    public override function onFocus(): Void {
        var str: String;
        super.onFocus();
        if (this.item != null && !this.isSealed) {
            var e: Tooltip = super.createLargeTip(cast 20);
            var item: tool.InventItem = this.item;
            var neutral = false;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Active(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Talisman(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case BagItem(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case __D_Passive:
                    str = "";
                case Consumable(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case PreciousLoot(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Meta(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Perk(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Skin(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Head(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Aspect(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case BossRushStatueUnlock(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
            }
            e.title(str);
            e.text(this.item.getGameplayDesc(null), null, null);
            e.activate(Lang.t._("Prendre"), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.floatCpt += super.get_tmod();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            var x: Float = this.spr.x + 1.0;
            var y: Float = this.spr.y - 15.0 + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            icon2.x = x;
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
        if (this.item != null && !this.cd.hasSetS("fx", 0.06, false) && !this.isSealed) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0 + 2.0, (this.cy + this.yr) * 24.0 - 26.400000000000002 + 2.0, this.getColor());
        }
        var glowingCells: HSprite = this.glowingCells;
        glowingCells.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + (this.neededRunes > 3 ? 1 : 0);
        glowingCells.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - (this.neededRunes > 3 ? 41 : 43);
        var value: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.glowingCells.alpha = 0.8 + value;
    }

    public function breakIt(): Void {
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_scroll_breakglass, null, null, null);
        this.icon.set_visible(false);
        this.glowingCells.set_visible(false);
        if (HUD.ME != null && HUD.ME.minimap != null) {
            HUD.ME.minimap.stopTracking(this);
        }
        super.removeAllLights(false);
        this.item = null;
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
        if (this.glowingCells != null) {
            var glowingCells: HSprite = this.glowingCells;
            if (glowingCells != null && glowingCells.parent != null) {
                glowingCells.parent.removeChild(glowingCells);
            }
        }
        this.glowingCells = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
            var flag: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            if (this._level != null) {
                var levelMap: LevelMap = this.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = this.getLevelMap();
                    var cx2: Int = this.cx;
                    var belowCy: Int = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
            var flag2: Bool;
        if (flag) {
            if (by._level != null) {
                var levelMap4: LevelMap = by.getLevelMap();
                if (levelMap4 != null) {
                    var levelMap5: LevelMap = by.getLevelMap();
                    var byCx: Int = by.cx;
                    var belowByCy: Int = by.cy + 1;
                    var levelMap6: LevelMap;
                    var cx5: Int;
                    var cy4: Int;
                    if ((levelMap5.hasColl(byCx, belowByCy)) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            levelMap6 = by.getLevelMap();
                            cx5 = by.cx;
                            cy4 = by.cy;
                            flag2 = cx5 >= 0 && cx5 < levelMap6.wid && cy4 >= 0 && cy4 < levelMap6.hei && levelMap6.collisions[cx5 + cy4 * levelMap6.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
            var hasColl: Bool;
        if (flag2) {
            var flag3: Bool;
            flag3 = by.sightCheck(this);
            hasColl = flag3 || this.getLevelMap().hasColl(this.cx, this.cy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            return !this.isSealed;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var kindId: String;
        super.onActivate(by, lp);
        this.icon.set_visible(false);
        kindId = this.item.getKindId();
        var enumParam2: String = "QuarterUp";
        if (kindId == "QuarterUp") {
            if ((by.inventory.countItemKind("QuarterUp") : Int) % 4 == 3) {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            } else {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, (_arg) -> by.setAffectS(5, 0.3));
            }
        } else {
            enumParam2 = this.item.getKindId();
            var enumParam3: String = "TwitchAnyUp";
            if (enumParam2 == "TwitchAnyUp"
                || this.item.getKindId() == "TwitchBTUp"
                || this.item.getKindId() == "TwitchBSUp"
                || this.item.getKindId() == "TwitchTSUp") {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, (_arg) -> by.setAffectS(5, 0.3));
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
        if (this.glowingCells != null) {
            this.glowingCells.set_visible(this.item != null && !this.isSealed && this.isOnScreen && this.visible);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RunicShrine.__eclids;
    }
}
