// This file has been completely decompiled.
package ui.icon;

import ui.icon.PerkIcon;
import ui.icon.ScrollUpIcon;

class Icon extends h2d.Bitmap {
    public var foreground: h2d.Bitmap;

    public function new(tile: h2d.Tile, parent: h2d.Object<Dynamic>) {
        super(tile, parent);
    }

    public static function createItemIcon(itemKind: String, parent: h2d.Object<Dynamic>): Icon {
        var tile: h2d.Tile = Assets.getItem(itemKind);
        var icon: Icon;
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(itemKind);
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
                var tier: { var color: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; } = (cast itemInf : Data.Item).tier1;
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

    public static function createMobIcon(mobKind: String, parent: h2d.Object<Dynamic>): Icon {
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
