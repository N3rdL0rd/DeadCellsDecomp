// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import ui.sel.BiomeDifficultySelector;

typedef BiomePreset = {
    var bitmap: h2d.Bitmap;
    var gearLevel: Int;
    var id: String;
    var level: Data.Level;
    var mobTier: Int;
    var name: String;
    var scrollUps: Int;
}

class TrainingDifficultyChooser extends en.Interactive {
    public static var __eclids: Array<Int> = [24121, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
    }

    public var training(get, never): tool.training.TrainingMode;
    public function get_training(): tool.training.TrainingMode {
        return this._level.game.training;
    }

    public override function init(): Void {
        super.init();
        super.setAffectS(31, 99999.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "switchBiomeDiff", null, null, null, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t._("U34_CHOOSE_TRAINING_SCALING"), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        new BiomeDifficultySelector([0], this.setTrainingParameters, this.training.globalBiome);
    }

    public function setTrainingParameters(biomePreset: BiomePreset): Void {
        this.training.globalBiome = biomePreset.id;
        this.training.recommendedScrolls = biomePreset.scrollUps;
        this.training.weaponLevel = biomePreset.gearLevel - 1;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingDifficultyChooser.__eclids;
    }
}
