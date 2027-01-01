// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import ui.TierSelectFree;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GradientHiLo;

class TrainingTierChooser extends en.Interactive {
    public static var __eclids: Array<Int> = [28610, 47977, 38538];

    public var brutalitySprite: HSprite;
    public var tacticSprite: HSprite;
    public var survivalSprite: HSprite;
    public var brutalityGlow: GradientHiLo;
    public var tacticGlow: GradientHiLo;
    public var survivalGlow: GradientHiLo;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.onScreenPadding = 120;
    }

    public function get_training(): tool.training.TrainingMode {
        return this._level.game.training;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        super.initSprite(lib, "scrollerHotel", 0.5, cast 1, dpRoomBack, null, null, ImageExtender.toNormalMap(hxd.Res.atlas.bossRushZone_n));
        var lib2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite: HSprite = lib2.h_get("scrollerHotelGlow", 0, 0.5, 1, this.spr);
        this.brutalitySprite = hSprite;
        var lib3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite2: HSprite = lib3.h_get("scrollerHotelGlow", 1, 0.5, 1, this.spr);
        this.tacticSprite = hSprite2;
        var lib4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite3: HSprite = lib4.h_get("scrollerHotelGlow", 2, 0.5, 1, this.spr);
        this.survivalSprite = hSprite3;
        this.brutalityGlow = new GradientHiLo(0, 0, null);
        this.tacticGlow = new GradientHiLo(0, 0, null);
        this.survivalGlow = new GradientHiLo(0, 0, null);
        (cast this.brutalitySprite.addShader(this.brutalityGlow) : GradientHiLo);
        (cast this.tacticSprite.addShader(this.tacticGlow) : GradientHiLo);
        (cast this.survivalSprite.addShader(this.survivalGlow) : GradientHiLo);
        this.applyShaderColors();
    }

    public function applyShaderColors(): Void {
        var brutalityColor: Int = Main.ME.options.getTierColor("Brutality");
        var tacticColor: Int = Main.ME.options.getTierColor("Tactic");
        var survivalColor: Int = Main.ME.options.getTierColor("Survival");
        var activatedColor: Int = 2500647;
        var brutalityGlowHiColor__: h3d.Vector = this.brutalityGlow.hiColor;
        brutalityGlowHiColor__.x = 1.0;
        brutalityGlowHiColor__.y = 1.0;
        brutalityGlowHiColor__.z = 1.0;
        brutalityGlowHiColor__.w = 1.0;
        var brutalityGlowLoColor__: h3d.Vector = this.brutalityGlow.loColor;
        brutalityGlowLoColor__.x = (brutalityColor >>> 16 & 255) / 255.0;
        brutalityGlowLoColor__.y = (brutalityColor >>> 8 & 255) / 255.0;
        brutalityGlowLoColor__.z = (brutalityColor & 255) / 255.0;
        brutalityGlowLoColor__.w = (brutalityColor >>> 24) / 255.0;
        var tacticGlowHiColor__: h3d.Vector = this.tacticGlow.hiColor;
        tacticGlowHiColor__.x = 1.0;
        tacticGlowHiColor__.y = 1.0;
        tacticGlowHiColor__.z = 1.0;
        tacticGlowHiColor__.w = 0.0;
        var tacticGlowLoColor__: h3d.Vector = this.tacticGlow.loColor;
        tacticGlowLoColor__.x = (tacticColor >>> 16 & 255) / 255.0;
        tacticGlowLoColor__.y = (tacticColor >>> 8 & 255) / 255.0;
        tacticGlowLoColor__.z = (tacticColor & 255) / 255.0;
        tacticGlowLoColor__.w = (tacticColor >>> 24) / 255.0;
        var survivalGlowHiColor__: h3d.Vector = this.survivalGlow.hiColor;
        survivalGlowHiColor__.x = 1.0;
        survivalGlowHiColor__.y = 1.0;
        survivalGlowHiColor__.z = 1.0;
        survivalGlowHiColor__.w = 0.0;
        var survivalGlowLoColor__: h3d.Vector = this.survivalGlow.loColor;
        survivalGlowLoColor__.x = (survivalColor >>> 16 & 255) / 255.0;
        survivalGlowLoColor__.y = (survivalColor >>> 8 & 255) / 255.0;
        survivalGlowLoColor__.z = (survivalColor & 255) / 255.0;
        survivalGlowLoColor__.w = (survivalColor >>> 24) / 255.0;
    }

    public override function onApplyOptions(): Void {
        this.applyShaderColors();
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t._("U34_CHOOSE_TRAINING_SCROLLS"), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        new TierSelectFree(by, this, 45, this.get_training().recommendedScrolls, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingTierChooser.__eclids;
    }
}
