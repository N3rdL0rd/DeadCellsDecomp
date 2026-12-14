// This file has been completely decompiled.
package cine;

import achievements.EAchievement;
import cine.PurpleLevelIntro;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_6719;
import tool.Cooldown.__ClosureCtx_6722;
import tool.Cooldown.__ClosureCtx_6728;
import tool.Cooldown.__ClosureCtx_6732;
class LevelTransition extends GameCinematic {
    public var mainId: String;
    public var map: LevelMap;
    public var linkId: Null<Int>;
    public var multFade: Float;
    public var walk: { var exit: en.inter.Exit; var from: Int; var to: Int; };
    public var climb: { var cx: Int; var cy: Int; var exit: en.inter.Exit; };
    public var jump: { @:optional var delay: Null<Int>; @:optional var exit: en.inter.Exit; var startCx: Int; var startCy: Int; };
    public var heroPosAfterBossRuneReload: tool.CPoint;
    public var giveGentlemanAchievement: Bool;
    public var onLoad: (Void -> Void);
    public var onEnteredLevel: (Void -> Void);
    public var playAfterZDoorCine: Bool;

    public function new(mainId: String, map: LevelMap, linkId: Null<Int>, heroPosAfterBossRuneReload: tool.CPoint, noLoadingData: Bool = false) {
        var dispData: { @:optional var bossRuneActivated: Null<Int>; @:optional var gameTimeS: Null<Float>; @:optional var level: String; };
        this.playAfterZDoorCine = true;
        super();
        this.mainId = mainId;
        this.map = map;
        this.linkId = linkId;
        this.heroPosAfterBossRuneReload = heroPosAfterBossRuneReload;
        if (tool.DLC.levelIsPressHidden(mainId)) {
            throw "Forbidden level reached. This level should not be accessible.";
        }
        tool.DLC.installMaskCacheDirty = true;
        this.multFade = 0.5;
        if (mainId == null || heroPosAfterBossRuneReload != null) {
            this.multFade *= 0.5;
        }
        pr.Game.ME.controller.manualLock = true;
        if (pr.Game.ME.curLevel != null) {
            pr.Game.ME.curLevel.pause();
            if (noLoadingData) {
                dispData = null;
            } else {
                dispData = { level: mainId, gameTimeS: pr.Game.ME.data.gameTimeS, bossRuneActivated: pr.Game.ME.user.br_numActivated() };
            }
            if (mainId != null && mainId != "PrisonStart" && pr.Game.ME.curLevel.map.id == "PrisonStart") {
                this.giveGentlemanAchievement = true;
                for (door in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 30924) : Array<en.inter.Door>)) {
                    this.giveGentlemanAchievement = this.giveGentlemanAchievement && !door.broken;
                }
            } else {
                this.giveGentlemanAchievement = false;
            }
            Main.ME.fadeIn(null, dispData, this.multFade, () -> this.delayer.addF(null, this.loadNewLevel, 1.0));
        } else {
            this.loadNewLevel();
        }
        super.disableBars();
    }

    public static function gotoNoLoading(id: String): cine.LevelTransition {
        return new cine.LevelTransition(id, null, null, null, true);
    }

    public static function reloadAfterBossRuneModif(id: String, cx: Int, cy: Int): cine.LevelTransition {
        return new cine.LevelTransition(id, null, null, new tool.CPoint(cx, cy));
    }

    public static function gotoSub(map: LevelMap, linkId: Null<Int>): cine.LevelTransition {
        return new cine.LevelTransition(null, map, linkId, null);
    }

    public static function goto(id: String): cine.LevelTransition {
        return new cine.LevelTransition(id, null, null, null);
    }

    public function get_isADlcPLevel(): Bool {
        return this.mainId != null && (cast Data.level.byId.get(this.mainId) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).dlc == "Purple" && (cast Data.level.byId.get(this.mainId) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group != 1;
    }

    public function loadNewLevel(): Void {
        if (this.heroPosAfterBossRuneReload != null) {
            pr.Game.ME.loadMainLevel(this, this.mainId, true, pr.Game.ME.curLevel.map.seed);
        } else {
            if (this.mainId != null) {
                pr.Game.ME.loadMainLevel(this, this.mainId, false, null);
            } else {
                pr.Game.ME.activateSubLevel(this.map, this.linkId, true, this.playAfterZDoorCine);
            }
        }
        hl.Gc.major();
        var hasALevelTransitionCine: Bool = this.walk != null || this.jump != null || this.climb != null;
        if (this.get_isADlcPLevel()) {
            this.onEnteredLevel = () -> new PurpleLevelIntro(this.mainId, pr.Game.ME.hero);
        }
        Main.ME.fadeOut(this.multFade);
        this.afterTransitionCine();
        if (!hasALevelTransitionCine && this.onEnteredLevel != null) {
            this.onEnteredLevel();
        }
        if (this.heroPosAfterBossRuneReload != null) {
            for (r in pr.Game.ME.curLevel.map.rooms) {
                if (r.rType == "FlaskRoom") {
                    pr.Game.ME.hero.setPosCase(r.x + this.heroPosAfterBossRuneReload.cx, r.y + this.heroPosAfterBossRuneReload.cy, null, null);
                    pr.Game.ME.curLevel.afterBossRuneReload();
                    break;
                }
            }
        }
        if (this.giveGentlemanAchievement) {
            Achievements.setAchievement(EAchievement.FEAT_PRISON_NOBREAK_DOOR);
        }
        if (this.onLoad != null) {
            this.onLoad();
        }
    }

    public function afterTransitionCine(): Void {
        var hero1: en.Hero;
        var oldFrict: Float;
        var hero1Cd: tool.Cooldown;
        var var80: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var moonwalkEasterEgg: Bool;
        var lastTw: Array<Tween>;
        var setIsAlwaysUpdated: ((Bool) -> Void);
        var hero2: en.Hero;
        if (this.walk != null) {
            var hero: en.Hero = pr.Game.ME.hero;
            hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            hero.setPosCase(this.walk.from, hero.cy, null, null);
            hero.onTeleportation();
            this.cm.__beginNewQueue();
            this.cm.__add(() -> Main.ME.fadeOut(this.multFade), 0, null);
            this.cm.__add(() -> hero.collisionMode = CollisionMode.IgnoreWalls, 0, null);
            this.cm.__add((__anon_14450).bind(__ClosureCtx_6719.Ctx(hero, this)), 0, null);
            this.cm.__add(__anon_14452, 0, "");
            if (this.walk.exit != null) {
                this.cm.__add(() -> this.walk.exit.close(), 0, null);
            }
            this.cm.__add(() -> hero.collisionMode = CollisionMode.Normal, 0, null);
            if (this.onEnteredLevel != null) {
                this.cm.__add(() -> this.onEnteredLevel(), 0, null);
            }
            this.cm.__add(() -> this.destroyed = true, 0, null);
        } else {
            if (this.jump != null) {
                hero1 = pr.Game.ME.hero;
                hero1.onTeleportation();
                oldFrict = 0.0;
                hero1Cd = hero1.cd;
                var80 = Math.ffloor(99999.0 * hero1.cd.baseFps * 1000.0) / 1000.0;
                get2 = hero1Cd.fastCheck.get(815792128);
                if (get2 == null || var80 >= get2.frames || !false) {
                    if (var80 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            hero1Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            hero1Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var80;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(815792128, var80);
                            hero1Cd.fastCheck.set(815792128, cdInst);
                            hero1Cd.cdList.push(cdInst);
                        }
                    }
                }
                moonwalkEasterEgg = false;
                if (pr.Game.ME.user.userStats.hasSeenMob("Queen")) {
                    moonwalkEasterEgg = Std.random(1001) <= 0;
                }
                lastTw = ([] : Array<Tween>);
                setIsAlwaysUpdated = (value) -> hero1.isAlwaysUpdated = value;
                this.cm.__beginNewQueue();
                this.cm.__add(() -> hero1.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.stopTracking(), 0, null);
                this.cm.__add(__anon_14460, 0, null);
                this.cm.__add(() -> hero1.hasGravity = false, 0, null);
                this.cm.__add(() -> setIsAlwaysUpdated(true), 0, null);
                this.cm.__add(() -> hero1.setPosCase(this.jump.startCx, this.jump.startCy, null, null), 0, null);
                this.cm.__add(() -> Main.ME.fadeOut(this.multFade), 0, null);
                this.cm.__add(() -> pr.Game.ME.hud.hide(true), 0, null);
                this.cm.__add(() -> this.topBar.set_visible(this.bottomBar.set_visible(true)), 0, null);
                this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.bars;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.bars = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, TType.TEaseOut, 400.0);
    }, 0, null);
                this.cm.__add(__anon_14470, 500, null);
                if (this.jump.delay != null) {
                    this.cm.__add(() -> this.delayer.addS(null, () -> this.cm.signal("beginDelay"), cast(this.jump.delay, Int)), 0, null);
                    this.cm.__add(__anon_14473, 0, "beginDelay");
                }
                if (moonwalkEasterEgg) {
                    this.cm.__add(() -> hero1.spr.get_anim().playOverlap("moonwalk", 1.0), 0, null);
                }
                this.cm.__add(() -> hero1.collisionMode = CollisionMode.Normal, 0, null);
                this.cm.__add(() -> hero1.hasGravity = true, 0, null);
                this.cm.__add(() -> hero1.dy = -2.0, 0, null);
                this.cm.__add((__anon_14478).bind(__ClosureCtx_6722.Ctx(this, hero1)), 0, null);
                this.cm.__add((__anon_14481).bind(__ClosureCtx_6722.Ctx(this, hero1)), 0, null);
                this.cm.__add(__anon_14484, 500, null);
                this.cm.__add((__anon_14485).bind(__ClosureCtx_6728.Ctx(this, hero1, lastTw)), 0, null);
                this.cm.__add((__anon_14488).bind(__ClosureCtx_6732.Ctx(this, hero1, moonwalkEasterEgg, lastTw)), 0, null);
                this.cm.__add(__anon_14490, 0, "touchGround");
                this.cm.__add(__anon_14491, 500, null);
                this.cm.__add((__anon_14492).bind(hero1), 0, null);
                this.cm.__add(() -> setIsAlwaysUpdated(false), 0, null);
                this.cm.__add((__anon_14494).bind(__ClosureCtx_6722.Ctx(this, hero1)), 0, null);
            } else {
                if (this.climb != null) {
                    hero2 = pr.Game.ME.hero;
                    hero2.heroHead.cineHeadMode = tool.HeadMode.Normal;
                    hero2.onTeleportation();
                    this.cm.__beginNewQueue();
                    this.cm.__add(() -> hero2.setPosCase(this.climb.cx, this.climb.cy + 3, null, null), 0, null);
                    this.cm.__add(() -> hero2.collisionMode = CollisionMode.None, 0, null);
                    this.cm.__add(() -> Main.ME.fadeOut(this.multFade), 0, null);
                    this.cm.__add(__anon_14499, 1000, null);
                    this.cm.__add(() -> hero2.setPosCase(this.climb.cx, this.climb.cy, null, null), 0, null);
                    this.cm.__add(() -> {
        var play2: AnimManager = hero2.spr.get_anim().play("endClimb", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.onEnd((__anon_14502).bind(this.cm.signal));
        return;
    }, 0, null);
                    this.cm.__add(__anon_14503, 0, "climb");
                    this.cm.__add(() -> {
        var play2: AnimManager = hero2.spr.get_anim().play("rise", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.onEnd((__anon_14505).bind(this.cm.signal));
        return;
    }, 0, null);
                    this.cm.__add(__anon_14506, 0, "rise");
                    if (this.climb.exit != null) {
                        this.cm.__add(() -> this.climb.exit.close(), 0, null);
                    }
                    this.cm.__add(() -> hero2.collisionMode = CollisionMode.Normal, 0, null);
                    if (this.onEnteredLevel != null) {
                        this.cm.__add(() -> this.onEnteredLevel(), 0, null);
                    }
                    this.cm.__add(() -> this.destroyed = true, 0, null);
                } else {
                    this.destroyed = true;
                }
            }
        }
    }

    public function entranceWalk(xFrom: Int, xTo: Int, exit: en.inter.Exit): Void {
        this.walk = { from: xFrom, to: xTo, exit: exit };
    }

    public function entranceJump(startCx: Int, startCy: Int, exit: en.inter.Exit): Void {
        this.jump = { startCx: startCx, startCy: startCy, exit: exit, delay: 2 };
    }

    public static function __anon_14450(hero: __ClosureCtx_6719): Void {
        (switch (hero) { case __ClosureCtx_6719.Ctx(_, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6719.Ctx(__param, _): __param; }), (switch (hero) { case __ClosureCtx_6719.Ctx(_, __param): __param; }).walk.to * 24, null, () -> (switch (hero) { case __ClosureCtx_6719.Ctx(_, __param): __param; }).cm.signal(null));
    }

    public static function __anon_14452(): Void {
    }

    public static function __anon_14460(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.x = curLevelViewport.tx = 758.0;
        curLevelViewport.y = curLevelViewport.ty = 570.0;
        curLevelViewport.dx = curLevelViewport.dy = 0.0;
        curLevelViewport.updateRealPos();
        curLevelViewport.oldRealX = curLevelViewport.realX;
        curLevelViewport.oldRealY = curLevelViewport.realY;
    }

    public static function __anon_14470(): Void {
    }

    public static function __anon_14473(): Void {
    }

    public static function __anon_14478(arg0: __ClosureCtx_6722): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_6722.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6722.Ctx(_, __param): __param; }).gravity;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (hero) -> (switch (arg0) { case __ClosureCtx_6722.Ctx(_, __param): __param; }).gravity = cast(hero, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, TType.TLoop, cast 750);
    }

    public static function __anon_14481(arg0: __ClosureCtx_6722): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_6722.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6722.Ctx(_, __param): __param; }).dx;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (hero) -> (switch (arg0) { case __ClosureCtx_6722.Ctx(_, __param): __param; }).dx = cast(hero, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 0.35, TType.TEase, cast 500);
    }

    public static function __anon_14484(): Void {
    }

    public static function __anon_14485(arg0: __ClosureCtx_6728): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_6728.Ctx(__param, _, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6728.Ctx(_, __param, _): __param; }).dx;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (hero) -> (switch (arg0) { case __ClosureCtx_6728.Ctx(_, __param, _): __param; }).dx = cast(hero, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 0.35, 0.0, TType.TEase, cast 1500);
        var var16: Array<Dynamic> = (switch (arg0) { case __ClosureCtx_6728.Ctx(_, _, __param): __param; });
        var16[0] = _tween;
    }

    public static function __anon_14488(arg0: __ClosureCtx_6732): Void {
        (switch (arg0) { case __ClosureCtx_6732.Ctx(_, _, _, __param): __param; })[0].update(function() {
        var var4: LevelMap;
        var var49: LevelMap;
        var cx2: Int;
        var var54: Int;
        var yr2: Float;
        var var10: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var15: Float;
        var dy2: Float;
        var var88: LevelMap;
        var var92: Int;
        var var94: Int;
        var var20: Bool;
        if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level != null) {
            if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level == null) {
                var4 = null;
            } else {
                var4 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level.map;
            }
            if (var4 != null) {
                if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level == null) {
                    var49 = null;
                } else {
                    var49 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level.map;
                }
                cx2 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cx;
                var54 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cy + 1;
                if (cx2 < 0 || cx2 >= var49.wid || var54 < 0 || var54 >= var49.hei || var49.collisions[cx2 + var54 * var49.wid] & 1 != 0) {
                    yr2 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).yr;
                    if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level == null) {
                        var10 = null;
                    } else {
                        var10 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level.map;
                    }
                    cx3 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cx;
                    cy2 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cy;
                    var15 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).xr;
                    var15 = var10.getGroundYr(cx3, cy2, var15, (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).yr);
                    if (yr2 >= var15) {
                        dy2 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).dy;
                        if (dy2 != 0.0) {
                            if (!(switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).ignoreSlopes && Math.abs((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).dy) < 0.1) {
                                if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level == null) {
                                    var88 = null;
                                } else {
                                    var88 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level.map;
                                }
                                var92 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cx;
                                var94 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cy;
                                var20 = var92 >= 0 && var92 < var88.wid && var94 >= 0 && var94 < var88.hei && var88.collisions[var92 + var94 * var88.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        } else {
                            var20 = true;
                        }
                    } else {
                        if (!(switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).ignoreSlopes && Math.abs((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).dy) < 0.1) {
                            if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level == null) {
                                var88 = null;
                            } else {
                                var88 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level.map;
                            }
                            var92 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cx;
                            var94 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cy;
                            var20 = var92 >= 0 && var92 < var88.wid && var94 >= 0 && var94 < var88.hei && var88.collisions[var92 + var94 * var88.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!(switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).ignoreSlopes && Math.abs((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).dy) < 0.1) {
                        if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level == null) {
                            var88 = null;
                        } else {
                            var88 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; })._level.map;
                        }
                        var92 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cx;
                        var94 = (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cy;
                        var20 = var92 >= 0 && var92 < var88.wid && var94 >= 0 && var94 < var88.hei && var88.collisions[var92 + var94 * var88.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            (switch (arg0) { case __ClosureCtx_6732.Ctx(_, _, _, __param): __param; })[0].endWithoutCallbacks();
            if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, _, __param, _): __param; })) {
                (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).spr.get_anim().clearOverlapAnim();
                if ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).dir != -1) {
                    (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).onDirChange(-1);
                }
                (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).dir = -1;
            }
            pr.Game.ME.curLevel.fx.landSmoke(((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).yr) * 24.0, 20);
            (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).spr.get_anim().play("land", null, null).stopOnLastFrame();
            (switch (arg0) { case __ClosureCtx_6732.Ctx(_, __param, _, _): __param; }).gravity = 0.065;
            pr.Game.ME.curLevel.viewport.bumpAng(-Math.PI * 0.5, cast 1);
            pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.5);
            (switch (arg0) { case __ClosureCtx_6732.Ctx(__param, _, _, _): __param; }).cm.signal("touchGround");
        }
    });
    }

    public static function __anon_14490(): Void {
    }

    public static function __anon_14491(): Void {
    }

    public static function __anon_14492(hero: en.Hero): Void {
        var play2: AnimManager = hero.spr.get_anim().play("rise", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.75;
        }
    }

    public static function __anon_14494(arg0: __ClosureCtx_6722): Void {
        (switch (arg0) { case __ClosureCtx_6722.Ctx(__param, _): __param; }).hideBars(function() {
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_6722.Ctx(_, __param): __param; }).cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(815792128);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        pr.Game.ME.hud.show(null);
        pr.Game.ME.curLevel.viewport.track((switch (arg0) { case __ClosureCtx_6722.Ctx(_, __param): __param; }), null);
        if ((switch (arg0) { case __ClosureCtx_6722.Ctx(__param, _): __param; }).onEnteredLevel != null) {
            (switch (arg0) { case __ClosureCtx_6722.Ctx(__param, _): __param; }).onEnteredLevel();
        }
        (switch (arg0) { case __ClosureCtx_6722.Ctx(__param, _): __param; }).destroyed = true;
    });
    }

    public static function __anon_14499(): Void {
    }

    public static function __anon_14502(f: ((String) -> Void)): Void {
        f("climb");
    }

    public static function __anon_14503(): Void {
    }

    public static function __anon_14505(f: ((String) -> Void)): Void {
        f("rise");
    }

    public static function __anon_14506(): Void {
    }
}
