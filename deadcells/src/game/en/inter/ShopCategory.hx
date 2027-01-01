// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import ui.Position;
import ui.Tooltip;

class ShopCategory extends en.Interactive {
    public static var __eclids: Array<Int> = [26073, 47977, 38538];

    public var icon: h2d.Bitmap;
    @:s public var cat: String;

    public function new(lvl: pr.Level, x: Int, y: Int, t: String) {
        super(lvl, x, y);
        this.cat = t;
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
        if (this.cat == null) {
            t = Assets.gameElements.getTile("shopCatReroll");
        } else {
            var cat: String = this.cat;
            switch (cat) {
                case "Brutality":
                    cat = "ColorlessBrutality";
                case "Survival":
                    cat = "ColorlessSurvival";
                case "Tactic":
                    cat = "ColorlessTactic";
            }
            var truelleData = Data.truelle.byId.get(cat);
            t = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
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
        if (this.cat == null) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = this.getLevelMap();
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.merchant == null) {
                return Lang.t._("Aléatoire");
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = this.getLevelMap();
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            var enumIndex: Int = Type.enumIndex(roomAt2.merchant.type);
            switch (enumIndex) {
                case 0, 2, 4:
                    return Lang.t._("Aléatoire");
                case 1:
                    return Lang.t._("Capacités aléatoires");
                case 3:
                    return Lang.t._("Armes aléatoires");
                default:
                    return Lang.getTierName(this.cat);
            }
        }
        return Lang.getTierName(this.cat);
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            return by.sightCheck(this, flag);
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: Tooltip = super.createLargeTip(null);
        e.offset = 20;
        e.pos = Position.Top;
        var cat: String = this.cat;
        if (cat == null) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = this.getLevelMap();
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.merchant == null) {
                cat = Lang.t._("Obtenir des équipements aléatoires (Choix définitif).");
            } else {
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = this.getLevelMap();
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                var enumIndex: Int;
                enumIndex = Type.enumIndex(roomAt2.merchant.type);
                switch (enumIndex) {
                    case 0, 2, 4:
                        cat = Lang.t._("Obtenir des équipements aléatoires (Choix définitif).");
                    case 1:
                        cat = Lang.t._("Obtenir des Capacités aléatoires (Choix définitif).");
                    case 3:
                        cat = Lang.t._("Obtenir des Armes aléatoires (Choix définitif)");
                }
            }
            e.text(cat, null, null);
        } else {
            e.text(Lang.t._("Obtenir des objets de la catégorie ::c:: (Choix définitif).",{ c: this.getCategoryName() }), null, null);
        }
        e.activate(Lang.t._("Sélectionner"), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon: h2d.Bitmap = this.icon;
        var cellX: Float = this.cx + this.xr;
        var y: Float = (this.cy + this.yr) * 24.0 - 55.0 + 2.0 * Math.cos(pr.Game.ME.ftime * 0.06 + this.__uid);
        icon.x = cellX * 24.0;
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
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.mechanism2, cast 1, null, null);
        var left: Int = this.cx;
        var e: en.inter.ShopCategory = null;
        for (e2 in this._level.getEntities(en.inter.ShopCategory)) {
            e = e2;
            var n2: Int;
            if (e._level == null) {
                n2 = -1;
            } else {
                var levelMap: LevelMap = e.getLevelMap();
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                n2 = cellToRoom;
            }
            var n3: Int;
            if (this._level == null) {
                n3 = -1;
            } else {
                var levelMap2: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                n3 = cellToRoom2;
            }
            if (n2 == n3) {
                var eCx2: Int = e.cx;
                var eCx4: Int = (eCx2 < left ? eCx2 : left);
                left = eCx4;
            }
        }
        var x: Int = left;
        var n: Int = Std.int(cast Const.value0("MaxShopItems"));
        var i: Int = 0;
        while (n > 0) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap3: LevelMap = this.getLevelMap();
                roomAt = levelMap3.getRoomAt(this.cx, this.cy);
            }
            if (i >= roomAt.merchant.items.length) {
                break;
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap4: LevelMap = this.getLevelMap();
                roomAt2 = levelMap4.getRoomAt(this.cx, this.cy);
            }
            var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; } = roomAt2.merchant.items[i];
            if (this.cat != null && mi.cat != this.cat) {
                i++;
            } else {
                var e: en.inter.ShopBooth = new en.inter.ShopBooth(this._level, x, this.cy, mi.i, mi.p);
                e.init();
                var fx2: Fx = this._level.fx;
                var e1Cx: Int = e.cx;
                var e1Cx2: Float = e.cx;
                var e1Xr: Float = e.xr;
                var value: Float = e1Cx2 + e.xr;
                var e1Cy: Int = e.cy;
                var e1Cy2: Float = e.cy;
                var e1Yr: Float = e.yr;
                var value2: Float = e1Cy2 + e.yr;
                var e1Hei: Float = e.hei;
                fx2.shopReroll(value * 24.0, value2 * 24.0 - e.hei * 0.5, 16754176);
                n--;
                x += Std.int(cast Const.value0("ShopItemDistance"));
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap5: LevelMap = this.getLevelMap();
                    roomAt3 = levelMap5.getRoomAt(this.cx, this.cy);
                }
                roomAt3.merchant.items.splice(i, 1);
            }
        }
        for (e2 in this._level.getEntities(en.inter.ShopReroll)) {
            var n4: Int;
            if (e2._level == null) {
                n4 = -1;
            } else {
                var levelMap6: LevelMap = e2.getLevelMap();
                var e2Cx: Int = e2.cx;
                var e2Cy: Int = e2.cy;
                var cellToRoom3: Int = (e2Cx >= 0 && e2Cx < levelMap6.wid && e2Cy >= 0 && e2Cy < levelMap6.hei ? levelMap6.cellToRoom[e2Cx + e2Cy * levelMap6.wid] : -1);
                n4 = cellToRoom3;
            }
            var n5: Int;
            if (this._level == null) {
                n5 = -1;
            } else {
                var levelMap7: LevelMap = this.getLevelMap();
                var cx3: Int = this.cx;
                var cy3: Int = this.cy;
                var cellToRoom4: Int = (cx3 >= 0 && cx3 < levelMap7.wid && cy3 >= 0 && cy3 < levelMap7.hei ? levelMap7.cellToRoom[cx3 + cy3 * levelMap7.wid] : -1);
                n5 = cellToRoom4;
            }
            if (n4 == n5) {
                e2.visible = true;
                e2.cat = this.cat;
            }
        }
        for (e in this._level.getEntities(en.inter.ShopCategory)) {
            var n6: Int;
            if (e._level == null) {
                n6 = -1;
            } else {
                var levelMap8: LevelMap = e.getLevelMap();
                var eCx3: Int = e.cx;
                var eCy2: Int = e.cy;
                var cellToRoom5: Int = (eCx3 >= 0 && eCx3 < levelMap8.wid && eCy2 >= 0 && eCy2 < levelMap8.hei ? levelMap8.cellToRoom[eCx3 + eCy2 * levelMap8.wid] : -1);
                n6 = cellToRoom5;
            }
            var n7: Int;
            if (this._level == null) {
                n7 = -1;
            } else {
                var levelMap9: LevelMap = this.getLevelMap();
                var cx4: Int = this.cx;
                var cy4: Int = this.cy;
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
        return en.inter.ShopCategory.__eclids;
    }
}
