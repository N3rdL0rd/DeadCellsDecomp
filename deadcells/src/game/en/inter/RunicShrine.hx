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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.RunicShrine);

    public var item: tool.InventItem;
    public var floatCpt: Float;
    public var neededRunes: Int;
    public var isSealed: Bool;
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
        var var12: User;
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.game.user;
        }
        this.isSealed = var12.br_numActivated() < neededRunes;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var var24: String = "";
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
                    var24 = enumParam103;
                case Active(enumParam104):
                    var24 = enumParam104;
                case Talisman(enumParam105):
                    var24 = enumParam105;
                case BagItem(enumParam106):
                    var24 = enumParam106;
                case __D_Passive:
                    var24 = null;
                case Consumable(enumParam107):
                    var24 = enumParam107;
                case PreciousLoot(enumParam108):
                    var24 = enumParam108;
                case Meta(enumParam109):
                    var24 = enumParam109;
                case Perk(enumParam110):
                    var24 = enumParam110;
                case Skin(enumParam111):
                    var24 = enumParam111;
                case Head(enumParam112):
                    var24 = enumParam112;
                case Aspect(enumParam113):
                    var24 = enumParam113;
                case BossRushStatueUnlock(enumParam114):
                    var24 = enumParam114;
            }
            this.icon = Icon.createItemIcon(var24, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_MAIN_BACK);
            if (this.isSealed) {
                this._level.lDisp.applyLayerConf(this.icon, "MainBackWalls");
            } else {
                super.createLight(this.getColor(), 2.5, cast 4, 0.6);
            }
        }
        this._level.scroller.over(this.spr);
        var var74: Null<Int> = 0;
        var var76: Null<Float> = 0.5;
        var var78: Null<Float> = 0.5;
        if (var78 == null) {
            var78 = 0.0;
        }
        if (var76 == null) {
            var76 = 0.0;
        }
        if (var74 == null) {
            var74 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (this.neededRunes > 3 ? "altarScrollCells4" : "altarScrollCells3"), var74, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var76, Float);
        pivot2.centerFactorY = cast(var78, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glowingCells = hSprite;
        this._level.scroller.addChildAt(this.glowingCells, this.curLayer);
        this.glowingCells.blendMode = h2d.BlendMode.Add;
        this.glowingCells.set_visible(!this.isSealed);
    }

    public function getColor(): Int {
        var var5: String = "";
        if (this.item == null) {
            return 2386126;
        }
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam32):
                var5 = enumParam32;
            case Active(enumParam33):
                var5 = enumParam33;
            case Talisman(enumParam34):
                var5 = enumParam34;
            case BagItem(enumParam35):
                var5 = enumParam35;
            case __D_Passive:
                var5 = null;
            case Consumable(enumParam36):
                var5 = enumParam36;
            case PreciousLoot(enumParam37):
                var5 = enumParam37;
            case Meta(enumParam38):
                var5 = enumParam38;
            case Perk(enumParam39):
                var5 = enumParam39;
            case Skin(enumParam40):
                var5 = enumParam40;
            case Head(enumParam41):
                var5 = enumParam41;
            case Aspect(enumParam42):
                var5 = enumParam42;
            case BossRushStatueUnlock(enumParam43):
                var5 = enumParam43;
        }
        if (var5 == null) {
            return 2386126;
        }
        switch (var5) {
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
        var var13: String = "";
        var var11: h2d.Tile = cast null;
        var var20: String;
        var var19: String = "";
        var var74: String;
        var var83: String;
        var var92: String;
        var var102: String;
        var var111: String;
        var var120: String;
        var var129: String;
        var var138: String;
        var var147: String;
        var var156: String;
        var var165: String;
        super.minimapTracking();
        if (this.item != null && !this.isSealed) {
            var minimap2: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var10):
                    var13 = var10;
                    var11 = Assets.getItem(var10);
                case Active(var39):
                    var13 = var39;
                    var11 = Assets.getItem(var39);
                case Talisman(var41):
                    var13 = var41;
                    var11 = Assets.getItem(var41);
                case BagItem(var43):
                    var13 = var43;
                    var11 = Assets.getItem(var43);
                case __D_Passive:
                    var11 = null;
                case Consumable(var46):
                    var13 = var46;
                    var11 = Assets.getItem(var46);
                case PreciousLoot(var48):
                    var13 = var48;
                    var11 = Assets.getItem(var48);
                case Meta(var50):
                    var13 = var50;
                    var11 = Assets.getItem(var50);
                case Perk(var52):
                    var13 = var52;
                    var11 = Assets.getItem(var52);
                case Skin(var54):
                    var13 = var54;
                    var11 = Assets.getItem(var54);
                case Head(var56):
                    var13 = var56;
                    var11 = Assets.getItem(var56);
                case Aspect(var58):
                    var13 = var58;
                    var11 = Assets.getItem(var58);
                case BossRushStatueUnlock(var60):
                    var13 = var60;
                    var11 = Assets.getItem(var60);
            }
            var item2: tool.InventItem = this.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var20 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var20 = "";
                    }
                    var19 = (var13 : LocaleString).add(var20);
                case Active(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var74 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var74 = "";
                    }
                    var19 = (var13 : LocaleString).add(var74);
                case Talisman(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var83 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var83 = "";
                    }
                    var19 = (var13 : LocaleString).add(var83);
                case BagItem(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var92 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var92 = "";
                    }
                    var19 = (var13 : LocaleString).add(var92);
                case __D_Passive:
                    var13 = "";
                    var19 = "";
                case Consumable(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var102 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var102 = "";
                    }
                    var19 = (var13 : LocaleString).add(var102);
                case PreciousLoot(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var111 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var111 = "";
                    }
                    var19 = (var13 : LocaleString).add(var111);
                case Meta(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var120 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var120 = "";
                    }
                    var19 = (var13 : LocaleString).add(var120);
                case Perk(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var129 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var129 = "";
                    }
                    var19 = (var13 : LocaleString).add(var129);
                case Skin(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var138 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var138 = "";
                    }
                    var19 = (var13 : LocaleString).add(var138);
                case Head(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var147 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var147 = "";
                    }
                    var19 = (var13 : LocaleString).add(var147);
                case Aspect(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var156 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var156 = "";
                    }
                    var19 = (var13 : LocaleString).add(var156);
                case BossRushStatueUnlock(_):
                    var13 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var165 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var165 = "";
                    }
                    var19 = (var13 : LocaleString).add(var165);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam184):
                    var13 = enumParam184;
                case Active(enumParam185):
                    var13 = enumParam185;
                case Talisman(enumParam186):
                    var13 = enumParam186;
                case BagItem(enumParam187):
                    var13 = enumParam187;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam188):
                    var13 = enumParam188;
                case PreciousLoot(enumParam189):
                    var13 = enumParam189;
                case Meta(enumParam190):
                    var13 = enumParam190;
                case Perk(enumParam191):
                    var13 = enumParam191;
                case Skin(enumParam192):
                    var13 = enumParam192;
                case Head(enumParam193):
                    var13 = enumParam193;
                case Aspect(enumParam194):
                    var13 = enumParam194;
                case BossRushStatueUnlock(enumParam195):
                    var13 = enumParam195;
            }
            minimap2.track(this, null, null, null, null, var11, var19, var13);
        }
    }

    public override function onFocus(): Void {
        var onlyName: String;
        var var16: String;
        var var15: String = "";
        var onlyName2: String;
        var var50: String;
        var onlyName3: String;
        var var60: String;
        var onlyName4: String;
        var var70: String;
        var onlyName5: String;
        var var81: String;
        var onlyName6: String;
        var var91: String;
        var onlyName7: String;
        var var101: String;
        var onlyName8: String;
        var var111: String;
        var onlyName9: String;
        var var121: String;
        var onlyName10: String;
        var var131: String;
        var onlyName11: String;
        var var141: String;
        var onlyName12: String;
        var var151: String;
        super.onFocus();
        if (this.item != null && !this.isSealed) {
            var e: Tooltip = super.createLargeTip(cast 20);
            var item2: tool.InventItem = this.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(_):
                    onlyName = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var16 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var16 = "";
                    }
                    var15 = (onlyName : LocaleString).add(var16);
                case Active(_):
                    onlyName2 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var50 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var50 = "";
                    }
                    var15 = (onlyName2 : LocaleString).add(var50);
                case Talisman(_):
                    onlyName3 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var60 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var60 = "";
                    }
                    var15 = (onlyName3 : LocaleString).add(var60);
                case BagItem(_):
                    onlyName4 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var70 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var70 = "";
                    }
                    var15 = (onlyName4 : LocaleString).add(var70);
                case __D_Passive:
                    var15 = "";
                case Consumable(_):
                    onlyName5 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var81 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var81 = "";
                    }
                    var15 = (onlyName5 : LocaleString).add(var81);
                case PreciousLoot(_):
                    onlyName6 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var91 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var91 = "";
                    }
                    var15 = (onlyName6 : LocaleString).add(var91);
                case Meta(_):
                    onlyName7 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var101 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var101 = "";
                    }
                    var15 = (onlyName7 : LocaleString).add(var101);
                case Perk(_):
                    onlyName8 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var111 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var111 = "";
                    }
                    var15 = (onlyName8 : LocaleString).add(var111);
                case Skin(_):
                    onlyName9 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var121 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var121 = "";
                    }
                    var15 = (onlyName9 : LocaleString).add(var121);
                case Head(_):
                    onlyName10 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var131 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var131 = "";
                    }
                    var15 = (onlyName10 : LocaleString).add(var131);
                case Aspect(_):
                    onlyName11 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var141 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var141 = "";
                    }
                    var15 = (onlyName11 : LocaleString).add(var141);
                case BossRushStatueUnlock(_):
                    onlyName12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var151 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var151 = "";
                    }
                    var15 = (onlyName12 : LocaleString).add(var151);
            }
            e.title(var15);
            e.text(this.item.getGameplayDesc(null), null, null);
            e.activate(GetText.inlineL113(Lang.t, "Prendre", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.floatCpt += super.get_tmod();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            var var32: Float = this.spr.x + 1.0;
            var var42: Float = this.spr.y - 15.0 + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            icon2.posChanged = true;
            icon2.x = var32;
            icon2.posChanged = true;
            icon2.y = var42;
            var icon3: Icon = this.icon;
            icon3.posChanged = true;
            icon3.scaleX = this.spr.scaleX;
            var icon4: Icon = this.icon;
            icon4.posChanged = true;
            icon4.scaleY = this.spr.scaleY;
            var icon5: Icon = this.icon;
            var var53: Float = this.icon.rotation;
            while (var53 < -3.141592653589793) {
                var53 += 6.283185307179586;
            }
            while (var53 > 3.141592653589793) {
                var53 -= 6.283185307179586;
            }
            icon5.posChanged = true;
            icon5.rotation = var53;
        }
        if (this.item != null && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false) && !this.isSealed) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0 + 2.0, (this.cy + this.yr) * 24.0 - 26.400000000000002 + 2.0, this.getColor());
        }
        var glowingCells2: HSprite = this.glowingCells;
        glowingCells2.posChanged = true;
        var var111: Float;
        if (this.spr != null) {
            var111 = this.spr.x;
        } else {
            var111 = (this.cx + this.xr) * 24.0;
        }
        glowingCells2.x = var111 + (this.neededRunes > 3 ? 1 : 0);
        glowingCells2.posChanged = true;
        var var124: Float;
        if (this.spr != null) {
            var124 = this.spr.y;
        } else {
            var124 = (this.cy + this.yr) * 24.0;
        }
        glowingCells2.y = var124 - (this.neededRunes > 3 ? 41 : 43);
        var var140: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.glowingCells.alpha = 0.8 + var140;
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
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
        }
        this.icon = null;
        if (this.glowingCells != null) {
            var glowingCells2: HSprite = this.glowingCells;
            if (glowingCells2 != null && glowingCells2.parent != null) {
                glowingCells2.parent.removeChild(glowingCells2);
            }
        }
        this.glowingCells = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var20: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            if (this._level != null) {
                var var5: LevelMap;
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    var var73: LevelMap;
                    if (this._level == null) {
                        var73 = null;
                    } else {
                        var73 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var75: Int;
                    var75 = this.cy + 1;
                    var var98: LevelMap;
                    var var100: Int;
                    var var101: Int;
                    if (cx2 < 0 || cx2 >= var73.wid || var75 < 0 || var75 >= var73.hei || var73.collisions[cx2 + var75 * var73.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var10: LevelMap;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = this._level.map;
                                }
                                var100 = this.cx;
                                var101 = this.cy;
                                var20 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var98 = null;
                            } else {
                                var98 = this._level.map;
                            }
                            var100 = this.cx;
                            var101 = this.cy;
                            var20 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        var var26: Bool;
        if (var20) {
            if (by._level != null) {
                var var118: LevelMap;
                if (by._level == null) {
                    var118 = null;
                } else {
                    var118 = by._level.map;
                }
                if (var118 != null) {
                    var var121: LevelMap;
                    if (by._level == null) {
                        var121 = null;
                    } else {
                        var121 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var var126: Int;
                    var126 = by.cy + 1;
                    var var158: LevelMap;
                    var var160: Int;
                    var var161: Int;
                    if (byCx < 0 || byCx >= var121.wid || var126 < 0 || var126 >= var121.hei || var121.collisions[byCx + var126 * var121.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var146: LevelMap;
                        if (by._level == null) {
                            var146 = null;
                        } else {
                            var146 = by._level.map;
                        }
                        var groundYr2: Float;
                        groundYr2 = var146.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr2 && by.dy == 0.0) {
                            var26 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var158 = null;
                                } else {
                                    var158 = by._level.map;
                                }
                                var160 = by.cx;
                                var161 = by.cy;
                                var26 = var160 >= 0 && var160 < var158.wid && var161 >= 0 && var161 < var158.hei && var158.collisions[var160 + var161 * var158.wid] & 512 != 0;
                            } else {
                                var26 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var158 = null;
                            } else {
                                var158 = by._level.map;
                            }
                            var160 = by.cx;
                            var161 = by.cy;
                            var26 = var160 >= 0 && var160 < var158.wid && var161 >= 0 && var161 < var158.hei && var158.collisions[var160 + var161 * var158.wid] & 512 != 0;
                        } else {
                            var26 = false;
                        }
                    }
                } else {
                    var26 = false;
                }
            } else {
                var26 = false;
            }
        } else {
            var26 = false;
        }
        var var799: Bool;
        if (var26) {
            var var32: Bool;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var32 = false;
            } else {
                var var181: LevelMap;
                if (by._level == null) {
                    var181 = null;
                } else {
                    var181 = by._level.map;
                }
                var cx3: Int;
                cx3 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var32 = cx3 < 0 || cx3 >= var181.wid || cy2 < 0 || cy2 >= var181.hei || var181.collisions[cx3 + cy2 * var181.wid] & 1 != 0;
            }
            var var213: Bool;
            if (var32) {
                var213 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
            } else {
                var var222: Int;
                var222 = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var var233: Int;
                var233 = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var var242: Int;
                var242 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var253: Int;
                var253 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (null != null) {
                    var var254: Int;
                    var254 = var222;
                    var var255: Int;
                    var255 = var233;
                    var var256: Int;
                    var256 = var242;
                    var var40: Int;
                    var40 = var253;
                    var var258: LevelMap;
                    if (by._level == null) {
                        var258 = null;
                    } else {
                        var258 = by._level.map;
                    }
                    var var291: LevelMap;
                    var var45: Bool;
                    if (var222 >= 0 && var222 < var258.wid && var233 >= 0 && var233 < var258.hei) {
                        if (var222 < 0 || var222 >= var258.wid || var233 < 0 || var233 >= var258.hei || var258.collisions[var222 + var233 * var258.wid] & 1 != 0 && var258.collisions[var222 + var233 * var258.wid] & 4 == 0) {
                            if (false) {
                                if (by._level == null) {
                                    var291 = null;
                                } else {
                                    var291 = by._level.map;
                                }
                                if (var222 >= 0 && var222 < var291.wid && var233 >= 0 && var233 < var291.hei) {
                                    if (var291.collisions[var222 + var233 * var291.wid] & 8 != 0) {
                                        if (var222 < 0 || var222 >= var291.wid || var233 + 1 < 0 || var233 + 1 >= var291.hei || var291.collisions[var222 + (var233 + 1) * var291.wid] & 1 != 0) {
                                            var45 = var222 >= 0 && var222 < var291.wid && var233 - 1 >= 0 && var233 - 1 < var291.hei && var291.collisions[var222 + (var233 - 1) * var291.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (by._level == null) {
                                var291 = null;
                            } else {
                                var291 = by._level.map;
                            }
                            if (var222 >= 0 && var222 < var291.wid && var233 >= 0 && var233 < var291.hei) {
                                if (var291.collisions[var222 + var233 * var291.wid] & 8 != 0) {
                                    if (var222 < 0 || var222 >= var291.wid || var233 + 1 < 0 || var233 + 1 >= var291.hei || var291.collisions[var222 + (var233 + 1) * var291.wid] & 1 != 0) {
                                        var45 = var222 >= 0 && var222 < var291.wid && var233 - 1 >= 0 && var233 - 1 < var291.hei && var291.collisions[var222 + (var233 - 1) * var291.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    }
                    var var48: Bool;
                    if (!var45) {
                        var var345: LevelMap;
                        if (by._level == null) {
                            var345 = null;
                        } else {
                            var345 = by._level.map;
                        }
                        var var347: Int;
                        var347 = cast(null, Int);
                        var var350: Int;
                        var350 = var222 + var233 * var345.wid;
                        if (var350 >= var345.fastSpots.length) {
                            var48 = false;
                        } else {
                            var var49: SpotFlags;
                            var49 = var345.fastSpots[var350];
                            if (var49 != null) {
                                var var355: Int;
                                if (var347 > 31) {
                                    var355 = var49.high;
                                } else {
                                    var355 = var49.low;
                                }
                                var48 = var355 & 1 << var347 != 0;
                            } else {
                                var48 = false;
                            }
                        }
                    } else {
                        var48 = true;
                    }
                    var var471: Bool;
                    if (var48) {
                        var var361: LevelMap;
                        if (by._level == null) {
                            var361 = null;
                        } else {
                            var361 = by._level.map;
                        }
                        var var22: LevelMap;
                        var var52: Bool;
                        if (var242 >= 0 && var242 < var361.wid && var253 >= 0 && var253 < var361.hei) {
                            if (var242 < 0 || var242 >= var361.wid || var253 < 0 || var253 >= var361.hei || var361.collisions[var242 + var253 * var361.wid] & 1 != 0 && var361.collisions[var242 + var253 * var361.wid] & 4 == 0) {
                                if (false) {
                                    if (by._level == null) {
                                        var22 = null;
                                    } else {
                                        var22 = by._level.map;
                                    }
                                    if (var242 >= 0 && var242 < var22.wid && var253 >= 0 && var253 < var22.hei) {
                                        if (var22.collisions[var242 + var253 * var22.wid] & 8 != 0) {
                                            if (var242 < 0 || var242 >= var22.wid || var253 + 1 < 0 || var253 + 1 >= var22.hei || var22.collisions[var242 + (var253 + 1) * var22.wid] & 1 != 0) {
                                                var52 = var242 >= 0 && var242 < var22.wid && var253 - 1 >= 0 && var253 - 1 < var22.hei && var22.collisions[var242 + (var253 - 1) * var22.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = true;
                            }
                        } else {
                            if (false) {
                                if (by._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = by._level.map;
                                }
                                if (var242 >= 0 && var242 < var22.wid && var253 >= 0 && var253 < var22.hei) {
                                    if (var22.collisions[var242 + var253 * var22.wid] & 8 != 0) {
                                        if (var242 < 0 || var242 >= var22.wid || var253 + 1 < 0 || var253 + 1 >= var22.hei || var22.collisions[var242 + (var253 + 1) * var22.wid] & 1 != 0) {
                                            var52 = var242 >= 0 && var242 < var22.wid && var253 - 1 >= 0 && var253 - 1 < var22.hei && var22.collisions[var242 + (var253 - 1) * var22.wid] & 512 != 0;
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        }
                        var var53: Bool;
                        if (!var52) {
                            var var452: LevelMap;
                            if (by._level == null) {
                                var452 = null;
                            } else {
                                var452 = by._level.map;
                            }
                            var var454: Int;
                            var454 = cast(null, Int);
                            var var457: Int;
                            var457 = var242 + var253 * var452.wid;
                            if (var457 >= var452.fastSpots.length) {
                                var53 = false;
                            } else {
                                var var462: SpotFlags;
                                var462 = var452.fastSpots[var457];
                                if (var462 != null) {
                                    var var466: Int;
                                    if (var454 > 31) {
                                        var466 = var462.high;
                                    } else {
                                        var466 = var462.low;
                                    }
                                    var53 = var466 & 1 << var454 != 0;
                                } else {
                                    var53 = false;
                                }
                            }
                        } else {
                            var53 = true;
                        }
                        var471 = !var53;
                    } else {
                        var471 = true;
                    }
                    if (var471) {
                        var213 = false;
                    } else {
                        var var474: Int;
                        var474 = var253 - var233;
                        var var475: Int;
                        var475 = var242 - var222;
                        var var477: Int;
                        var477 = (var474 < 0 ? -var474 : var474);
                        var var479: Int;
                        var479 = (var475 < 0 ? -var475 : var475);
                        var var480: Bool;
                        var480 = var477 > var479;
                        if (var477 > var479) {
                            var254 = var233;
                            var255 = var222;
                            var256 = var253;
                            var40 = var242;
                        }
                        if (var256 < var254) {
                            var var481: Int;
                            var481 = var254;
                            var254 = var256;
                            var256 = var481;
                            var var482: Int;
                            var482 = var255;
                            var255 = var40;
                            var40 = var482;
                        }
                        var var483: Int;
                        var483 = var256 - var254;
                        var var484: Int;
                        var484 = var40 - var255;
                        var var486: Int;
                        var486 = Math.floor((var40 - var255 < 0 ? -var484 : var484));
                        var var490: Int;
                        var490 = Math.floor(var483 / 2.0);
                        var var57: Int;
                        var57 = var255;
                        var var58: Int;
                        var58 = (var255 < var40 ? 1 : -1);
                        var var491: Bool;
                        var491 = true;
                        if (var480) {
                            var var60: Int;
                            var60 = var256 + 1;
                            for (var492 in var254...var60) {
                                var var494: LevelMap;
                                if (by._level == null) {
                                    var494 = null;
                                } else {
                                    var494 = by._level.map;
                                }
                                var var527: LevelMap;
                                var var66: Bool;
                                if (var57 >= 0 && var57 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                    var var513: Bool;
                                    if (var57 >= 0 && var57 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                        var wid2: Int;
                                        wid2 = var494.wid;
                                        var513 = var494.collisions[var57 + var492 * var494.wid] & 1 != 0;
                                    } else {
                                        var513 = true;
                                    }
                                    if (var513) {
                                        var wid3: Int;
                                        wid3 = var494.wid;
                                        if (var494.collisions[var57 + var492 * var494.wid] & 4 == 0) {
                                            if (false) {
                                                if (by._level == null) {
                                                    var527 = null;
                                                } else {
                                                    var527 = by._level.map;
                                                }
                                                if (var57 >= 0 && var57 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                    if (var527.collisions[var57 + var492 * var527.wid] & 8 != 0) {
                                                        if (var57 < 0 || var57 >= var527.wid || var492 + 1 < 0 || var492 + 1 >= var527.hei || var527.collisions[var57 + (var492 + 1) * var527.wid] & 1 != 0) {
                                                            var66 = var57 >= 0 && var57 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var57 + (var492 - 1) * var527.wid] & 512 != 0;
                                                        } else {
                                                            var66 = true;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        var66 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (by._level == null) {
                                            var527 = null;
                                        } else {
                                            var527 = by._level.map;
                                        }
                                        if (var57 >= 0 && var57 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                            if (var527.collisions[var57 + var492 * var527.wid] & 8 != 0) {
                                                if (var57 < 0 || var57 >= var527.wid || var492 + 1 < 0 || var492 + 1 >= var527.hei || var527.collisions[var57 + (var492 + 1) * var527.wid] & 1 != 0) {
                                                    var66 = var57 >= 0 && var57 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var57 + (var492 - 1) * var527.wid] & 512 != 0;
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                }
                                var var68: Bool;
                                if (!var66) {
                                    var var581: LevelMap;
                                    if (by._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = by._level.map;
                                    }
                                    var var583: Int;
                                    var583 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var581.wid;
                                    var var586: Int;
                                    var586 = var57 + var492 * var581.wid;
                                    if (var586 >= var581.fastSpots.length) {
                                        var68 = false;
                                    } else {
                                        var var591: SpotFlags;
                                        var591 = var581.fastSpots[var586];
                                        if (var591 != null) {
                                            var var595: Int;
                                            if (var583 > 31) {
                                                var595 = var591.high;
                                            } else {
                                                var595 = var591.low;
                                            }
                                            var68 = var595 & 1 << var583 != 0;
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                } else {
                                    var68 = true;
                                }
                                if (!var68) {
                                    var491 = false;
                                    break;
                                }
                                var var601: Int;
                                var601 = var490 - var486;
                                var490 = var601;
                                if (var601 < 0) {
                                    var57 += var58;
                                    var490 += var483;
                                }
                            }
                        } else {
                            var var607: Int;
                            var607 = var256 + 1;
                            for (var608 in var254...var607) {
                                var var610: LevelMap;
                                if (by._level == null) {
                                    var610 = null;
                                } else {
                                    var610 = by._level.map;
                                }
                                var var646: LevelMap;
                                var var701: Bool;
                                if (var608 >= 0 && var608 < var610.wid && var57 >= 0 && var57 < var610.hei) {
                                    var var632: Bool;
                                    if (var608 >= 0 && var608 < var610.wid && var57 >= 0 && var57 < var610.hei) {
                                        var wid5: Int;
                                        wid5 = var610.wid;
                                        var632 = var610.collisions[var608 + var57 * var610.wid] & 1 != 0;
                                    } else {
                                        var632 = true;
                                    }
                                    if (var632) {
                                        var wid6: Int;
                                        wid6 = var610.wid;
                                        if (var610.collisions[var608 + var57 * var610.wid] & 4 == 0) {
                                            if (false) {
                                                if (by._level == null) {
                                                    var646 = null;
                                                } else {
                                                    var646 = by._level.map;
                                                }
                                                if (var608 >= 0 && var608 < var646.wid && var57 >= 0 && var57 < var646.hei) {
                                                    if (var646.collisions[var608 + var57 * var646.wid] & 8 != 0) {
                                                        if (var608 < 0 || var608 >= var646.wid || var57 + 1 < 0 || var57 + 1 >= var646.hei || var646.collisions[var608 + (var57 + 1) * var646.wid] & 1 != 0) {
                                                            var701 = var608 >= 0 && var608 < var646.wid && var57 - 1 >= 0 && var57 - 1 < var646.hei && var646.collisions[var608 + (var57 - 1) * var646.wid] & 512 != 0;
                                                        } else {
                                                            var701 = true;
                                                        }
                                                    } else {
                                                        var701 = false;
                                                    }
                                                } else {
                                                    var701 = false;
                                                }
                                            } else {
                                                var701 = false;
                                            }
                                        } else {
                                            var701 = true;
                                        }
                                    } else {
                                        var701 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (by._level == null) {
                                            var646 = null;
                                        } else {
                                            var646 = by._level.map;
                                        }
                                        if (var608 >= 0 && var608 < var646.wid && var57 >= 0 && var57 < var646.hei) {
                                            if (var646.collisions[var608 + var57 * var646.wid] & 8 != 0) {
                                                if (var608 < 0 || var608 >= var646.wid || var57 + 1 < 0 || var57 + 1 >= var646.hei || var646.collisions[var608 + (var57 + 1) * var646.wid] & 1 != 0) {
                                                    var701 = var608 >= 0 && var608 < var646.wid && var57 - 1 >= 0 && var57 - 1 < var646.hei && var646.collisions[var608 + (var57 - 1) * var646.wid] & 512 != 0;
                                                } else {
                                                    var701 = true;
                                                }
                                            } else {
                                                var701 = false;
                                            }
                                        } else {
                                            var701 = false;
                                        }
                                    } else {
                                        var701 = false;
                                    }
                                }
                                var var711: Bool;
                                if (!var701) {
                                    var var703: LevelMap;
                                    if (by._level == null) {
                                        var703 = null;
                                    } else {
                                        var703 = by._level.map;
                                    }
                                    var var705: Int;
                                    var705 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var703.wid;
                                    var var708: Int;
                                    var708 = var608 + var57 * var703.wid;
                                    if (var708 >= var703.fastSpots.length) {
                                        var711 = false;
                                    } else {
                                        var var714: SpotFlags;
                                        var714 = var703.fastSpots[var708];
                                        if (var714 != null) {
                                            var var718: Int;
                                            if (var705 > 31) {
                                                var718 = var714.high;
                                            } else {
                                                var718 = var714.low;
                                            }
                                            var711 = var718 & 1 << var705 != 0;
                                        } else {
                                            var711 = false;
                                        }
                                    }
                                } else {
                                    var711 = true;
                                }
                                if (!var711) {
                                    var491 = false;
                                    break;
                                }
                                var var724: Int;
                                var724 = var490 - var486;
                                var490 = var724;
                                if (var724 < 0) {
                                    var57 += var58;
                                    var490 += var483;
                                }
                            }
                        }
                        var213 = var491;
                    }
                } else {
                    var var728: Int;
                    var728 = var222;
                    var var729: Int;
                    var729 = var233;
                    var var730: Int;
                    var730 = var242;
                    var var731: Int;
                    var731 = var253;
                    var var69: ((Int, Int) -> Bool);
                    if (false) {
                        var69 = by.isPositionEmptyWithoutOneWay;
                    } else {
                        var69 = by.isPositionEmpty;
                    }
                    if (var69(var222, var233) && var69(var242, var253)) {
                        var var735: Int;
                        var735 = var253 - var233;
                        var var736: Int;
                        var736 = var242 - var222;
                        var var738: Int;
                        var738 = (var735 < 0 ? -var735 : var735);
                        var var740: Int;
                        var740 = (var736 < 0 ? -var736 : var736);
                        var var741: Bool;
                        var741 = var738 > var740;
                        if (var738 > var740) {
                            var728 = var233;
                            var729 = var222;
                            var730 = var253;
                            var731 = var242;
                        }
                        if (var730 < var728) {
                            var var742: Int;
                            var742 = var728;
                            var728 = var730;
                            var730 = var742;
                            var var743: Int;
                            var743 = var729;
                            var729 = var731;
                            var731 = var743;
                        }
                        var var744: Int;
                        var744 = var730 - var728;
                        var var745: Int;
                        var745 = var731 - var729;
                        var var749: Int;
                        var749 = Math.floor((var731 - var729 < 0 ? -var745 : var745));
                        var var753: Int;
                        var753 = Math.floor(var744 / 2.0);
                        var var754: Int;
                        var754 = var729;
                        var var755: Int;
                        var755 = (var729 < var731 ? 1 : -1);
                        var var756: Bool;
                        var756 = true;
                        if (var741) {
                            var var759: Int;
                            var759 = var730 + 1;
                            for (var760 in var728...var759) {
                                if (!var69(var754, var760)) {
                                    var756 = false;
                                    break;
                                }
                                var var763: Int;
                                var763 = var753 - var749;
                                var753 = var763;
                                if (var763 < 0) {
                                    var754 += var755;
                                    var753 += var744;
                                }
                            }
                        } else {
                            var var769: Int;
                            var769 = var730 + 1;
                            for (var770 in var728...var769) {
                                if (!var69(var770, var754)) {
                                    var756 = false;
                                    break;
                                }
                                var var773: Int;
                                var773 = var753 - var749;
                                var753 = var773;
                                if (var773 < 0) {
                                    var754 += var755;
                                    var753 += var744;
                                }
                            }
                        }
                        var213 = var756;
                    } else {
                        var213 = false;
                    }
                }
            }
            if (!var213) {
                var var778: LevelMap;
                if (this._level == null) {
                    var778 = null;
                } else {
                    var778 = this._level.map;
                }
                var cx4: Int;
                cx4 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var799 = cx4 < 0 || cx4 >= var778.wid || cy3 < 0 || cy3 >= var778.hei || var778.collisions[cx4 + cy3 * var778.wid] & 1 != 0;
            } else {
                var799 = true;
            }
        } else {
            var799 = false;
        }
        if (var799) {
            return !this.isSealed;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var11: String = "";
        var itemKind3: tool.InventItemKind;
        var var23: Bool;
        var itemKind4: tool.InventItemKind;
        var var24: Bool;
        var itemKind5: tool.InventItemKind;
        var var25: Bool;
        super.onActivate(by, lp);
        this.icon.set_visible(false);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam131):
                var11 = enumParam131;
            case Active(enumParam132):
                var11 = enumParam132;
            case Talisman(enumParam133):
                var11 = enumParam133;
            case BagItem(enumParam134):
                var11 = enumParam134;
            case __D_Passive:
                var11 = null;
            case Consumable(enumParam135):
                var11 = enumParam135;
            case PreciousLoot(enumParam136):
                var11 = enumParam136;
            case Meta(enumParam137):
                var11 = enumParam137;
            case Perk(enumParam138):
                var11 = enumParam138;
            case Skin(enumParam139):
                var11 = enumParam139;
            case Head(enumParam140):
                var11 = enumParam140;
            case Aspect(enumParam141):
                var11 = enumParam141;
            case BossRushStatueUnlock(enumParam142):
                var11 = enumParam142;
        }
        var var12: String = "QuarterUp";
        if (var11 == "QuarterUp") {
            if ((by.inventory.countItemKind("QuarterUp") : Int) % 4 == 3) {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            } else {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, (_arg) -> by.setAffectS(5, 0.3));
            }
        } else {
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam143):
                    var12 = enumParam143;
                case Active(enumParam144):
                    var12 = enumParam144;
                case Talisman(enumParam145):
                    var12 = enumParam145;
                case BagItem(enumParam146):
                    var12 = enumParam146;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam147):
                    var12 = enumParam147;
                case PreciousLoot(enumParam148):
                    var12 = enumParam148;
                case Meta(enumParam149):
                    var12 = enumParam149;
                case Perk(enumParam150):
                    var12 = enumParam150;
                case Skin(enumParam151):
                    var12 = enumParam151;
                case Head(enumParam152):
                    var12 = enumParam152;
                case Aspect(enumParam153):
                    var12 = enumParam153;
                case BossRushStatueUnlock(enumParam154):
                    var12 = enumParam154;
            }
            var var21: String = "TwitchAnyUp";
            if (var12 != "TwitchAnyUp") {
                itemKind3 = this.item.kind;
                switch (itemKind3) {
                    case Weapon(enumParam155):
                        var21 = enumParam155;
                    case Active(enumParam156):
                        var21 = enumParam156;
                    case Talisman(enumParam157):
                        var21 = enumParam157;
                    case BagItem(enumParam158):
                        var21 = enumParam158;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam159):
                        var21 = enumParam159;
                    case PreciousLoot(enumParam160):
                        var21 = enumParam160;
                    case Meta(enumParam161):
                        var21 = enumParam161;
                    case Perk(enumParam162):
                        var21 = enumParam162;
                    case Skin(enumParam163):
                        var21 = enumParam163;
                    case Head(enumParam164):
                        var21 = enumParam164;
                    case Aspect(enumParam165):
                        var21 = enumParam165;
                    case BossRushStatueUnlock(enumParam166):
                        var21 = enumParam166;
                }
                var23 = var21 == "TwitchBTUp";
            } else {
                var23 = true;
            }
            if (!var23) {
                itemKind4 = this.item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam167):
                        var21 = enumParam167;
                    case Active(enumParam168):
                        var21 = enumParam168;
                    case Talisman(enumParam169):
                        var21 = enumParam169;
                    case BagItem(enumParam170):
                        var21 = enumParam170;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam171):
                        var21 = enumParam171;
                    case PreciousLoot(enumParam172):
                        var21 = enumParam172;
                    case Meta(enumParam173):
                        var21 = enumParam173;
                    case Perk(enumParam174):
                        var21 = enumParam174;
                    case Skin(enumParam175):
                        var21 = enumParam175;
                    case Head(enumParam176):
                        var21 = enumParam176;
                    case Aspect(enumParam177):
                        var21 = enumParam177;
                    case BossRushStatueUnlock(enumParam178):
                        var21 = enumParam178;
                }
                var24 = var21 == "TwitchBSUp";
            } else {
                var24 = true;
            }
            if (!var24) {
                itemKind5 = this.item.kind;
                switch (itemKind5) {
                    case Weapon(enumParam179):
                        var21 = enumParam179;
                    case Active(enumParam180):
                        var21 = enumParam180;
                    case Talisman(enumParam181):
                        var21 = enumParam181;
                    case BagItem(enumParam182):
                        var21 = enumParam182;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam183):
                        var21 = enumParam183;
                    case PreciousLoot(enumParam184):
                        var21 = enumParam184;
                    case Meta(enumParam185):
                        var21 = enumParam185;
                    case Perk(enumParam186):
                        var21 = enumParam186;
                    case Skin(enumParam187):
                        var21 = enumParam187;
                    case Head(enumParam188):
                        var21 = enumParam188;
                    case Aspect(enumParam189):
                        var21 = enumParam189;
                    case BossRushStatueUnlock(enumParam190):
                        var21 = enumParam190;
                }
                var25 = var21 == "TwitchTSUp";
            } else {
                var25 = true;
            }
            if (var25) {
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

    public override function getCLID(): Int {
        return en.inter.RunicShrine.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var floatCpt2: Float = this.floatCpt;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), floatCpt2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, floatCpt2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var neededRunes2: Int = this.neededRunes;
        if (neededRunes2 >= 0 && neededRunes2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = neededRunes2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), neededRunes2);
            @:privateAccess out5.pos += 4;
        }
        var var64: Int = (this.isSealed ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var64;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("floatCpt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("neededRunes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isSealed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.RunicShrine.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.floatCpt = float;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.neededRunes = var20;
        this.isSealed = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
