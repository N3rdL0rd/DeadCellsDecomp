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

    public function new(groups: Array<Int>, validateCb: (({ var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }; var mobTier: Int; var name: String; var scrollUps: Int; }) -> Void), preSelectedBiome: String) {
        super(groups, validateCb, preSelectedBiome);
    }

    public override function initGrid(): Void {
        super.initGrid();
    }

    public override function initRightFlow(): Void {
        super.initRightFlow();
        this.depthText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.depthText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.depthText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.depthText);
        this.difficultyText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.difficultyText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.difficultyText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.difficultyText);
        this.recommendedScrollsText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.recommendedScrollsText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.recommendedScrollsText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.recommendedScrollsText);
        this.gearLevelText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.gearLevelText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.gearLevelText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.gearLevelText);
    }

    public override function updateRightFlow(): Void {
        var var15: Int;
        var var23: Int;
        var var32: Int;
        var var41: Int;
        super.updateRightFlow();
        var locked: Bool = super.isEntryLocked(super.getEntryAt(this.curX, this.curY).i);
        var depthText2: Text = this.depthText;
        var langT: GetText = Lang.t;
        if (locked) {
            var15 = 0;
        } else {
            var15 = super.get_curBiome().level.mapDepth;
        }
        depthText2.set_text(GetText.inlineL113(langT, "U34_MAP_DEPTH : ::v::", { _v: var15 }));
        var difficultyText2: Text = this.difficultyText;
        var langT2: GetText = Lang.t;
        if (locked) {
            var23 = 0;
        } else {
            var23 = super.get_curBiome().mobTier;
        }
        difficultyText2.set_text(GetText.inlineL113(langT2, "U34_MOBS_DIFFICULTY : ::v::", { _v: var23 }));
        var recommendedScrollsText2: Text = this.recommendedScrollsText;
        var langT3: GetText = Lang.t;
        if (locked) {
            var32 = 0;
        } else {
            var32 = super.get_curBiome().scrollUps;
        }
        recommendedScrollsText2.set_text(GetText.inlineL113(langT3, "U34_RECOMMENDED_SCROLLS : ::v::", { _v: var32 }));
        var gearLevelText2: Text = this.gearLevelText;
        var langT4: GetText = Lang.t;
        if (locked) {
            var41 = 0;
        } else {
            var41 = super.get_curBiome().gearLevel;
        }
        gearLevelText2.set_text(GetText.inlineL113(langT4, "U34_GEAR_LEVEL : ::v::", { _v: var41 }));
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
