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
import tool.Cooldown.Weapon;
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
        var user: User = (this._level == null ? null : this._level.game.user);
        this.isSealed = user.br_numActivated() < neededRunes;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var enumParam: String;
        super.initGfx();
        var k: String = (this.neededRunes > 3 ? "altarScroll4" : "altarScroll3");
        super.initSprite(Assets.gameElements, k, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        if (this.isSealed) {
            this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        }
        if (this.item != null && !this.isSealed) {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam103):
                    enumParam = enumParam103;
                case Active(enumParam104):
                    enumParam = enumParam104;
                case Talisman(enumParam105):
                    enumParam = enumParam105;
                case BagItem(enumParam106):
                    enumParam = enumParam106;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam107):
                    enumParam = enumParam107;
                case PreciousLoot(enumParam108):
                    enumParam = enumParam108;
                case Meta(enumParam109):
                    enumParam = enumParam109;
                case Perk(enumParam110):
                    enumParam = enumParam110;
                case Skin(enumParam111):
                    enumParam = enumParam111;
                case Head(enumParam112):
                    enumParam = enumParam112;
                case Aspect(enumParam113):
                    enumParam = enumParam113;
                case BossRushStatueUnlock(enumParam114):
                    enumParam = enumParam114;
            }
            this.icon = Icon.createItemIcon(enumParam, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_MAIN_BACK);
            if (this.isSealed) {
                this._level.lDisp.applyLayerConf(this.icon, "MainBackWalls");
            } else {
                super.createLight(this.getColor(), 2.5, cast 4, 0.6);
            }
        }
        this._level.scroller.over(this.spr);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (this.neededRunes > 3 ? "altarScrollCells4" : "altarScrollCells3"), n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glowingCells = hSprite;
        this._level.scroller.addChildAt(this.glowingCells, this.curLayer);
        this.glowingCells.blendMode = h2d.BlendMode.Add;
        this.glowingCells.set_visible(!this.isSealed);
    }

    public function getColor(): Int {
        var enumParam: String;
        if (this.item == null) {
            return 2386126;
        }
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam32):
                enumParam = enumParam32;
            case Active(enumParam33):
                enumParam = enumParam33;
            case Talisman(enumParam34):
                enumParam = enumParam34;
            case BagItem(enumParam35):
                enumParam = enumParam35;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam36):
                enumParam = enumParam36;
            case PreciousLoot(enumParam37):
                enumParam = enumParam37;
            case Meta(enumParam38):
                enumParam = enumParam38;
            case Perk(enumParam39):
                enumParam = enumParam39;
            case Skin(enumParam40):
                enumParam = enumParam40;
            case Head(enumParam41):
                enumParam = enumParam41;
            case Aspect(enumParam42):
                enumParam = enumParam42;
            case BossRushStatueUnlock(enumParam43):
                enumParam = enumParam43;
        }
        if (enumParam == null) {
            return 2386126;
        }
        switch (enumParam) {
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
            e.activate(GetText.inlineL113(Lang.t, "Prendre", null), null, null);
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
        if (this.item != null && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false) && !this.isSealed) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0 + 2.0, (this.cy + this.yr) * 24.0 - 26.400000000000002 + 2.0, this.getColor());
        }
        var glowingCells: HSprite = this.glowingCells;
        glowingCells.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + (this.neededRunes > 3 ? 1 : 0);
        glowingCells.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - (this.neededRunes > 3 ? 41 : 43);
        var value: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.glowingCells.alpha = 0.8 + value;
    }

    public function breakIt(): Void {
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_scroll_breakglass.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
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
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap4 != null) {
                    var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var n2: Int;
                    n2 = by.cy + 1;
                    var levelMap6: LevelMap;
                    var cx5: Int;
                    var cy4: Int;
                    if ((levelMap5.hasColl(byCx, n2)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = by._level.map;
                            }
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
            var hasColl2: Bool;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap7: LevelMap = (by._level == null ? null : by._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl2 = levelMap7.hasColl(cx3, cy2);
            } else {
                hasColl2 = false;
            }
            var flag3: Bool;
            if (hasColl2) {
                flag3 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var n3: Int;
                n3 = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var n5: Int;
                n5 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n6: Int;
                n6 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var n10: Int;
                    n10 = n6;
                    var levelMap9: LevelMap = (by._level == null ? null : by._level.map);
                    var levelMap10: LevelMap;
                    var flag4: Bool;
                    if (!(n3 >= 0 && n3 < levelMap9.wid && n4 >= 0 && n4 < levelMap9.hei) || levelMap9.hasColl(n3, n4) && levelMap9.collisions[n3 + n4 * levelMap9.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (by._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = by._level.map;
                            }
                            if (n3 >= 0 && n3 < levelMap10.wid && n4 >= 0 && n4 < levelMap10.hei) {
                                if (levelMap10.collisions[n3 + n4 * levelMap10.wid] & 8 != 0) {
                                    if (levelMap10.hasColl(n3, n4 + 1)) {
                                        var rtIndex = n4 - 1;
                                        flag4 = n3 >= 0 && n3 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n3 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap11: LevelMap = (by._level == null ? null : by._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var n11: Int;
                        n11 = n3 + n4 * levelMap11.wid;
                        if (n11 >= levelMap11.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap11.fastSpots[n11];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap12: LevelMap = (by._level == null ? null : by._level.map);
                        var levelMap8: LevelMap;
                        var flag7: Bool;
                        if (!(n5 >= 0 && n5 < levelMap12.wid && n6 >= 0 && n6 < levelMap12.hei) || levelMap12.hasColl(n5, n6) && levelMap12.collisions[n5 + n6 * levelMap12.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (by._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = by._level.map;
                                }
                                if (n5 >= 0 && n5 < levelMap8.wid && n6 >= 0 && n6 < levelMap8.hei) {
                                    if (levelMap8.collisions[n5 + n6 * levelMap8.wid] & 8 != 0) {
                                        if (levelMap8.hasColl(n5, n6 + 1)) {
                                            var rtIndex = n6 - 1;
                                            flag7 = n5 >= 0 && n5 < levelMap8.wid && rtIndex >= 0 && rtIndex < levelMap8.hei && levelMap8.collisions[n5 + (rtIndex) * levelMap8.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap13: LevelMap = (by._level == null ? null : by._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var n12: Int;
                            n12 = n5 + n6 * levelMap13.wid;
                            if (n12 >= levelMap13.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap13.fastSpots[n12];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var n13: Int;
                        n13 = n6 - n4;
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = (n13 < 0 ? -n13 : n13);
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var flag9: Bool;
                        flag9 = n15 > n16;
                        if (flag9) {
                            n7 = n4;
                            n8 = n3;
                            n9 = n6;
                            n10 = n5;
                        }
                        if (n9 < n7) {
                            var n17: Int;
                            n17 = n7;
                            n7 = n9;
                            n9 = n17;
                            var n18: Int;
                            n18 = n8;
                            n8 = n10;
                            n10 = n18;
                        }
                        var n19: Int;
                        n19 = n9 - n7;
                        var n20: Int;
                        n20 = n10 - n8;
                        var n21: Int;
                        var n22: Int = (n20 < 0 ? -n20 : n20);
                        n21 = Math.floor(n22);
                        var n23: Int;
                        n23 = Math.floor(n19 / 2.0);
                        var n24: Int;
                        n24 = n8;
                        var n25: Int;
                        n25 = (n8 < n10 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            var n26: Int;
                            for (i in n7...(n9 + 1)) {
                                var levelMap14: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap15: LevelMap;
                                var flag11: Bool;
                                if (!(n24 >= 0 && n24 < levelMap14.wid && i >= 0 && i < levelMap14.hei) || (n24 >= 0 && n24 < levelMap14.wid && i >= 0 && i < levelMap14.hei ? levelMap14.collisions[n24 + i * levelMap14.wid] & 1 != 0 : true) && levelMap14.collisions[n24 + i * levelMap14.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap15 = null;
                                        } else {
                                            levelMap15 = rtOwner._level.map;
                                        }
                                        if (n24 >= 0 && n24 < levelMap15.wid && i >= 0 && i < levelMap15.hei) {
                                            if (levelMap15.collisions[n24 + i * levelMap15.wid] & 8 != 0) {
                                                if (levelMap15.hasColl(n24, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag11 = n24 >= 0 && n24 < levelMap15.wid && rtIndex >= 0 && rtIndex < levelMap15.hei && levelMap15.collisions[n24 + (rtIndex) * levelMap15.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap16: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var n27: Int;
                                    n27 = n24 + i * levelMap16.wid;
                                    if (n27 >= levelMap16.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap16.fastSpots[n27];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                var n28: Int;
                                n28 = n23 - n21;
                                n23 = n28;
                                if (n28 < 0) {
                                    n24 += n25;
                                    n23 += n19;
                                }
                            }
                        } else {
                            var n29: Int;
                            for (i2 in n7...(n9 + 1)) {
                                var levelMap17: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap18: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap17.wid && n24 >= 0 && n24 < levelMap17.hei) || (i2 >= 0 && i2 < levelMap17.wid && n24 >= 0 && n24 < levelMap17.hei ? levelMap17.collisions[i2 + n24 * levelMap17.wid] & 1 != 0 : true) && levelMap17.collisions[i2 + n24 * levelMap17.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap18 = null;
                                        } else {
                                            levelMap18 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap18.wid && n24 >= 0 && n24 < levelMap18.hei) {
                                            if (levelMap18.collisions[i2 + n24 * levelMap18.wid] & 8 != 0) {
                                                if (levelMap18.hasColl(i2, n24 + 1)) {
                                                    var rtIndex = n24 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap18.wid && rtIndex >= 0 && rtIndex < levelMap18.hei && levelMap18.collisions[i2 + (rtIndex) * levelMap18.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap19: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var n30: Int;
                                    n30 = i2 + n24 * levelMap19.wid;
                                    if (n30 >= levelMap19.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap19.fastSpots[n30];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                var n31: Int;
                                n31 = n23 - n21;
                                n23 = n31;
                                if (n31 < 0) {
                                    n24 += n25;
                                    n23 += n19;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n32: Int;
                    n32 = n3;
                    var n33: Int;
                    n33 = n4;
                    var n34: Int;
                    n34 = n5;
                    var n35: Int;
                    n35 = n6;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n3, n4) && isPositionEmptyWithoutOneWay(n5, n6))) {
                        flag3 = false;
                    } else {
                        var n36: Int;
                        n36 = n6 - n4;
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = (n36 < 0 ? -n36 : n36);
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var flag15: Bool;
                        flag15 = n38 > n39;
                        if (flag15) {
                            n32 = n4;
                            n33 = n3;
                            n34 = n6;
                            n35 = n5;
                        }
                        if (n34 < n32) {
                            var n40: Int;
                            n40 = n32;
                            n32 = n34;
                            n34 = n40;
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                        }
                        var n42: Int;
                        n42 = n34 - n32;
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        var n45: Int = (n43 < 0 ? -n43 : n43);
                        n44 = Math.floor(n45);
                        var n46: Int;
                        n46 = Math.floor(n42 / 2.0);
                        var n47: Int;
                        n47 = n33;
                        var n48: Int;
                        n48 = (n33 < n35 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            var n49: Int;
                            for (i3 in n32...(n34 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n46 - n44;
                                n46 = n50;
                                if (n50 < 0) {
                                    n47 += n48;
                                    n46 += n42;
                                }
                            }
                        } else {
                            var n51: Int;
                            for (i4 in n32...(n34 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                    flag16 = false;
                                    break;
                                }
                                var n52: Int;
                                n52 = n46 - n44;
                                n46 = n52;
                                if (n52 < 0) {
                                    n47 += n48;
                                    n46 += n42;
                                }
                            }
                        }
                        flag3 = flag16;
                    }
                }
            }
            if (!flag3) {
                var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int;
                cx4 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                hasColl = levelMap20.hasColl(cx4, cy3);
            } else {
                hasColl = true;
            }
        } else {
            hasColl = false;
        }
        if (hasColl) {
            return !this.isSealed;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var enumParam: String;
        var itemKind3: tool.InventItemKind;
        var flag: Bool;
        var itemKind4: tool.InventItemKind;
        var flag2: Bool;
        var itemKind5: tool.InventItemKind;
        var flag3: Bool;
        super.onActivate(by, lp);
        this.icon.set_visible(false);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam131):
                enumParam = enumParam131;
            case Active(enumParam132):
                enumParam = enumParam132;
            case Talisman(enumParam133):
                enumParam = enumParam133;
            case BagItem(enumParam134):
                enumParam = enumParam134;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam135):
                enumParam = enumParam135;
            case PreciousLoot(enumParam136):
                enumParam = enumParam136;
            case Meta(enumParam137):
                enumParam = enumParam137;
            case Perk(enumParam138):
                enumParam = enumParam138;
            case Skin(enumParam139):
                enumParam = enumParam139;
            case Head(enumParam140):
                enumParam = enumParam140;
            case Aspect(enumParam141):
                enumParam = enumParam141;
            case BossRushStatueUnlock(enumParam142):
                enumParam = enumParam142;
        }
        var enumParam2: String = "QuarterUp";
        if (enumParam == "QuarterUp") {
            if ((by.inventory.countItemKind("QuarterUp") : Int) % 4 == 3) {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            } else {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, (_arg) -> by.setAffectS(5, 0.3));
            }
        } else {
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam143):
                    enumParam2 = enumParam143;
                case Active(enumParam144):
                    enumParam2 = enumParam144;
                case Talisman(enumParam145):
                    enumParam2 = enumParam145;
                case BagItem(enumParam146):
                    enumParam2 = enumParam146;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam147):
                    enumParam2 = enumParam147;
                case PreciousLoot(enumParam148):
                    enumParam2 = enumParam148;
                case Meta(enumParam149):
                    enumParam2 = enumParam149;
                case Perk(enumParam150):
                    enumParam2 = enumParam150;
                case Skin(enumParam151):
                    enumParam2 = enumParam151;
                case Head(enumParam152):
                    enumParam2 = enumParam152;
                case Aspect(enumParam153):
                    enumParam2 = enumParam153;
                case BossRushStatueUnlock(enumParam154):
                    enumParam2 = enumParam154;
            }
            var enumParam3: String = "TwitchAnyUp";
            if (enumParam2 != "TwitchAnyUp") {
                itemKind3 = this.item.kind;
                switch (itemKind3) {
                    case Weapon(enumParam155):
                        enumParam3 = enumParam155;
                    case Active(enumParam156):
                        enumParam3 = enumParam156;
                    case Talisman(enumParam157):
                        enumParam3 = enumParam157;
                    case BagItem(enumParam158):
                        enumParam3 = enumParam158;
                    case __D_Passive:
                        enumParam3 = null;
                    case Consumable(enumParam159):
                        enumParam3 = enumParam159;
                    case PreciousLoot(enumParam160):
                        enumParam3 = enumParam160;
                    case Meta(enumParam161):
                        enumParam3 = enumParam161;
                    case Perk(enumParam162):
                        enumParam3 = enumParam162;
                    case Skin(enumParam163):
                        enumParam3 = enumParam163;
                    case Head(enumParam164):
                        enumParam3 = enumParam164;
                    case Aspect(enumParam165):
                        enumParam3 = enumParam165;
                    case BossRushStatueUnlock(enumParam166):
                        enumParam3 = enumParam166;
                }
                flag = enumParam3 == "TwitchBTUp";
            } else {
                flag = true;
            }
            if (!flag) {
                itemKind4 = this.item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam167):
                        enumParam3 = enumParam167;
                    case Active(enumParam168):
                        enumParam3 = enumParam168;
                    case Talisman(enumParam169):
                        enumParam3 = enumParam169;
                    case BagItem(enumParam170):
                        enumParam3 = enumParam170;
                    case __D_Passive:
                        enumParam3 = null;
                    case Consumable(enumParam171):
                        enumParam3 = enumParam171;
                    case PreciousLoot(enumParam172):
                        enumParam3 = enumParam172;
                    case Meta(enumParam173):
                        enumParam3 = enumParam173;
                    case Perk(enumParam174):
                        enumParam3 = enumParam174;
                    case Skin(enumParam175):
                        enumParam3 = enumParam175;
                    case Head(enumParam176):
                        enumParam3 = enumParam176;
                    case Aspect(enumParam177):
                        enumParam3 = enumParam177;
                    case BossRushStatueUnlock(enumParam178):
                        enumParam3 = enumParam178;
                }
                flag2 = enumParam3 == "TwitchBSUp";
            } else {
                flag2 = true;
            }
            if (!flag2) {
                itemKind5 = this.item.kind;
                switch (itemKind5) {
                    case Weapon(enumParam179):
                        enumParam3 = enumParam179;
                    case Active(enumParam180):
                        enumParam3 = enumParam180;
                    case Talisman(enumParam181):
                        enumParam3 = enumParam181;
                    case BagItem(enumParam182):
                        enumParam3 = enumParam182;
                    case __D_Passive:
                        enumParam3 = null;
                    case Consumable(enumParam183):
                        enumParam3 = enumParam183;
                    case PreciousLoot(enumParam184):
                        enumParam3 = enumParam184;
                    case Meta(enumParam185):
                        enumParam3 = enumParam185;
                    case Perk(enumParam186):
                        enumParam3 = enumParam186;
                    case Skin(enumParam187):
                        enumParam3 = enumParam187;
                    case Head(enumParam188):
                        enumParam3 = enumParam188;
                    case Aspect(enumParam189):
                        enumParam3 = enumParam189;
                    case BossRushStatueUnlock(enumParam190):
                        enumParam3 = enumParam190;
                }
                flag3 = enumParam3 == "TwitchTSUp";
            } else {
                flag3 = true;
            }
            if (flag3) {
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
