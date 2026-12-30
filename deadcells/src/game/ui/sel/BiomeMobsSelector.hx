// This file has been completely decompiled.
package ui.sel;

import libs.data.GetText;
import ui.icon.Icon;
import ui.sel.BiomeSelector;

class BiomeMobsSelector extends BiomeSelector {
    public var mobsFlow: h2d.Flow;
    public var mobs: Array<String>;
    public var mobsIcons: Array<Icon>;

    public function new(groups: Array<Int>, validateCb: (({ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; }) -> Void), preSelectedBiome: String) {
        super(groups, validateCb, preSelectedBiome);
    }

    public override function initGrid(): Void {
        super.initGrid();
    }

    public override function initRightFlow(): Void {
        super.initRightFlow();
        this.mobsFlow = new h2d.Flow(null);
        var mobsFlow2: h2d.Flow = this.mobsFlow;
        var globalRightFlowCenterX: Float = super.get_globalRightFlowCenterX();
        var globalRightFlowCenterY: Float = super.get_globalRightFlowCenterY();
        mobsFlow2.x = globalRightFlowCenterX;
        mobsFlow2.y = globalRightFlowCenterY;
        this.mobsFlow.set_horizontalAlign(this.mobsFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle));
        this.mobsFlow.set_maxWidth(this.rightFlow.maxWidth);
        this.root.addChild(this.mobsFlow);
        this.mobs = ([] : Array<String>);
        this.mobsIcons = ([] : Array<Icon>);
    }

    public override function updateRightFlow(): Void {
        super.updateRightFlow();
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
        var icon: Icon;
        var curBiome: { var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; } = super.get_curBiome();
        var biomeId: String;
        biomeId = curBiome.id;
        var row: Rows.LevelRow2 = cast dataLevel.byId.get(biomeId);
        var biomeMobs: Array<Rows.LevelMobsRow> = cast row.mobs;
        var icon: Icon;
        for (icon_it in this.mobsIcons) {
            icon = icon_it;
            this.rightFlow.removeChild(icon);
        }
        this.mobs = ([] : Array<String>);
        this.mobsIcons = ([] : Array<Icon>);
        for (mob in biomeMobs) {
            var known: Array<String> = this.mobs;
            var id2: String;
            id2 = (mob : Data.Level_mobs).mob.id;
            var var46: Int;
            var46 = -1;
            var var47: Int;
            var47 = -1;
            for (var26 in known) {
                var47++;
                if (var26 == id2) {
                    var46 = var47;
                    break;
                }
            }
            if (var46 >= 0) {
                continue;
            }
            this.mobs.push((mob : Data.Level_mobs).mob.id);
            icon = Icon.createMobIcon((mob : Data.Level_mobs).mob.id, this.rightFlow);
            var var57: Float;
            var57 = this.get_pixelScale() / 2.0;
            icon.scaleX = var57;
            icon.scaleY = var57;
            this.mobsIcons.push(icon);
        }
        this.rightFlow.reflow();
    }

    public override function updateTextsPosition(resize: Bool = false): Void {
        super.updateTextsPosition(resize);
    }

    public override function onResize(): Void {
        super.onResize();
        this.mobsFlow.reflow();
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "U34_CHOOSE_MOBS_PRESET", null);
    }
}
