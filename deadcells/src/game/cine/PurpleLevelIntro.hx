// This file has been completely decompiled.
package cine;

import libs.Process;
import libs.data.GetText;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;


class PurpleLevelIntro extends GameCinematic {
    public var finalStageTxt: Text;
    public var lvlNameTxt: Text;
    public var triangle: h2d.Bitmap;
    public var textScale: Float;

    public function new(mainId: String, hero: en.Hero) {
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
            var stage1: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            finalStageTxt2.x = 0.0 - stage1 * 0.3;
            var finalStageTxt3: Text = this.finalStageTxt;
            var stage2: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            finalStageTxt3.y = stage2 * 0.3;
            this.finalStageTxt.alpha = 0.0;
        }
        this.lvlNameTxt = Assets.makeMedievalText("\"" + Lang.t.get((cast Data.level.byId.get(mainId) : Rows.LevelRow2).name, null) + "\"", true, null, null);
        game.root.addChildAt(this.lvlNameTxt, Const.ROOT_DP_HUD);
        var lvlNameTxt2: Text = this.lvlNameTxt;
        var stage3: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        lvlNameTxt2.x = stage3 * 1.3;
        var lvlNameTxt3: Text = this.lvlNameTxt;
        var stage4: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        lvlNameTxt3.y = stage4 * 0.34;
        this.lvlNameTxt.alpha = 0.0;
        this.triangle = new h2d.Bitmap(Assets.ui.getTile("PurpleTriangle"), null);
        game.root.addChildAt(this.triangle, Const.ROOT_DP_MENU);
        var triangle2: h2d.Bitmap = this.triangle;
        var stage5: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        triangle2.x = stage5 * 0.35;
        var triangle3: h2d.Bitmap = this.triangle;
        var stage6: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        triangle3.y = 0.0 - stage6 * 0.36;
        var triangle4: h2d.Bitmap = this.triangle;
        var var143: Float = Main.ME.pixelScale * 2.65;
        triangle4.scaleX = var143;
        triangle4.scaleY = var143;
        this.triangle.alpha = 0.0;
        this.onResize();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        if (this.finalStageTxt != null) {
            this.cm.__add(function() {
        
                
        
        

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.finalStageTxt.x; }, function(_setV: Dynamic) {
        var arg0FinalStageTxt: Text = this.finalStageTxt;
        arg0FinalStageTxt.x = cast(_setV, Float);
        }, ((0 - (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Float)), this.triangle.x + (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.07, TType.TEaseOut, cast 1100);
    }, 0, null);
        }
        this.cm.__add(function() {
        
                
        
        

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.lvlNameTxt.x; }, function(_setV: Dynamic) {
        var arg0LvlNameTxt: Text = this.lvlNameTxt;
        arg0LvlNameTxt.x = cast(_setV, Float);
        }, (((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 2 : Float)), this.triangle.x + (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.08, TType.TEaseOut, cast 1400);
    }, 0, null);
        this.cm.__add(function() {
        
                
        
        

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.triangle.y; }, function(_setV: Dynamic) {
        var arg0Triangle: h2d.Bitmap = this.triangle;
        arg0Triangle.y = cast(_setV, Float);
        }, (0.0 - (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.4), (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.19, TType.TEaseOut, cast 1600);
    }, 0, null);
        if (this.finalStageTxt != null) {
            this.cm.__add(function(): Void {

        
        
        
        

        var _tween: Tween = game.tw.create_(function(): Dynamic { return this.finalStageTxt.alpha; }, function(this_: Dynamic): Void { this.finalStageTxt.alpha = cast(this_, Float); }, cast 0, 1.0, TType.TEaseIn, cast 1000);
    
        }, 0, null);
        }
        this.cm.__add(function(): Void {

        
        
        
        

        var _tween: Tween = game.tw.create_(function(): Dynamic { return this.lvlNameTxt.alpha; }, function(this_: Dynamic): Void { this.lvlNameTxt.alpha = cast(this_, Float); }, cast 0, 1.0, TType.TEaseIn, cast 1000);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        
        
        
        

        var _tween: Tween = game.tw.create_(function(): Dynamic { return this.triangle.alpha; }, function(this_: Dynamic): Void { this.triangle.alpha = cast(this_, Float); }, cast 0, 1.0, TType.TEaseIn, cast 1000);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2200, null);
        if (this.finalStageTxt != null) {
            this.cm.__add(function(): Void {

        
        
        
        

        game.tw.create_(function(): Dynamic { return this.finalStageTxt.alpha; }, function(this_: Dynamic): Void { this.finalStageTxt.alpha = cast(this_, Float); }, cast 1, 0.0, null, cast 500).end(this.finalStageTxt.remove);
    
        }, 0, null);
        }
        this.cm.__add(function(): Void {

        
        
        
        

        game.tw.create_(function(): Dynamic { return this.lvlNameTxt.alpha; }, function(this_: Dynamic): Void { this.lvlNameTxt.alpha = cast(this_, Float); }, cast 1, 0.0, null, cast 500).end(this.lvlNameTxt.remove);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        
        
        
        

        game.tw.create_(function(): Dynamic { return this.triangle.alpha; }, function(this_: Dynamic): Void { this.triangle.alpha = cast(this_, Float); }, cast 1, 0.0, null, cast 500).end(this.triangle.remove);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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
            triangle2.scaleX = var22;
            triangle2.scaleY = var22;
        }
    }

    public function shouldTextScaleUp(): Bool {
        return Lang.LANG == "ja";
    }








}
