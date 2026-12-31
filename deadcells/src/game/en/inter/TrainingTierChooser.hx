// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import ui.TierSelectFree;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var get2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "scrollerHotel", 0.5, cast 1, dpRoomBack, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/bossRushZone_n.png", hxd.res.Image) : hxd.res.Image)));
        var get3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        var smooth = null;
        var spr2: h2d.Object = this.spr;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(get3, "scrollerHotelGlow", n);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.brutalitySprite = hSprite;
        var get4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n2: Null<Int> = 1;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        var smooth2 = null;
        var spr3: h2d.Object = this.spr;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(get4, "scrollerHotelGlow", n2);
        if (spr3 != null) {
            spr3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.tacticSprite = hSprite2;
        var get5: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n3: Null<Int> = 2;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        var smooth3 = null;
        var spr4: h2d.Object = this.spr;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(get5, "scrollerHotelGlow", n3);
        if (spr4 != null) {
            spr4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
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
        e.addActivate(GetText.inlineL113(Lang.t, "U34_CHOOSE_TRAINING_SCROLLS", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        new TierSelectFree(by, this, 45, this.get_training().recommendedScrolls, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingTierChooser.__eclids;
    }
}
