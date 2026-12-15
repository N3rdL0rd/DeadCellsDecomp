// This file has been completely decompiled.
package cine;

import libs.Process;
import libs.data.GetText;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

enum __ClosureCtx_6816 {
    Ctx(arg0: pr.Game, arg1: PurpleLevelIntro);
}

class PurpleLevelIntro extends GameCinematic {
    public var finalStageTxt: Text;
    public var lvlNameTxt: Text;
    public var triangle: h2d.Bitmap;
    public var textScale: Float;

    public function new(mainId: String, hero: en.Hero) {
        var var49: Int;
        var var59: Int;
        var var91: Int;
        var var102: Int;
        var var121: Int;
        var var132: Int;
        super();
        var game: pr.Game = pr.Game.ME;
        super.disableBars();
        this.textScale = 1.0;
        if (this.shouldTextScaleUp()) {
            this.textScale = 1.5;
        }
        if (mainId == "DookuArena") {
            this.finalStageTxt = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "DLCP_FINAL_STAGE", null), false, null, null);
            game.root.addChildAt(this.finalStageTxt, Const.ROOT_DP_HUD);
            var finalStageTxt2: Text = this.finalStageTxt;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var49 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var49 = hxd.Window.getInstance().get_width();
            }
            finalStageTxt2.posChanged = true;
            finalStageTxt2.x = 0.0 - var49 * 0.3;
            var finalStageTxt3: Text = this.finalStageTxt;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var59 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var59 = hxd.Window.getInstance().get_height();
            }
            finalStageTxt3.posChanged = true;
            finalStageTxt3.y = var59 * 0.3;
            this.finalStageTxt.alpha = 0.0;
        }
        this.lvlNameTxt = Assets.makeMedievalText("\"" + Lang.t.get((cast Data.level.byId.get(mainId) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).name, null) + "\"", true, null, null);
        game.root.addChildAt(this.lvlNameTxt, Const.ROOT_DP_HUD);
        var lvlNameTxt2: Text = this.lvlNameTxt;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var91 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var91 = hxd.Window.getInstance().get_width();
        }
        lvlNameTxt2.posChanged = true;
        lvlNameTxt2.x = var91 * 1.3;
        var lvlNameTxt3: Text = this.lvlNameTxt;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var102 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var102 = hxd.Window.getInstance().get_height();
        }
        lvlNameTxt3.posChanged = true;
        lvlNameTxt3.y = var102 * 0.34;
        this.lvlNameTxt.alpha = 0.0;
        this.triangle = new h2d.Bitmap(Assets.ui.getTile("PurpleTriangle", 0, (null : libs.heaps.slib.TileFlipMode)), null);
        game.root.addChildAt(this.triangle, Const.ROOT_DP_MENU);
        var triangle2: h2d.Bitmap = this.triangle;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var121 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var121 = hxd.Window.getInstance().get_width();
        }
        triangle2.posChanged = true;
        triangle2.x = var121 * 0.35;
        var triangle3: h2d.Bitmap = this.triangle;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var132 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var132 = hxd.Window.getInstance().get_height();
        }
        triangle3.posChanged = true;
        triangle3.y = 0.0 - var132 * 0.36;
        var triangle4: h2d.Bitmap = this.triangle;
        var var143: Float = Main.ME.pixelScale * 2.65;
        triangle4.posChanged = true;
        triangle4.scaleX = var143;
        triangle4.posChanged = true;
        triangle4.scaleY = var143;
        this.triangle.alpha = 0.0;
        this.onResize();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        if (this.finalStageTxt != null) {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var22: Int;
        var var29: Int;
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.finalStageTxt.x;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0FinalStageTxt: Text = this.finalStageTxt;
        arg0FinalStageTxt.posChanged = true;
        arg0FinalStageTxt.x = cast(_setV, Float);
        };
        var6 = var5;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var22 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var22 = hxd.Window.getInstance().get_width();
        }
        var var13: Null<Float> = (0 - var22 : Float);
        var triangleX: Float = this.triangle.x;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var29 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var29 = hxd.Window.getInstance().get_width();
        }
        var _tween: Tween = arg0Tw.create_(var4, var6, var13, triangleX + var29 * 0.07, TType.TEaseOut, cast 1100);
    }, 0, null);
        }
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var21: Int;
        var var29: Int;
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.lvlNameTxt.x;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0LvlNameTxt: Text = this.lvlNameTxt;
        arg0LvlNameTxt.posChanged = true;
        arg0LvlNameTxt.x = cast(_setV, Float);
        };
        var6 = var5;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var21 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var21 = hxd.Window.getInstance().get_width();
        }
        var var12: Null<Float> = (var21 * 2 : Float);
        var triangleX: Float = this.triangle.x;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var29 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var29 = hxd.Window.getInstance().get_width();
        }
        var _tween: Tween = arg0Tw.create_(var4, var6, var12, triangleX + var29 * 0.08, TType.TEaseOut, cast 1400);
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var20: Int;
        var var27: Int;
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.triangle.y;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Triangle: h2d.Bitmap = this.triangle;
        arg0Triangle.posChanged = true;
        arg0Triangle.y = cast(_setV, Float);
        };
        var6 = var5;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var20 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var20 = hxd.Window.getInstance().get_height();
        }
        var var14: Null<Float> = 0.0 - var20 * 0.4;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var27 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var27 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = arg0Tw.create_(var4, var6, var14, var27 * 0.19, TType.TEaseOut, cast 1600);
    }, 0, null);
        if (this.finalStageTxt != null) {
            this.cm.__add((__anon_15088).bind(__ClosureCtx_6816.Ctx(game, this)), 0, null);
        }
        this.cm.__add((__anon_15091).bind(__ClosureCtx_6816.Ctx(game, this)), 0, null);
        this.cm.__add((__anon_15094).bind(__ClosureCtx_6816.Ctx(game, this)), 0, null);
        this.cm.__add(__anon_15097, 2200, null);
        if (this.finalStageTxt != null) {
            this.cm.__add((__anon_15098).bind(__ClosureCtx_6816.Ctx(game, this)), 0, null);
        }
        this.cm.__add((__anon_15101).bind(__ClosureCtx_6816.Ctx(game, this)), 0, null);
        this.cm.__add((__anon_15104).bind(__ClosureCtx_6816.Ctx(game, this)), 0, null);
        this.cm.__add(__anon_15107, 200, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.lvlNameTxt != null) {
            var textScale2: Float = this.textScale;
            var var14: Float = 412.0 / this.lvlNameTxt.get_textWidth();
            this.lvlNameTxt.customScale = textScale2 * (var14 < 0.4 ? 0.4 : (var14 > 1.0 ? 1.0 : var14));
            this.lvlNameTxt.onResize();
        }
        if (this.triangle != null) {
            var triangle2: h2d.Bitmap = this.triangle;
            var var22: Float = Main.ME.pixelScale * 2.65;
            triangle2.posChanged = true;
            triangle2.scaleX = var22;
            triangle2.posChanged = true;
            triangle2.scaleY = var22;
        }
    }

    public function shouldTextScaleUp(): Bool {
        return Lang.LANG == "ja";
    }

    public static function __anon_15088(game: __ClosureCtx_6816): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6816.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).finalStageTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).finalStageTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, TType.TEaseIn, cast 1000);
    }

    public static function __anon_15091(game: __ClosureCtx_6816): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6816.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).lvlNameTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).lvlNameTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, TType.TEaseIn, cast 1000);
    }

    public static function __anon_15094(game: __ClosureCtx_6816): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6816.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).triangle.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).triangle.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, TType.TEaseIn, cast 1000);
    }

    public static function __anon_15097(): Void {
    }

    public static function __anon_15098(game: __ClosureCtx_6816): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6816.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).finalStageTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).finalStageTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 500);
        _tween.end((switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).finalStageTxt.remove);
    }

    public static function __anon_15101(game: __ClosureCtx_6816): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6816.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).lvlNameTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).lvlNameTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 500);
        _tween.end((switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).lvlNameTxt.remove);
    }

    public static function __anon_15104(game: __ClosureCtx_6816): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6816.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).triangle.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).triangle.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 500);
        _tween.end((switch (game) { case __ClosureCtx_6816.Ctx(_, __param): __param; }).triangle.remove);
    }

    public static function __anon_15107(): Void {
    }
}
