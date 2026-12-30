// This file has been completely decompiled.
package ui.sel;

import libs.data.GetText;
import ui.Text;
import ui.sel.BiomeSelector;

class BiomeDifficultySelector extends BiomeSelector {
    public var depthText: Text;
    public var difficultyText: Text;
    public var recommendedScrollsText: Text;
    public var gearLevelText: Text;

    public function new(groups: Array<Int>, validateCb: (({ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Rows.LevelRow2; var mobTier: Int; var name: String; var scrollUps: Int; }) -> Void), preSelectedBiome: String) {
        super(groups, validateCb, preSelectedBiome);
    }

    public override function initGrid(): Void {
        super.initGrid();
    }

    public override function initRightFlow(): Void {
        super.initRightFlow();
        this.depthText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.depthText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.depthText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.depthText);
        this.difficultyText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.difficultyText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.difficultyText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.difficultyText);
        this.recommendedScrollsText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.recommendedScrollsText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.recommendedScrollsText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.recommendedScrollsText);
        this.gearLevelText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.gearLevelText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.gearLevelText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.root.addChild(this.gearLevelText);
    }

    public override function updateRightFlow(): Void {
        super.updateRightFlow();
        var locked: Bool = super.isEntryLocked(super.getEntryAt(this.curX, this.curY).i);
        this.depthText.set_text(Lang.t.get("U34_MAP_DEPTH : ::v::", { _v: locked ? 0 : super.get_curBiome().level.mapDepth }));
        this.difficultyText.set_text(Lang.t.get("U34_MOBS_DIFFICULTY : ::v::", { _v: locked ? 0 : super.get_curBiome().mobTier }));
        this.recommendedScrollsText.set_text(Lang.t.get("U34_RECOMMENDED_SCROLLS : ::v::", { _v: locked ? 0 : super.get_curBiome().scrollUps }));
        this.gearLevelText.set_text(Lang.t.get("U34_GEAR_LEVEL : ::v::", { _v: locked ? 0 : super.get_curBiome().gearLevel }));
        this.updateTextsPosition();
    }

    public override function updateTextsPosition(resize: Bool = false): Void {
        super.updateTextsPosition(resize);
        if (resize) {
            super.resizeText(this.depthText);
            super.resizeText(this.difficultyText);
            super.resizeText(this.recommendedScrollsText);
            super.resizeText(this.gearLevelText);
        }
        super.centerText(this.depthText, 40.0);
        super.centerText(this.difficultyText, 75.0);
        super.centerText(this.recommendedScrollsText, 110.0);
        super.centerText(this.gearLevelText, 145.0);
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "U34_COPY_BIOME_DIFFICULTY", null);
    }
}
