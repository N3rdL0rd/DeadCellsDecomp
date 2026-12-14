// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_6442 {
    Ctx(arg0: en.Hero, arg1: ExitLevelStairs);
}

class ExitLevelStairs extends GameCinematic {
    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        var nextMusic: String;
        super();
        if (to != null) {
            nextMusic = (cast Data.level.byId.get(to) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.musicLoop;
        } else {
            nextMusic = null;
        }
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (exit.cx + exit.xr) * 24.0 - 10.0, 1, 2.0, null), 0, null);
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(() -> Audio.ME.stopMusic(1.6), 0, null);
        }
        this.cm.__add(__anon_12776, 0, "");
        this.cm.__add(() -> hero.hasGravity = false, 0, null);
        this.cm.__add(function() {
        var loop2: AnimManager = hero.spr.get_anim().play("stairs", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 1.0;
        }
    }, 0, null);
        this.cm.__add(__anon_12779, 150, null);
        this.cm.__add((__anon_12780).bind(__ClosureCtx_6442.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_12783).bind(__ClosureCtx_6442.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_12786).bind(__ClosureCtx_6442.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_12789, 300, null);
        this.cm.__add((__anon_12790).bind(__ClosureCtx_6442.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_12793, 1300, null);
        this.cm.__add(() -> hero.sprScaleX = hero.sprScaleY = 1.0, 0, null);
        this.cm.__add(() -> hero.hasGravity = true, 0, null);
        if (to != null) {
            this.cm.__add(() -> cine.LevelTransition.goto(to), 0, null);
        }
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_12776(): Void {
    }

    public static function __anon_12779(): Void {
    }

    public static function __anon_12780(hero: __ClosureCtx_6442): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6442.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).sprScaleX + (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).sprScaleY) * 0.5;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).sprScaleX = (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).sprScaleY = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.8, TType.TLinear, 1300.0);
    }

    public static function __anon_12783(hero: __ClosureCtx_6442): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6442.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).yr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).yr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, TType.TLinear, 1300.0);
    }

    public static function __anon_12786(hero: __ClosureCtx_6442): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6442.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).xr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).xr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).xr + 1.3, TType.TLinear, 1300.0);
    }

    public static function __anon_12789(): Void {
    }

    public static function __anon_12790(hero: __ClosureCtx_6442): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_6442.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_6442.Ctx(__param, _): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 1000);
    }

    public static function __anon_12793(): Void {
    }
}
