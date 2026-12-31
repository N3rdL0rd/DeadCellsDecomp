// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import ui.Position;
import ui.Tooltip;

class OldShopCategory extends en.Interactive {
    public static var __eclids: Array<Int> = [56343, 47977, 38538];

    public var icon: h2d.Bitmap;
    @:s public var oldCat: Null<Int>;

    public function new(lvl: pr.Level, x: Int, y: Int, g: Null<Int>) {
        super(lvl, x, y);
        this.oldCat = g;
        this.xr = 0.5;
        this.frict = 0.7;
        this.hei = 38.400000000000006;
        this.baseWeight = 0.0;
        super.setAffectS(31, 99999.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "shopCatStele", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        super.setGlowColor(16416773, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainAction");
        var t: h2d.Tile;
        if (this.oldCat == null) {
            t = Assets.gameElements.getTile("shopCatReroll");
        } else {
            var oldCat: Null<Int> = this.oldCat;
            var str: String;
            if (oldCat == null) {
                str = "todoRed";
            } else {
                var oldCat3: Int;
                oldCat3 = cast(oldCat, Int);
                str = switch (oldCat3) {
                    case 0: "shopCatDeploy";
                    case 1: "shopCatGrenade";
                    case 3: "shopCatMisc";
                    case 4: "shopCatMelee";
                    case 5: "shopCatRanged";
                    case 6: "shopCatShield";
                    default: "todoRed";
                }
            }
            t = Assets.gameElements.getTile(str);
        }
        this.icon = new h2d.Bitmap(t, null);
        var iconTile: h2d.Tile = this.icon.tile;
        iconTile.dx = -Std.int(0.5 * iconTile.width);
        iconTile.dy = -Std.int(0.5 * iconTile.height);
        this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
        super.setPermanentLightTip(this.getCategoryName(), null, null);
        this.pText.set_textAlign(h2d.Text.Align.MultilineCenter);
        var permanentLT2: LightTip = this.permanentLT;
        permanentLT2.uWidText = 70;
        permanentLT2.onResize();
    }

    public function getCategoryName(): String {
        var oldCat: Null<Int>;
        var oldCat2: Int;
        if (this.oldCat == null) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.merchant == null) {
                return GetText.inlineL113(Lang.t, "Aléatoire", null);
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            switch (Type.enumIndex(roomAt2.merchant.type)) {
                case 0, 2, 4:
                    return GetText.inlineL113(Lang.t, "Aléatoire", null);
                case 1:
                    return GetText.inlineL113(Lang.t, "Capacités aléatoires", null);
                case 3:
                    return GetText.inlineL113(Lang.t, "Armes aléatoires", null);
            }
        }
        oldCat = this.oldCat;
        if (oldCat == null) {
            return GetText.inlineL113(Lang.t, "???", null);
        }
        oldCat2 = cast(oldCat, Int);
        switch (oldCat2) {
            case 0:
                return GetText.inlineL113(Lang.t, "Pièges déployés", null);
            case 1:
                return GetText.inlineL113(Lang.t, "Grenades", null);
            case 3:
                return GetText.inlineL113(Lang.t, "Capacités diverses", null);
            case 4:
                return GetText.inlineL113(Lang.t, "Mêlée", null);
            case 5:
                return GetText.inlineL113(Lang.t, "Distance", null);
            case 6:
                return GetText.inlineL113(Lang.t, "Boucliers", null);
            default:
                return GetText.inlineL113(Lang.t, "???", null);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var hasColl: Bool;
        if (super.canBeActivated(by)) {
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
        var inlineL113: String;
        var roomAt: Room;
        var levelMap: LevelMap;
        var n: Int;
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.offset = 20;
        e.pos = Position.Top;
        if (this.oldCat == null) {
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt2.merchant == null) {
                inlineL113 = GetText.inlineL113(Lang.t, "Obtenir des équipements aléatoires (Choix définitif).", null);
            } else {
                if (this._level == null) {
                    roomAt = null;
                } else {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    roomAt = levelMap.getRoomAt(this.cx, this.cy);
                }
                switch (roomAt.merchant.type) {
                    case level.MerchantType.Mini, level.MerchantType.Heals, level.MerchantType.Talismans:
                        inlineL113 = GetText.inlineL113(Lang.t, "Obtenir des équipements aléatoires (Choix définitif).", null);
                    case level.MerchantType.Actives:
                        inlineL113 = GetText.inlineL113(Lang.t, "Obtenir des Capacités aléatoires (Choix définitif).", null);
                    case level.MerchantType.Weapons:
                        inlineL113 = GetText.inlineL113(Lang.t, "Obtenir des Armes aléatoires (Choix définitif)", null);
                }
            }
            e.text(inlineL113, null, null);
        } else {
            e.text(GetText.inlineL113(Lang.t, "Obtenir des objets de la catégorie ::c:: (Choix définitif).", { _c: this.getCategoryName() }), null, null);
        }
        e.activate(GetText.inlineL113(Lang.t, "Sélectionner", null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon: h2d.Bitmap = this.icon;
        var value: Float = this.cx + this.xr;
        var y: Float = (this.cy + this.yr) * 24.0 - 55.0 + 2.0 * Math.cos(pr.Game.ME.ftime * 0.06 + this.__uid);
        icon.x = value * 24.0;
        icon.y = y;
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: h2d.Bitmap = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.icon.set_visible(!this.isOutOfGame);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/mechanism2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        var left: Int = this.cx;
        var e: en.inter.OldShopCategory = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56343) : Array<en.inter.OldShopCategory>)) {
            e = e_it;
            var n2: Int;
            if (e._level == null) {
                n2 = -1;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                n2 = cellToRoom;
            }
            var n3: Int;
            if (this._level == null) {
                n3 = -1;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                n3 = cellToRoom2;
            }
            if (n2 == n3) {
                var eCx2: Int;
                eCx2 = e.cx;
                var eCx4: Int = (eCx2 < left ? eCx2 : left);
                left = eCx4;
            }
        }
        var x: Int = left;
        var n: Int = Std.int(cast 3);
        var i: Int = 0;
        while (n > 0) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap3.getRoomAt(this.cx, this.cy);
            }
            if (i >= roomAt.merchant.items.length) {
                break;
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap4.getRoomAt(this.cx, this.cy);
            }
            var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
            mi = roomAt2.merchant.items[i];
            if (this.oldCat != null && mi.oldCat != this.oldCat) {
                i++;
            } else {
                var e1: en.inter.ShopBooth = new en.inter.ShopBooth(this._level, x, this.cy, mi.i, mi.p);
                e1.init();
                var fx2: Fx = this._level.fx;
                var e1Cx: Int = e1.cx;
                var e1Cx2: Float = e1.cx;
                var e1Xr: Float = e1.xr;
                var value: Float = e1Cx2 + e1.xr;
                var e1Cy: Int = e1.cy;
                var e1Cy2: Float = e1.cy;
                var e1Yr: Float = e1.yr;
                var value2: Float = e1Cy2 + e1.yr;
                var e1Hei: Float = e1.hei;
                fx2.shopReroll(value * 24.0, value2 * 24.0 - e1.hei * 0.5, 16754176);
                n--;
                x += Std.int(cast 3);
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap5.getRoomAt(this.cx, this.cy);
                }
                roomAt3.merchant.items.splice(i, 1);
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32699) : Array<en.inter.ShopReroll>)) {
            var n4: Int;
            if (e2._level == null) {
                n4 = -1;
            } else {
                var levelMap6: LevelMap = (e2._level == null ? null : e2._level.map);
                var e2Cx: Int;
                e2Cx = e2.cx;
                var e2Cy: Int;
                e2Cy = e2.cy;
                var cellToRoom3: Int = (e2Cx >= 0 && e2Cx < levelMap6.wid && e2Cy >= 0 && e2Cy < levelMap6.hei ? levelMap6.cellToRoom[e2Cx + e2Cy * levelMap6.wid] : -1);
                n4 = cellToRoom3;
            }
            var n5: Int;
            if (this._level == null) {
                n5 = -1;
            } else {
                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var cellToRoom4: Int = (cx3 >= 0 && cx3 < levelMap7.wid && cy3 >= 0 && cy3 < levelMap7.hei ? levelMap7.cellToRoom[cx3 + cy3 * levelMap7.wid] : -1);
                n5 = cellToRoom4;
            }
            if (n4 == n5) {
                e2.visible = true;
                e2.oldCat = this.oldCat;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56343) : Array<en.inter.OldShopCategory>)) {
            var n6: Int;
            if (e._level == null) {
                n6 = -1;
            } else {
                var levelMap8: LevelMap = (e._level == null ? null : e._level.map);
                var eCx3: Int;
                eCx3 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var cellToRoom5: Int = (eCx3 >= 0 && eCx3 < levelMap8.wid && eCy2 >= 0 && eCy2 < levelMap8.hei ? levelMap8.cellToRoom[eCx3 + eCy2 * levelMap8.wid] : -1);
                n6 = cellToRoom5;
            }
            var n7: Int;
            if (this._level == null) {
                n7 = -1;
            } else {
                var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int;
                cx4 = this.cx;
                var cy4: Int;
                cy4 = this.cy;
                var cellToRoom6: Int = (cx4 >= 0 && cx4 < levelMap9.wid && cy4 >= 0 && cy4 < levelMap9.hei ? levelMap9.cellToRoom[cx4 + cy4 * levelMap9.wid] : -1);
                n7 = cellToRoom6;
            }
            if (n6 == n7) {
                e.destroy();
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.OldShopCategory.__eclids;
    }
}
