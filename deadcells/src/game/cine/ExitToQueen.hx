// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ExitToQueen extends GameCinematic {
    public var blackScreen: h2d.Bitmap;

    public function new(game: pr.Game, hero: en.Hero, to: String) {
        super();
        this.blackScreen = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, cast 1, null), null);
        var blackScreen2: h2d.Bitmap = this.blackScreen;
        var var38: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var38 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var38 = hxd.Window.getInstance().get_width();
        }
        blackScreen2.posChanged = true;
        blackScreen2.scaleX = var38;
        var blackScreen3: h2d.Bitmap = this.blackScreen;
        var var45: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var45 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var45 = hxd.Window.getInstance().get_height();
        }
        blackScreen3.posChanged = true;
        blackScreen3.scaleY = var45;
        this.blackScreen.alpha = 0.0;
        Main.ME.root.addChildAt(this.blackScreen, Const.ROOT_DP_CINE_BARS);
        var nextMusic: String = (cast Data.level.byId.get(to) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.musicLoop;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(function(): Void {
        Audio.ME.stopMusic(1.0);
    }, 0, null);
        }
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.blackScreen.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.blackScreen.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, TType.TEaseIn, 500.0);
        _tween.end(() -> this.cm.signal("fadeToBlack"));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "fadeToBlack");
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        if (to != null) {
            this.cm.__add(function(): Void {
        cine.LevelTransition.goto(to);
    }, 0, null);
        }
        this.cm.__add(function() {
        var arg0BlackScreen: h2d.Bitmap = this.blackScreen;
        if (arg0BlackScreen != null && arg0BlackScreen.parent != null) {
            arg0BlackScreen.parent.removeChild(arg0BlackScreen);
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }


}
