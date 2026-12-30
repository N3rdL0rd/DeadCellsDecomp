// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import ui.HUD;
import ui.hud.LifeBar;
import libs.Delayer;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import steam.Api;
import tool.Cooldown.__ClosureCtx_7437;
class AmazonManager extends Entity {
    @:generated public static var __eclids: Array<Int> = [26020, 38538];

    public var nearbyPlatforms: Array<Platform>;
    @:s public var amazonSurvival: en.mob.AmazonSurvival;
    @:s public var amazonTactic: en.mob.AmazonTactic;
    @:s public var amazonBrutal: en.mob.AmazonBrutal;
    @:s public var fireScroll: Bool = false;
    @:s public var fireInitDone: Bool = false;
    public var lastKnownHeroRoom: Room;
    public var lastRoom: Room;
    public var activeAmazon: Array<{ var amazon: en.mob.AmazonBase; var name: String; }> = ([] : Array<{ var amazon: en.mob.AmazonBase; var name: String; }>);
    public var hero: en.Hero;
    public var hitAreaFire: tool.Area;
    public var fireHitUpOffset: Float = -3.0;
    public var fireHitDownOffset: Float = 2.0;
    public var fireHitMinDamageDist: Float = -3.0;
    public var fireHitMaxDamageDist: Float = 0.0;
    @:s public var chaseStarted: Bool = false;
    @:s public var fireStarted: Bool = false;
    @:s public var fireTargetY: Float = -1.0;
    @:s public var currentFireSpeed: Float = 0.0;
    @:s public var noChase: Bool = false;
    public var currentHeroRoom: Room;
    public var heroTriggeredBossRoom: Bool = false;
    @:s public var heroYOnBossRoomStart: Float = 0.0;
    public var offsetMinCameraY: Int = 100;
    public var phase: Int = 0;
    public var inFightAmazon: Int = 0;
    @:s public var fightAmazonIndex: Int = 0;
    @:s public var restCycle: Int = 0;
    public var timeInBossRoom: Array<Float> = [5.0, 4.5, 3.5, 3.0];
    public var factorBossdeactivated: Array<Float> = [0.05, 0.2, 0.35, 0.4];
    public var bossRestCycleCount: Array<Int> = [6, 9, 11, 14];
    public var timeBossRest: Array<Float> = [2.5, 2.0, 1.5, 1.5];
    public var phaseLifeRatio: Array<Float> = [1.0, 0.65, 0.35];
    public var timeInAscension: Float = 2.75;
    public var factorBossdeactivatedAsc: Float = 0.35;
    public var entranceRoom: Room;
    @:s public var chasePhase: Int = 0;
    public var chaseFleeSpot1: tool.CPoint = null;
    public var chaseFleeSpot2: tool.CPoint = null;
    public var chaseFleeSpot3: tool.CPoint = null;
    public var canPlaceFire: Bool = false;
    public var fireMinX: Int = 99999;
    public var fireMaxX: Int = 0;
    public var fireFatalFallOffsetCase: Int = 0;
    public var fireStopBeforeBossSpot1: tool.CPoint = null;
    public var fireStopBeforeBossSpot2: tool.CPoint = null;
    public var fireStopBeforeBossSpot3: tool.CPoint = null;
    public var fireStopBeforeBossOffsetCase: Int = 6;
    @:s public var playerQuitedLastBossFight: Bool = true;
    @:s public var fireStopDuringBossSpot: tool.CPoint = null;
    @:s public var gameTimeAtStartS: Float = 0.0;
    @:s public var sanicAchievementChecked: Bool = false;
    @:s public var shouldDropSanicBlueprint: Bool = false;
    public var canTrackHeroOutOfBossRoom: Bool = false;
    @:s public var openedDoors: Bool = false;
    public var afterImageAmazon: HSprite;
    public var fireAmbientChannel: hxd.snd.Channel;
    public dynamic function onBossFightCinematicStarted(): Void {
    }

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        super(lvl, cx, cy);
        this.collisionMode = CollisionMode.None;
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.nearbyPlatforms = ([] : Array<Platform>);
        var var172: Array<Room> = ([] : Array<Room>);
        for (var23 in this._level.map.rooms) {
            if (var23.name == "startLighthouse") {
                var172.push(var23);
            }
        }
        this.entranceRoom = var172[0];
        this.colLayer = 0;
    }

    public function get_currentTimeInBossRoom(): Float {
        return this.timeInBossRoom[this.phase];
    }

    public function get_allAmazonsDefeated(): Bool {
        var var10: Bool;
        var amazonTactic2: en.mob.AmazonTactic;
        var var15: Bool;
        var amazonBrutal2: en.mob.AmazonBrutal;
        var var20: Bool;
        if (this.amazonSurvival != null) {
            var amazonSurvival2: en.mob.AmazonSurvival = this.amazonSurvival;
            var10 = !(amazonSurvival2.life > 0 && !amazonSurvival2.destroyed);
        } else {
            var10 = true;
        }
        if (var10) {
            if (this.amazonTactic != null) {
                amazonTactic2 = this.amazonTactic;
                var15 = !(amazonTactic2.life > 0 && !amazonTactic2.destroyed);
            } else {
                var15 = true;
            }
        } else {
            var15 = false;
        }
        if (var15) {
            if (this.amazonBrutal != null) {
                amazonBrutal2 = this.amazonBrutal;
                var20 = amazonBrutal2.life > 0 && !amazonBrutal2.destroyed;
            } else {
                return true;
            }
            return !var20;
        }
        return false;
    }

    public override function init(): Void {
        super.init();
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
        this.amazonSurvival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        this.amazonTactic = (pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
        this.amazonBrutal = (pr.Level.inlineL41(this._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        this.hitAreaFire = new tool.Area(this._level.viewport.wid, 24.0 * (this.fireHitDownOffset - this.fireHitUpOffset));
        this._level.onMusicInitialized = this.overrideLevelInitMusic;
        this.fireAmbientChannel = this._level.lAudio.addAmbientLoop(tool.MusicManager.get(this._level.map.infos.props.droneMusic, null), cast 0);
        this.initChaseFleeSpots();
        this.initFireStopBeforeBossSpots();
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "afterImage_amazon", var3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.afterImageAmazon = hSprite;
        this.afterImageAmazon.alpha = 0.0;
        this._level.scroller.addChildAt(this.afterImageAmazon, Const.DP_FOREGROUND_FX);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function overrideLevelInitMusic(): Void {
        if (this.chaseStarted) {
            this.startFightMusic(false);
        }
    }

    public function startFightMusic(playIntro: Bool): Void {
        var amazonInfo: Rows.MobRow = Data.mob.byId.get("AmazonSurvival");
        var introMusic: String = amazonInfo.props.combatMusicIntro;
        var loopMusic: String = amazonInfo.props.combatMusic;
        Audio.ME.overrideMusic(
            tool.MusicManager.get(amazonInfo.props.combatMusic, null),
            playIntro ? tool.MusicManager.get(amazonInfo.props.combatMusicIntro, null) : null,
            playIntro ? 0.75 : cast 0
        );
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "fireRestart") {
            this.fireScroll = true;
        }
    }

    public override function onLeaveMap(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function onDie(): Void {
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public function checkActiveAmazon(): Void {
        this.inFightAmazon = 0;
        this.activeAmazon = ([] : Array<{ var amazon: en.mob.AmazonBase; var name: String; }>);
        var var22: Bool;
        if (this.amazonSurvival != null && this.amazonSurvival.didIntroduce) {
            var amazonSurvival2: en.mob.AmazonSurvival = this.amazonSurvival;
            var22 = amazonSurvival2.life > 0 && !amazonSurvival2.destroyed;
        } else {
            var22 = false;
        }
        if (var22 && !this.amazonSurvival.cd.fastCheck.exists(-1746927616) && !this.amazonSurvival.fledChase) {
            this.activeAmazon.push({ amazon: this.amazonSurvival, name: "survival" });
            if (this.amazonSurvival.insideRoom()) {
                this.inFightAmazon++;
            }
        }
        var var40: Bool;
        if (this.amazonTactic != null && this.amazonTactic.didIntroduce) {
            var amazonTactic2: en.mob.AmazonTactic = this.amazonTactic;
            var40 = amazonTactic2.life > 0 && !amazonTactic2.destroyed;
        } else {
            var40 = false;
        }
        if (var40 && !this.amazonTactic.cd.fastCheck.exists(-1746927616) && !this.amazonTactic.fledChase) {
            this.activeAmazon.push({ amazon: this.amazonTactic, name: "tactic" });
            if (this.amazonTactic.insideRoom()) {
                this.inFightAmazon++;
            }
        }
        var var62: Bool;
        if (this.amazonBrutal != null && this.amazonBrutal.didIntroduce) {
            var amazonBrutal2: en.mob.AmazonBrutal = this.amazonBrutal;
            var62 = amazonBrutal2.life > 0 && !amazonBrutal2.destroyed;
        } else {
            var62 = false;
        }
        if (var62 && !this.amazonBrutal.cd.fastCheck.exists(-1746927616) && !this.amazonBrutal.fledChase) {
            this.activeAmazon.push({ amazon: this.amazonBrutal, name: "brutal" });
            if (this.amazonBrutal.insideRoom()) {
                this.inFightAmazon++;
            }
        }
    }

    public function onAmazonDeath(): Void {
        this.fightAmazonIndex--;
    }

    public function checkPrctTowerAscent(): Float {
        return (this._level.map.hei - this.hero.cy) / this._level.map.hei;
    }

    public function initFireStartingPoint(): Void {
        if (!this.fireInitDone) {
            this.fireInitDone = true;
            var hero2: en.Hero = this.hero;
            this.fireTargetY = (hero2.cy + hero2.yr) * 24.0 + 250.0;
        }
        this.amazonSurvival.removeAllAffects(27);
        this.amazonSurvival.removeAllAffects(25);
        this.amazonSurvival.removeAllAffects(5);
        tool.log.LogUtils.logInformation("Init Lighthouse fire", cast { fileName: "src/en/AmazonManager.hx", lineNumber: 250, className: "en.AmazonManager", methodName: "initFireStartingPoint" });
    }

    public function heroSecurityCheck(): Void {
        if (pr.Game.ME.isTraining() || pr.Game.ME.isBossRush() || this.fireStarted) {
            return;
        }
        if (this.entranceRoom == null) {
            var var7: Array<Room> = ([] : Array<Room>);
            for (var29 in this._level.map.rooms) {
                if (var29.name == "startLighthouse") {
                    var7.push(var29);
                }
            }
            this.entranceRoom = var7[0];
        }
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero.cy < this.entranceRoom.y) {
            var playerFinalPos: Marker = this.entranceRoom.getMarker("CustomSpot", "PlayerFinalPos");
            hero.setPosCase(this.entranceRoom.x + playerFinalPos.cx, this.entranceRoom.y + playerFinalPos.cy, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.heroSecurityCheck();
        if (this.activeAmazon.length > 0 && this.activeAmazon[0].amazon.inBossRoom() && !this.noChase && !this._level.game.hasCinematic() && HUD.ME.bossLifebar.visible == false) {
            if (this.activeAmazon[0].amazon.inFirstBossFight && this.amazonSurvival != null) {
                HUD.ME.initBossBar(this.amazonSurvival, null);
            }
            if (this.activeAmazon[0].amazon.inSecondBossFight) {
                if (this.amazonTactic != null) {
                    HUD.ME.initBossBar(this.amazonTactic, [this.amazonSurvival]);
                } else {
                    if (this.amazonSurvival != null) {
                        HUD.ME.initBossBar(this.amazonSurvival, [this.amazonTactic]);
                    }
                }
            }
            if (this.activeAmazon[0].amazon.inThirdBossFight) {
                if (this.amazonBrutal != null) {
                    HUD.ME.initBossBar(this.amazonBrutal, [this.amazonSurvival, this.amazonTactic]);
                } else {
                    if (this.amazonTactic != null) {
                        HUD.ME.initBossBar(this.amazonTactic, [this.amazonSurvival, this.amazonBrutal]);
                    } else {
                        if (this.amazonSurvival != null) {
                            HUD.ME.initBossBar(this.amazonSurvival, [this.amazonTactic, this.amazonBrutal]);
                        }
                    }
                }
            }
            HUD.ME.showBossBar();
        }
        if (!this.sanicAchievementChecked) {
            this.checkSanicAchievement();
        }
        if (this.shouldDropSanicBlueprint) {
            this.checkSanicAchievementDrop();
        }
        this.checkActiveAmazon();
        this.updateCurrentRoom();
        this.noChase = false;
        if (this.get_allAmazonsDefeated() && !this.openedDoors) {
            tool.log.LogUtils.logInformation("Killed all amazons", cast { fileName: "src/en/AmazonManager.hx", lineNumber: 328, className: "en.AmazonManager", methodName: "fixedUpdate" });
            this.openedDoors = true;
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
            HUD.ME.hideBossBar();
            var hero: en.Hero = this._level.game.hero;
            var var40=hero._level==null?null:(hero._level==null?null:hero._level.map).getRoomAt(hero.cx,hero.cy);
            if (StringTools.startsWith(var40.name, "Boss")) {
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                    if ((e.cx+e.xr)*24.0<(hero.cx+hero.xr)*24.0 && (e._closed||e.locked)){
                        e.openAndUnlock();
                    }
                }
                this.fireScroll = false;
            }
        }
        var var237: Bool = (this.fireInitDone ? this.hero.cy > Std.int(this.fireTargetY / 24.0) + this.fireFatalFallOffsetCase : false);
        if (var237 && this.hero.collisionMode != CollisionMode.Pully && this.hero.dy >= 0.0 && this.hero.cd != null && !this.hero.cd.fastCheck.exists(264241152)) {
            this.hero.cd._setF(836763648,0.5*this.hero.cd.baseFps,false);
            this.hero.cancelSkillControlLock();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(815792128);
            this.hero.onFatalFallStart(0.15);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1723858944, this.cd.baseFps, false);
            this.fireScroll = false;
        }
        var slowScroll: Bool = false;
        if (this.currentHeroRoom != null) {
            var rects = this.currentHeroRoom.getMarkerRects("CustomEntity", "slowScroll");
            for (r in rects) {
                var var59: Bool;
                if (r != null) {
                    var hero2: en.Hero = this.hero;
                    var heroCx3: Int = hero2.cx;
                    var hero3: en.Hero = this.hero;
                    var heroCy: Int = hero3.cy;
                    var59 = heroCx3 >= r.cx && r.cx + r.wid - 1 >= heroCx3 && heroCy >= r.cy && r.cy + r.hei - 1 >= heroCy;
                } else {
                    var59 = false;
                }
                if (var59) {
                    slowScroll = true;
                }
            }
        }
        if (this.currentHeroRoom != null) {
            var rects = this.currentHeroRoom.getMarkerRects("CustomEntity", "noChaseBelow");
            for (r in rects) {
                var var358: Bool;
                if (r != null) {
                    var hero4: en.Hero = this.hero;
                    var heroCx4: Int = hero4.cx;
                    var hero5: en.Hero = this.hero;
                    var heroCy2: Int = hero5.cy;
                    var358 = heroCx4 >= r.cx && r.cx + r.wid - 1 >= heroCx4 && heroCy2 >= r.cy && r.cy + r.hei - 1 >= heroCy2;
                } else {
                    var358 = false;
                }
                if (var358) {
                    this.noChase = true;
                    break;
                }
            }
        }
        this.canPlaceFire = false;
        for (r1 in this._level.map.rooms) {
            if (r1.y<this.fireTargetY/24.0 && r1.y+r1.hei>this.fireTargetY/24.0){
                var markersBgWalls: Array<Marker> = r1.getMarkersOfType("BgWall");
                if (markersBgWalls.length > 0) {
                    this.canPlaceFire = true;
                    this.fireMinX = 99999;
                    this.fireMaxX = 0;
                    for (m in markersBgWalls) {
                        if (r1.x + m.cx < this.fireMinX) {
                            this.fireMinX = r1.x + m.cx;
                        }
                        if (r1.x+m.cx+m.width>this.fireMaxX){this.fireMaxX=r1.x+m.cx+m.width;
                        }
                    }
                    break;
                }
            }
        }
        {    var fireZoneX: Float = (this.fireMinX + this.fireMaxX) * 0.5 * 24.0;
            this.hitAreaFire.widPx = (this.fireMaxX - this.fireMinX) * 24.0;
            this.hitAreaFire.setAbsolutePos(fireZoneX,this.fireTargetY+24.0*(0.5*(this.fireHitDownOffset+this.fireHitUpOffset)));
            var hitAreaFire3: tool.Area = this.hitAreaFire;
            var hero6: en.Hero = this.hero;
            var var66: Float;
            var var73: Bool;
            var touch: Bool;
            if(hero6.life<=0 || hero6.destroyed){touch=false;}else{
                if (hero6.useRectHitbox) {
                    if (hitAreaFire3.isCircle) {
                        var rpHit0Var17: Float;
                        if (hitAreaFire3.relativeTo == null) {
                            rpHit0Var17 = hitAreaFire3.x;
                        } else {
                            var rpHit0Relativeto2: Entity;
                            rpHit0Relativeto2 = hitAreaFire3.relativeTo;
                            rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var rpHit0Var22: Bool;
                        if (rpHit0Var17 >= (hero6.cx + hero6.xr) * 24.0 - hero6.radius - hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var rpHit0Var64: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var64 = hitAreaFire3.x;
                            } else {
                                var rpHit0Relativeto3: Entity;
                                rpHit0Relativeto3 = hitAreaFire3.relativeTo;
                                rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                            }
                            rpHit0Var22 = rpHit0Var64 < (hero6.cx + hero6.xr) * 24.0 + hero6.radius + hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var22 = false;
                        }
                        var rpHit0Var26: Bool;
                        if (rpHit0Var22) {
                            var rpHit0Var95: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var95 = hitAreaFire3.y;
                            } else {
                                if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto4: Entity;
                                    rpHit0Relativeto4 = hitAreaFire3.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                                } else {
                                    var rpHit0Relativeto5: Entity;
                                    rpHit0Relativeto5 = hitAreaFire3.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + hitAreaFire3.y;
                                }
                            }
                            rpHit0Var26 = rpHit0Var95 >= (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 - hero6.hei * 0.5 - hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var26 = false;
                        }
                        if (rpHit0Var26) {
                            var rpHit0Var153: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var153 = hitAreaFire3.y;
                            } else {
                                if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto6: Entity;
                                    rpHit0Relativeto6 = hitAreaFire3.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                                } else {
                                    var rpHit0Relativeto7: Entity;
                                    rpHit0Relativeto7 = hitAreaFire3.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + hitAreaFire3.y;
                                }
                            }
                            touch = rpHit0Var153 < (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 + hero6.hei * 0.5 + hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            touch = false;
                        }
                    } else {
                        var rpHit0Var215: Float;
                        if (hitAreaFire3.relativeTo == null) {
                            rpHit0Var215 = hitAreaFire3.x;
                        } else {
                            var rpHit0Relativeto8: Entity;
                            rpHit0Relativeto8 = hitAreaFire3.relativeTo;
                            rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var rpHit0Var266: Bool;
                        if (rpHit0Var215 >= (hero6.cx + hero6.xr) * 24.0 - hero6.radius - hitAreaFire3.widPx * 0.5) {
                            var rpHit0Var241: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var241 = hitAreaFire3.x;
                            } else {
                                var rpHit0Relativeto9: Entity;
                                rpHit0Relativeto9 = hitAreaFire3.relativeTo;
                                rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                            }
                            rpHit0Var266 = rpHit0Var241 < (hero6.cx + hero6.xr) * 24.0 + hero6.radius + hitAreaFire3.widPx * 0.5;
                        } else {
                            rpHit0Var266 = false;
                        }
                        var rpHit0Var321: Bool;
                        if (rpHit0Var266) {
                            var rpHit0Var268: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var268 = hitAreaFire3.y;
                            } else {
                                if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto10: Entity;
                                    rpHit0Relativeto10 = hitAreaFire3.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                                } else {
                                    var rpHit0Relativeto11: Entity;
                                    rpHit0Relativeto11 = hitAreaFire3.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + hitAreaFire3.y;
                                }
                            }
                            rpHit0Var321 = rpHit0Var268 >= (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 - hero6.hei * 0.5 - hitAreaFire3.heiPx * 0.5;
                        } else {
                            rpHit0Var321 = false;
                        }
                        if (rpHit0Var321) {
                            var rpHit0Var323: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var323 = hitAreaFire3.y;
                            } else {
                                if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto12: Entity;
                                    rpHit0Relativeto12 = hitAreaFire3.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                                } else {
                                    var rpHit0Relativeto13: Entity;
                                    rpHit0Relativeto13 = hitAreaFire3.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + hitAreaFire3.y;
                                }
                            }
                            touch = rpHit0Var323 < (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 + hero6.hei * 0.5 + hitAreaFire3.heiPx * 0.5;
                        } else {
                            touch = false;
                        }
                    }
                } else {
                    if (hitAreaFire3.isCircle) {
                        var rpHit0Var16: Float;
                        if (hitAreaFire3.relativeTo == null) {
                            rpHit0Var16 = hitAreaFire3.x;
                        } else {
                            var rpHit0Relativeto14: Entity;
                            rpHit0Relativeto14 = hitAreaFire3.relativeTo;
                            rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var rpHit0Var396: Float;
                        if (hitAreaFire3.relativeTo == null) {
                            rpHit0Var396 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                var rpHit0Relativeto15: Entity;
                                rpHit0Relativeto15 = hitAreaFire3.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                var rpHit0Relativeto16: Entity;
                                rpHit0Relativeto16 = hitAreaFire3.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        var rpHit0Var438: Float;
                        rpHit0Var438 = (hero6.cx + hero6.xr) * 24.0;
                        var rpHit0Var448: Float;
                        rpHit0Var448 = (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5;
                        touch = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 + hero6.radius) * (hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 + hero6.radius);
                    } else {
                        var rpHit0Var476: Float;
                        if (hitAreaFire3.relativeTo == null) {
                            rpHit0Var476 = hitAreaFire3.x;
                        } else {
                            var rpHit0Relativeto17: Entity;
                            rpHit0Relativeto17 = hitAreaFire3.relativeTo;
                            rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var rpHit0Var534: Bool;
                        if ((hero6.cx + hero6.xr) * 24.0 >= rpHit0Var476 - hitAreaFire3.widPx * 0.5 - hero6.radius * 0.75) {
                            var rpHit0Var506: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var506 = hitAreaFire3.x;
                            } else {
                                var rpHit0Relativeto18: Entity;
                                rpHit0Relativeto18 = hitAreaFire3.relativeTo;
                                rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                            }
                            rpHit0Var534 = (hero6.cx + hero6.xr) * 24.0 < rpHit0Var506 + hitAreaFire3.widPx * 0.5 + hero6.radius * 0.75;
                        } else {
                            rpHit0Var534 = false;
                        }
                        var rpHit0Var592: Bool;
                        if (rpHit0Var534) {
                            var rpHit0Var537: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var537 = hitAreaFire3.y;
                            } else {
                                if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto19: Entity;
                                    rpHit0Relativeto19 = hitAreaFire3.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                                } else {
                                    var rpHit0Relativeto20: Entity;
                                    rpHit0Relativeto20 = hitAreaFire3.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + hitAreaFire3.y;
                                }
                            }
                            rpHit0Var592 = (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 >= rpHit0Var537 - hitAreaFire3.heiPx * 0.5 - hero6.radius * 0.75;
                        } else {
                            rpHit0Var592 = false;
                        }
                        if (rpHit0Var592) {
                            var rpHit0Var595: Float;
                            if (hitAreaFire3.relativeTo == null) {
                                rpHit0Var595 = hitAreaFire3.y;
                            } else {
                                if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto21: Entity;
                                    rpHit0Relativeto21 = hitAreaFire3.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                                } else {
                                    var rpHit0Relativeto22: Entity;
                                    rpHit0Relativeto22 = hitAreaFire3.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + hitAreaFire3.y;
                                }
                            }
                            touch = (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 < rpHit0Var595 + hitAreaFire3.heiPx * 0.5 + hero6.radius * 0.75;
                        } else {
                            touch = false;
                        }
                    }
                }
            }
            var hitAreaFire2: tool.Area = this.hitAreaFire;
            var hero7: en.Hero = this.hero;
            var var863: Bool;
            if(hero7.life<=0 || hero7.destroyed){var863=false;}else{
                if (hero7.useRectHitbox) {
                    if (hitAreaFire2.isCircle) {
                        var rpHit1Var17: Float;
                        if (hitAreaFire2.relativeTo == null) {
                            rpHit1Var17 = hitAreaFire2.x;
                        } else {
                            var rpHit1Relativeto2: Entity;
                            rpHit1Relativeto2 = hitAreaFire2.relativeTo;
                            rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var rpHit1Var22: Bool;
                        if (rpHit1Var17 >= (hero7.cx + hero7.xr) * 24.0 - hero7.radius - hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var rpHit1Var64: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var64 = hitAreaFire2.x;
                            } else {
                                var rpHit1Relativeto3: Entity;
                                rpHit1Relativeto3 = hitAreaFire2.relativeTo;
                                rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                            }
                            rpHit1Var22 = rpHit1Var64 < (hero7.cx + hero7.xr) * 24.0 + hero7.radius + hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit1Var22 = false;
                        }
                        var rpHit1Var26: Bool;
                        if (rpHit1Var22) {
                            var rpHit1Var95: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var95 = hitAreaFire2.y;
                            } else {
                                if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto4: Entity;
                                    rpHit1Relativeto4 = hitAreaFire2.relativeTo;
                                    rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                                } else {
                                    var rpHit1Relativeto5: Entity;
                                    rpHit1Relativeto5 = hitAreaFire2.relativeTo;
                                    rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + hitAreaFire2.y;
                                }
                            }
                            rpHit1Var26 = rpHit1Var95 >= (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 - hero7.hei * 0.5 - hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit1Var26 = false;
                        }
                        if (rpHit1Var26) {
                            var rpHit1Var153: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var153 = hitAreaFire2.y;
                            } else {
                                if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto6: Entity;
                                    rpHit1Relativeto6 = hitAreaFire2.relativeTo;
                                    rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                                } else {
                                    var rpHit1Relativeto7: Entity;
                                    rpHit1Relativeto7 = hitAreaFire2.relativeTo;
                                    rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + hitAreaFire2.y;
                                }
                            }
                            var863 = rpHit1Var153 < (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 + hero7.hei * 0.5 + hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var863 = false;
                        }
                    } else {
                        var rpHit1Var215: Float;
                        if (hitAreaFire2.relativeTo == null) {
                            rpHit1Var215 = hitAreaFire2.x;
                        } else {
                            var rpHit1Relativeto8: Entity;
                            rpHit1Relativeto8 = hitAreaFire2.relativeTo;
                            rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var rpHit1Var266: Bool;
                        if (rpHit1Var215 >= (hero7.cx + hero7.xr) * 24.0 - hero7.radius - hitAreaFire2.widPx * 0.5) {
                            var rpHit1Var241: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var241 = hitAreaFire2.x;
                            } else {
                                var rpHit1Relativeto9: Entity;
                                rpHit1Relativeto9 = hitAreaFire2.relativeTo;
                                rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                            }
                            rpHit1Var266 = rpHit1Var241 < (hero7.cx + hero7.xr) * 24.0 + hero7.radius + hitAreaFire2.widPx * 0.5;
                        } else {
                            rpHit1Var266 = false;
                        }
                        var rpHit1Var321: Bool;
                        if (rpHit1Var266) {
                            var rpHit1Var268: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var268 = hitAreaFire2.y;
                            } else {
                                if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto10: Entity;
                                    rpHit1Relativeto10 = hitAreaFire2.relativeTo;
                                    rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                                } else {
                                    var rpHit1Relativeto11: Entity;
                                    rpHit1Relativeto11 = hitAreaFire2.relativeTo;
                                    rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + hitAreaFire2.y;
                                }
                            }
                            rpHit1Var321 = rpHit1Var268 >= (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 - hero7.hei * 0.5 - hitAreaFire2.heiPx * 0.5;
                        } else {
                            rpHit1Var321 = false;
                        }
                        if (rpHit1Var321) {
                            var rpHit1Var323: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var323 = hitAreaFire2.y;
                            } else {
                                if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto12: Entity;
                                    rpHit1Relativeto12 = hitAreaFire2.relativeTo;
                                    rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                                } else {
                                    var rpHit1Relativeto13: Entity;
                                    rpHit1Relativeto13 = hitAreaFire2.relativeTo;
                                    rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + hitAreaFire2.y;
                                }
                            }
                            var863 = rpHit1Var323 < (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 + hero7.hei * 0.5 + hitAreaFire2.heiPx * 0.5;
                        } else {
                            var863 = false;
                        }
                    }
                } else {
                    if (hitAreaFire2.isCircle) {
                        var rpHit1Var16: Float;
                        if (hitAreaFire2.relativeTo == null) {
                            rpHit1Var16 = hitAreaFire2.x;
                        } else {
                            var rpHit1Relativeto14: Entity;
                            rpHit1Relativeto14 = hitAreaFire2.relativeTo;
                            rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var rpHit1Var396: Float;
                        if (hitAreaFire2.relativeTo == null) {
                            rpHit1Var396 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                var rpHit1Relativeto15: Entity;
                                rpHit1Relativeto15 = hitAreaFire2.relativeTo;
                                rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                var rpHit1Relativeto16: Entity;
                                rpHit1Relativeto16 = hitAreaFire2.relativeTo;
                                rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var rpHit1Var438: Float;
                        rpHit1Var438 = (hero7.cx + hero7.xr) * 24.0;
                        var rpHit1Var448: Float;
                        rpHit1Var448 = (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5;
                        var863 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 + hero7.radius) * (hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 + hero7.radius);
                    } else {
                        var rpHit1Var476: Float;
                        if (hitAreaFire2.relativeTo == null) {
                            rpHit1Var476 = hitAreaFire2.x;
                        } else {
                            var rpHit1Relativeto17: Entity;
                            rpHit1Relativeto17 = hitAreaFire2.relativeTo;
                            rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var rpHit1Var534: Bool;
                        if ((hero7.cx + hero7.xr) * 24.0 >= rpHit1Var476 - hitAreaFire2.widPx * 0.5 - hero7.radius * 0.75) {
                            var rpHit1Var506: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var506 = hitAreaFire2.x;
                            } else {
                                var rpHit1Relativeto18: Entity;
                                rpHit1Relativeto18 = hitAreaFire2.relativeTo;
                                rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                            }
                            rpHit1Var534 = (hero7.cx + hero7.xr) * 24.0 < rpHit1Var506 + hitAreaFire2.widPx * 0.5 + hero7.radius * 0.75;
                        } else {
                            rpHit1Var534 = false;
                        }
                        var rpHit1Var592: Bool;
                        if (rpHit1Var534) {
                            var rpHit1Var537: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var537 = hitAreaFire2.y;
                            } else {
                                if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto19: Entity;
                                    rpHit1Relativeto19 = hitAreaFire2.relativeTo;
                                    rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                                } else {
                                    var rpHit1Relativeto20: Entity;
                                    rpHit1Relativeto20 = hitAreaFire2.relativeTo;
                                    rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + hitAreaFire2.y;
                                }
                            }
                            rpHit1Var592 = (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 >= rpHit1Var537 - hitAreaFire2.heiPx * 0.5 - hero7.radius * 0.75;
                        } else {
                            rpHit1Var592 = false;
                        }
                        if (rpHit1Var592) {
                            var rpHit1Var595: Float;
                            if (hitAreaFire2.relativeTo == null) {
                                rpHit1Var595 = hitAreaFire2.y;
                            } else {
                                if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                    var rpHit1Relativeto21: Entity;
                                    rpHit1Relativeto21 = hitAreaFire2.relativeTo;
                                    rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                                } else {
                                    var rpHit1Relativeto22: Entity;
                                    rpHit1Relativeto22 = hitAreaFire2.relativeTo;
                                    rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + hitAreaFire2.y;
                                }
                            }
                            var863 = (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 < rpHit1Var595 + hitAreaFire2.heiPx * 0.5 + hero7.radius * 0.75;
                        } else {
                            var863 = false;
                        }
                    }
                }
            }
            if (var863) {
                var cd4: tool.Cooldown = this.cd;
                var var1309: Float = 0.5 * this.cd.baseFps;
                if (cd4.fastCheck.exists(-1713373184)) {
                    var73 = true;
                } else {
                    cd4._setF(-1713373184, var1309, false);
                    var73 = false;
                }
                if (!var73) {
                    var hero8: en.Hero = this.hero;
                    var heroDiffWithFlames: Float = (hero8.cy + hero8.yr) * 24.0 - this.fireTargetY;
                    var var1341: Float = (heroDiffWithFlames - this.fireHitMinDamageDist * 24.0) / (this.fireHitMaxDamageDist * 24.0 - this.fireHitMinDamageDist * 24.0);
                    var distanceCoeff: Float = (var1341 < 0.0 ? 0.0 : (var1341 > 1.0 ? 1.0 : var1341));
                    var var78: Array<Float> = [5.0];
                    var rpRng2: libs.Rand = null;
                    var var1359: Float;
                    if (var78.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var1359 = var78[0];
                        } else {
                            var var1362: Float = var78[0];
                            var var1369: Float;
                            if (rpRng2 == null) {
                                var1369 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var1374: Float = (rpRng2.seed * 16807.0) % 2147483647.0;
                                rpRng2.seed = var1374;
                                var1369 = 0.9 + ((Std.int(var1374) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var1386: Float = var1362 * var1369;
                            var var1400: Float = (Type.typeof(var78[0]) == Type.ValueType.TInt ? Std.int((var1386 > 0.0 ? var1386 + 0.5 : (var1386 < 0.0 ? var1386 - 0.5 : 0.0))) : var1386);
                            var1359 = var1400;
                        }
                    } else {
                        if (rpRng2 == null) {
                            var var1403: Float = var78[0];
                            var rpHigh2: Float = var78[1];
                            var1359 = var1403 + Math.random() * (rpHigh2 - var1403);
                        } else {
                            var var1419: Float = var78[0];
                            var var1427: Float = (rpRng2.seed * 16807.0) % 2147483647.0;
                            rpRng2.seed = var1427;
                            var1359 = var1419 + ((Std.int(var1427) & 1073741823) : Int) % 10007 / 10007.0 * (var78[1] - var1419);
                        }
                    }
                    var var81: Array<Float> = [20.0];
                    var rpRng: libs.Rand = null;
                    var var1462: Float;
                    if (var81.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var1462 = var81[0];
                        } else {
                            var var1465: Float = var81[0];
                            var var1474: Float;
                            if (rpRng == null) {
                                var1474 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var1479: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                                rpRng.seed = var1479;
                                var1474 = 0.9 + ((Std.int(var1479) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var1491: Float = var1465 * var1474;
                            var var1507: Float = (Type.typeof(var81[0]) == Type.ValueType.TInt ? Std.int((var1491 > 0.0 ? var1491 + 0.5 : (var1491 < 0.0 ? var1491 - 0.5 : 0.0))) : var1491);
                            var1462 = var1507;
                        }
                    } else {
                        if (rpRng == null) {
                            var var1510: Float = var81[0];
                            var rpHigh: Float = var81[1];
                            var1462 = var1510 + Math.random() * (rpHigh - var1510);
                        } else {
                            var var1526: Float = var81[0];
                            var var1534: Float = (rpRng.seed * 16807.0) % 2147483647.0;
                            rpRng.seed = var1534;
                            var1462 = var1526 + ((Std.int(var1534) & 1073741823) : Int) % 10007 / 10007.0 * (var81[1] - var1526);
                        }
                    }
                    var dmg: Float = var1359 + (var1462 - var1359) * distanceCoeff;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                    a.addTag(7);
                    a.addTag(9);
                    a.addTag(4);
                    a.dmgType = DamageType.Fire;
                    tool.atk.AttackUtils.hit(a, this.hero);
                }
            }
            this.currentFireSpeed = 0.0;
            if (this.fireScroll && this.currentHeroRoom != null && !this.get_allAmazonsDefeated()) {
                if (!this.playerQuitedLastBossFight && this.currentHeroRoom.rType != "Boss") {
                    var gameHero: en.Hero = this._level.game.hero;
                    var73 = (gameHero.cy + gameHero.yr) * 24.0 < this.heroYOnBossRoomStart;
                } else {
                    var73 = false;
                }
                if (var73) {
                    this.playerQuitedLastBossFight = true;
                    this.onBossFightRoomLeft();
                }
                var fireBeforeBossLimit: Float = this.getFireStopBeforeBossSpotY();
                if ((this.amazonSurvival == null || this.amazonSurvival.didIntroduce) && (this.currentHeroRoom.rType != "Boss" || this.playerQuitedLastBossFight)) {
                    if((this.activeAmazon.length==0||!this.activeAmazon[0].amazon.get_inBossFight()) && (!this._level.game.hasCinematic() || this.currentHeroRoom.tplName == "LH_Entrance") && fireBeforeBossLimit < this.fireTargetY){
                        var minFireSpeed = 1.2;
                        var maxFireSpeed = 2.8;
                        var minFireSpeedDistance = 120;
                        var maxFireSpeedDistance = 288;
                        var slowScrollMultiplier = 0.5;
                        var var1594 = this.hero;
                        var distWithFire = this.fireTargetY - ((var1594.cy + var1594.yr) * 24.0 - var1594.hei * 0.5);
                        var targetSpeedCoefficient = (distWithFire - minFireSpeedDistance) / (maxFireSpeedDistance - minFireSpeedDistance);
                        if (targetSpeedCoefficient < 0.0) {
                            targetSpeedCoefficient = 0.0;
                        }
                        if (targetSpeedCoefficient > 1.0) {
                            targetSpeedCoefficient *= targetSpeedCoefficient;
                        }
                        this.currentFireSpeed = minFireSpeed + maxFireSpeed * targetSpeedCoefficient;
                        this.currentFireSpeed *= (slowScroll ? slowScrollMultiplier : 1.0);
                        this.fireTargetY -= this.currentFireSpeed;
                        if (this.fireTargetY < fireBeforeBossLimit) {
                            this.fireTargetY = fireBeforeBossLimit;
                        }
                    }
                }
                if (this.noChase) {
                    for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                        if(e._closed||e.locked)e.openAndUnlock();
                    }
                }
                if (this.noChase == false && this.currentHeroRoom.rType == "Boss" && this.fireStopDuringBossSpot != null && this.fireTargetY>(this.fireStopDuringBossSpot.cy+0.5)*24.0) {
                    this.fireTargetY -= 3.0;
                    if (this.fireTargetY < (this.fireStopDuringBossSpot.cy + 0.5) * 24.0) {
                        this.fireTargetY = (this.fireStopDuringBossSpot.cy + 0.5) * 24.0;
                    }
                    if (this.fireTargetY == (this.fireStopDuringBossSpot.cy+0.5)*24.0) {
                        this.fireStopDuringBossSpot = null;
                    }
                }
                if(this.noChase){
                    for (amazon in this.activeAmazon) {
                        if (amazon.amazon.teleJump != null) {
                            var amazonAmazon: en.mob.AmazonBase = amazon.amazon;
                            amazonAmazon.teleJump.interrupt();
                        }
                        if(!amazon.amazon.cd.fastCheck.exists(1046478848) && amazon.amazon.tpAwayFromHeroBool == false && !amazon.amazon.cd.fastCheck.exists(1044381696) && !amazon.amazon.cd.fastCheck.exists(-1744830464) && !amazon.amazon.cd.fastCheck.exists(1048576000)) {
                            amazon.amazon.cd._setF(1048576000,99999.0*amazon.amazon.cd.baseFps,false);
                            amazon.amazon.tpAwayFromHero(0.1, true, false);
                        }
                    }
                    return;
                }
                if((this.currentHeroRoom.rType=="Boss"||this.noChase)&&!this._level.game.hasCinematic()){
                    if (!this.canTrackHeroOutOfBossRoom) {
                        this.openedDoors = false;
                    }
                    this.canTrackHeroOutOfBossRoom = true;
                }else {
                    if (this.lastRoom != null && this.lastRoom.rType == "Boss" && this.canTrackHeroOutOfBossRoom) {
                        this.canTrackHeroOutOfBossRoom = false;
                    }
                }
            }}
        if(this.currentHeroRoom!=null&&this.activeAmazon.length>0&&this.activeAmazon[0].amazon.inBossRoom()&&this.activeAmazon[0].amazon.get_inBossFight() && !this.noChase && !this._level.game.hasCinematic() && this.currentHeroRoom.rType == "Boss") {
            var bossLifebar3: LifeBar = HUD.ME.bossLifebar;
            var oldStateLife: Float = bossLifebar3.oldState.life;
            var bossLifebar2=HUD.ME.bossLifebar;
            var oldStateMaxLife: Float = bossLifebar2.oldState.maxLife;
            var var1768: Float = ((bossLifebar3.curState.life - oldStateLife) * bossLifebar3.stateFade + oldStateLife) / ((bossLifebar2.curState.maxLife - oldStateMaxLife) * bossLifebar2.stateFade + oldStateMaxLife);
            this.phase = 0;
            if (var1768 < this.phaseLifeRatio[1]) {
                this.phase = 1;
            }
            if(var1768<this.phaseLifeRatio[2] || this.activeAmazon.length==2 && this.activeAmazon[0].amazon.inThirdBossFight)this.phase=2;
            var var99: User = (this._level == null ? null : this._level.game.user);
            if (var99.br_numActivated() >= 1) {
                this.phase += 1;
            }
            if (this.activeAmazon.length > 1) {
                this.activateDeactivateAmazonsBossRoom();
                if (this.amazonBrutal != null) {
                    this.brutalDashAttackManagement();
                }
            } else {
                if (this.activeAmazon.length == 1) {
                    if(this.activeAmazon[0].amazon.inSecondBossFight||this.activeAmazon[0].amazon.inThirdBossFight){
                        if (!this.activeAmazon[0].amazon.insideRoom() && !this.activeAmazon[0].amazon.cd.fastCheck.exists(-1725956096)) {
                            this.activeAmazon[0].amazon.tpInsideBossRoom(0.1);
                        }
                        var var1862 = this.activeAmazon[0].amazon.cd;
                        var1862._unsetK(1042284544);
                    }
                }
            }
        } else {
            if (!this._level.game.hasCinematic() && this.currentHeroRoom != null && this.currentHeroRoom.rType != "Boss" && !this.noChase) {
                this.activateDeactivateAmazons();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fireStarted) {
            this.updateFireSfxVolume();
        }
    }

    public function updateFireSfxVolume(): Void {
        if (this.fireTargetY <= 0.0) {
            return;
        }
        var dist: Float = this.fireTargetY - this._level.viewport.y;
        if (dist < 0.0) {
            dist = 0.0;
        }
        var minVolumeDist: Int = 288;
        var maxVolumeDist: Int = 576;
        var var18: Float = (maxVolumeDist - dist) / (maxVolumeDist - minVolumeDist);
        this.fireAmbientChannel.set_volume((var18 < 0.0 ? 0.0 : (var18 > 1.0 ? 1.0 : var18)));
    }

    public function activateDeactivateAmazonsBossRoom(): Void {
        var fightTime: Float = this.timeInBossRoom[this.phase];
        var deactivatedFactor: Float = this.factorBossdeactivated[this.phase];
        if (this.activeAmazon.length > 1) {
            if (this.cd.fastCheck.exists(-1711276032)) {
                if (this.inFightAmazon == 0) {
                    this.cd._unsetK(-1711276032);
                    this.cd._setF(-1709178880, this.timeBossRest[this.phase] * this.cd.baseFps, false);
                } else {
                    for (a in this.activeAmazon) {
                        if (a.amazon.insideRoom() && !a.amazon.cd.fastCheck.exists(1044381696) && !a.amazon.cd.fastCheck.exists(1046478848) && !a.amazon.cd.fastCheck.exists(1061158912)) {
                            a.amazon.nextIsTp();
                            a.amazon.tpAwayFromHeroBool = true;
                        }
                    }
                }
                return;
            }
            if (this.cd.fastCheck.exists(-1709178880)) {
                return;
            }
            if (this.activeAmazon[this.fightAmazonIndex] == null || this.activeAmazon[this.fightAmazonIndex].amazon == null) {
                this.fightAmazonIndex = (this.fightAmazonIndex + 1 >= this.activeAmazon.length ? 0 : this.fightAmazonIndex + 1);
            }
            if (!this.activeAmazon[this.fightAmazonIndex].amazon.hasFight && !this.cd.fastCheck.exists(1052770304) && !this.activeAmazon[this.fightAmazonIndex].amazon.cd.fastCheck.exists(-1707081728)) {
                if (this.restCycle > 0) {
                    this.restCycle--;
                } else {
                    this.cd._setF(-1711276032, 99999.0 * this.cd.baseFps, false);
                    for (a in this.activeAmazon) {
                        a.amazon.hasFight = false;
                        a.amazon.cd._setF(1042284544, 99999.0 * a.amazon.cd.baseFps, false);
                        if (a.amazon.insideRoom()) {
                            a.amazon.nextIsTp();
                            a.amazon.tpAwayFromHeroBool = true;
                        }
                    }
                    this.restCycle = this.bossRestCycleCount[this.phase];
                    return;
                }
                this.cd._setF(1052770304, (fightTime - fightTime * (deactivatedFactor / (3 - this.activeAmazon.length + 1))) * this.cd.baseFps, false);
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._setF(1050673152, fightTime * this.activeAmazon[this.fightAmazonIndex].amazon.cd.baseFps, false);
                this.activeAmazon[this.fightAmazonIndex].amazon.tpAwayFromHeroBool = false;
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._unsetK(1042284544);
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._unsetK(-1746927616);
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._unsetK(1048576000);
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._unsetK(-1744830464);
                this.activeAmazon[this.fightAmazonIndex].amazon.hasFight = true;
                this.activeAmazon[this.fightAmazonIndex].amazon.tpInsideBossRoom(0.1);
                this.fightAmazonIndex = (this.fightAmazonIndex + 1 >= this.activeAmazon.length ? 0 : this.fightAmazonIndex + 1);
            }
            for (a in this.activeAmazon) {
                if (a.amazon.hasFight && !a.amazon.cd.fastCheck.exists(1050673152) && !a.amazon.cd.fastCheck.exists(-1704984576) && !a.amazon.spinning) {
                    a.amazon.hasFight = false;
                    a.amazon.cd._setF(-1707081728, a.amazon.cd.baseFps, false);
                    a.amazon.cd._setF(1042284544, 99999.0 * a.amazon.cd.baseFps, false);
                    a.amazon.nextIsTp();
                    a.amazon.tpAwayFromHeroBool = true;
                }
            }
        } else {
            if (this.activeAmazon.length > 0) {
                if (!this.activeAmazon[0].amazon.insideRoom() || !this.activeAmazon[0].amazon.hasFight) {
                    this.activeAmazon[0].amazon.tpAwayFromHeroBool = false;
                    this.activeAmazon[0].amazon.cd._unsetK(1042284544);
                    this.activeAmazon[0].amazon.hasFight = true;
                    if (!this.activeAmazon[0].amazon.insideRoom()) {
                        this.activeAmazon[0].amazon.tpAwayFromHeroBool = false;
                        this.activeAmazon[0].amazon.tpInsideBossRoom(0.1);
                    }
                    return;
                }
            }
        }
    }

    public function activateDeactivateAmazons(): Void {
        var prctAscenssionTower: Float = this.checkPrctTowerAscent();
        if (this.activeAmazon.length > 1) {
            if (this.activeAmazon[this.fightAmazonIndex] == null || this.activeAmazon[this.fightAmazonIndex].amazon == null) {
                this.fightAmazonIndex = (this.fightAmazonIndex + 1 >= this.activeAmazon.length) ? 0 : this.fightAmazonIndex + 1;
            }
            if (!this.activeAmazon[this.fightAmazonIndex].amazon.hasFight && !this.cd.fastCheck.exists(1052770304)) {
                this.cd._setF(1052770304, (this.timeInAscension + prctAscenssionTower * 2.0 - (this.timeInAscension + prctAscenssionTower * 2.0) * (this.factorBossdeactivatedAsc / (3 - this.activeAmazon.length + 1))) * this.cd.baseFps, false);
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._setF(1050673152, (2.5 + 2.0 * prctAscenssionTower) * this.activeAmazon[this.fightAmazonIndex].amazon.cd.baseFps, false);
                this.activeAmazon[this.fightAmazonIndex].amazon.cd._unsetK(1042284544);
                this.activeAmazon[this.fightAmazonIndex].amazon.hasFight = true;
                this.fightAmazonIndex = (this.fightAmazonIndex + 1 >= this.activeAmazon.length) ? 0 : this.fightAmazonIndex + 1;
            }
            for (a in this.activeAmazon) {
                if (a.amazon.hasFight && !a.amazon.cd.fastCheck.exists(1050673152)) {
                    a.amazon.hasFight = false;
                    a.amazon.cd._setF(1042284544, 99999.0 * a.amazon.cd.baseFps, false);
                }
            }
        } else {
            if (this.activeAmazon.length > 0 && !this.activeAmazon[0].amazon.cd.fastCheck.exists(-1700790272)) {
                this.activeAmazon[0].amazon.cd._setF(-1700790272, this.timeInAscension * this.activeAmazon[0].amazon.cd.baseFps, false);
                this.activeAmazon[0].amazon.cd._unsetK(1042284544);
                return;
            }
        }
    }

    public function resetBossFightData(): Void {
        this.fightAmazonIndex = 0;
        this.restCycle = this.bossRestCycleCount[0];
        this.inFightAmazon = 1;
        this.phase = 0;
        if (this.activeAmazon.length == 2) {
            if (this.activeAmazon[0].amazon.inThirdBossFight) {
                this.phase = 2;
            }
        }
        var var12: User = (this._level == null ? null : this._level.game.user);
        if (var12.br_numActivated() >= 1) {
            this.phase += 1;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1052770304, (this.timeInBossRoom[this.phase] - this.timeInBossRoom[this.phase] * this.factorBossdeactivated[this.phase]) * this.cd.baseFps, false);
        this.chasePhase++;
        if (this.amazonSurvival != null) {
            this.amazonSurvival.currentBossRoom = this.currentHeroRoom;
            this.amazonSurvival.resetFledDuringChase();
        }
        if (this.amazonTactic != null) {
            this.amazonTactic.currentBossRoom = this.currentHeroRoom;
            this.amazonTactic.resetFledDuringChase();
        }
        if (this.amazonBrutal != null) {
            this.amazonBrutal.currentBossRoom = this.currentHeroRoom;
            this.amazonBrutal.resetFledDuringChase();
        }
        this.playerQuitedLastBossFight = false;
        var gameHero: en.Hero = this._level.game.hero;
        this.heroYOnBossRoomStart = (gameHero.cy + gameHero.yr) * 24.0;
    }

    public function brutalDashAttackManagement(): Void {
        if (this.amazonBrutal.currentSkill < 0) {
            return;
        }
        var amazonBrutal2: en.mob.AmazonBrutal = this.amazonBrutal;
        if (amazonBrutal2.life > 0 && !amazonBrutal2.destroyed && !this.amazonBrutal.cd.fastCheck.exists(1042284544) && this.currentHeroRoom != null) {
            var roomForDashAtk: Bool;
            if (this.currentHeroRoom.getMarker("CustomEntity", "dashMode", false) != null && !this.amazonBrutal.cd.fastCheck.exists(155189248)) {
                roomForDashAtk = true;
                var amazonBrutalCd: tool.Cooldown;
                amazonBrutalCd = this.amazonBrutal.cd;
                amazonBrutalCd._setF(-1702887424, 99999.0 * this.amazonBrutal.cd.baseFps, false);
            } else {
                roomForDashAtk = false;
                if (this.amazonBrutal.cd.fastCheck.exists(-1702887424)) {
                    this.amazonBrutal.stopDashPhase();
                }
                var amazonBrutalCd2: tool.Cooldown;
                amazonBrutalCd2 = this.amazonBrutal.cd;
                amazonBrutalCd2._unsetK(-1702887424);
            }
            if (this.amazonBrutal.skillsPattern[this.amazonBrutal.currentSkill] == "dashAtk") {
                roomForDashAtk = true;
            } else {
                if (this.currentHeroRoom.rType == "Boss") {
                    if (this.amazonBrutal.skillsPattern[this.amazonBrutal.currentSkill] != "dashAtk") {
                        return;
                    }
                }
            }
            var var107: Bool;
            if (roomForDashAtk) {
                var amazonBrutal3: en.mob.AmazonBrutal;
                amazonBrutal3 = this.amazonBrutal;
                var107 = amazonBrutal3.life > 0 && !amazonBrutal3.destroyed;
            } else {
                var107 = false;
            }
            if (var107 && !this.amazonBrutal.earlyDashPhase && this.amazonBrutal.didIntroduce && !this.amazonBrutal.cd.fastCheck.exists(-1715470336) && (this.amazonBrutal.onWall || !this.amazonBrutal.insideRoom()) && this.amazonBrutal.inBossRoom()) {
                if (this.amazonBrutal.skillsPattern[this.amazonBrutal.currentSkill] == "dashAtk" && !this.amazonBrutal.cd.fastCheck.exists(1061158912) && !this.amazonBrutal.cd.fastCheck.exists(153092096) && !this.amazonBrutal.cd.fastCheck.exists(1042284544)) {
                    this.amazonBrutal.move.stop();
                    this.amazonBrutal.dx = 0.0;
                    this.amazonBrutal.dy = 0.0;
                    this.amazonBrutal.findSpotInBossRoom();
                    this.amazonBrutal.startDashPhase({ cx: this.amazonBrutal.spotInBossRoom.cx, cy: this.amazonBrutal.spotInBossRoom.cy, h: 1 });
                    return;
                }
            }
        }
    }

    public function updateCurrentRoom(): Void {
        this.currentHeroRoom = this._level.map.getRoomAt(this.hero.cx, this.hero.cy);
        if (this.lastKnownHeroRoom != this.currentHeroRoom) {
            this.lastRoom = this.lastKnownHeroRoom;
            this.lastKnownHeroRoom = this.currentHeroRoom;
            if (this.lastKnownHeroRoom != null) {
                this.nearbyPlatforms = this._level.map.getRoomPlatforms(this.lastKnownHeroRoom.id, false);
            }
        }
    }

    public override function destroy(): Void {
        super.destroy();
    }

    public function initChaseFleeSpots(): Void {
        for (r in this._level.map.rooms) {
            var marker1: Marker;
            marker1 = r.getMarker("CustomSpot", "chaseFlee01", false);
            var marker2: Marker;
            marker2 = r.getMarker("CustomSpot", "chaseFlee02", false);
            var marker3: Marker;
            marker3 = r.getMarker("CustomSpot", "chaseFlee03", false);
            if (marker1 != null) {
                this.chaseFleeSpot1 = new tool.CPoint(marker1.cx + r.x, marker1.cy + r.y);
            }
            if (marker2 != null) {
                this.chaseFleeSpot2 = new tool.CPoint(marker2.cx + r.x, marker2.cy + r.y);
            }
            if (marker3 != null) {
                this.chaseFleeSpot3 = new tool.CPoint(marker3.cx + r.x, marker3.cy + r.y);
            }
        }
    }

    public function getChaseFleeSpotX(amazonIndex: Int): Int {
        var chasePhase2: Int = this.chasePhase;
        switch (chasePhase2) {
            case 0:
                return this.chaseFleeSpot1.cx + amazonIndex * 2;
            case 1:
                return this.chaseFleeSpot2.cx + amazonIndex * 2;
            case 2:
                return this.chaseFleeSpot3.cx + amazonIndex * 2;
            default:
                return 0;
        }
    }

    public function getChaseFleeSpotY(amazonIndex: Int): Int {
        var chasePhase2: Int = this.chasePhase;
        switch (chasePhase2) {
            case 0:
                return this.chaseFleeSpot1.cy;
            case 1:
                return this.chaseFleeSpot2.cy;
            case 2:
                return this.chaseFleeSpot3.cy;
            default:
                return 0;
        }
    }

    public function initFireStopBeforeBossSpots(): Void {
        for (r in this._level.map.rooms) {
            var marker1: Marker;
            marker1 = r.getMarker("CustomSpot", "fireStopBeforeBoss01", false);
            var marker2: Marker;
            marker2 = r.getMarker("CustomSpot", "fireStopBeforeBoss02", false);
            var marker3: Marker;
            marker3 = r.getMarker("CustomSpot", "fireStopBeforeBoss03", false);
            if (marker1 != null) {
                this.fireStopBeforeBossSpot1 = new tool.CPoint(marker1.cx + r.x, marker1.cy + r.y);
            }
            if (marker2 != null) {
                this.fireStopBeforeBossSpot2 = new tool.CPoint(marker2.cx + r.x, marker2.cy + r.y);
            }
            if (marker3 != null) {
                this.fireStopBeforeBossSpot3 = new tool.CPoint(marker3.cx + r.x, marker3.cy + r.y);
            }
        }
    }

    public function getFireStopBeforeBossSpotY(): Float {
        var chasePhase2: Int = this.chasePhase;
        switch (chasePhase2) {
            case 0:
                return (this.fireStopBeforeBossSpot1.cy + this.fireStopBeforeBossOffsetCase) * 24;
            case 1:
                return (this.fireStopBeforeBossSpot2.cy + this.fireStopBeforeBossOffsetCase) * 24;
            case 2:
                return (this.fireStopBeforeBossSpot3.cy + this.fireStopBeforeBossOffsetCase) * 24;
            default:
                return (this.fireStopBeforeBossSpot3.cy + this.fireStopBeforeBossOffsetCase) * 24;
        }
    }

    public function initCurrentFireStopDuringnBossSpot(): Void {
        var marker: Marker = this.currentHeroRoom.getMarker("CustomSpot", "bossRoomFireStop", false);
        this.fireStopDuringBossSpot = new tool.CPoint(marker.cx + this.currentHeroRoom.x, marker.cy + this.currentHeroRoom.y);
    }

    public function initSanicAchievement(): Void {
        var revealed: Bool = pr.Game.ME.user.itemMeta.hasRevealedItem("BlueErinaceus");
        var hasBlueprint: Bool = this._level.game.hero.hasBlueprint("BlueErinaceus");
        if (!revealed && !hasBlueprint) {
            this.gameTimeAtStartS = this._level.game.data.gameTimeS;
            return;
        }
        this.sanicAchievementChecked = true;
    }

    public function checkSanicAchievement(): Void {
        if (this.get_allAmazonsDefeated()) {
            this.sanicAchievementChecked = true;
            var finalTime: Float = this._level.game.data.gameTimeS - this.gameTimeAtStartS;
            this.shouldDropSanicBlueprint = finalTime <= cast((cast Data.truelle.byId.get("BlueErinaceusAchievement") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float);
        }
    }

    public function checkSanicAchievementDrop(): Void {
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Room;
        if (gameHero._level == null) {
            var5 = null;
        } else {
            var var7: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
            var5 = var7.getRoomAt(gameHero.cx, gameHero.cy);
        }
        if (var5 != null && !pr.Game.ME.isBossRush()) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var58: Room;
            if (gameHero2._level == null) {
                var58 = null;
            } else {
                var var60: LevelMap = (gameHero2._level == null ? null : gameHero2._level.map);
                var58 = var60.getRoomAt(gameHero2.cx, gameHero2.cy);
            }
            var marker: Marker = var58.getMarker("CustomEntity", "unlockSanic", false);
            var var17: Bool;
            if (marker != null) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var heroCx: Int;
                heroCx = this._level.game.hero.cx;
                var var71: Room;
                if (gameHero3._level == null) {
                    var71 = null;
                } else {
                    var var73: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map);
                    var71 = var73.getRoomAt(gameHero3.cx, gameHero3.cy);
                }
                var17 = heroCx >= var71.x + marker.cx;
            } else {
                var17 = false;
            }
            var var20: Bool;
            if (var17) {
                var gameHero5: en.Hero;
                gameHero5 = this._level.game.hero;
                var heroCx2: Int;
                heroCx2 = this._level.game.hero.cx;
                var var87: Room;
                if (gameHero5._level == null) {
                    var87 = null;
                } else {
                    var var89: LevelMap = (gameHero5._level == null ? null : gameHero5._level.map);
                    var87 = var89.getRoomAt(gameHero5.cx, gameHero5.cy);
                }
                var20 = heroCx2 <= var87.x + marker.cx + marker.width;
            } else {
                var20 = false;
            }
            var var21: Bool;
            if (var20) {
                var gameHero6: en.Hero;
                gameHero6 = this._level.game.hero;
                var heroCy: Int;
                heroCy = this._level.game.hero.cy;
                var var106: Room;
                if (gameHero6._level == null) {
                    var106 = null;
                } else {
                    var var108: LevelMap = (gameHero6._level == null ? null : gameHero6._level.map);
                    var106 = var108.getRoomAt(gameHero6.cx, gameHero6.cy);
                }
                var21 = heroCy >= var106.y + marker.cy;
            } else {
                var21 = false;
            }
            var var22: Bool;
            if (var21) {
                var gameHero7: en.Hero;
                gameHero7 = this._level.game.hero;
                var heroCy2: Int;
                heroCy2 = this._level.game.hero.cy;
                var var123: Room;
                if (gameHero7._level == null) {
                    var123 = null;
                } else {
                    var var125: LevelMap = (gameHero7._level == null ? null : gameHero7._level.map);
                    var123 = var125.getRoomAt(gameHero7.cx, gameHero7.cy);
                }
                var22 = heroCy2 <= var123.y + marker.cy + marker.height;
            } else {
                var22 = false;
            }
            if (var22) {
                var delayer2: Delayer;
                delayer2 = this.delayer;
                var dropSanicBlueprint2: ((Int, Int) -> Void);
                dropSanicBlueprint2 = this.dropSanicBlueprint;
                var gameHero8: en.Hero;
                gameHero8 = this._level.game.hero;
                var var138: Room;
                if (gameHero8._level == null) {
                    var138 = null;
                } else {
                    var var140: LevelMap = (gameHero8._level == null ? null : gameHero8._level.map);
                    var138 = var140.getRoomAt(gameHero8.cx, gameHero8.cy);
                }
                var dropX: Int = var138.x + marker.cx + 12;
                var dropY: Int = this.hero.cy;
                delayer2.addS(null, function(): Void dropSanicBlueprint2(dropX, dropY), 0.5);
                this.shouldDropSanicBlueprint = false;
                var c: Int;
                c = 17663;
                this._level.game.hero.setHeadMode(tool.HeadMode.Electric(c, c), 3.0, null);
                this._level.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
                var gameHero9: en.Hero;
                gameHero9 = this._level.game.hero;
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                FlashLight.create(this._level, (gameHero9.cx + gameHero9.xr) * 24.0, (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5, c, 192.0, cast 2, cast 2, null);
                this._level.fx.heroHeadPopFinal(this._level.game.hero, c, null, null);
                this._level.viewport.shakeS(0.2, 0.8, 1.0);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEvent((cast loader.loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            }
        }
    }

    public function dropSanicBlueprint(dropX: Int, dropY: Int): Void {
        var itemDrop: en.Loot = en.Loot.create(LootType.Blueprint("BlueErinaceus"), this._level, dropX, dropY);
        var ik: String = "BlueErinaceus";
        var isDlc: Bool = false;
        if (itemDrop != null) {
            itemDrop.onDropAsLoot();
        } else {
            if (!this._level.game.user.itemMeta.hasRevealedItem(ik) && !this._level.game.hero.hasBlueprint(ik)) {
                var dlc: String = (cast Data.item.byId.get(ik) : Rows.ItemRow2).dlc;
                if (dlc != null) {
                    var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc);
                    isDlc = tool.DLC.installMaskCacheDirty;
                    if (isDlc) {
                        var mask: Int = 0;
                        var bit: Int = 1;
                        for (var29 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var29))) {
                                mask = mask | bit;
                            }
                            bit = bit << 1;
                        }
                        tool.DLC.installMask = mask;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            isDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            isDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            isDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            isDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            isDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    isDlc = true;
                }
                isDlc = !isDlc;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.AmazonManager.__eclids;
    }

    public dynamic function onBossFightRoomLeft(): Void {
    }

    @:s public var smogGradientInBossFightMode: Bool = false;

    @:generated public static function __anon_18400(f: __ClosureCtx_7437): Void {
        (switch (f) { case __ClosureCtx_7437.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_7437.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_7437.Ctx(_, _, __param): __param; }));
    }
}
