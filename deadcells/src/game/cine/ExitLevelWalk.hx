// This file has been completely decompiled.
package cine;

import ui.HUD;

enum __ClosureCtx_6450 {
    Ctx(arg0: en.Hero, arg1: Entity, arg2: Float, arg3: ExitLevelWalk);
}

class ExitLevelWalk extends GameCinematic {
    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        var dest: Float;
        super();
        var nextMusic: String = (cast Data.level.byId.get(to) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.musicLoop;
        var vpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = hero._level.map.viewportRect;
        if (exit.dir > 0) {
            dest = Math.min((vpRect.xMax + 2) * 24, (exit.cx + exit.xr) * 24.0 + Viewport.NATIVE_WIDTH * 0.55);
        } else {
            dest = Math.max((vpRect.xMin - 2) * 24, (exit.cx + exit.xr) * 24.0 - Viewport.NATIVE_WIDTH * 0.55);
        }
        this.cm.__beginNewQueue();
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(() -> Audio.ME.stopMusic(1.0), 0, null);
        }
        this.cm.__add(() -> hero.collisionMode = CollisionMode.IgnoreWalls, 0, null);
        this.cm.__add(() -> hero._level.viewport.track(exit, null), 0, null);
        this.cm.__add((__anon_12803).bind(__ClosureCtx_6450.Ctx(hero, exit, dest, this)), 0, null);
        this.cm.__add(__anon_12805, 0, "");
        this.cm.__add(() -> hero.collisionMode = CollisionMode.Normal, 0, null);
        if (to != null) {
            this.cm.__add(() -> cine.LevelTransition.goto(to), 0, null);
        }
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_12803(hero: __ClosureCtx_6450): Void {
        (switch (hero) { case __ClosureCtx_6450.Ctx(_, _, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6450.Ctx(__param, _, _, _): __param; }), (switch (hero) { case __ClosureCtx_6450.Ctx(_, _, __param, _): __param; }), (switch (hero) { case __ClosureCtx_6450.Ctx(_, __param, _, _): __param; }).dir, cast 5, () -> (switch (hero) { case __ClosureCtx_6450.Ctx(_, _, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_12805(): Void {
    }
}
