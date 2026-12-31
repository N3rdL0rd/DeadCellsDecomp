// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import ui.Text;
import ui.Tooltip;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;

class ShopBooth extends en.Interactive {
    public static var __eclids: Array<Int> = [65409, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var price: Int;
    @:s public var mimicManager: en.ShopMimicManager;
    public var icon: Icon;
    public var oldMoney: Int = -1;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, price: Int) {
        this.item = i;
        this.price = price;
        super(lvl, x, y);
        this.xr = 0.5;
        this.frict = 0.7;
        this.hei = 38.400000000000006;
        this.baseWeight = 0.0;
        super.setAffectS(31, 99999.0);
        this.checkForMimic();
    }

    public function get_isMimic(): Bool {
        return this.mimicManager != null;
    }

    public override function initGfx(): Void {
        var enumParam: String;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam56):
                enumParam = enumParam56;
            case Active(enumParam57):
                enumParam = enumParam57;
            case Talisman(enumParam58):
                enumParam = enumParam58;
            case BagItem(enumParam59):
                enumParam = enumParam59;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam60):
                enumParam = enumParam60;
            case PreciousLoot(enumParam61):
                enumParam = enumParam61;
            case Meta(enumParam62):
                enumParam = enumParam62;
            case Perk(enumParam63):
                enumParam = enumParam63;
            case Skin(enumParam64):
                enumParam = enumParam64;
            case Head(enumParam65):
                enumParam = enumParam65;
            case Aspect(enumParam66):
                enumParam = enumParam66;
            case BossRushStatueUnlock(enumParam67):
                enumParam = enumParam67;
        }
        this.icon = Icon.createItemIcon(enumParam, null);
        this.icon.setCenterRatio(0.5, 0.5);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_FRONT);
        super.setPermanentLightTip(Lang.t.untranslated(this.price + "{iconCoin@img}"), null, null);
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var hasColl: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if (by._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = by._level.map;
                    }
                    if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                        if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                var rtIndex = n3 - 1;
                                flag2 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = true;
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
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                var n10: Int;
                n10 = cast(n, Int);
                var n11: Int;
                n11 = n2 + n3 * levelMap4.wid;
                if (n11 >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[n11];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                var levelMap6: LevelMap;
                var flag5: Bool;
                if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if (by._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = by._level.map;
                        }
                        if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                            if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                    var rtIndex = n5 - 1;
                                    flag5 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap7: LevelMap = (by._level == null ? null : by._level.map);
                    var n12: Int;
                    n12 = cast(n, Int);
                    var n13: Int;
                    n13 = n4 + n5 * levelMap7.wid;
                    if (n13 >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[n13];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (by2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = by2._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag8 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap10: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap10.wid;
                        if (n29 >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (by2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = by2._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag10 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap13: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap13.wid;
                        if (n33 >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag12: Bool = n40 > n42;
        if (flag12) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.set_uMaxWid(200.0);
        e.clampInScreen = true;
        var item: tool.InventItem = this.item;
        var price: Null<Int> = (this.price > 0 ? this.price : null);
        e.newItem(item, price, null);
        this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
    }

    public override function postUpdate(): Void {
    super.postUpdate();
    var spr: HSprite = this.spr;
    var y: Float = spr.y + (Math.sin(this.__uid + pr.Game.ME.ftime * 0.05) * 3.0 - 4.0);
    spr.y = y;
    if (this.largeTip != null && this.largeTip.visible) {
        this._level.viewport.vertical = -50.0;
    }
    if (this.item != null) {
        var icon: Icon = this.icon;
        icon.x = this.spr.x;
        icon.y = this.spr.y - this.hei * 0.5;
        if (this.oldMoney != this._level.game.data.money) {
            this.oldMoney = this._level.game.data.money;
            this.pText.set_textColor((this._level.game.data.money >= this.price ? cast Text.COLORS.get("GO") : cast Text.COLORS.get("LO")));
        }
        if (!this.cd._hasSetF(146800640, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.itemTierAura(this.spr.x, this.spr.y - this.hei * 0.5, this.item);
        }
        if (this.item.getUpgradeLevel() > 0 && !this.cd._hasSetF(627048448, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.itemUpgradeAura(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 8.0, this.item);
        }
    }
    if (this.price > 0 && !this.permanentLT.visible) {
        this.permanentLT.show();
    } else {
        if (this.price <= 0 && this.permanentLT.visible) {
            this.permanentLT.hide();
        }
    }
}

    public override function dispose(): Void {
        super.dispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(this.isOnScreen);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.item.isUsefulFor(by)) {
            super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
        } else {
            if (this._level.game.data.money >= this.price) {
                if (!this.get_isMimic()) {
                    this.checkForMimic();
                }
                if (this.get_isMimic()) {
                    var itemDrop: en.inter.ItemDrop;
                    itemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, this.item, false, false);
                    itemDrop.init();
                    var itemDropCd: tool.Cooldown;
                    itemDropCd = itemDrop.cd;
                    itemDropCd._setF(425721856, 99999.0 * itemDrop.cd.baseFps, false);
                    this.mimicManager.itemToEat = itemDrop;
                    this.mimicManager.setItemReward(this.item, (this.item.isHealingOrFlask() ? 2 : 1));
                    this.mimicManager.triggerMimic();
                    this.buy(by, false);
                } else {
                    by.pickItem(this, this.item, (this_) -> {
        if (this_) {
            this.buy(by);
        }
        return;
    });
                }
            } else {
                if (!this.cd._hasSetF(629145600, this.cd.baseFps, false)) {
                    super.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
                    this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
                }
            }
        }
    }

    public function buy(h: en.Hero, showFx: Bool = true): Void {
        h.substractMoney(this.price);
        h.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: this.price }), 16744448);
        if (showFx) {
            this._level.fx.buyItem((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.item);
        }
        var la: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playUIEvent((cast loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.item = null;
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        this._level.game.addScore(this, Std.int(cast 50));
        super.destroy();
    }

    public function replaceItem(newItem: tool.InventItem): Void {
        var item: h2d.Tile;
        this.item = newItem;
        switch (this.item.kind) {
            case Weapon(enumParam69):
                item = Assets.getItem(enumParam69);
            case Active(enumParam70):
                item = Assets.getItem(enumParam70);
            case Talisman(enumParam71):
                item = Assets.getItem(enumParam71);
            case BagItem(enumParam72):
                item = Assets.getItem(enumParam72);
            case __D_Passive:
                item = null;
            case Consumable(enumParam73):
                item = Assets.getItem(enumParam73);
            case PreciousLoot(enumParam74):
                item = Assets.getItem(enumParam74);
            case Meta(enumParam75):
                item = Assets.getItem(enumParam75);
            case Perk(enumParam76):
                item = Assets.getItem(enumParam76);
            case Skin(enumParam77):
                item = Assets.getItem(enumParam77);
            case Head(enumParam78):
                item = Assets.getItem(enumParam78);
            case Aspect(enumParam79):
                item = Assets.getItem(enumParam79);
            case BossRushStatueUnlock(enumParam80):
                item = Assets.getItem(enumParam80);
        }
        this.icon.tile = item;
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(iconTile.height);
        if (this.isOnScreen) {
            this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 12533951, null, null);
        }
    }

    public function patchUsingOptions(): Void {
        if (this.item == null) {
            return;
        }
        if (this.item.isWrongHealingKind()) {
            this.replaceItem(tool.InventItem.fixHealingKind(this.item));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.item != null && !this.cd._hasSetF(452984832, this.cd.baseFps, false)) {
            this.patchUsingOptions();
        }
    }

    public function checkForMimic(): Void {
        if (!Main.ME.options.assistMode.lockMimicSpawn) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6106) : Array<en.ShopMimicManager>)) {
                var roomAt: Room;
                if (e._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                    roomAt = levelMap.getRoomAt(e.cx, e.cy);
                }
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                if (roomAt == roomAt2) {
                    this.mimicManager = e;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShopBooth.__eclids;
    }
}
