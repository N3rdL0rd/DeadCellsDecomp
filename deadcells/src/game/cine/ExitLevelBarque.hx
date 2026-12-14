// This file has been completely decompiled.
package cine;

import level.LevelMap;
import ui.HUD;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_6425;
class ExitLevelBarque extends GameCinematic {
    public var hero: en.Hero;
    public var barque: en.inter.exit.FisherBarqueExit;
    public var commonDx: Float;

    public function new(game: pr.Game, hero: en.Hero, barqueExit: en.inter.exit.FisherBarqueExit, to: String) {
        this.commonDx = 0.0;
        super();
        this.hero = hero;
        this.barque = barqueExit;
        var nextMusic: String = (cast Data.level.byId.get(to) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.musicLoop;
        var vpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = hero._level.map.viewportRect;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(() -> Audio.ME.stopMusic(1.0), 0, null);
        }
        this.cm.__add(() -> hero.collisionMode = CollisionMode.IgnoreWalls, 0, null);
        this.cm.__add(() -> hero._level.viewport.track(barqueExit, null), 0, null);
        this.cm.__add((__anon_12748).bind(__ClosureCtx_6425.Ctx(hero, barqueExit, this)), 0, null);
        this.cm.__add(__anon_12750, 0, "");
        this.cm.__add(() -> hero.setDepth(Const.DP_FOREGROUND_BG), 0, null);
        this.cm.__add(() -> hero._level.viewport.stopTracking(), 0, null);
        this.cm.__add(() -> this.heroJumpDown(hero), 0, null);
        this.cm.__add(__anon_12754, 500, null);
        this.cm.__add(() -> hero.cancelVelocities(), 0, null);
        this.cm.__add(() -> hero.collisionMode = CollisionMode.IgnoreWalls, 0, null);
        this.cm.__add(function() {
        if (hero.onDirChange != null && hero.dir != 1) {
            hero.onDirChange(1);
        }
        hero.dir = 1;
    }, 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("idle", null, null).loop(null), 0, null);
        this.cm.__add(() -> barqueExit.isMoving = true, 0, null);
        this.cm.__add(() -> hero.frict = 1.0, 0, null);
        this.cm.__add(() -> barqueExit.frict = 1.0, 0, null);
        this.cm.__add(() -> this.goToDx(0.5, 2.0), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/fisherman_boat_move.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12764, 3500, null);
        this.cm.__add(() -> this.resetHeroBeforeTransition(), 0, null);
        if (to != null) {
            this.cm.__add(() -> cine.LevelTransition.goto(to), 0, null);
        }
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public function goToDx(targetDx: Float, inTimeS: Float): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var17: (Void -> Void);
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.commonDx;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.commonDx = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, this.commonDx, targetDx, TType.TEaseIn, inTimeS * 1000.0);
        var twDx: Tween = _tween;
        var var18: (Void -> Float) = function(): Float {
        this.hero.dx = this.commonDx;
        var arg0Barque: en.inter.exit.FisherBarqueExit = this.barque;
        var arg0CommonDx: Float = this.commonDx;
        arg0Barque.dx = arg0CommonDx;
        return arg0CommonDx;
    };
        var17 = var18;
        _tween.onUpdate = var17;
    }

    public function heroJumpDown(hero: en.Hero): Void {
        var map2: LevelMap = hero._level.map;
        var collData: Int = map2.collisions[hero.cx + (hero.cy + 1) * map2.wid];
        collData = collData | 8;
        var map3: LevelMap = hero._level.map;
        map3.collisions[hero.cx + (hero.cy + 1) * map3.wid] = collData;
        var heroCd: tool.Cooldown = hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(734003200);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        hero.dy = -0.1;
        pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump_down.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        hero.ignoreGround = { cx: hero.cx, untilY: hero.cy + 2 };
        hero.collisionMode = CollisionMode.Normal;
    }

    public function resetHeroBeforeTransition(): Void {
        this.hero.collisionMode = CollisionMode.Normal;
        this.hero.frict = 0.3;
        this.hero.setDepth(Const.DP_ROOM_MAIN_HERO);
    }

    public static function __anon_12748(hero: __ClosureCtx_6425): Void {
        (switch (hero) { case __ClosureCtx_6425.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6425.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6425.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6425.Ctx(_, __param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_6425.Ctx(_, __param, _): __param; }).dir * 2 * 24, -(switch (hero) { case __ClosureCtx_6425.Ctx(_, __param, _): __param; }).dir, () -> (switch (hero) { case __ClosureCtx_6425.Ctx(_, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_12750(): Void {
    }

    public static function __anon_12754(): Void {
    }

    public static function __anon_12764(): Void {
    }
}
