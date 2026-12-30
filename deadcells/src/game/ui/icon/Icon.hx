// This file has been completely decompiled.
package ui.icon;

import ui.icon.PerkIcon;
import ui.icon.ScrollUpIcon;

class Icon extends h2d.Bitmap {
    public var foreground: h2d.Bitmap;

    public function new(tile: h2d.Tile, parent: h2d.Object) {
        super(tile, parent);
    }

    public static function createItemIcon(itemKind: String, parent: h2d.Object): Icon {
        var tile: h2d.Tile = Assets.getItem(itemKind);
        var icon: Icon;
        var itemInf: Rows.ItemRow2 = Data.item.byId.get(itemKind);
        var group: Int = itemInf.group;
        var tierKind: String;
        switch (group) {
            case 8:
                icon = switch (itemKind) {
                    case "BrutalityUp", "SurvivalUp", "TacticUp": new ScrollUpIcon(tile, parent);
                    default: new Icon(tile, parent);
                }
            case 10:
                icon = switch (itemKind) {
                    case "AllUp", "BSUp", "BTUp", "BrutalityStuff", "SurvivalStuff", "TSUp", "TacticStuff": new ScrollUpIcon(tile, parent);
                    default: new Icon(tile, parent);
                }
            case 12:
                var tier: { var color: Int; var icon: Rows.ItemRowIcon; var id: String; } = (cast itemInf : Data.Item).tier1;
                if (tier == null) {
                    tierKind = null;
                } else {
                    tierKind = tier.id;
                }
                icon = new PerkIcon(tierKind, tile, parent);
            default:
                icon = new Icon(tile, parent);
        }
        return icon;
    }

    public static function createMobIcon(mobKind: String, parent: h2d.Object): Icon {
        var tile: h2d.Tile = Assets.getMob(mobKind);
        return new Icon(tile, parent);
    }

    public function addForeground(tile: h2d.Tile): Void {
        this.removeForegound();
        this.foreground = new h2d.Bitmap(tile, this);
    }

    public function removeForegound(): Void {
        if (this.foreground == null) {
            return;
        }
        var foreground2: h2d.Bitmap = this.foreground;
        if (foreground2 != null && foreground2.parent != null) {
            foreground2.parent.removeChild(foreground2);
        }
        this.foreground = null;
    }

    public function setCenterRatio(px: Float = 0.5, py: Float = 0.5): Void {
        var tile2: h2d.Tile = this.tile;
        tile2.dx = -Std.int(px * tile2.width);
        tile2.dy = -Std.int(py * tile2.height);
        if (this.foreground == null) {
            return;
        }
        var foregroundTile: h2d.Tile = this.foreground.tile;
        foregroundTile.dx = -Std.int(px * foregroundTile.width);
        foregroundTile.dy = -Std.int(py * foregroundTile.height);
    }

    public function scaleToSize(w: Int, h: Int): Void {
        this.tile.scaleToSize(w, h);
        if (this.foreground == null) {
            return;
        }
        this.foreground.tile.scaleToSize(w, h);
    }
}
