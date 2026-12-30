// This file has been completely decompiled.
package pr;

import cine.EnterDeathArena;
import cine.HomunculusAnal;
import cine.UnlockBRDoor;
import cine.UnlockCustomBRDoor;
import cine.dlcp.EnterRichterCastle;
import level.CritterGen;
import level.GameplayMod;
import level.LevelAudio;
import en.inter.PurpleElevatorButton;
import en.inter.elevator.SimpleElevator;
import en.ltrap.TumulusTimedShooter;
import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.MerchantData;
import level.LevelTypes.Mob;
import level.LevelTypes.RoomLink;
import level.LevelTypes.SpotFlags;
import level.LoreManager;
import level.MerchantType;
import level.Platform;
import level.Room;
import level.RoomLoot;
import level.ZDoorContentClue;
import level.ZDoorType;
import level.disp.AncientTemple;
import level.disp.Astrolab;
import level.disp.BeholderPit;
import level.disp.CastleTorture;
import level.disp.CastleVegan;
import level.disp.Cavern;
import level.disp.Cemetery;
import level.disp.Cliff;
import level.disp.ClockTower;
import level.disp.Crypt;
import level.disp.DookuArena;
import level.disp.DookuCastle;
import level.disp.GardenerStage;
import level.disp.Greenhouse;
import level.disp.Observatory;
import level.disp.Ossuary;
import level.disp.PhotoRoom;
import level.disp.Prison;
import level.disp.PrisonCourtyard;
import level.disp.PrisonRoof;
import level.disp.PurpleGarden;
import level.disp.QueenArena;
import level.disp.RichterCastle;
import level.disp.Sewer;
import level.disp.Shipwreck;
import level.disp.StiltVillage;
import level.disp.Template;
import level.disp.Throne;
import level.disp.Tumulus;
import libs.Cooldown;
import critter.Bat;
import level.disp.BossRushZone;
import libs.Cooldown.CdInst;
import critter.Crow;
import level.disp.DeathArena;
import level.disp.Distillery;
import ui.HUD;
import level.disp.Lighthouse;
import level.disp.SecretRooms;
import en.inter.Skinner;
import level.disp.Swamp;
import level.disp.SwampHeart;
import level.disp.TopClockTower;
import libs.Process;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.StaticGeometryGroup;
import level.disp.Bank;
import level.disp.Bridge;
import level.disp.Castle;
import level.disp.CastleAlchemy;
import level.disp.Docks;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.Cinematic;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.LightedLayers;
import light.PointLight;
import light.SplatterCont;
import light.TopFx;
import shader.GlowKey;
import shader.NormalMap;
import steam.Api;
import ui.Process as Pkg_ui_Process;
import ui.hud.MiniMap;


@entitiesByClassUsed(40423, 26113, 63942, 35936, 43084, 62401, 40893, 6950, 14796, 6565, 40219, 17578, 40487, 53828, 50208, 65130, 34100, 35699, 24919, 31357, 13045, 28900, 40139, 17725, 55332, 36422, 43653, 8361, 13170, 8735, 8914, 15555, 42996, 60101, 53100, 29468, 43454, 59993, 39194, 23316, 33887, 11511, 47958, 35982, 16616, 13726, 64573, 46303, 31246, 62075, 35335, 57687, 12691, 47246, 7928, 44161, 25270, 34558, 14634, 33982, 36676, 18300, 12619, 34212, 41524, 20797, 52880, 17814, 38651, 31269, 56619, 38199, 4391, 22462, 16132, 19444, 29422, 5471, 4550, 58390, 60887, 60619, 48490, 59846, 50608, 63310, 38784, 21542, 8961, 24790, 40569, 47065, 19054, 54831, 40602, 37380, 51661, 60421, 32011, 29730, 20446, 24519, 44218, 64804, 13827, 19859, 12534, 63440, 64105, 30847, 28307, 9227, 54511, 3929, 35915, 35400, 34542, 5789, 33156, 18328, 51492, 7136, 56485, 1386, 11020, 46206, 29558, 32699, 26073, 65409, 55878, 48324, 3848, 23651, 63211, 4310, 35861, 45184, 43511, 31900, 56343, 151, 52764, 43886, 14369, 46930, 21201, 56468, 37908, 60264, 56837, 9440, 47407, 35390, 776, 51275, 6498, 53571, 63654, 30924, 24137, 47871, 9101, 53044, 27191, 53248, 22099, 32866, 28006, 55333, 35093, 1036, 10295, 51765, 27854, 21430, 42100, 44356, 63924, 31092, 54953, 36249, 33199, 8566, 23410, 12895, 23388, 37167, 14325, 3370, 940, 39940, 41031, 44837, 58953, 56728, 584, 16736, 39158, 52045, 6106, 48197, 25094, 11059, 32068, 37352, 35645, 41441, 47977, 17969, 60929, 45246, 27931, 8781, 40955, 15413, 23126, 19478, 51893, 36999, 31366, 62480, 1428, 26020, 30318, 38538) class Level extends Process implements hxbit.Serializable {
    public static var ENTITIES_CLIDS: Array<Int>;
    public static var cirColBufferMaxCount: Int = 1024;
    public static var __clid: Int = hxbit.Serializer.registerClass(pr.Level);

    public var map: LevelMap;
    public var game: pr.Game;
    public var qTree: tool.quadTree.QuadTree;
    public var teamHero: tool.Team;
    public var teamMob: tool.Team;
    public var teamProp: tool.Team;
    public var boss: en.mob.Boss;
    public var nbTotalMobs: Int;
    public var nbMobsLeft: Int;
    public var entities: Array<Entity>;
    public var qTreeEntities: Array<Entity>;
    public var savedEntities: Array<Entity>;
    public var critters: Array<Critter>;
    public var splatters: Array<Splatter>;
    public var nbTeleportOpened: Int;
    public var entitiesByClass: haxe.ds.IntMap<Array<Entity>>;
    public var entityLights: Array<tool.EntityLight>;
    public var loreManagers: Array<LoreManager>;
    public var areaAffects: Array<tool.LevelAreaAffect>;
    public var fastAoeAccess: Array<tool.LevelAreaAffect>;
    public var from: pr.Level;
    public var mask: h2d.Bitmap;
    public var bgDarkener: h2d.Bitmap;
    public var lastHeroCX: Int;
    public var lastHeroCY: Int;
    public var powers: Array<Power>;
    public var powersLocked: Bool;
    public var newLoots: Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }>;
    public var entitiesGC: Array<Entity>;
    public var uiProcesses: Array<Pkg_ui_Process>;
    public var sbUi: HSpriteBatch;
    public var sbCritters: HSpriteBatch;
    public var sbSplatters: HSpriteBatch;
    public var sbPendulum_ChainFront: HSpriteBatch;
    public var sbPendulum_ChainBack: HSpriteBatch;
    public var sbBodyPart: HSpriteBatch;
    public var sbBodyPartFront: HSpriteBatch;
    public var fx: Fx;
    public var minimap: MiniMap;
    public var mapFow: haxe.io.Bytes;
    public var needMapFow: Bool;
    public var slm: pr.ChallengeManager;
    public var isSecret: Bool;
    public var activated: Bool;
    public var atManager: pr.AncientTempleManager;
    public var lDisp: LevelDisp;
    public var lAudio: LevelAudio;
    public var scroller: LightedLayers;
    public var permanentTW: Tweenie;
    public var viewport: Viewport;
    public var localViewportLimits: Array<tool.CRect>;
    public var flashLights: Array<FlashLight>;
    public var onionSkins: Array<tool.OnionSkin>;
    public var controller: tool.Controller.ControllerAccess;
    public var accu: Float;
    public var slib: SpriteLib;
    public var norm: h3d.mat.Texture;
    public var cm: Cinematic;
    public var reparsePlatformPointsNeeded: Array<tool.CPoint>;
    public var viewportDebug: Bool;
    public var isSubLevel: Bool;
    public var levelSignals: tool.signals.LevelSignals;
    public var cirColEntitiesBuffer: Array<Entity>;
    public var currentCirColEntitiesCount: Int;
    public var currentCollisionData: { var combinedRadius: Float; var combinedSquareDistance: Float; var distX: Float; var distY: Float; var hasCollision: Bool; };
    public var freezeIdCooldown: Int;
    public var newViewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
    public var isCursed: Bool;
    public dynamic function onMusicInitialized(): Void {
    }
    public var isBlur: Bool;
    public var listCurrentQuadElements: Array<Entity>;
    public var oldMouseX: Float;
    public var oldMouseY: Float;
    public var debugPath: tool.Path;
    public var __uid: Int;

    public function new(game: pr.Game, map: LevelMap, from: pr.Level, isSecret: Bool, isSubLevel: Bool = false, cineTrans: cine.LevelTransition) {
        var var93: Int = hxbit.Serializer.SEQ << 24;
        var var96: Int = ++hxbit.Serializer.UID;
        this.__uid = var93 | var96;
        this.debugPath = null;
        this.listCurrentQuadElements = ([] : Array<Entity>);
        this.isBlur = false;
        this.isCursed = false;
        this.newViewportRect = null;
        this.freezeIdCooldown = 0;
        this.currentCollisionData = { hasCollision: false, combinedSquareDistance: 0.0, combinedRadius: 0.0, distX: 0.0, distY: 0.0 };
        this.currentCirColEntitiesCount = 0;
        this.isSubLevel = false;
        this.viewportDebug = false;
        this.localViewportLimits = ([] : Array<tool.CRect>);
        this.needMapFow = false;
        this.nbTeleportOpened = 0;
        this.game = game;
        this.entities = ([] : Array<Entity>);
        this.qTreeEntities = ([] : Array<Entity>);
        this.powers = ([] : Array<Power>);
        this.savedEntities = ([] : Array<Entity>);
        this.map = map;
        this.from = from;
        this.isSecret = isSecret;
        this.isSubLevel = isSubLevel;
        this.activated = false;
        this.loreManagers = ([] : Array<LoreManager>);
        Boot.tryRender();
        var var132: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
        var132[511] = cast null;
        this.areaAffects = var132;
        for (i in 0...this.areaAffects.length) {
            var areaAffects2: Array<tool.LevelAreaAffect> = cast this.areaAffects;
            areaAffects2[i] = new tool.LevelAreaAffect(this);
        }
        this.initFastAoeAccess();
        game.subLevels.push(this);
        super(game);
        this.teamHero = new tool.Team();
        this.teamMob = new tool.Team();
        this.teamProp = new tool.Team();
        this.teamHero.opposingTeams = [this.teamMob, this.teamProp];
        this.teamMob.opposingTeams = [this.teamHero, this.teamProp];
        this.teamProp.opposingTeams = [this.teamHero, this.teamMob, this.teamProp];
        if (isSecret) {
            this.slm = new pr.ChallengeManager(this);
        }
        if (map.id == "AncientTemple") {
            this.atManager = new pr.AncientTempleManager(this);
        } else {
            if (map.id == "S_AncientTempleAlt") {
                var lDisp2: LevelDisp = this.lDisp;
                var disp: AncientTemple = Std.instance(lDisp2, AncientTemple);
                if (disp == null) {
                    throw "nope, should be disp.AncientTemple";
                }
                disp.switchColors(true);
            }
        }
        this.lastHeroCX = this.lastHeroCY = 0;
        var cy: Int;
        this.newLoots = ([] : Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }>);
        this.boss = null;
        this.reparsePlatformPointsNeeded = ([] : Array<tool.CPoint>);
        var rseed: Rand = new Rand(this.map.seed);
        var n: Int;
        var r: Room;
        if (map.id == "ClockTower") {
            if (game.subLevels[0] == this) {
                var var196: Array<Room> = ([] : Array<Room>);
                for (var42 in map.rooms) {
                    if (var42.rType == "Combat") {
                        var196.push(var42);
                    }
                }
                var allRooms: Array<Room> = var196;
                n = 4;
                var bellId: Int = 0;
                while (n > 0 && allRooms.length > 0) {
                    r = rseed.arraySplice((cast allRooms : Array<Dynamic>));
                    var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
                    for (cx in r.x...r.x + r.wid) {
                        for (cy in r.y...r.y + r.hei) {
                            var var52: Bool = (!(map.hasColl(cx, cy)) ? map.hasColl(cx, cy - 1) : false);
                            var var261: Bool = (var52 ? !(map.hasColl(cx - 1, cy)) : false);
                            var var280: Bool = (var261 ? !(map.hasColl(cx + 1, cy)) : false);
                            var var299: Bool = (var280 ? !(map.hasColl(cx - 2, cy)) : false);
                            var var318: Bool = (var299 ? !(map.hasColl(cx + 2, cy)) : false);
                            if (var318 && map.getGroundY(cx, cy) - cy >= 5 && map.getGroundY(cx - 1, cy) - cy >= 5 && map.getGroundY(cx + 1, cy) - cy >= 5) {
                                var var366: Bool;
                                var366 = !((cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei) && (map.collisions[cx + cy * map.wid] & 16 != 0)) && !(({ var probeX: Int = cx - 1; probeX >= 0 && probeX < map.wid && cy >= 0 && cy < map.hei && map.collisions[probeX + cy * map.wid] & 16 != 0; }));
                                var var385: Bool = (var366 ? !(({ var probeX: Int = cx + 1; probeX >= 0 && probeX < map.wid && cy >= 0 && cy < map.hei && map.collisions[probeX + cy * map.wid] & 16 != 0; })) : false);
                                if (var385) {
                                    pts.push(new tool.CPoint(cx, cy));
                                }
                            }
                        }
                    }
                    var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
                    dh.score(function(element1) {
                        element1;
                        return rseed.rand();
                    });
                    dh.score(function(element2) {
                        var var444: Float;
                        var y1: Int = element2.cy;
                        if (map.getGroundY(element2.cx, y1) - y1 > 8) {
                            var444 = -5.0;
                        } else {
                            var y2: Int = element2.cy;
                            if (map.getGroundY(element2.cx, y2) - y2 >= 7) {
                                var444 = 5.0;
                            } else {
                                var y3: Int = element2.cy;
                                var444 = (map.getGroundY(element2.cx, y3) - y3 <= 5 ? -5.0 : 0.0);
                            }
                        }
                        return var444;
                    });
                    for (e in (cast pr.Level.inlineL41(this.entitiesByClass, 55333) : Array<en.inter.BigBell>)) {
                        dh.score(function(element3) {
                            var target: tool.CPoint = null;
                            var eCx: Null<Float> = (e.cx : Float);
                            var eCy: Null<Float> = (e.cy : Float);
                            var var501: Float;
                            if (target != null) {
                                var cx2: Float = element3.cx;
                                var cy3: Float = element3.cy;
                                var cx3: Float = target.cx;
                                var cy2: Float = target.cy;
                                var501 = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                            } else {
                                var cx4: Float = element3.cx;
                                var cy4: Float = element3.cy;
                                var var506: Float = cast(eCx, Float);
                                var var507: Float = cast(eCy, Float);
                                var501 = Math.sqrt((cx4 - var506) * (cx4 - var506) + (cy4 - var507) * (cy4 - var507));
                            }
                            return var501 >= 1600.0 ? 10.0 : 0.0;
                        });
                    }
                    var pt: tool.CPoint = dh.getBest();
                    if (pt != null) {
                        var bigBell: en.inter.BigBell = new en.inter.BigBell(this, pt.cx, pt.cy + 3, bellId);
                        bigBell.init();
                        bellId++;
                        n--;
                    }
                }
                if (n > 0) {
                    ui.Console.ME.log("ERROR: " + n + " bell(s) couldn't be placed!", 16711680);
                }
            }
        }
        var trapSpots: Array<{ var m: Marker; var r: Room; }> = ([] : Array<{ var m: Marker; var r: Room; }>);
        this.spawnEntitiesInAllRooms(rseed, trapSpots, cineTrans);
        this.adjustLavaBounds();
        Lib.shuffleArray((cast trapSpots : Array<Dynamic>), rseed.random);
        var trapSpotsLength: Float = trapSpots.length;
        var var540: Null<Float> = (map.infos.props.levelTrapFrequency == null ? 1.0 : map.infos.props.levelTrapFrequency);
        var var544: Float = trapSpotsLength * cast(var540, Float);
        if (var544 > 0.0) {
            var var548: Int = Std.int(var544 + 0.5);
            n = (var548 < var544 ? var548 + 1 : var548);
        } else {
            if (var544 < 0.0) {
                var var555: Int = Std.int(var544 - 0.5);
                n = (var555 < var544 ? var555 + 1 : var555);
            } else {
                n = 0;
            }
        }
        var splice2: Array<{ var m: Marker; var r: Room; }> = trapSpots.splice(0, n);
        trapSpots = splice2;
        for (s in trapSpots) {
            var var570: Int = s.r.x + s.m.cx;
            cy = s.r.y + s.m.cy;
            var infosProps: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
            infosProps = map.infos.props;
            var levelSpecificTrap3: Int = cast(infosProps.levelSpecificTrap, Int);
            switch (levelSpecificTrap3) {
                case 0:
                    (new en.ltrap.PullBomb(this, var570, cy)).init();
                case 1:
                    (new en.ltrap.BulletBomb(this, var570, cy)).init();
                case 2:
                    this.attachTimedShooter(s.r, s.m);
            }
        }
        this.reparsePlatforms();
        var lDisp3: LevelDisp = this.lDisp;
        if (Std.downcast(lDisp3, Lighthouse) != null) {
            map.initSpots(true);
        }
        this.watchTmxHotReload();
    }

    public function get_totalMobCount(): Int {
        return this.game.subLevels[0].nbTotalMobs;
    }

    public function get_mobsLeftCount(): Int {
        return this.game.subLevels[0].nbMobsLeft;
    }

    public function set_mobsLeftCount(value: Int): Int {
        this.game.subLevels[0].nbMobsLeft = value;
        return value;
    }

    public function spawnEntitiesInAllRooms(rseed: Rand, trapSpots: Array<{ var m: Marker; var r: Room; }>, cineTrans: cine.LevelTransition): Void {
        for (r in this.map.rooms) {
            Boot.tryRender();
            var randomWeaponSpawnersCount: Int;
            randomWeaponSpawnersCount = 0;
            randomWeaponSpawnersCount = this.spawnEntitiesFromMarkers(r, rseed, trapSpots);
            this.attachZDoors(r, rseed);
            this.attachSpecialEquipments(r, rseed, cineTrans);
            this.attachNpcs(r);
            this.attachFreeDarknessRemovers(r, rseed);
        }
    }

    public function entitiesPostCreate(): Void {
        for (entity in this.entities) {
            entity.postCreate();
        }
    }

    public function getDiveAttackData(): { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } {
        var hero = (cast Data.hero.byId.get("Beheaded") : { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<{ var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; });
        var skills = hero.skills;
        var i = 0;
        while (i < skills.length) {
            var j = i;
            i++;
            var skill = skills[j];
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/pr/Level.hx", lineNumber: 310, className: "pr.Level", methodName: "getDiveAttackData" });
        return null;
    }

    public function watchTmxHotReload(): Void {
    }

    public function configureLoreRoomSpecialEquipment(room: Room): Void {
        var roomRTemplate: String = room.rTemplate;
        var marker: Marker;
        var cx: Int;
        var cy: Int;
        switch (roomRTemplate) {
            case "DookuCastleMedusaTreasure":
                var var48: Int = 0;
                var roomMarkers: Array<Marker> = cast room.markers;
                while (true) {
                    if (var48 >= roomMarkers.length) {
                        break;
                    }
                    marker = roomMarkers[var48];
                    var48++;
                    if (marker.kind == "SpecialEquipment") {
                        cx = room.x + marker.cx + (marker.width >> 1);
                        cy = room.y + marker.cy + marker.height - 1;
                        (new en.inter.TreasureChest(this, cx, cy, null)).init();
                    }
                }
            case "FlyingSword":
                var var62: Int = 0;
                var roomMarkers2: Array<Marker> = cast room.markers;
                while (true) {
                    if (var62 >= roomMarkers2.length) {
                        break;
                    }
                    marker = roomMarkers2[var62];
                    var62++;
                    var dir: Int;
                    if (marker.kind == "SpecialEquipment" && marker.customId == "door") {
                        dir = (room.flags.value & 4 != 0 ? -1 : 1);
                        (new en.FlyingSwordDoor(this, room.x + marker.cx, room.y + marker.cy, dir)).init();
                    } else {
                        if (marker.kind == "SpecialEquipment" && marker.customId == "sword") {
                            dir = (room.flags.value & 4 != 0 ? 1 : -1);
                            (new en.SpeakingFlyingSword(this, room.x + marker.cx, room.y + marker.cy, dir)).init();
                        }
                    }
                }
            case "TumulusSalleTresor":
                var var96: Int = 0;
                var roomMarkers3: Array<Marker> = cast room.markers;
                while (true) {
                    if (var96 >= roomMarkers3.length) {
                        break;
                    }
                    marker = roomMarkers3[var96];
                    var96++;
                    if (marker.kind == "SpecialEquipment") {
                        cx = room.x + marker.cx + (marker.width >> 1);
                        cy = room.y + marker.cy + marker.height - 1;
                        (new en.inter.TreasureChest(this, cx, cy, null)).init();
                    }
                }
            case "TumulusSalleTresorLoot":
                var var118: Int = 0;
                var roomMarkers4: Array<Marker> = cast room.markers;
                while (true) {
                    if (var118 >= roomMarkers4.length) {
                        break;
                    }
                    marker = roomMarkers4[var118];
                    var118++;
                    if (marker.kind == "SpecialEquipment") {
                        var rect: tool.CRect;
                        rect = room.getMarkerRect("SpecialEquipment", null);
                        this.map.addPlatformOccupation(Std.int(rect.cx + rect.wid * 0.5), rect.cy + rect.hei - 1, 7);
                    }
                }
        }
    }

    public function finalizeCreation(): Void {
        this.attachMobs();
        this.attachLoots();
        this.attachMoneyDoors();
        this.createLoreManagers();
        this.attachDeadCultistsInTumulus();
        for (c in (cast pr.Level.inlineL41(this.entitiesByClass, 5789) : Array<en.inter.TreasureChest>)) {
            if (!c.hasContent()) {
                c.destroy();
            }
        }
        for (c1 in (cast pr.Level.inlineL41(this.entitiesByClass, 9101) : Array<en.inter.CursedChest>)) {
            if (!c1.hasContent()) {
                c1.destroy();
            }
        }
        this.entitiesPostCreate();
        var mainLevelRooms: Array<Room> = ([] : Array<Room>);
        for (var15 in this.map.rooms) {
            if (!var15.isInZBranch() && (var15.rType == "Combat" || var15.rType == "Corridor")) {
                mainLevelRooms.push(var15);
            }
        }
        this.createRandomEntities(mainLevelRooms);
        this.hide();
        this.nbMobsLeft = this.nbTotalMobs;
    }

    public function createRandomEntities(mainLevelRooms: Array<Room>): Void {
        if (mainLevelRooms.length == 0) {
            return;
        }
        var pickedPos: tool.CPoint;
        var var71: Bool;
        if (this.game.canSpawnEvents()) {
            var var13: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
            var var18: Bool;
            if (null != null) {
                var18 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var18 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var18 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var13 != null) {
                            var18 = infosFlagsProps.metaFlags & 1 << cast(var13, Int) != 0;
                        } else {
                            var18 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var71 = !var18;
        } else {
            var71 = false;
        }
        if (var71 && this.map.infos.group != 1 && this.map.infos.dlc != "Purple" && !this.game.user.itemMeta.hasRevealedItem("RiskOfRain") && this.map.id != "PrisonStart") {
            pickedPos = this.getFreeRandomMapPos(mainLevelRooms, 20);
            if (pickedPos == null) {
                return;
            }
            (new en.inter.ImpAltar(this, pickedPos.cx, pickedPos.cy)).init();
        }
        var var91: Null<Int> = 0;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
        var var102: Bool;
        if (null != null) {
            var102 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var102 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var102 = infosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var91 != null) {
                        var102 = infosFlagsProps2.metaFlags & 1 << cast(var91, Int) != 0;
                    } else {
                        var102 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        var var134: Bool;
        if (!var102 && this.map.infos.group != 1 && this.map.id == "PurpleGarden") {
            var134 = tool.DLC.installMaskCacheDirty;
            if (var134) {
                var var135: Int;
                var135 = 0;
                var var136: Int;
                var136 = 1;
                for (var32 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var32))) {
                        var135 = var135 | var136;
                    }
                    var136 = var136 << 1;
                }
                tool.DLC.installMask = var135;
                var134 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            var var146: tool.DLCId = tool.DLCId.Purple;
            switch (var146) {
                case RiseOfTheGiant:
                    var134 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var134 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var134 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var134 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var134 = tool.DLC.installMask & 16 != 0;
            
            }
        } else {
            var134 = false;
        }
        var var185: Bool;
        if (var134) {
            var userStory: tool.StoryManager = this.game.user.story;
            var var19: Null<Int> = (userStory.counters.exists("mariaFree") ? userStory.counters.get("mariaFree") : 0);
            var185 = var19 != 1;
        } else {
            var185 = false;
        }
        if (var185) {
            pickedPos = this.getFreeRandomMapPos(mainLevelRooms, 20);
            if (pickedPos == null) {
                return;
            }
            var i: en.Mob = en.Mob.create("MariaCat", this, pickedPos.cx, pickedPos.cy, this.map.mobDmgTier);
        }
    }

    public function getFreeRandomMapPos(mainLevelRooms: Array<Room>, infiniteLoopCheck: Int): tool.CPoint {
        if (infiniteLoopCheck < 0) {
            tool.log.LogUtils.logError("Infinite loop \n \n" + Std.string(this.map.infos), cast { fileName: "src/pr/Level.hx", lineNumber: 476, className: "pr.Level", methodName: "getFreeRandomMapPos" });
            return null;
        }
        var pickedPos: tool.CPoint = null;
        var rseed: Rand = new Rand(this.map.seed);
        infiniteLoopCheck--;
        var r: Room = mainLevelRooms[Std.random(mainLevelRooms.length - 1 + 1)];
        if (r == null) {
            tool.log.LogUtils.logError("No Room Found in getFreeRandomMapPos \n \n" + Std.string(this.map.infos), cast { fileName: "src/pr/Level.hx", lineNumber: 489, className: "pr.Level", methodName: "getFreeRandomMapPos" });
            return null;
        }
        if (r.platforms.length <= 0) {
            return this.getFreeRandomMapPos(mainLevelRooms, infiniteLoopCheck);
        }
        var rPlatforms: Array<Platform> = cast r.platforms;
        for (pf in rPlatforms) {
            if (pf.wid <= 2) {
                continue;
            }
            var posIndex: Array<Int>;
            posIndex = ([] : Array<Int>);
            var var80: Int;
            var80 = pf.wid - 1;
            for (i in 0...var80) {
                posIndex.push(i);
            }
            Lib.shuffleArray((cast posIndex : Array<Dynamic>), rseed.random);
            var interFound: Bool;
            interFound = false;
            for (posX in posIndex) {
                interFound = false;
                if (pf.occupations != null && pf.occupations.exists(pf.left + posX - pf.left)) {
                    continue;
                }
                for (inter in (cast pr.Level.inlineL41(this.entitiesByClass, 47977) : Array<en.Interactive>)) {
                    var var35: Float;
                    var35 = (pf.left + posX) * 24;
                    var var36: Float;
                    var36 = pf.walkY * 24;
                    var var110: Float;
                    var110 = (inter.cx + inter.xr) * 24.0;
                    var var118: Float;
                    var118 = (inter.cy + inter.yr) * 24.0 - inter.hei * 0.5;
                    if (Math.sqrt((var35 - var110) * (var35 - var110) + (var36 - var118) * (var36 - var118)) < inter.hei * 1.5) {
                        interFound = true;
                        break;
                    }
                }
                if (interFound) {
                    continue;
                }
                pickedPos = new tool.CPoint(pf.left + posX, pf.walkY);
                break;
            }
            if (pickedPos != null) {
                break;
            }
        }
        if (pickedPos == null) {
            mainLevelRooms.remove(r);
            return this.getFreeRandomMapPos(mainLevelRooms, infiniteLoopCheck);
        }
        return pickedPos;
    }

    public function attachDeadCultistsInTumulus(): Void {
        var var43: Bool;
        if (this.map.id == "Tumulus") {
            var userStory: tool.StoryManager = this.game.user.story;
            var var10: Null<Int> = (userStory.counters.exists("cliffUnlocked") ? userStory.counters.get("cliffUnlocked") : 0);
            var43 = var10 != 1 || !this.game.user.itemMeta.hasUnlockedItem("Cultist");
        } else {
            var43 = false;
        }
        if (var43) {
            var dh: tool.DecisionHelper<Platform> = new tool.DecisionHelper<Platform>((cast this.map.platforms : Array<Platform>));
            dh.score(function(element1) {
                element1;
                return Std.random(4);
            });
            dh.remove(function(element2) return element2.wid < 4);
            dh.keepOnly(function(element1) {
                var map2: LevelMap = this.map;
                var var112: Int = Std.int(element1.left + element1.wid * 0.5) + element1.walkY * map2.wid;
                var var32: Bool;
                if (var112 >= map2.fastSpots.length) {
                    var32 = false;
                } else {
                    var var33: SpotFlags = map2.fastSpots[var112];
                    var spotK: Int = 29;
                    if (var33 != null && (spotK > 31 ? var33.high : var33.low) & 1 << spotK != 0) { var32 = true; } else { var32 = false; }
                }
                return var32;
            });
            dh.keepOnly(function(element3) return element3.isInRoomGroup(86) || element3.isInRoomGroup(87) || element3.isInRoomGroup(88));
            var i: Int = 0;
            while (i < 10) {
                i++;
                var platform: Platform = dh.getBest();
                if (platform == null) {
                    break;
                }
                this.attachDeadCultistToPlatform(platform);
                dh.remove(function(element4) return element4 == platform);
            }
        }
    }

    public function attachDeadCultistToPlatform(platform: Platform): Void {
        var self = this;
        var cx: Int = 0;
        var cy: Int = 0;
        var dir: Int = 1;
        var deadCultistID: Int = 1;
        var var68: Bool;
        if (this.map.hasColl((platform.left - 1), platform.walkY)) {
            var map3: LevelMap = this.map;
            var spotK2: Int = 4;
            var var58: Int = platform.left - 1 + platform.walkY * map3.wid;
            var var21: Bool;
            if (var58 >= map3.fastSpots.length) {
                var21 = false;
            } else {
                var var22: SpotFlags;
                var22 = map3.fastSpots[var58];
                if (var22 != null && (spotK2 > 31 ? var22.high : var22.low) & 1 << spotK2 != 0) { var21 = true; } else { var21 = false; }
            }
            var68 = !var21;
        } else {
            var68 = false;
        }
        if (var68) {
            cx = platform.left;
            cy = platform.walkY;
        } else {
            var var114: Bool;
            if (this.map.hasColl((platform.left + platform.wid), platform.walkY)) {
                var map4: LevelMap;
                map4 = this.map;
                var spotK3: Int = 4;
                var var99: Int;
                var99 = platform.left + platform.wid + platform.walkY * map4.wid;
                var var102: Bool;
                if (var99 >= map4.fastSpots.length) {
                    var102 = false;
                } else {
                    var var105: SpotFlags;
                    var105 = map4.fastSpots[var99];
                    if (var105 != null && (spotK3 > 31 ? var105.high : var105.low) & 1 << spotK3 != 0) { var102 = true; } else { var102 = false; }
                }
                var114 = !var102;
            } else {
                var114 = false;
            }
            if (var114) {
                cx = platform.left + platform.wid;
                cy = platform.walkY;
                dir = -1;
            } else {
                var var125: Array<Int>;
                var125 = ([] : Array<Int>);
                for (x in platform.left + 1...(platform.left + platform.wid - 1)) {
                    var125.push(x);
                }
                var dh: tool.DecisionHelper<Int>;
                dh = new tool.DecisionHelper<Int>(cast var125);
                for (var137 in 0...dh.elementsCount) {
                    var var155: Bool;
                    if (!dh.all[var137].out) {
                        var map6: LevelMap;
                        map6 = self.map;
                        var spotK4: Int = 22;
                        var var152: Int;
                        var152 = dh.all[var137].item + platform.collY * map6.wid;
                        if (var152 >= map6.fastSpots.length) {
                            var155 = false;
                        } else {
                            var var158: SpotFlags;
                            var158 = map6.fastSpots[var152];
                            if (var158 != null && (spotK4 > 31 ? var158.high : var158.low) & 1 << spotK4 != 0) { var155 = true; } else { var155 = false; }
                        }
                    } else {
                        var155 = false;
                    }
                    if (var155) {
                        dh.all[var137].out = true;
                    }
                }
                for (var175 in 0...dh.elementsCount) {
                    var var197: Bool;
                    if (!dh.all[var175].out) {
                        var map7: LevelMap;
                        map7 = self.map;
                        var spotK5: Int = 23;
                        var var194: Int;
                        var194 = dh.all[var175].item + platform.collY * map7.wid;
                        if (var194 >= map7.fastSpots.length) {
                            var197 = false;
                        } else {
                            var var200: SpotFlags;
                            var200 = map7.fastSpots[var194];
                            if (var200 != null && (spotK5 > 31 ? var200.high : var200.low) & 1 << spotK5 != 0) { var197 = true; } else { var197 = false; }
                        }
                    } else {
                        var197 = false;
                    }
                    if (var197) {
                        dh.all[var175].out = true;
                    }
                }
                for (var217 in 0...dh.elementsCount) {
                    if (!dh.all[var217].out) {
                        var scored: Int = dh.all[var217].item;
                        dh.all[var217].score += Std.random(4);
                    }
                }
                cx = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
                cy = platform.walkY;
                dir = Std.random(2) * 2 - 1;
                deadCultistID = 2;
            }
        }
        (new en.inter.DeadCultist(this, cx, cy, deadCultistID, dir)).init();
    }

    public function getCliffEnigmaAnswer(): en.inter.zdoor.CliffRuneCombo {
        var var6: Int = (this.map.seed : Int) % 3;
        switch (var6) {
            case 0:
                return en.inter.zdoor.CliffRuneCombo.AB;
            case 1:
                return en.inter.zdoor.CliffRuneCombo.BC;
            case 2:
                return en.inter.zdoor.CliffRuneCombo.AC;
            default:
                throw "What the fuck Maths?!";
        }
    }

    public function attachTimedShooter(r: Room, m: Marker): Void {
        var cx: Int = r.x + m.cx;
        var cy: Int = r.y + m.cy;
        var map2: LevelMap = this.map;
        var ang: Float;
        if (map2.hasColl(cx - 1, cy)) {
            ang = 0.0;
        } else {
            var map3: LevelMap = this.map;
            if (map3.hasColl(cx + 1, cy)) {
                ang = 3.141592653589793;
            } else {
                var map4: LevelMap;
                map4 = this.map;
                if (map4.hasColl(cx, cy - 1)) {
                    ang = 1.5707963267948966;
                } else {
                    var map5: LevelMap;
                    map5 = this.map;
                    ang = (map5.hasColl(cx, cy + 1) ? -1.5707963267948966 : 0.0);
                }
            }
        }
        var offsetS: Float = 0.0;
        if (m.customId != null) {
            var var99: Bool = Math.isNaN(offsetS);
            if (!var99) {
                offsetS = Std.parseFloat(m.customId);
            } else {
                var trim2: String;
                trim2 = StringTools.trim(m.customId.toLowerCase());
                ang = switch (trim2) {
                    case "down": 1.5707963267948966;
                    case "left": 3.141592653589793;
                    case "right": 0.0;
                    case "up": -1.5707963267948966;
                    default: 1.5707963267948966;
                }
            }
        }
        var var25: Null<Float> = offsetS;
        if (var25 == null) {
            var25 = 0.0;
        }
        (new en.ltrap.TimedShooter(this, cx, cy, ang, var25)).init();
    }

    public function attachTumulusTimedShooter(room: Room, marker: Marker): Void {
        var cx: Int = room.x + marker.cx;
        var cy: Int = room.y + marker.cy;
        if (marker.customId != null) {
            var split: Array<String> = marker.customId.split("_");
            var ang: Float;
            switch (split[0]) {
                case "down":
                    ang = Math.PI * 0.5;
                case "left":
                    ang = room.flags.value & 4 != 0 ? 0.0 : Math.PI;
                case "right":
                    ang = room.flags.value & 4 != 0 ? Math.PI : 0.0;
                case "up":
                    ang = -Math.PI * 0.5;
                default:
                    throw "this pattern for shooter is not recognizable or missing!";
            }
            var tick: Float = Std.parseFloat(split[1]);
            (new TumulusTimedShooter(this, cx, cy, ang, tick, 0.0)).init();
        } else {
            var errorMsg: String = 'Tumulus Timed Shooter marker with invalid customId in room: "${room.rTemplate}", in room group :"${Data.Room_group.NAMES[room.rGroup]}"';
            throw errorMsg;
        }
    }

    public function getAvailableLoreRooms(): Array<Room> {
        var var1: Array<String> = ([] : Array<String>);
        for (var12 in (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>)) {
            var1.push(var12.room);
        }
        var allLoreRoomIds: Array<String> = var1;
        var var11: Array<Room> = ([] : Array<Room>);
        for (var17 in this.map.rooms) {
            if (allLoreRoomIds.indexOf(var17.rTemplate, null) != -1) {
                var11.push(var17);
            }
        }
        return var11;
    }

    public function createLoreManagers(): Void {
        var loreRooms: Array<Room> = this.getAvailableLoreRooms();
        for (r in loreRooms) {
            var cid: String;
            cid = "level.lore." + r.rTemplate;
            var c: Class<Dynamic>;
            c = Type.resolveClass(cid);
            if (c == null) {
                new LoreManager(this, r);
            } else {
                Type.createInstance(c, [this, r]);
            }
        }
    }

    public function attachLoots(): Void {
        this.digHiddenBlocks();
        this.generateSecretExit(new Rand(this.map.seed));
        this.attachRoomLoots();
        this.attachMerchants();
    }

    public function attachMoneyDoors(): Void {
        for (r in this.map.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "MoneyDoor" && (this.game.data.cgData == null || !this.game.data.cgData.chargedObjectDisabled)) {
                    if (r.genData.doorCost == null || r.genData.doorCurse == null) {
                        throw "Missing Door related genData (from LootGen) in " + Std.string(r);
                    }
                    (new en.inter.door.MoneyDoor(this, (m.cx + r.x), (m.cy + r.y), ((m.customId != null ? cast(Std.parseInt(m.customId), Int) : 0)))).init();
                }
            }
        }
    }

    public function generateBreakableProps(): Void {
        if (this.map.id == "Tumulus") {
            return;
        }
        var rseed: Rand = new Rand(this.map.seed);
        var marks: haxe.ds.IntMap<Bool> = new haxe.ds.IntMap<Bool>();
        var var10: Array<Room> = ([] : Array<Room>);
        for (var17 in this.map.rooms) {
            if (var17.rType == "Combat" || var17.rType == "Corridor" || var17.rType == "Teleport" || var17.rType == "LadderGate" || var17.rType == "TeleportGate" || var17.rType == "Treasure" || var17.rType == "CursedTreasure" || var17.rType == "CellTreasure") {
                var10.push(var17);
            }
        }
        var rooms: Array<Room> = var10;
        for (r in rooms) {
            for (pf in this.map.getRoomPlatforms(r.id, false)) {
                if (marks.exists(pf.left + pf.collY * 10000)) {
                    continue;
                }
                marks.set(pf.left + pf.collY * 10000, true);
                if (pf.wid <= 2) {
                    continue;
                }
                var map2: LevelMap = this.map;
                var spotK6: Int = 26;
                var var93: Int = pf.left + pf.walkY * map2.wid;
                var var25: Bool;
                if (var93 >= map2.fastSpots.length) {
                    var25 = false;
                } else {
                    var var26: SpotFlags = map2.fastSpots[var93];
                    if (var26 != null && (spotK6 > 31 ? var26.high : var26.low) & 1 << spotK6 != 0) {
                        var25 = true;
                    } else {
                        var25 = false;
                    }
                }
                if (var25) {
                    continue;
                }
                var xs: Array<Int> = pf.listFreeXs(null, null, function(spotCX: Int, spotCY: Int): Bool {
                    var arg0Map: LevelMap = this.map;
                    return (spotCX >= 0 && spotCX < arg0Map.wid && spotCY >= 0 && spotCY < arg0Map.hei ? arg0Map.decoGrid[spotCX + spotCY * arg0Map.wid] : 0) & 2 == 0;
                });
                var var107: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var107;
                if (((Std.int(var107) & 1073741823) : Int) % 100 >= 60 && xs.length > 0) {
                    var var118: Int = pf.wid - pf.occupiedCount;
                    var var122: Float = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var122;
                    var var129: Int = ((Std.int(var122) & 1073741823) : Int) % ((var118 < 0 ? 0 : var118) : Int) + 1;
                    var n: Int = (var129 > 8 ? 8 : var129);
                    var i: Int = 0;
                    while (i < n) {
                        i++;
                        var bx: Null<Int> = rseed.arrayPick((cast xs : Array<Dynamic>));
                        (new en.inter.BreakableProp(this, bx, pf.walkY, 0)).init();
                    }
                }
            }
        }
    }

    public function onLevelAssetsReloaded(): Void {
        Main.ME.writeSave();
    }

    public override function init(): Void {
        super.init();
        this.permanentTW = new Tweenie(super.getDefaultFrameRate());
        this.levelSignals = new tool.signals.LevelSignals();
        var ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = null;
        var var172: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        if (this.map.id == "ModedLevel") {
            var172 = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(null);
            ldat = var172;
        } else {
            var172 = Data.level.byId.get(this.map.id);
            ldat = var172;
        }
        if (var172 == null) {
            ldat = Data.level.byId.get(this.map.id);
        }
        if (this.viewport == null) {
            this.viewport = new Viewport(this);
        }
        this.entitiesByClass = new haxe.ds.IntMap<Array<Entity>>();
        if (pr.Level.ENTITIES_CLIDS == null) {
            var m: Array<Dynamic> = (haxe.rtti.Meta.getType(pr.Level) : Dynamic).entitiesByClassUsed;
            var var188: Array<Int> = ([] : Array<Int>);
            for (e1 in m) {
                var188.push(cast(e1, Int));
            }
            pr.Level.ENTITIES_CLIDS = var188;
        }
        var clid: Int = 0;
        for (clid_it in pr.Level.ENTITIES_CLIDS) {
            clid = clid_it;
            this.entitiesByClass.set(clid, ([] : Array<Entity>));
        }
        for (e in this.entities) {
            for (clid in (cast e.getEntityCLIDS() : Array<Int>)) {
                var a: Array<Entity>;
                a = cast this.entitiesByClass.get(clid);
                if (a != null) {
                    a.push(e);
                }
            }
        }
        this.splatters = ([] : Array<Splatter>);
        this.entityLights = ([] : Array<tool.EntityLight>);
        this.uiProcesses = ([] : Array<Pkg_ui_Process>);
        this.entitiesGC = ([] : Array<Entity>);
        this.accu = 0.0;
        var levelCirColBufferMaxCount: Int = pr.Level.cirColBufferMaxCount;
        var var239: Array<Entity> = ([] : Array<Entity>);
        if (levelCirColBufferMaxCount > 0) {
            var239[levelCirColBufferMaxCount - 1] = cast null;
        }
        this.cirColEntitiesBuffer = var239;
        Boot.tryRender();
        this.root = new h2d.Layers(null);
        FlashLight.alloc(this, 64);
                var var33: Null<Int> = null;
        var var34: Null<Int> = null;
        var var35: Null<Int> = null;
        var var36: Null<Int> = null;
            var var37: Null<Int> = 0;
            var ldatFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = ldat.flagsProps;
        this.scroller = new LightedLayers(this, (var33 != null ? ldatFlagsProps.genFlags & 1 << cast(var33, Int) != 0 : (var34 != null ? ldatFlagsProps.lootFlags & 1 << cast(var34, Int) != 0 : (var35 != null ? ldatFlagsProps.gameplayFlags & 1 << cast(var35, Int) != 0 : (var36 != null ? ldatFlagsProps.metaFlags & 1 << cast(var36, Int) != 0 : var37 == null || ldatFlagsProps.visualFlags & 1 << cast(var37, Int) != 0)))));
        var bgAlpha: Float = 255.0;
        this.scroller.backgroundColor = Std.int(bgAlpha) << 24 | 11265535;
        this.root.addChildAt(this.scroller, Const.ROOT_DP_MAIN);
        tool.OnionSkin.alloc(this, 128);
        Boot.tryRender();
        this.controller = Boot.ME.controller.createAccess("level", null);
        this.cm = new Cinematic(Std.int(super.getDefaultFrameRate()));
        var bgCtx: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        this.scroller.addChildAt(bgCtx, Const.DP_ROOM_BACK_FX);
        var midCtx: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        this.scroller.addChildAt(midCtx, Const.DP_ROOM_MAIN_FX);
        var topCtx: TopFx = new TopFx(null);
        this.scroller.addChildAt(topCtx, Const.DP_FOREGROUND_FX);
        this.fx = new Fx(this, bgCtx, midCtx, topCtx);
        Boot.tryRender();
        this.map.init();
        Boot.tryRender();
        this.map.buildBlurredCols();
        Boot.tryRender();
        var biome: String = this.map.biome.id;
        var rsrc: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; } = Assets.lib.getLevel((cast Data.biome.byId.get(biome) : { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }).atlasName, this.onLevelAssetsReloaded);
        this.slib = rsrc.slib;
        this.norm = rsrc.norm;
        this.lAudio = new LevelAudio(this);
        Boot.tryRender();
        var var66: LevelDisp;
        switch (biome) {
            case "AncientTemple": var66 = new AncientTemple(this, this.map, biome);
            case "Astrolab": var66 = new Astrolab(this, this.map);
            case "Bank": var66 = new Bank(this, this.map);
            case "BeholderPit": var66 = new BeholderPit(this, this.map, biome);
            case "BossRushZone": var66 = new BossRushZone(this, this.map);
            case "Bridge": var66 = new Bridge(this, this.map);
            case "BridgeBoatDock": var66 = new Docks(this, this.map);
            case "Castle": var66 = new Castle(this, this.map, biome);
            case "CastleAlchemy": var66 = new CastleAlchemy(this, this.map, biome);
            case "CastleTorture": var66 = new CastleTorture(this, this.map, biome);
            case "CastleVegan": var66 = new CastleVegan(this, this.map, biome);
            case "Cavern": var66 = new Cavern(this, this.map, biome);
            case "Cemetery", "CemeteryInt": var66 = new Cemetery(this, this.map, biome);
            case "Cliff": var66 = new Cliff(this, this.map, biome, "Cliff_outside");
            case "ClockTower": var66 = new ClockTower(this, this.map, biome);
            case "Crypt": var66 = new Crypt(this, this.map);
            case "DeathArena": var66 = new DeathArena(this, this.map);
            case "Distillery": var66 = new Distillery(this, this.map);
            case "DookuArena": var66 = new DookuArena(this, this.map, biome, "DookuBeastArena");
            case "DookuCastle": var66 = new DookuCastle(this, this.map);
            case "GardenerStage": var66 = new GardenerStage(this, this.map, biome, "Gardener_outside");
            case "Giant": var66 = new Cavern(this, this.map, biome);
            case "Greenhouse": var66 = new Greenhouse(this, this.map, biome, "Greenhouse_underground");
            case "LighthouseBottom": var66 = new Lighthouse(this, this.map, biome, "LighthouseTop");
            case "LighthouseTop": var66 = new Lighthouse(this, this.map, biome, "LighthouseTop");
            case "Observatory": var66 = new Observatory(this, this.map);
            case "Ossuary": var66 = new Ossuary(this, this.map);
            case "PhotoRoom": var66 = new PhotoRoom(this, this.map, null);
            case "PrisonCorrupt": var66 = new Prison(this, this.map, biome);
            case "PrisonCourtyard": var66 = new PrisonCourtyard(this, this.map, biome);
            case "PrisonCourtyard2": var66 = new PrisonCourtyard(this, this.map, biome);
            case "PrisonDepths": var66 = new Prison(this, this.map, biome);
            case "PrisonHub": var66 = new Prison(this, this.map, biome);
            case "PrisonRoof": var66 = new PrisonRoof(this, this.map);
            case "PrisonRoofCorrupt": var66 = new PrisonRoof(this, this.map);
            case "PrisonStart": var66 = new Prison(this, this.map, biome);
            case "PurpleGarden": var66 = new PurpleGarden(this, this.map);
            case "QueenArena": var66 = new QueenArena(this, this.map, biome);
            case "RichterCastle": var66 = new RichterCastle(this, this.map);
            case "SecretRooms": var66 = new SecretRooms(this, this.map);
            case "Sewer": var66 = new Sewer(this, this.map);
            case "SewerOld": var66 = new Sewer(this, this.map, true);
            case "Shipwreck", "Shipwreck_underground": var66 = new Shipwreck(this, this.map, biome, "Shipwreck_underground");
            case "SkinningBiome": var66 = new Prison(this, this.map, biome);
            case "StiltVillage", "StiltVillageInt": var66 = new StiltVillage(this, this.map);
            case "Swamp": var66 = new Swamp(this, this.map);
            case "SwampHeart": var66 = new SwampHeart(this, this.map);
            case "Template": var66 = new Template(this, this.map);
            case "Throne": var66 = new Throne(this, this.map);
            case "TopClockTower": var66 = new TopClockTower(this, this.map, biome);
            case "Tumulus", "TumulusInt": var66 = new Tumulus(this, this.map, biome);
            default: throw "no disp specified for this biome " + biome;
        }
        this.lDisp = var66;
        Boot.tryRender();
        var qTreeBoundary: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(0, 0, Std.int(Math.max(this.map.wid, this.map.hei)), Std.int(Math.max(this.map.wid, this.map.hei)));
        var qTreeCapacity: Int = 4;
        var minSquareRangeSize: Int = 1;
        this.qTree = new tool.quadTree.QuadTree(qTreeBoundary, qTreeCapacity, minSquareRangeSize, this.lDisp.debug);
        var assetsGameElements5: SpriteLib = Assets.gameElements;
        if (assetsGameElements5.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbUi = this.createStandardBatch(assetsGameElements5.pages[0], Const.DP_CTX_UI);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbCritters = this.createStandardBatch(assetsGameElements.pages[0], Const.DP_ROOM_BACK_FX);
        this.sbCritters.blendMode = h2d.BlendMode.None;
        this.lDisp.applyLayerConf(this.sbCritters, "MainFrontWalls");
        var c: SplatterCont = new SplatterCont(null);
        this.scroller.addChildAt(c, Const.DP_ROOM_BACK_FX);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (assetsGameElements2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbSplatters = new HSpriteBatch(assetsGameElements2.pages[0], null);
        this.sbSplatters.hasRotationScale = true;
        c.addChild(this.sbSplatters);
        var assetsGameElements3: SpriteLib = Assets.gameElements;
        if (assetsGameElements3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBodyPart = new HSpriteBatch(assetsGameElements3.pages[0], null);
        this.sbBodyPart.hasRotationScale = true;
        this.scroller.addChildAt(this.sbBodyPart, Const.DP_ROOM_BACK);
        var assetsGameElements4: SpriteLib = Assets.gameElements;
        if (assetsGameElements4.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBodyPartFront = new HSpriteBatch(assetsGameElements4.pages[0], null);
        this.sbBodyPartFront.hasRotationScale = true;
        this.scroller.addChildAt(this.sbBodyPartFront, Const.DP_ROOM_FRONT_HERO);
        var slib2: SpriteLib = this.slib;
        if (slib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbPendulum_ChainBack = this.createStandardBatch(slib2.pages[0], Const.DP_ROOM_BACK);
        (cast this.sbPendulum_ChainBack.addShader(new NormalMap(this.norm)) : NormalMap);
        this.sbPendulum_ChainBack.blendMode = h2d.BlendMode.None;
        this.lDisp.applyLayerConf(this.sbPendulum_ChainBack, "MainAction");
        var slib3: SpriteLib = this.slib;
        if (slib3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbPendulum_ChainFront = this.createStandardBatch(slib3.pages[0], Const.DP_ROOM_FRONT);
        (cast this.sbPendulum_ChainFront.addShader(new NormalMap(this.norm)) : NormalMap);
        this.sbPendulum_ChainFront.blendMode = h2d.BlendMode.None;
        this.lDisp.applyLayerConf(this.sbPendulum_ChainBack, "MainBackProps");
        var levelGlowColorData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = tool.CdbTypeConverter.getGlowData(this.map.biome);
        if (levelGlowColorData.length > 0) {
            var glowShader: GlowKey = new GlowKey(levelGlowColorData);
            (cast this.sbPendulum_ChainBack.addShader(glowShader) : GlowKey);
            (cast this.sbPendulum_ChainFront.addShader(glowShader) : GlowKey);
        }
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, null, null), null);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        this.bgDarkener = new h2d.Bitmap(h2d.Tile.fromColor(Main.ME.options.backgroundDarkenerColor, 1, 1, Main.ME.options.backgroundDarkenerAlpha, null), null);
        var bgDarkenerTile: h2d.Tile = this.bgDarkener.tile;
        bgDarkenerTile.dx = -Std.int(0.5 * bgDarkenerTile.width);
        bgDarkenerTile.dy = -Std.int(0.5 * bgDarkenerTile.height);
        this.scroller.addChildAt(this.bgDarkener, Const.DP_ROOM_BACK_DECO);
        this.critters = ([] : Array<Critter>);
        var var146: Null<Int> = 1;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
        var var932: Bool;
        var var143: Null<Int> = null;
        var var144: Null<Int> = null;
        var var145: Null<Int> = null;
        var var146x: Null<Int> = null;
        if (var143 != null) {
            var932 = infosFlagsProps.genFlags & 1 << cast(var143, Int) != 0;
        } else if (var144 != null) {
            var932 = infosFlagsProps.lootFlags & 1 << cast(var144, Int) != 0;
        } else if (var145 != null) {
            var932 = infosFlagsProps.gameplayFlags & 1 << cast(var145, Int) != 0;
        } else if (var146x != null) {
            var932 = infosFlagsProps.metaFlags & 1 << cast(var146x, Int) != 0;
        } else {
            var932 = var146 == null || infosFlagsProps.visualFlags & 1 << cast(var146, Int) != 0;
        }
        if (!var932) {
            new CritterGen(this);
        }
        var rseed: Rand = new Rand(this.map.seed);
        for (r in this.map.rooms) {
            for (m1 in (cast r.markers : Array<Marker>)) {
                if (m1.kind != "Critters") {
                    continue;
                }
                var m1CustomId: String;
                m1CustomId = m1.customId;
                if (m1CustomId != null) {
                    var var988: Float;
                    var n: Int;
                    var i: Int;
                    var cx: Int;
                    var j: Int;
                    var var1065: Float;
                    switch (m1CustomId) {
                        case "bats": var988 = m1.width / 10.0;
                        if (var988 > 0.0) {
                            var var992: Int;
                            var992 = Std.int(var988 + 0.5);
                            n = (var992 < var988 ? var992 + 1 : var992);
                        } else {
                            if (var988 < 0.0) {
                                var var997: Int;
                                var997 = Std.int(var988 - 0.5);
                                n = (var997 < var988 ? var997 + 1 : var997);
                            } else {
                                n = 0;
                            }
                        }
                        i = 0;
                        while (i < n) {
                            i++;
                            var var1005: Int;
                            var1005 = (m1.width : Int) - 2 - 1;
                            var var1010: Float;
                            var1010 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = var1010;
                            cx = r.x + m1.cx + 2 + ((Std.int(var1010) & 1073741823) : Int) % ((var1005 - 2 + 1) : Int);
                            j = 0;
                            var var1023: Float;
                            var1023 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = var1023;
                            var var1030: Int;
                            var1030 = 3 + ((Std.int(var1023) & 1073741823) : Int) % 5;
                            while (j < var1030) {
                                j++;
                                var var1032: Null<Bool>;
                                var1032 = true;
                                if (var1032 == null) {
                                    var1032 = false;
                                }
                                var var1037: Float;
                                var1037 = (rseed.seed * 16807.0) % 2147483647.0;
                                rseed.seed = var1037;
                                var var1041: Int;
                                var1041 = ((Std.int(var1037) & 1073741823) : Int) % 3;
                                var var1054: Int;
                                if (cast(var1032, Bool)) {
                                    var var1046: Float;
                                    var1046 = (rseed.seed * 16807.0) % 2147483647.0;
                                    rseed.seed = var1046;
                                    var1054 = ((Std.int(var1046) & 1073741823) : Int) % 2 * 2 - 1;
                                } else {
                                    var1054 = 1;
                                }
                                new Bat(this, cx + var1041 * var1054, r.y + m1.cy + 1);
                            }
                        }
                        case "crow": var1065 = m1.width / 10.0;
                        if (var1065 > 0.0) {
                            var var1069: Int;
                            var1069 = Std.int(var1065 + 0.5);
                            n = (var1069 < var1065 ? var1069 + 1 : var1069);
                        } else {
                            if (var1065 < 0.0) {
                                var var1076: Int;
                                var1076 = Std.int(var1065 - 0.5);
                                n = (var1076 < var1065 ? var1076 + 1 : var1076);
                            } else {
                                n = 0;
                            }
                        }
                        i = 0;
                        while (i < n) {
                            i++;
                            var var1086: Int;
                            var1086 = (m1.width : Int) - 2 - 1;
                            var var1091: Float;
                            var1091 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = var1091;
                            cx = r.x + m1.cx + 2 + ((Std.int(var1091) & 1073741823) : Int) % ((var1086 - 2 + 1) : Int);
                            j = 0;
                            var var1109: Float;
                            var1109 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = var1109;
                            var var1116: Int;
                            var1116 = 3 + ((Std.int(var1109) & 1073741823) : Int) % 5;
                            while (j < var1116) {
                                j++;
                                var var1118: Null<Bool>;
                                var1118 = true;
                                if (var1118 == null) {
                                    var1118 = false;
                                }
                                var var1125: Float;
                                var1125 = (rseed.seed * 16807.0) % 2147483647.0;
                                rseed.seed = var1125;
                                var var1130: Int;
                                var1130 = ((Std.int(var1125) & 1073741823) : Int) % 3;
                                var var1146: Int;
                                if (cast(var1118, Bool)) {
                                    var var1136: Float;
                                    var1136 = (rseed.seed * 16807.0) % 2147483647.0;
                                    rseed.seed = var1136;
                                    var1146 = ((Std.int(var1136) & 1073741823) : Int) % 2 * 2 - 1;
                                } else {
                                    var1146 = 1;
                                }
                                new Crow(this, cx + var1130 * var1146, r.y + m1.cy);
                            }
                        }
                        default: continue;
                    }
                }
            }
            Boot.tryRender();
        }
        this.onResize();
        this.onApplyOptions();
        this.newViewportRect = { xMin: 0, yMin: 0, xMax: 99999, yMax: 99999 };
    }

    public function initRender(): Void {
        this.lDisp.render();
        var flasks: Array<en.deco.CellFlask> = pr.Level.inlineL41(this.entitiesByClass, 8566);
        flasks.sort((a, b) -> b.cy - a.cy);
        for (f in flasks) {
            f.ySort();
        }
        for (e in this.loreManagers) {
            e.initGfx();
        }
        this.game.root.addChildAt(this.root, Const.ROOT_DP_MAIN);
        this.playMusic();
    }

    public function playMusic(): Void {
        var musicIntro: hxd.res.Sound;
        var ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = (cast this.map.infos);
        if (ldat.props.musicLoop != null && !tool.MusicManager.isCurrentMusic(ldat.props.musicLoop)) {
            var musicLoop: hxd.res.Sound = tool.MusicManager.get(ldat.props.musicLoop, null);
            if (ldat.props.musicIntro != null) {
                musicIntro = tool.MusicManager.get(ldat.props.musicIntro, null);
            } else {
                musicIntro = null;
            }
            if (musicIntro != null) {
                musicLoop.getData();
            }
            var var19: Bool;
            if (this.boss != null) {
                var boss3: en.mob.Boss;
                boss3 = this.boss;
                if (boss3._infos == null) {
                    boss3._infos = Data.mob.byId.get(boss3.type);
                }
                var19 = boss3._infos.props.combatMusic != null;
            } else {
                var19 = false;
            }
            if (var19) {
                var boss4: en.mob.Boss;
                boss4 = this.boss;
                if (boss4._infos == null) {
                    boss4._infos = Data.mob.byId.get(boss4.type);
                }
                tool.MusicManager.preload(boss4._infos.props.combatMusic);
                var boss2: en.mob.Boss;
                boss2 = this.boss;
                if (boss2._infos == null) {
                    boss2._infos = Data.mob.byId.get(boss2.type);
                }
                tool.MusicManager.preload(boss2._infos.props.combatMusicIntro);
            }
            Audio.ME.playMusic(musicLoop, musicIntro);
            var var24: Bool;
            if (this.alreadyInBossCombat()) {
                var boss5: en.mob.Boss;
                boss5 = this.boss;
                if (boss5._infos == null) {
                    boss5._infos = Data.mob.byId.get(boss5.type);
                }
                var24 = boss5._infos.props.combatMusic != null;
            } else {
                var24 = false;
            }
            if (var24) {
                var var78: Audio;
                var78 = Audio.ME;
                var boss6: en.mob.Boss;
                boss6 = this.boss;
                if (boss6._infos == null) {
                    boss6._infos = Data.mob.byId.get(boss6.type);
                }
                var get2: hxd.res.Sound;
                get2 = tool.MusicManager.get(boss6._infos.props.combatMusic, null);
                var boss7: en.mob.Boss;
                boss7 = this.boss;
                if (boss7._infos == null) {
                    boss7._infos = Data.mob.byId.get(boss7.type);
                }
                var78.overrideMusic(get2, tool.MusicManager.get(boss7._infos.props.combatMusicIntro, null), null);
            }
        }
        this.onMusicInitialized();
    }

    public function alreadyInBossCombat(): Bool {
        if (this.boss == null) {
            return false;
        }
        return this.boss.combatStarted();
    }

    public override function pause(): Void {
        this.lAudio.pause();
        if (!this.paused && this.minimap != null && this.needMapFow) {
            this.mapFow = this.minimap.getFowPixels().toPNG(null);
        }
        super.pause();
    }

    public function hide(): Void {
        if (!this.paused) {
            this.pause();
        }
        if (this.minimap != null) {
            this.minimap.destroyed = true;
        }
        this.minimap = null;
        if (this.root != null) {
            this.root.set_visible(false);
        }
        for (e in this.entities) {
            e.isOnScreen = false;
            e.isOutOfGame = true;
        }
    }

    public function addAreaAffectS(cx: Int, cy: Int, aoeDurationS: Float, a: Int, aDurationS: Float, aValue: Float, affixes: Array<String>): Void {
        var map = this.map;
        if (cx < 0 || cx >= map.wid || cy < 0 || cy >= map.hei) {
            return;
        }
        if (!tool.LevelAreaAffect.isValidPosFor(this, a, cx, cy)) {
            return;
        }
        var map = this.map;
        var cur = cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei ? this.fastAoeAccess[cx + cy * this.map.wid] : null;
        if (cur != null) {
            cur.applyAnotherAffect(aoeDurationS, a, aDurationS, aValue, affixes);
            return;
        }
        for (e in this.areaAffects) {
            if (e.frames > 0.0) {
                continue;
            }
            e.init(cx, cy, aoeDurationS, a, aDurationS, aValue, affixes);
            break;
        }
    }

    public function addTickLineAreaAffectS(fx: Float, fy: Float, tx: Float, ty: Float, a: Int, aDurationS: Float, aValue: Float): Void {
        var level = this;
        var var10: Int = Std.int(fx / 24.0);
        var var13: Int = Std.int(fy / 24.0);
        var var14: Int = Std.int(tx / 24.0);
        var var15: Int = Std.int(ty / 24.0);
        var var16: Int = var15 - var13;
        var var17: Int = var14 - var10;
        var var18: Int = (var16 < 0 ? -var16 : var16);
        var var19: Bool = var18 > (var17 < 0 ? -var17 : var17);
        if (var19) {
            var var39: Int = var10;
            var10 = var13;
            var13 = var39;
            var var40: Int = var14;
            var14 = var15;
            var15 = var40;
        }
        if (var14 < var10) {
            var var41: Int = var10;
            var10 = var14;
            var14 = var41;
            var var42: Int = var13;
            var13 = var15;
            var15 = var42;
        }
        var var43: Int = var14 - var10;
        var var44: Int = var15 - var13;
        var var46T: Int = (var44 < 0 ? -var44 : var44);
        var var46: Int = Math.floor(var46T);
        var var50: Int = Math.floor(var43 / 2.0);
        var var24: Int = var13;
        var var25: Int = (var13 < var15 ? 1 : -1);
        if (var19) {
            for (var51 in var10...var14 + 1) {
                level.addTickAreaAffectS(var24, var51 + -1, a, aDurationS, aValue);
                level.addTickAreaAffectS(var24, var51, a, aDurationS, aValue);
                level.addTickAreaAffectS(var24, var51 + 1, a, aDurationS, aValue);
                var var29: Int;
                var29 = var50 - var46;
                var50 = var29;
                if (var29 < 0) {
                    var24 += var25;
                    var50 += var43;
                }
            }
        } else {
            for (var60 in var10...var14 + 1) {
                level.addTickAreaAffectS(var60, var24 + -1, a, aDurationS, aValue);
                level.addTickAreaAffectS(var60, var24, a, aDurationS, aValue);
                level.addTickAreaAffectS(var60, var24 + 1, a, aDurationS, aValue);
                var var65: Int;
                var65 = var50 - var46;
                var50 = var65;
                if (var65 < 0) {
                    var24 += var25;
                    var50 += var43;
                }
            }
        }
    }

    public function addTickAreaAffectS(cx: Int, cy: Int, a: Int, aDurationS: Float, aValue: Float): Void {
        var checkedBounds2 = this.map;
        if (cx < 0 || cx >= checkedBounds2.wid || cy < 0 || cy >= checkedBounds2.hei) {
            return;
        }
        var checkedBounds = this.map;
        var cur: tool.LevelAreaAffect = (cx >= 0 && cx < checkedBounds.wid && cy >= 0 && cy < checkedBounds.hei ? this.fastAoeAccess[cx + cy * this.map.wid] : null);
        if (cur != null) {
            cur.applyAnotherAffect(0.0, a, aDurationS, aValue, null);
        } else {
            var var19: Bool;
            if (a == 93) {
                var map2: LevelMap;
                map2 = this.map;
                var var36: Int;
                var36 = cx + cy * map2.wid;
                if (var36 >= map2.fastSpots.length) {
                    var19 = false;
                } else {
                    var var20: SpotFlags;
                    var20 = map2.fastSpots[var36];
                    var spotK7: Int = 5;
                    if (var20 != null && (spotK7 > 31 ? var20.high : var20.low) & 1 << spotK7 != 0) { var19 = true; } else { var19 = false; }
                }
            } else {
                var19 = false;
            }
            if (var19) {
                tool.LevelAreaAffect.electricityWaterPropagation(this, cx, this.map.getGroundY(cx, cy), aDurationS, aValue);
            } else {
                var var21: Bool;
                if (a == 92) {
                    var map3: LevelMap;
                    map3 = this.map;
                    var var56: Int;
                    var56 = cx + cy * map3.wid;
                    if (var56 >= map3.fastSpots.length) {
                        var21 = false;
                    } else {
                        var var61: SpotFlags;
                        var61 = map3.fastSpots[var56];
                        var spotK8: Int = 5;
                        if (var61 != null && (spotK8 > 31 ? var61.high : var61.low) & 1 << spotK8 != 0) { var21 = true; } else { var21 = false; }
                    }
                } else {
                    var21 = false;
                }
                if (var21) {
                    tool.LevelAreaAffect.iceWaterPropagation(this, cx, this.map.getGroundY(cx, cy), aDurationS, aValue);
                }
            }
        }
    }

    public function initFastAoeAccess(): Void {
        var var19: Int = this.map.wid * this.map.hei;
        var var5: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
        if (var19 > 0) {
            var5[var19 - 1] = cast null;
        }
        this.fastAoeAccess = var5;
        for (e in this.areaAffects) {
            if (e.frames > 0.0 && e.cx + (e.cy : Int) * (e.level.map.wid : Int) < this.fastAoeAccess.length) {
                var fastAoeAccess2: Array<tool.LevelAreaAffect>;
                fastAoeAccess2 = cast this.fastAoeAccess;
                var var42: Int;
                var42 = e.cx + (e.cy : Int) * (e.level.map.wid : Int);
                fastAoeAccess2[var42] = e;
            }
        }
    }

    public override function resume(): Void {
        super.resume();
        if (!this.activated) {
            this.activated = true;
            this.onActivation();
        }
        this.updateBgDarkenerVisibility();
        if (this.slm != null) {
            this.slm.onResume();
        }
        if (this.atManager != null) {
            this.atManager.onResume();
        }
        this.lAudio.resume();
        this.loadMinimap();
        this.loadReverb();
#if deadcells_windows
        chroma.effects.ChromaEffectList.setAllLevelEffects(cast(this.map.infos.props.chromaColor, Int));
#end
        Boot.tryRender();
        this.root.set_visible(true);
        Boot.ME.frameProfiler.reset();
        hxd.Timer.reset();
#if deadcells_windows
        var tiers: String = 'B: ${this.game.hero.brutalityTier} T: ${this.game.hero.tacticTier} S: ${this.game.hero.survivalTier}';
        WindowsNative.discordUpdateState((@:privateAccess tiers.toUtf8()), false);
        WindowsNative.discordUpdateLargeImageKey((@:privateAccess this.map.infos.id.toLowerCase().toUtf8()), false);
        if (this.map.infos.name != null && this.map.infos.name != "") {
            WindowsNative.discordUpdateLargeImageText((@:privateAccess Lang.t.get(this.map.infos.name, null).toUtf8()), false);
        }
        var difficulty: Int = this.game.user.br_getDifficulty();
        if (difficulty > 0) {
            WindowsNative.discordUpdateSmallImageKey((@:privateAccess ("difficulty" + this.game.user.br_getDifficulty()).toUtf8()), false);
            WindowsNative.discordUpdateSmallImageText((@:privateAccess Lang.getDifficultyName(this.game.user.br_getDifficulty()).toUtf8()), true);
        } else {
            WindowsNative.discordUpdateSmallImageKey((@:privateAccess "".toUtf8()), false);
            WindowsNative.discordUpdateSmallImageText((@:privateAccess "".toUtf8()), true);
        }
#end
    }

    public function onActivation(): Void {
        this.initRender();
        this.generateBreakableProps();
    }

    public function loadMinimap(): Void {
        if (this.minimap != null && this.needMapFow) {
            this.mapFow = this.minimap.getFowPixels().toPNG(null);
        }
        this.minimap = HUD.ME.initMap(this, this.mapFow);
        this.minimap.renderRooms(false);
        this.minimap.renderWorldMap();
        for (e in this.entities) {
            e.minimapTracking();
        }
    }

    public function redrawWorldMap(): Void {
        this.minimap.renderWorldMap(true);
    }

    public function loadReverb(): Void {
        if (this.map.biome.reverbKind == null) {
            Audio.ME.setReverb(null);
        } else {
            var preset: hxd.snd.effect.ReverbPreset = this.getReverbPreset(cast(this.map.biome.reverbKind, Int));
            Audio.ME.setReverb(preset);
            Audio.ME.set_reverbMix(this.map.biome.reverbMix != null ? cast(this.map.biome.reverbMix, Float) : 0.5);
        }
    }

    public function initReload(): Void {
        this.entities = ([] : Array<Entity>);
        this.qTreeEntities = ([] : Array<Entity>);
        for (entity in this.savedEntities) {
            if (entity.isInQuadTree()) {
                this.qTreeEntities.push(entity);
            } else {
                this.entities.push(entity);
            }
        }
    }

    public function preDeserialize(): Void {
        var entity: Entity = null;
        for (entity_it in this.entities) {
            entity = entity_it;
            entity.preDeserialize();
        }
        for (entity in this.qTreeEntities) {
            entity.preDeserialize();
        }
    }

    public function onReload(): Void {
        this.init();
        if (this.slm != null) {
            super.addChild(this.slm);
            this.slm.onReload();
        }
        if (this.atManager != null) {
            super.addChild(this.atManager);
            this.atManager.onReload();
        }
        this.initFastAoeAccess();
        this.game.addChild(this);
        this.teamHero.onReload(this);
        this.teamMob.onReload(this);
        this.teamProp.onReload(this);
        this.viewport.onReload();
        var entity: Entity = null;
        for (entity_it in this.entities) {
            entity = entity_it;
            entity.onReload();
        }
        for (entity in this.qTreeEntities) {
            entity.onReload();
        }
        for (p in this.powers) {
            p.onReload();
        }
        if (this.activated) {
            this.initRender();
        }
        for (e in this.loreManagers) {
            e.onReload();
        }
        this.hide();
    }

    public function postDeserialize(): Void {
        var entity: Entity = null;
        for (entity_it in this.entities) {
            entity = entity_it;
            entity.postDeserialize();
        }
        for (entity in this.qTreeEntities) {
            entity.postDeserialize();
        }
    }

    public function prepareSave(): Bool {
        for (e in this.savedEntities) {
            if (!e.prepareSave()) {
                return false;
            }
        }
        if (!this.paused && this.needMapFow) {
            this.mapFow = this.minimap.getFowPixels().toPNG(null);
        }
        return true;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.destroyed = true;
        this.permanentTW.destroy();
        while (this.critters.length > 0) {
            this.critters[0].dispose();
        }
        while (this.splatters.length > 0) {
            this.splatters[0].dispose();
        }
        while (this.loreManagers.length > 0) {
            this.loreManagers[0].dispose();
        }
        var entity: Entity = null;
        for (entity_it in this.entities) {
            entity = entity_it;
            entity.destroy();
        }
        for (entity in this.qTreeEntities) {
            entity.destroy();
        }
        this.runEntitiesGC();
        for (e in this.flashLights) {
            e.dispose();
        }
        this.flashLights = null;
        for (e1 in this.onionSkins) {
            e1.dispose();
        }
        this.onionSkins = null;
        for (l in this.entityLights) {
            l.dispose();
        }
        this.entityLights = null;
        for (e2 in this.areaAffects) {
            e2.dispose();
        }
        this.areaAffects = null;
        this.fastAoeAccess = null;
        this.fx.destroyed = true;
        this.lDisp.destroyed = true;
        var scroller2: LightedLayers = this.scroller;
        if (scroller2 != null && scroller2.parent != null) {
            scroller2.parent.removeChild(scroller2);
        }
        this.scroller.clean();
        this.viewport.destroyed = true;
        if (this.minimap != null) {
            this.minimap.destroyed = true;
        }
        this.scroller = null;
        this.viewport = null;
        this.minimap = null;
    }

    public function runEntitiesGC(): Void {
        while (this.entitiesGC.length > 0) {
            var e: Entity = this.entitiesGC[0];
            e.dispose();
            this.unregisterEntity(e);
        }
    }

    public function registerEntity(e: Entity): Void {
        if (e._level != null) {
            throw "Entity already registered";
        }
        if (e.isInQuadTree()) {
            this.qTreeEntities.push(e);
        } else {
            this.entities.push(e);
        }
        if (e.shouldSave()) {
            this.savedEntities.push(e);
        }
        for (clid in e.getEntityCLIDS()) {
            var a: Array<Entity>;
            a = this.entitiesByClass.get(clid);
            if (a != null) {
                a.push(e);
            }
        }
    }

    public function unregisterEntity(e: Entity): Void {
        if (e._level != this) {
            throw "Entity not registered on this level";
        }
        this.entities.remove(e);
        if (e.shouldSave()) {
            this.savedEntities.remove(e);
        }
        for (clid in e.getEntityCLIDS()) {
            var a: Array<Entity>;
            a = this.entitiesByClass.get(clid);
            if (a != null) {
                a.remove(e);
            }
        }
    }

    public function registerPower(p: Power): Void {
        this.powers.push(p);
    }

    public function unregisterPower(p: Power): Void {
        if (this.powersLocked) {
            throw "Cannot unregisterPower now";
        }
        this.powers.remove(p);
    }

    public function getRunningPowers(pc: Class<Dynamic>, owner: Entity, inventItem: tool.InventItem, ret: Array<Power>): Array<Power> {
        var i: Int = 0;
        for (p in this.powers) {
            if (Std.is(p, pc) && p.owner == owner && (inventItem == null || p.item == inventItem)) {
                ret[i++] = p;
            }
        }
        ret.resize(i);
        return ret;
    }

    public function afterBossRuneReload(): Void {
        this.viewport.track(this.game.hero, true);
        this.viewport.shakeS(0.0, 1.0, 2.0);
        var gameHero: en.Hero = this.game.hero;
        var var32: String = GetText.inlineL113(Lang.t, "On dirait que quelque chose a changé...", null);
        if (gameHero.life > 0 && !gameHero.destroyed) {
            gameHero.say(var32, null, null, null);
            if (gameHero.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = gameHero.cd;
                var cd3: tool.Cooldown;
                cd3 = gameHero.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = gameHero.cd.fastCheck.get(226492416);
                var var36: Float = (get2 == null ? 0.0 : get2.frames);
                var var48: Float;
                cd2._setF(226492416, var36 / gameHero.cd.baseFps * 0.7 * cd3.baseFps, false);
                gameHero.lastSay.hideBg();
                gameHero.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public function quitBossRush(failed: Bool): Void {
        Main.ME.writeSave();
        Main.ME.launchGame(LaunchMode.LoadSave, null, null);
        Main.ME.onNextLoad = (game) -> game.curLevel.afterBossRushEnd(failed);
    }

    public function afterBossRushEnd(failed: Bool): Void {
        if (!failed) {
            var npc: en.inter.npc.BossRushNPC = (pr.Level.inlineL41(this.entitiesByClass, 40602) : Array<en.inter.npc.BossRushNPC>)[0];
            if (npc != null) {
                this.game.hero.setPosPixel((npc.cx + npc.xr) * 24.0 - 96.0, (npc.cy + npc.yr) * 24.0 - npc.hei * 0.5);
                this.viewport.jumpToTarget();
                this.game.hero.lookAt(npc);
            }
        }
        if (!pr.Game.ME.hasCinematic()) {
            var data: tool.bossRush.BossRushData = pr.Game.ME.user.userStats.bossRushData;
            if (data.newGameMode != null) {
                var gcm: UnlockBRDoor;
                gcm = new UnlockBRDoor(this.game.hero, cast(data.newGameMode, Int));
                if (data.unlockCustomMode) {
                    gcm.onDisposeCb = function() {
                        new UnlockCustomBRDoor(this.game.hero);
                    };
                }
            } else {
                if (data.unlockCustomMode) {
                    new UnlockCustomBRDoor(this.game.hero);
                }
            }
        }
    }

    public function attachMobs(): Void {
        var score: Int = 0;
        for (r in this.map.rooms) {
            for (m in (cast r.mobs : Array<Mob>)) {
                var map3: LevelMap;
                map3 = this.map;
                var mCx: Int;
                mCx = m.cx;
                var mCy: Int;
                mCy = m.cy;
                if (map3.hasColl(mCx, mCy)) {
                    continue;
                }
                var dataMob: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataMob = Data.mob;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataMob.byId;
                var inf: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                inf = dataMob.byId.get(m.kind);
                var infGenTags: Int;
                infGenTags = inf.genTags;
                var var79: Bool;
                if (inf.genTags & 1 << 4 == 0) {
                    var map2: LevelMap;
                    map2 = this.map;
                    var var67: Int;
                    var67 = m.cx + (m.cy : Int) * map2.wid;
                    var var28: Bool;
                    if (var67 >= map2.fastSpots.length) {
                        var28 = false;
                    } else {
                        var var29: SpotFlags;
                        var29 = map2.fastSpots[var67];
                        var spotK9: Int = 11;
                        if (var29 != null && (spotK9 > 31 ? var29.high : var29.low) & 1 << spotK9 != 0) { var28 = true; } else { var28 = false; }
                    }
                    var79 = !var28;
                } else {
                    var79 = false;
                }
                if (var79) {
                    continue;
                }
                if (m.inShrine) {
                    (new en.inter.EliteShrine(this, m.cx, m.cy, m)).init();
                } else {
                    if (m.inStone) {
                        if (this.atManager != null) {
                            (new en.inter.ATStatue(this, m.cx, m.cy, m)).init();
                        } else {
                            (new en.inter.MobStatue(this, m.cx, m.cy, m)).init();
                        }
                    } else {
                        if (m.inEgg) {
                            (new en.inter.WallEgg(this, m.cx, m.cy, m)).init();
                        } else {
                            this.attachMob(m);
                        }
                    }
                }
                if (m.kind == "BlackBoilerRoom") {
                    continue;
                }
                this.nbTotalMobs++;
                score += inf.score;
            }
        }
    }

    public function attachMob(m: Mob): en.Mob {
        if (m == null) {
            return null;
        }
        var e: en.Mob = en.Mob.create(m.kind, this, m.cx, m.cy, m.dmgTier, m.lifeTier);
        if (m.dir != null) {
            var var48: Int = (cast(m.dir, Int) >= 0 ? 1 : -1);
            if (e.onDirChange != null && e.dir != var48) {
                e.onDirChange(var48);
            }
            e.dir = var48;
        }
        if (m.elite) {
            e.setElite(m.disableEliteSkill);
        }
        if (m.boss) {
            this.boss = (cast e : en.mob.Boss);
            e.lockAiS(99999.0);
            e.disableBar();
            var var20: Bool;
            if (Std.is(this.boss, en.mob.boss.Collector)) {
                var userStory: tool.StoryManager;
                userStory = this.game.user.story;
                var var55: Null<Int> = (userStory.counters.exists("collectorMet") ? userStory.counters.get("collectorMet") : 0);
                var20 = var55 == 1;
            } else {
                var20 = false;
            }
            if (var20) {
                var boss2: en.mob.Boss;
                boss2 = this.boss;
                if (boss2.onDirChange != null && boss2.dir != -1) {
                    boss2.onDirChange(-1);
                }
                boss2.dir = -1;
                var cm: en.inter.CureMachine;
                cm = (pr.Level.inlineL41(this.entitiesByClass, 53044) : Array<en.inter.CureMachine>)[0];
                this.boss.setPosCase(cm.cx - 8, cm.cy, null, null);
            }
        }
        var i: Int = 0;
        var mCarriedInfection: Int = m.carriedInfection;
        while (i < mCarriedInfection) {
            i++;
            e.setAffectS(115, 99999.0, cast 0, null);
        }
        var l: LootType = null;
        for (l_it in m.loots) {
            l = l_it;
            var v: Int;
            switch ((l : LootType)) {
                case MoneyGold(enumParam136):
                    v = enumParam136;
                    e.addMoneyToLoot(enumParam136, true);
                case MoneyGem(enumParam137):
                    v = enumParam137;
                    e.addMoneyToLoot(enumParam137, false);
                case GenericCell, GenericCellBonus:
                    e.addToLoot(l);
                case Blueprint(_):
                    e.addToLoot(l);
                case InvItem(_):
                    e.addToLoot(l);
                case Ammo(_, _):
                case LeechDrop:
                case HealDrop(_):
                case MoneyGoldCombo(_):
                case MoneyGemCombo(_):
                case Heart(_):
            }
        }
        for (l in m.flawlessLoots) {
            switch ((l : LootType)) {
                case MoneyGold(_):
                case MoneyGem(_):
                case GenericCell, GenericCellBonus:
                    e.addToLoot(l, true);
                case Blueprint(_):
                    e.addToLoot(l, true);
                case InvItem(_):
                    e.addToLoot(l, true);
                case Ammo(_, _):
                case LeechDrop:
                case HealDrop(_):
                case MoneyGoldCombo(_):
                case MoneyGemCombo(_):
                case Heart(_):
            }
        }
        var eCd: tool.Cooldown = e.cd;
        eCd._setF(190840832, 99999.0 * e.cd.baseFps, false);
        return e;
    }

    public function digHiddenBlocks(): Void {
        for (r in this.map.rooms) {
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                var map3: LevelMap;
                var c: Int;
                var map2: LevelMap;
                switch ((kind : RoomLoot)) {
                    case HiddenBlock(cx, cy, _, _):
                        map3 = this.map;
                        c = map3.collisions[cx + cy * map3.wid];
                        c = c | 128;
                        map2 = this.map;
                        map2.collisions[cx + cy * map2.wid] = c;
                    default:
                }
            }
        }
    }

    public function attachRoomLoots(): Void {
        var door: en.inter.door.LockedDoor;
        var quarterUpsBC3: Int = this.map.infos.quarterUpsBC3;
        var var83: Bool;
        if (pr.Game.ME != null) {
            var var79: pr.Game = pr.Game.ME;
            var83 = var79.bonusQuarterScrollLevels != null && cast((cast var79.bonusQuarterScrollLevels : haxe.Constraints.IMap<String,Null<Bool>>).get(this.map.infos.id), Bool);
        } else {
            var83 = false;
        }
        if (var83) {
            quarterUpsBC3++;
        }
        for (r in this.map.rooms) {
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                switch ((kind : RoomLoot)) {
                    case GoldNugget(enumParam413, enumParam412, v):
                        (new en.inter.GoldNugget(this, enumParam413, enumParam412, v)).init();
                    case FreeItem(cx1,cy,i,onAltar):
                        var var32:String;                    var iKind: tool.InventItemKind = i.kind;
                        switch (iKind) {
                            case Weapon(var91):
                                var32 = var91;
                            case Active(var92):
                                var32 = var92;
                            case Talisman(var93):
                                var32 = var93;
                            case BagItem(var94):
                                var32 = var94;
                            case __D_Passive:
                                var32 = null;
                            case Consumable(var96):
                                var32 = var96;
                            case PreciousLoot(var97):
                                var32 = var97;
                            case Meta(var98):
                                var32 = var98;
                            case Perk(var99):
                                var32 = var99;
                            case Skin(var100):
                                var32 = var100;
                            case Head(var101):
                                var32 = var101;
                            case Aspect(var102):
                                var32 = var102;
                            case BossRushStatueUnlock(var103):
                                var32 = var103;
                        }
                        if (var32 == null) {
                            if (r.rType == "MultiTreasure" || r.rType == "ScoringTreasure" || (this.game.isScoring() && r.rType == "Entrance") || onAltar) {                                 (new en.inter.ItemAltar(this, cx1, cy, i)).init(); } else {                                                 (new en.inter.ItemDrop(this, cx1, cy, i, true, r.rTemplate == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory")).init(); }
                        } else {
                            switch (var32) {
                                case "AllUp", "BossRushUp":
                                    if (r.rType == "MultiTreasure") {
                                        (new en.inter.ItemAltar(this, cx1, cy, i)).init();
                                    } else {
                                        (new en.inter.UpgradeShrine(this, cx1, cy, i)).init();
                                    }
                                case "ComboMultDrop":
                                    (new en.loot.ComboMultDrop(this, cx1, cy)).init();
                                case "QuarterUp":
                                    (new en.inter.RunicShrine(this, cx1, cy, i, (quarterUpsBC3-- > 0 ? 3 : 4))).init();
                                case "RichterDashKey", "RichterUppercutKey":
                                    (new en.inter.VaniaAltar(this, cx1, cy, i)).init();
                                case "AnyUp", "BSUp", "BTUp", "BrutalityUp", "SurvivalUp", "TSUp", "TacticUp", "TwitchAnyUp", "TwitchBSUp", "TwitchBTUp", "TwitchTSUp":
                                    if (this.game.data._twitchMode && this.game.data.twitchCommunityScroll) {
                                        var var33:String;                                    var iKind2: tool.InventItemKind = i.kind;
                                        switch (iKind2) {
                                            case Weapon(enumParam425):
                                                var33 = enumParam425;
                                            case Active(enumParam426):
                                                var33 = enumParam426;
                                            case Talisman(enumParam427):
                                                var33 = enumParam427;
                                            case BagItem(enumParam428):
                                                var33 = enumParam428;
                                            case __D_Passive:
                                                var33 = null;
                                            case Consumable(enumParam429):
                                                var33 = enumParam429;
                                            case PreciousLoot(enumParam430):
                                                var33 = enumParam430;
                                            case Meta(enumParam431):
                                                var33 = enumParam431;
                                            case Perk(enumParam432):
                                                var33 = enumParam432;
                                            case Skin(enumParam433):
                                                var33 = enumParam433;
                                            case Head(enumParam434):
                                                var33 = enumParam434;
                                            case Aspect(enumParam435):
                                                var33 = enumParam435;
                                            case BossRushStatueUnlock(enumParam436):
                                                var33 = enumParam436;
                                        }
                                        switch(var33) { case null: {} default:
                                            switch (var33) {
                                                case "AnyUp":
                                                    i = tool.InventItem.fromItem("TwitchAnyUp", null);
                                                case "BSUp":
                                                    i = tool.InventItem.fromItem("TwitchBSUp", null);
                                                case "BTUp":
                                                    i = tool.InventItem.fromItem("TwitchBTUp", null);
                                                case "TSUp":
                                                    i = tool.InventItem.fromItem("TwitchTSUp", null);
                                            }
                                        }
                                    }
                                    if (r.rType == "MultiTreasure") {
                                        (new en.inter.ItemAltar(this, cx1, cy, i)).init();
                                    } else {
                                        (new en.inter.UpgradeShrine(this, cx1, cy, i)).init();
                                    }
                                default:
                                    if (r.rType == "MultiTreasure" || r.rType == "ScoringTreasure" || (this.game.isScoring() && r.rType == "Entrance") || onAltar) {                                 (new en.inter.ItemAltar(this, cx1, cy, i)).init(); } else {                                                 (new en.inter.ItemDrop(this, cx1, cy, i, true, r.rTemplate == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory")).init(); }
                            }
                        }
                    case FreeBlueprint(enumParam418, enumParam417, k, alt):
                        if (!this.game.user.itemMeta.hasRevealedItem(k) && !this.game.hero.hasBlueprint(k)) {
                            (new en.loot.Blueprint(this, enumParam418, enumParam417, k)).init();
                        } else {
                            if (r.rType != "FlaskRoom" && r.rType != "TubeEntrance") {
                                if (alt != null) {
                                    (new en.inter.ItemDrop(this, enumParam418, enumParam417, alt, true, false)).init();
                                    var var289: Int = 0;
                                    var var21: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this.entitiesByClass, 60264);
                                    while (true) {
                                        if (var289 >= var21.length) {
                                            break;
                                        }
                                        var ht: en.inter.HiddenTrigger = var21[var289];
                                        var289++;
                                        if (enumParam418 * 24 >= ht.r.x && enumParam418 * 24 <= ht.r.x + ht.r.w && enumParam417 * 24 >= ht.r.y && enumParam417 * 24 <= ht.r.y + ht.r.h) {
                                            ht.used = true;
                                        }
                                    }
                                }
                                if (this.map.getRoomAt(enumParam418,enumParam417).hasMarkerAt("FixedBlueprint",enumParam418,enumParam417)) {
                                    var marker: Marker = null;
                                    var var321: Int = 0;
                                    var markers2: Array<Marker> = cast this.map.getRoomAt(enumParam418, enumParam417).markers;
                                    while (true) {
                                        if (var321 >= markers2.length) {
                                            break;
                                        }
                                        var m: Marker = markers2[var321];
                                        var321++;
                                        var mcx = m.cx+this.map.getRoomAt(enumParam418,enumParam417).x;var mcy = m.cy+this.map.getRoomAt(enumParam418,enumParam417).y;if (m.kind == "FixedBlueprint" && mcx == enumParam418 && mcy == enumParam417 && m.itemId == k) {
                                            marker = m;
                                            break;
                                        }
                                    }
                                    if (marker != null && marker.customId != null && StringTools.startsWith(marker.customId,"unlockKeyDoors-")) {
                                        var unlockId: String = marker.customId.substring("unlockKeyDoors-".length, null);
                                        this.game.user.story.counters.set(marker.customId,1);
                                        var var347: Array<en.inter.door.LockedDoor> = ([] : Array<en.inter.door.LockedDoor>);
                                        var var348: Int = 0;
                                        var var53: Array<en.inter.door.LockedDoor> = pr.Level.inlineL41(this.entitiesByClass, 13827);
                                        while (true) {
                                            if (var348 >= var53.length) {
                                                break;
                                            }
                                            var var65: en.inter.door.LockedDoor = var53[var348];
                                            var348++;
                                            if (var65.unlockId == unlockId) {
                                                var347.push(var65);
                                            }
                                        }
                                        var doors: Array<en.inter.door.LockedDoor> = var347;
                                        var var357: Int = 0;
                                        while (true) {
                                            if (var357 >= doors.length) {
                                                break;
                                            }
                                            door = doors[var357];
                                            var357++;
                                            door.open(-1, null, null);
                                        }
                                    }}}}
                    case Chest(items, trapped):
                        var var364: Int = 0;
                        var var368: Array<en.inter.TreasureChest> = pr.Level.inlineL41(this.entitiesByClass, 5789);
                        while (true) {
                            if (var364 >= var368.length) {
                                break;
                            }
                            var e: en.inter.TreasureChest = var368[var364];
                            var364++;
                            var var374: Int;
                            if (e._level == null) {
                                var374 = -1;
                            } else {
                                var var376: LevelMap;
                                if (e._level == null) {
                                    var376 = null;
                                } else {
                                    var376 = e._level.map;
                                }
                                var eCx: Int = e.cx;
                                var eCy: Int = e.cy;
                                var var387: Int;
                                if (eCx >= 0 && eCx < var376.wid && eCy >= 0 && eCy < var376.hei) {
                                    var387 = var376.cellToRoom[eCx + eCy * var376.wid];
                                } else {
                                    var387 = -1;
                                }
                                var374 = var387;
                            }
                            if (var374 == r.id) {
                                var var392: Int = 0;
                                while (true) {
                                    if (var392 >= items.length) {
                                        break;
                                    }
                                    var i = items[var392];
                                    var392++;
                                    e.addContent(i);
                                }
                                if (trapped) {
                                    e.isTrapped = true;
                                    var i1: Int = 0;
                                    var var399: Int = Std.int(cast 5);
                                    while (i1 < var399) {
                                        i1++;
                                        e.addMobContent("Zombie");
                                    }
                                    var i2 = 0;
                                    var var403: Int = Std.int(cast 12);
                                    while (i2 < var403) {
                                        i2++;
                                        e.addMobContent("S_Fly");
                                    }
                                }
                                break;
                            }
                        }
                        var var405: Int = 0;
                        var var409: Array<en.inter.CursedChest> = pr.Level.inlineL41(this.entitiesByClass, 9101);
                        while (true) {
                            if (var405 >= var409.length) {
                                break;
                            }
                            var e1: en.inter.CursedChest = var409[var405];
                            var405++;
                            var var416: Int;
                            if (e1._level == null) {
                                var416 = -1;
                            } else {
                                var var418: LevelMap;
                                if (e1._level == null) {
                                    var418 = null;
                                } else {
                                    var418 = e1._level.map;
                                }
                                var e1Cx: Int = e1.cx;
                                var e1Cy: Int = e1.cy;
                                var var431: Int;
                                if (e1Cx >= 0 && e1Cx < var418.wid && e1Cy >= 0 && e1Cy < var418.hei) {
                                    var431 = var418.cellToRoom[e1Cx + e1Cy * var418.wid];
                                } else {
                                    var431 = -1;
                                }
                                var416 = var431;
                            }
                            if (var416 == r.id && !e1.isFullOfContent()) {
                                var var437: Int = 0;
                                while (true) {
                                    if (var437 >= items.length) {
                                        break;
                                    }
                                    var item: tool.InventItem = items[var437];
                                    var437++;
                                    e1.addContent(item);
                                }
                                break;
                            }
                        }
                        var var442: Int = 0;
                        var var446: Array<en.inter.TwitchChest> = pr.Level.inlineL41(this.entitiesByClass, 34542);
                        while (true) {
                            if (var442 >= var446.length) {
                                break;
                            }
                            var e2: en.inter.TwitchChest = var446[var442];
                            var442++;
                            var var453: Int;
                            if (e2._level == null) {
                                var453 = -1;
                            } else {
                                var var455: LevelMap;
                                if (e2._level == null) {
                                    var455 = null;
                                } else {
                                    var455 = e2._level.map;
                                }
                                var e2Cx: Int = e2.cx;
                                var e2Cy: Int = e2.cy;
                                var var468: Int;
                                if (e2Cx >= 0 && e2Cx < var455.wid && e2Cy >= 0 && e2Cy < var455.hei) {
                                    var468 = var455.cellToRoom[e2Cx + e2Cy * var455.wid];
                                } else {
                                    var468 = -1;
                                }
                                var453 = var468;
                            }
                            if (var453 == r.id) {
                                var var473: Int = 0;
                                while (true) {
                                    if (var473 >= items.length) {
                                        break;
                                    }
                                    var i = items[var473];
                                    var473++;
                                    e2.addContent(i);
                                }
                                break;
                            }
                        }
                    case LoreEventGlobalDrop(_):
                    case LoreEventExaminableDrop(_, _):
                    case HiddenBlock(enumParam421, enumParam420, dir, enumParam419):
                        if (dir == 0) {
                            (new en.inter.HiddenGroundBlock(this, enumParam421, enumParam420, enumParam419)).init();
                        } else {
                            (new en.inter.HiddenBlock(this, enumParam421, enumParam420, dir, enumParam419)).init();
                        }
                    case Cells(n):
                        var var481: Int = 0;
                        var var485: Array<en.inter.CellShrine> = pr.Level.inlineL41(this.entitiesByClass, 27191);
                        while (true) {
                            if (var481 >= var485.length) {
                                break;
                            }
                            var e3: en.inter.CellShrine = var485[var481];
                            var481++;
                            var var492: Int;
                            if (e3._level == null) {
                                var492 = -1;
                            } else {
                                var var494: LevelMap;
                                if (e3._level == null) {
                                    var494 = null;
                                } else {
                                    var494 = e3._level.map;
                                }
                                var e3Cx: Int = e3.cx;
                                var e3Cy: Int = e3.cy;
                                var var506: Int;
                                if (e3Cx >= 0 && e3Cx < var494.wid && e3Cy >= 0 && e3Cy < var494.hei) {
                                    var506 = var494.cellToRoom[e3Cx + e3Cy * var494.wid];
                                } else {
                                    var506 = -1;
                                }
                                var492 = var506;
                            }
                            if (var492 == r.id) {
                                e3.setContent(n);
                                break;
                            }
                        }
                    case LegendaryAltar(enumParam424, enumParam423, enumParam422):
                        (new en.inter.LegendaryAltar(this, enumParam423, enumParam422, enumParam424)).init();
                        this.map.addPlatformOccupation(enumParam423, enumParam422, 2);
                }
            }
        }
    }

    public function attachMerchants(): Void {
        var ishop: Int = -1;
        for (r in this.map.rooms) {
            if (r.merchant == null) {
                continue;
            }
            var isMimic: Bool = r.merchant.isMimic;
            var type: MerchantType = r.merchant.type;
            var var17: Main = Main.ME;
            var debugOptions: { @:optional var autoLoad: Null<Bool>; @:optional var forceLoad: Null<Bool>; @:optional var forceShopType: String; @:optional var gotoTitleScreen: Null<Bool>; @:optional var hideCineBars: Null<Bool>; @:optional var isInCustomMode: Null<Bool>; @:optional var isInTwitchMode: Null<Bool>; @:optional var isLevelCursed: Null<Bool>; @:optional var level: String; @:optional var levelHistory: Array<DynElem>; @:optional var neverLoadGame: Null<Bool>; @:optional var resetUser: Null<Bool>; @:optional var seed: Null<Int>; @:optional var speedDeco: Null<Bool>; };
            debugOptions = var17.options.debug;
            if (debugOptions != null && debugOptions.forceShopType != null && Type.getEnumConstructs(MerchantType).indexOf(debugOptions.forceShopType, null) >= 0) {
                type = Type.createEnum(MerchantType,debugOptions.forceShopType,null);
            }
            switch (type) {
                case Mini:
                    var mdat = r.merchant;
                    var m = r.getMarker("SpecialEquipment", null);
                    var dx: Int = 4;
                    var nitems = mdat.items.length;
                    var ox: Int = r.x + m.cx + (m.width - ((nitems - 1) * dx + 1) >> 1);
                    for (i in 0...nitems) {
                        var item = mdat.items[i];
                        var cx = ox + i * dx;
                        var cy = this.map.getGroundY(cx, r.y + m.cy);
                        (new en.inter.ShopBooth(this, cx, cy, item.i, item.p)).init();
                    }
                    (new en.inter.npc.InternMerchant(this, r)).init();
                case Actives, Heals, Weapons, Talismans:
                    ishop++;
                    var var126: Null<Int> = ishop;
                    if (var126 == null) {
                        var126 = 0;
                    }
                    var rng = new Rand(this.map.seed+cast(var126,Int));
                    var mdat = r.merchant;
                    var m = r.getMarker("SpecialEquipment", null);
                    var enter: RoomLink = r.getEnter();
                    var dir: Int = (enter != null && enter.cx > m.cx + (m.width >> 1) ? 1 : -1);
                    var shopStall = new en.deco.ShopStall(this,r.x+m.cx+(m.width>>1),r.y+m.cy+(m.height-1),dir,type);
                    shopStall.init();
                    var nitems = Std.int(cast 3);
                    var shopWidth = 3 * (nitems - 1) + 1 + 6;
                    var offX: Int = m.width - shopWidth >> 1;
                    var cx = r.x + m.cx + offX + (dir == 1 ? 0 : 6);
                    var cy = this.map.getGroundY(cx, r.y + m.cy);
                    var baseX: Int = cx;
                    var hasReroll: Bool = type != MerchantType.Heals && this.game.user.itemMeta.hasUnlockedItem("ShopRerolls") && (this.game.data.cgData == null || !this.game.data.cgData.itemIsLocked("ShopRerolls"));
                    var hasShopCat: Bool = type != MerchantType.Heals && this.game.user.itemMeta.hasUnlockedItem("ShopCategories") && (this.game.data.cgData == null || !this.game.data.cgData.itemIsLocked("ShopCategories")) && !this.game.isBossRush();
                    var groups: Array<Int>;
                    if (mdat.items.length > 0) {
                        if (hasShopCat) {
                            if (this.game.data.cgData != null && this.game.data.cgData.oldShopCategories) {
                                switch(Type.enumIndex(mdat.type)) {
                                    case 1:
                                        groups = [0,1,3];
                                    case 3:
                                        groups = [4,5,6];
                                    default:
                                        groups = ([] : Array<Int>);
                                }
                                var var222: Int = 0;
                                while (true) {
                                    if (var222 >= groups.length) {
                                        break;
                                    }
                                    var group: Int = groups[var222];
                                    var222++;
                                    var oldShopCategory: en.inter.OldShopCategory = new en.inter.OldShopCategory(this, cx, cy, group);
                                    oldShopCategory.init();
                                    cx += Std.int(cast 3);
                                }
                                (new en.inter.OldShopCategory(this, cx, cy, null)).init();
                            } else {
                                var gid: String = "Brutality";
                                var shopCategory: en.inter.ShopCategory = new en.inter.ShopCategory(this, cx, cy, gid);
                                shopCategory.init();
                                cx += Std.int(cast 3);
                                gid = "Tactic";
                                var shopCategory2: en.inter.ShopCategory = new en.inter.ShopCategory(this, cx, cy, gid);
                                shopCategory2.init();
                                cx += Std.int(cast 3);
                                gid = "Survival";
                                var shopCategory3: en.inter.ShopCategory = new en.inter.ShopCategory(this, cx, cy, gid);
                                shopCategory3.init();
                                cx += Std.int(cast 3);
                                (new en.inter.ShopCategory(this, cx, cy, null)).init();
                            }
                            if (hasReroll) {
                                var shopReroll = new en.inter.ShopReroll(this,baseX+Std.int(cast 3)*Std.int(cast 3),cy,baseX);
                                shopReroll.init();
                                shopReroll.visible = false;
                            }
                        } else {
                            var n: Int = Std.int(cast 3);
                            while(n > 0 && mdat.items.length > 0) { var mi = mdat.items.shift();
                                var cy1: Int = this.map.getGroundY(cx, r.y + m.cy);
                                var shopBooth = new en.inter.ShopBooth(this,cx,cy1,mi.i,this.game.isBossRush()? Std.int(cast 1750):mi.p);
                                shopBooth.init();
                                cx += Std.int(cast 3);
                                n--;
                            }
                            if (hasReroll) {
                                (new en.inter.ShopReroll(this,baseX+Std.int(cast 3)*Std.int(cast 3),cy,baseX)).init();
                            }
                        }
                    }
                    var merchant2 = new en.inter.Merchant(this,dir == 1 ? cx+1+(hasReroll || hasShopCat ? 3:0):baseX-4,m.cy+r.y+m.height-1,dir,type);
                    merchant2.init();
                    if (isMimic) {
                        (new en.ShopMimicManager(this,m.cx+r.x,m.cy+r.y,this.game.hero,type)).init();
                    }
                    if (type != MerchantType.Heals) {
                        var var258: Float = (r.x + m.cx + 1) * 24;
                        var var65: Float = (r.y + m.cy + 1) * 24;
                        var var66: Float = (m.width - 2) * 24;
                        var var67: Float = (m.height >> 1) * 24;
                        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
                        bounds.xMin = var258;
                        bounds.yMin = var65;
                        bounds.xMax = var258 + var66;
                        bounds.yMax = var65 + var67;
                        var nsigns: Int = 8;
                        var xmid = (bounds.xMin+bounds.xMax)*0.5;var points = tool.VoronoiExt.genPoints(rng,Const.VORONOI_EPSILON,xmid-(bounds.yMax-bounds.yMin)*0.5,bounds.yMin+24.0,xmid+(bounds.yMax-bounds.yMin)*0.5,bounds.yMax-24.0,nsigns);
                        var voronoi: h2d.col.Voronoi = new h2d.col.Voronoi(Const.VORONOI_EPSILON);
                        try {
                            var diag = voronoi.compute(points, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
                            var signDeck = new RandDeck(rng.random);
                            var groups1: haxe.ds.StringMap<LibGroup> = Assets.common.groups;
                            var k = groups1.keys();
                            while (k.hasNext()) {
                                var k1: String = k.next();
                                var frames = groups1.get(k1).frames;
                                if (k1.indexOf("billboard", null) == 0) {
                                    for (i in 0...frames.length) {
                                        if (frames[i] != null) {
                                            signDeck.push(Assets.common.getTile(k1,i,0.5,0.5,null));
                                        }
                                    }
                                }
                            }
                            signDeck.shuffle();
                            for (i in 0...nsigns) {
                                var c = diag.cells[i];
                                var p = tool.VoronoiExt.cellCentroid(c);
                                var t:h2d.Tile = signDeck.pop(); this.lDisp.groupBackWallProps.add(Std.int(p.x),Std.int(p.y),t);var l = this.lDisp.addLight(p.x+12.0,p.y+12.0,16777215,t.width*0.75/24.0,0.75,null,null);
                                l.depth = 0.76;
                            }
                        } catch (var10:Dynamic) {
                        }}
            }
        }
    }

    public function generateSecretExit(rseed: Rand): Void {
        var rpOwner = this;
        for (r in this.map.rooms) {
            for (item in (cast r.secretLevels : Array<tool.InventItem>)) {
                var pfs: Array<Platform> = this.map.getRoomPlatforms(r.id, false);
                var pts: Array<{ var cx: Int; var cy: Int; var pf: Platform; }>;
                pts = ([] : Array<{ var cx: Int; var cy: Int; var pf: Platform; }>);
                for (pf in pfs) {
                    var pfLeft: Int = pf.left;
                    var rX: Int = r.x;
                    var var23: Int = (rX < pfLeft ? pfLeft : rX);
                    var var80: Int = pf.left + pf.wid - 1;
                    var var82: Int = r.x + r.wid;
                    var var83: Int = (var80 < var82 ? var80 : var82);
                while (var23 < var83) { var cx = var23++;
                        var var145: Bool;
                        if (!(pf.occupations != null && pf.occupations.exists(cx - pf.left) || cx - pf.left < 1 || pf.left + pf.wid - 1 - cx < 1)) {
                            var map3: LevelMap = this.map;
                            var pfCollY: Int = pf.collY;
                            var var37: Bool;
                            if (cx >= 0 && cx < map3.wid && pfCollY >= 0 && pfCollY < map3.hei) {
                                if (map3.collisions[cx + pfCollY * map3.wid] & 8 != 0) {
                                    if (map3.hasColl(cx, pfCollY + 1)) {
                                        var rpAbove = pfCollY - 1;
                                        var37 = cx >= 0 && cx < map3.wid && rpAbove >= 0 && rpAbove < map3.hei && map3.collisions[cx + rpAbove * map3.wid] & 512 != 0;
                                    } else {
                                        var37 = true;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                            var145 = !var37;
                    } else { var145 = false; }
                        var var165: Bool;
                        if (var145) {
                            var map4: LevelMap = this.map;
                                var spotK10: Int = 25;
                            var var152: Int = cx + pf.walkY * map4.wid;
                            var var154: Bool;
                            if (var152 >= map4.fastSpots.length) {
                                var154 = false;
                            } else {
                                var var40: SpotFlags = map4.fastSpots[var152];
                                if (var40 != null && (spotK10 > 31 ? var40.high : var40.low) & 1 << spotK10 != 0) { var154 = true; } else { var154 = false; }
                            }
                            var165 = !var154;
                        } else {
                            var165 = false;
                        }
                        if (var165) {
                            pts.push({ cx: cx, cy: pf.walkY, pf: pf });
                        }
                    }
                }
                var var44: Array<{ var cx: Int; var cy: Int; var pf: Platform; }>;
                var44 = pts;
                var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper(var44);
                for (var171 in 0...dh.elementsCount) {
                    if (!dh.all[var171].out) {
                        if ((cast dh.all[var171].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 1) {
                            dh.all[var171].out = true;
                        }
                    }
                }
                for (var194 in 0...dh.elementsCount) {
                    var var216: Bool;
                    if (!dh.all[var194].out) {
                        var item2: { var cx: Int; var cy: Int; var pf: Platform; };
                        item2 = dh.all[var194].item;
                        var216 = item2.pf.hasRoomType("Trap_1") || item2.pf.hasRoomType("Trap_2") || item2.pf.hasRoomType("Trap_3");
                    } else {
                        var216 = false;
                    }
                    if (var216) {
                        dh.all[var194].out = true;
                    }
                }
                for (var225 in 0...dh.elementsCount) {
                    if (!dh.all[var225].out) {
                        var var234: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var225];
                        var234.score += ((cast dh.all[var225].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.occupiedCount == 0 ? 5.0 : 0.0);
                    }
                }
                for (var249 in 0...dh.elementsCount) {
                    if (!dh.all[var249].out) {
                        var var258: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var249];
                        var258.score += ((cast dh.all[var249].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 2 ? -10.0 : 0.0);
                    }
                }
                for (var276 in 0...dh.elementsCount) {
                    if (!dh.all[var276].out) {
                        var var285: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var276];
                        var285.score += ((cast dh.all[var276].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid == 3 ? 10.0 : 0.0);
                    }
                }
                for (var303 in 0...dh.elementsCount) {
                    if (!dh.all[var303].out) {
                        var var312: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var303];
                        var312.score += ((cast dh.all[var303].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 4 ? 2.0 : 0.0);
                    }
                }
                for (var330 in 0...dh.elementsCount) {
                    if (!dh.all[var330].out) {
                        var var339: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var330];
                        var339.score += ((cast dh.all[var330].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 6 ? 1.0 : 0.0);
                    }
                }
                for (var357 in 0...dh.elementsCount) {
                    if (!dh.all[var357].out) {
                        var var366: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var357];
                        var rpItem: { var cx: Int; var cy: Int; var pf: Platform; } = dh.all[var357].item;
                        var var380: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var380;
                        var366.score += ((Std.int(var380) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
                    }
                }
                var best: Dynamic = dh.getBest();
                var pt: { var cx: Int; var cy: Int; var pf: Platform; };
                pt = best;
                if (pt == null) {
                    continue;
                }
                var lcx: Int = pt.cx;
                var lcy: Int = pt.cy;
                var lpf: Platform = pt.pf;
                pts = ([] : Array<{ var cx: Int; var cy: Int; var pf: Platform; }>);
                for (pf in pfs) {
                    var pfLeft2: Int = pf.left;
                    var rX2: Int = r.x;
                    var var402: Int = (rX2 < pfLeft2 ? pfLeft2 : rX2);
                    var var406: Int = pf.left + pf.wid - 1;
                    var var409: Int = r.x + r.wid;
                    var var410: Int = (var406 < var409 ? var406 : var409);
                while (var402 < var410) { var cx = var402++;
                        var var446: Bool;
                        if (!(pf.occupations != null && pf.occupations.exists(cx - pf.left) || cx - pf.left < 2 || pf.left + pf.wid - 1 - cx < 2)) {
                            var map5: LevelMap = this.map;
                                var spotK11: Int = 25;
                            var var431: Int = cx + pf.walkY * map5.wid;
                            var var433: Bool;
                            if (var431 >= map5.fastSpots.length) {
                                var433 = false;
                            } else {
                                var var436: SpotFlags = map5.fastSpots[var431];
                                if (var436 != null && (spotK11 > 31 ? var436.high : var436.low) & 1 << spotK11 != 0) { var433 = true; } else { var433 = false; }
                            }
                            var446 = !var433;
                    } else { var446 = false; }
                        if (var446) {
                            pts.push({ cx: cx, cy: pf.walkY, pf: pf });
                        }
                    }
                }
                dh = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                for (var453 in 0...dh.elementsCount) {
                    var var481: Bool;
                    if (!dh.all[var453].out) {
                        var item3: { var cx: Int; var cy: Int; var pf: Platform; };
                        item3 = dh.all[var453].item;
                        var cx2: Float = item3.cx;
                        var cy2: Float = item3.cy;
                        var481 = (cx2 - lcx) * (cx2 - lcx) + (cy2 - lcy) * (cy2 - lcy) <= 25.0;
                    } else {
                        var481 = false;
                    }
                    if (var481) {
                        dh.all[var453].out = true;
                    }
                }
                for (var490 in 0...dh.elementsCount) {
                    var var534: Bool;
                    if (!dh.all[var490].out) {
                        var item4: { var cx: Int; var cy: Int; var pf: Platform; };
                        item4 = dh.all[var490].item;
                        var map6: LevelMap = rpOwner.map;
                            var spotK12: Int = 0;
                        var var510: Int = item4.cx + item4.cy * map6.wid;
                        var var513: Bool;
                        if (var510 >= map6.fastSpots.length) {
                            var513 = false;
                        } else {
                            var var516: SpotFlags = map6.fastSpots[var510];
                            if (var516 != null && (spotK12 > 31 ? var516.high : var516.low) & 1 << spotK12 != 0) { var513 = true; } else { var513 = false; }
                        }
                        if (!var513) {
                            var map2: LevelMap = rpOwner.map;
                                var spotK13: Int = 1;
                            var var530: Int = item4.cx + item4.cy * map2.wid;
                            if (var530 >= map2.fastSpots.length) {
                                var534 = false;
                            } else {
                                var var537: SpotFlags = map2.fastSpots[var530];
                                var var546: Bool;
                                if (var537 != null && (spotK13 > 31 ? var537.high : var537.low) & 1 << spotK13 != 0) { var546 = true; } else { var546 = false; }
                                var534 = var546;
                            }
                        } else {
                            var534 = true;
                        }
                    } else {
                        var534 = false;
                    }
                    if (var534) {
                        dh.all[var490].out = true;
                    }
                }
                for (var557 in 0...dh.elementsCount) {
                    if (!dh.all[var557].out) {
                        var item5: { var cx: Int; var cy: Int; var pf: Platform; };
                        item5 = dh.all[var557].item;
                        var cx3: Float = item5.cx;
                        var cy3: Float = item5.cy;
                        var var577: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var557];
                        var577.score += -Math.sqrt((cx3 - lcx) * (cx3 - lcx) + (cy3 - lcy) * (cy3 - lcy));
                    }
                }
                for (var596 in 0...dh.elementsCount) {
                    if (!dh.all[var596].out) {
                        var var605: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var596];
                        var rpItem: { var cx: Int; var cy: Int; var pf: Platform; } = dh.all[var596].item;
                        var var619: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var619;
                        var605.score += ((Std.int(var619) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
                    }
                }
                for (var634 in 0...dh.elementsCount) {
                    if (!dh.all[var634].out) {
                        var item6: { var cx: Int; var cy: Int; var pf: Platform; };
                        item6 = dh.all[var634].item;
                        var pf2: Platform = item6.pf;
                        var cx4: Int = item6.cx;
                        var var59: Null<Int> = (cx4 - pf2.left < 0 || cx4 - pf2.left >= pf2.heights.length ? null : pf2.heights[cx4 - pf2.left]);
                        var var667: Float;
                        if (cast(var59, Int) <= 3) {
                            var667 = -10.0;
                        } else {
                            var pf3: Platform = item6.pf;
                            var cx5: Int = item6.cx;
                            var var676: Null<Int> = (cx5 - pf3.left < 0 || cx5 - pf3.left >= pf3.heights.length ? null : pf3.heights[cx5 - pf3.left]);
                            var667 = (cast(var676, Int) <= 4 ? -3.0 : 0.0);
                        }
                        var var690: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var634];
                        var690.score += var667;
                    }
                }
                pt = dh.getBest();
                if (pt == null) {
                    continue;
                }
                var pcx: Int = pt.cx;
                var pcy: Int = pt.cy;
                var map7: LevelMap = this.map;
                var ppf: Platform = map7.platformGrid[pcx + pcy * map7.wid];
                lpf.addOccupation(lcx, null);
                ppf.addOccupation(pcx, null);
                var portal: en.inter.Portal = new en.inter.Portal(this, pcx, pcy, this.game.genSecretLevel(this, item), false);
                portal.init();
                (new en.inter.SecretLever(this, lcx, lcy, portal)).init();
            }
        }
    }

    public function closePortal(map: LevelMap): Void {
        for (e in (cast pr.Level.inlineL41(this.entitiesByClass, 45184) : Array<en.inter.Portal>)) {
            if (e.destMap == map) {
                e.close();
                break;
            }
        }
    }

    public function toGlobalX(x: Float): Float {
        return x * this.scroller.scaleX + this.scroller.x;
    }

    public function toGlobalY(y: Float): Float {
        return y * this.scroller.scaleY + this.scroller.y;
    }

    public override function onResize(): Void {
        super.onResize();
        this.scroller.minScale = Main.ME.pixelScale * this.viewport.minZoom;
        var scroller2: LightedLayers = this.scroller;
        var var19: Float = Main.ME.pixelScale * this.viewport.zoom;
        scroller2.posChanged = true;
        scroller2.scaleX = var19;
        scroller2.posChanged = true;
        scroller2.scaleY = var19;
        var scroller3: LightedLayers = this.scroller;
        scroller3.posChanged = true;
        scroller3.x = -(this.viewport.realX - this.viewport.wid * 0.5) * this.scroller.scaleX;
        var scroller4: LightedLayers = this.scroller;
        scroller4.posChanged = true;
        scroller4.y = -(this.viewport.realY - this.viewport.hei * 0.5) * this.scroller.scaleY;
    }

    public function updateBgDarkenerVisibility(): Void {
        this.bgDarkener.set_visible(Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0);
        if (this.bgDarkener.visible) {
            this.bgDarkener.tile = h2d.Tile.fromColor(Main.ME.options.backgroundDarkenerColor, 1, 1, Main.ME.options.backgroundDarkenerAlpha, null);
        }
    }

    public function onApplyOptions(): Void {
        this.lDisp.onApplyOptions();
        this.updateBgDarkenerVisibility();
        for (e in this.entities) {
            if (!e.destroyed && e.initDone) {
                e.onApplyOptions();
            }
        }
    }

    public function needReparsePlatforms(cp: tool.CPoint): Void {
        if (this.reparsePlatformPointsNeeded == null) {
            return;
        }
        if (cp == null) {
            this.reparsePlatformPointsNeeded = null;
        } else {
            this.reparsePlatformPointsNeeded.push(cp);
        }
    }

    public function reparsePlatforms(): Void {
        if (this.reparsePlatformPointsNeeded != null && this.reparsePlatformPointsNeeded.length == 0) {
            return;
        }
        if (this.reparsePlatformPointsNeeded == null) {
            this.map.parseAllPlatforms();
            for (aoe in this.areaAffects) {
                if (aoe.frames > 0.0 && !tool.LevelAreaAffect.isValidPosFor(this, aoe.a, aoe.cx, aoe.cy)) {
                    aoe.setDurationS(0.0);
                }
            }
        } else {
            for (cp in this.reparsePlatformPointsNeeded) {
                this.map.parsePlatformAt(cp.cx, cp.cy);
            }
        }
        this.reparsePlatformPointsNeeded = ([] : Array<tool.CPoint>);
        for (e in (cast pr.Level.inlineL41(this.entitiesByClass, 38538) : Array<Entity>)) {
            e.onPlatformParse();
        }
    }

    public function blur(): Void {
        this.isBlur = true;
        this.permanentTW.create_(function(): Dynamic return this.scroller.blur,
            function(value: Dynamic): Void { this.scroller.set_blur(cast(value, Int)); }, null, 5.0, null, 100.0);
        for (p in this.uiProcesses) {
            p.blur();
        }
    }

    public function unblur(): Void {
        this.isBlur = false;
        this.permanentTW.create_(function(): Dynamic return this.scroller.blur,
            function(value: Dynamic): Void { this.scroller.set_blur(cast(value, Int)); }, null, 0.0, null, 100.0);
        for (p in this.uiProcesses) {
            p.unblur();
        }
    }

    public function createStandardBatch(t: h2d.Tile, depth: Int): HSpriteBatch {
        var sb: HSpriteBatch = new HSpriteBatch(t, null);
        sb.hasRotationScale = true;
        this.scroller.addChildAt(sb, depth);
        return sb;
    }

    public function countActiveCritters(): Int {
        var n: Int = 0;
        for (e in this.critters) {
            if (e.active) {
                n++;
            }
        }
        return n;
    }

    public function dropMobLoots(cx: Int, cy: Int, all: Array<LootType>, delayS: Null<Float> = 0.0): Void {
                all.sort((a, b) -> -Reflect.compare(cast((Reflect.field(haxe.rtti.Meta.getFields(LootType), Type.enumConstructor(a)) : Dynamic).dropPrio[0], Int), cast((Reflect.field(haxe.rtti.Meta.getFields(LootType), Type.enumConstructor(b)) : Dynamic).dropPrio[0], Int)));
        var self = this;
        var t: Null<Float> = delayS;
        var var35: Float = all.length * 0.3;
        var var40: Int = Std.int((var35 > 0.0 ? var35 + 0.5 : (var35 < 0.0 ? var35 - 0.5 : 0.0)));
        var maxDist: Int = (var40 < 4 ? 4 : (var40 > 10 ? 10 : var40));
        var cxs: Array<Int> = ([] : Array<Int>);
                var initCxs: (Void -> Void) = () -> {
        var var17: LevelMap;
        var var122: Bool;
        var var123: Bool;
        var var124: Bool;
        for (x in cx - maxDist...(cx + maxDist + 1)) {
            var visible: Bool;
            if (!self.map.hasColl(x, cy)) {
                var lvl: pr.Level = self;
                var x0: Int = cx;
                var y0: Int = cy;
                var x1: Int = x;
                var y1: Int = cy;
                var m0: LevelMap = lvl.map;
                                if (!(x0 >= 0 && x0 < m0.wid && y0 >= 0 && y0 < m0.hei) || m0.hasColl(x0, y0) && m0.collisions[x0 + y0 * m0.wid] & 4 == 0 || !(({
                    var m1: LevelMap = lvl.map;
                    x1 >= 0 && x1 < m1.wid && y1 >= 0 && y1 < m1.hei && !(m1.hasColl(x1, y1) && m1.collisions[x1 + y1 * m1.wid] & 4 == 0);
                }))) {
                    visible = false;
                } else {
                    var ady0: Int = y1 - y0;
                    var adx0: Int = x1 - x0;
                    var steep: Bool = (ady0 < 0 ? -ady0 : ady0) > (adx0 < 0 ? -adx0 : adx0);
                    if (steep) {
                        var tmp: Int = x0;
                        x0 = y0;
                        y0 = tmp;
                        tmp = x1;
                        x1 = y1;
                        y1 = tmp;
                    }
                    if (x1 < x0) {
                        var tmp2: Int = x0;
                        x0 = x1;
                        x1 = tmp2;
                        tmp2 = y0;
                        y0 = y1;
                        y1 = tmp2;
                    }
                    var dx: Int = x1 - x0;
                    var dy: Int = y1 - y0;
                    var ady: Int = Math.floor(cast((dy < 0 ? -dy : dy), Int));
                    var err: Int = Math.floor(dx / 2.0);
                    var y: Int = y0;
                    var ystep: Int = (y0 < y1 ? 1 : -1);
                    var ok: Bool = true;
                    if (steep) {
                        for (i in x0...x1 + 1) {
                            var m2: LevelMap = lvl.map;
                            if (!(y >= 0 && y < m2.wid && i >= 0 && i < m2.hei) || m2.hasColl(y, i) && m2.collisions[y + i * m2.wid] & 4 == 0) {
                                ok = false;
                                break;
                            }
                            err -= ady;
                            if (err < 0) {
                                y += ystep;
                                err += dx;
                            }
                        }
                    } else {
                        for (i in x0...x1 + 1) {
                            var m3: LevelMap = lvl.map;
                            if (!(i >= 0 && i < m3.wid && y >= 0 && y < m3.hei) || m3.hasColl(i, y) && m3.collisions[i + y * m3.wid] & 4 == 0) {
                                ok = false;
                                break;
                            }
                            err -= ady;
                            if (err < 0) {
                                y += ystep;
                                err += dx;
                            }
                        }
                    }
                    visible = ok;
                }
                } else {
                visible = false;
            }
            if (visible) {
                cxs.push(x);
            }
        }
        if (cxs.length == 0) {
            cxs.push(cx);
        }
        return;
    };
        for (l in all) {
            if (cxs.length == 0) {
                initCxs();
            }
            var tx: Int = (cast cxs.splice(Std.random(cxs.length), 1) : Array<Int>)[0];
            this.newLoots.push({ cx: tx, cy: (this.map.getGroundY(tx, cy) - cy <= 3 ? this.map.getGroundY(tx, cy) : cy), k: l, t: t });

            var var62: Float;
            switch (l) {
                case MoneyGold(_):
                    var62 = 0.02;
                case MoneyGem(_):
                    var62 = 0.02;
                case GenericCell:
                    var62 = 0.03;
                case Blueprint(_):
                    var62 = 0.2;
                case InvItem(_):
                    var62 = 0.2;
                case Ammo(_, _):
                    var62 = 0.03;
                default:
                    var62 = 0.1;
            }
            t = cast(t, Float) + var62;
        }
    }

    public function freezeEntities(duration: Float = 0.0, affectedTypes: Array<Dynamic>, ignoredTypes: Array<Dynamic>, freezeAnim: Bool = false): Void {
        if (duration == 0.0) {
            duration = 99999.0;
        }
        var affected: Array<Dynamic> = affectedTypes;
        var ignored: Array<Dynamic> = ignoredTypes;
        var animate: Bool = freezeAnim;
        var var45: Array<Entity> = ([] : Array<Entity>);
        var var19: Array<Entity>;
        var isAffected = function(var0: Entity, var1: Array<Dynamic>): Bool {
        for (var4 in var1) {
            if (Std.downcast(var0, var4) != null) {
                return true;
            }
        }
        return false;
    };
        var applyFreeze = function(var0: Bool, var1: Float, var2: Bool, var3: Array<Entity>): Void {
        for (var7 in var3) {
            if (var0) {
                if (var2 && var7.spr != null) {
                    var7.spr.get_anim().suspendForF(60.0 * var1);
                }
                var7.isFreeze = true;
            } else {
                if (var2 && var7.spr != null) {
                    var7.spr.get_anim().suspendForF(0.0);
                }
                var7.isFreeze = false;
            }
        }
    };
        if (affected != null) {
            var19 = ([] : Array<Entity>);
            for (var23 in this.entities) {
                if (isAffected(var23, cast affected)) {
                    var19.push(var23);
                }
            }
            var45 = var19;
        } else {
            if (ignored != null) {
                var19 = ([] : Array<Entity>);
                for (var53 in this.entities) {
                    if (!isAffected(var53, cast ignored)) {
                        var19.push(var53);
                    }
                }
                var45 = var19;
            } else {
                var19 = cast this.entities;
                var45 = var19;
            }
        }
        applyFreeze(true, duration, animate, var19);
        if (duration > 0.0 && duration < 99999.0) {
            var cd2: Cooldown = this.cd;
            var var65: Int = 612368384 | (this.freezeIdCooldown & 4194303);
            var var67: Float = duration * this.cd.baseFps;
            var var28: (Void -> Void) = function(): Void {

        applyFreeze(false, 0.0, animate, var19);
    
        };
            var var71: Float = Math.ffloor(var67 * 1000.0) / 1000.0;
            var var31: CdInst = cd2._getCdObject(var65);
            if (var31 != null && var71 < var31.frames && false) {
            } else {
                if (var71 <= 0.0) {
                    if (var31 != null) {
                        cd2.cdList.remove(var31);
                        var31.frames = 0.0;
                        var31.cb = null;
                        cd2.fastCheck.remove(var31.k);
                    }
                } else {
                    cd2.fastCheck.set(var65, true);
                    if (var31 != null) {
                        var31.frames = var71;
                    } else {
                        cd2.cdList.push(new CdInst(var65, var71));
                    }
                }
                if (var28 != null) {
                    if (var71 <= 0.0) {
                        applyFreeze(false, 0.0, animate, var45);
                    } else {
                        var var89: CdInst;
                        var89 = cd2._getCdObject(var65);
                        if (var89 == null) {
                            throw 'cannot bind onComplete($var65): cooldown $var65 isn\'t running';
                        }
                        var89.cb = var28;
                    }
                }
            }
            this.freezeIdCooldown++;
        }
    }

    public function updatedDelayedLoots(): Void {
        var var21: String;
        var var20: String;
        var itemDrop: en.inter.ItemDrop;
        var itemDrop2: en.inter.ItemDrop;
        var lCx: Int;
        var lCy: Int;
        var iKind2: tool.InventItemKind;
        var bossCell: en.loot.BossCell;
        var lK2: LootType;
        for (l in this.newLoots) {
            l.t -= hxd.Timer.dt;
            if (l.t > 0.0) {
                continue;
            }
            this.newLoots.remove(l);
            var lK: LootType;
            lK = l.k;
            var e: Entity;
            var iKind: tool.InventItemKind;
            switch (lK) {
                case InvItem(i):
                    iKind = i.kind;
                    switch (iKind) {
                        case Weapon(var19):
                            var21 = var19;
                            var20 = var19;
                        case Active(var51):
                            var21 = var51;
                            var20 = var51;
                        case Talisman(var52):
                            var21 = var52;
                            var20 = var52;
                        case BagItem(var53):
                            var21 = var53;
                            var20 = var53;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(var55):
                            var21 = var55;
                            var20 = var55;
                        case PreciousLoot(var56):
                            var21 = var56;
                            var20 = var56;
                        case Meta(var57):
                            var21 = var57;
                            var20 = var57;
                        case Perk(var58):
                            var21 = var58;
                            var20 = var58;
                        case Skin(var59):
                            var21 = var59;
                            var20 = var59;
                        case Head(var60):
                            var21 = var60;
                            var20 = var60;
                        case Aspect(var61):
                            var21 = var61;
                            var20 = var61;
                        case BossRushStatueUnlock(var62):
                            var21 = var62;
                            var20 = var62;
                    }
                    if (var20 == null) {
                        itemDrop = new en.inter.ItemDrop(this, l.cx, l.cy, i, true, false);
                        itemDrop.init();
                        e = itemDrop;
                    } else {
                        switch (var20) {
                            case "BossRune1", "BossRune2", "BossRune3", "BossRune4", "BossRune5":
                                if (this.game.hero.inventory.hasAspect()) {
                                    return;
                                }
                                lCx = l.cx;
                                lCy = l.cy;
                                iKind2 = i.kind;
                                switch (iKind2) {
                                    case Weapon(enumParam161):
                                        var21 = enumParam161;
                                    case Active(enumParam162):
                                        var21 = enumParam162;
                                    case Talisman(enumParam163):
                                        var21 = enumParam163;
                                    case BagItem(enumParam164):
                                        var21 = enumParam164;
                                    case __D_Passive:
                                        var21 = null;
                                    case Consumable(enumParam165):
                                        var21 = enumParam165;
                                    case PreciousLoot(enumParam166):
                                        var21 = enumParam166;
                                    case Meta(enumParam167):
                                        var21 = enumParam167;
                                    case Perk(enumParam168):
                                        var21 = enumParam168;
                                    case Skin(enumParam169):
                                        var21 = enumParam169;
                                    case Head(enumParam170):
                                        var21 = enumParam170;
                                    case Aspect(enumParam171):
                                        var21 = enumParam171;
                                    case BossRushStatueUnlock(enumParam172):
                                        var21 = enumParam172;
                                }
                                bossCell = new en.loot.BossCell(this, lCx, lCy, var21);
                                bossCell.init();
                                e = bossCell;
                            default:
                                itemDrop2 = new en.inter.ItemDrop(this, l.cx, l.cy, i, true, false);
                                itemDrop2.init();
                                e = itemDrop2;
                        }
                    }
                default:
                    e = en.Loot.create(l.k, this, l.cx, l.cy);
            }
            if (e == null) {
                continue;
            }
            lK2 = l.k;
            switch (lK2) {
                case MoneyGold(_):
                    e.xr = Math.random();
                    e.yr = Math.random();
                    e.dx = Math.random() * 0.4 * (Std.random(2) * 2 - 1);
                    e.dy = -(0.2 + Math.random() * 0.8);
                case MoneyGem(_):
                    e.xr = Math.random();
                    e.yr = Math.random();
                    e.dx = Math.random() * 0.4 * (Std.random(2) * 2 - 1);
                    e.dy = -(0.2 + Math.random() * 0.8);
                default:
                    e.dx = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
                    e.dy = -(0.3 + Math.random() * 0.5);
            }
            e.onDropAsLoot();
            if (Std.is(e, en.loot.GenericCell) && this.game.hero.inventory.hasEquipedAffix("CellGold")) {
                (new en.loot.PreciousItem(this, l.cx, l.cy, tool.InventItem.fromItem((cast Data.affix.byId.get("CellGold") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.item, this.map.lootLevel))).init();
            }
        }
    }

    public override function update(): Void {
        super.update();
        this.cm.update(this.tmod);
        this.reparsePlatforms();
        this.updatedDelayedLoots();
        this.listCurrentQuadElements = ([] : Array<Entity>);
        var qTree2: tool.quadTree.QuadTree = this.qTree;
        var var141: Float = this.viewport.x / 24.0;
        var var145: Float = this.viewport.wid / 24.0;
        var var13: Int;
        if (var145 > 0.0) {
            var var148: Int = Std.int(var145 + 0.5);
            var13 = (var148 < var145 ? var148 + 1 : var148);
        } else {
            if (var145 < 0.0) {
                var var153: Int = Std.int(var145 - 0.5);
                var13 = (var153 < var145 ? var153 + 1 : var153);
            } else {
                var13 = 0;
            }
        }
        var var161: Int = Std.int(var141 - var13 / 2.0);
        var var165: Float = this.viewport.y / 24.0;
        var var169: Float = this.viewport.hei / 24.0;
        var var174: Int;
        if (var169 > 0.0) {
            var var172: Int = Std.int(var169 + 0.5);
            var174 = (var172 < var169 ? var172 + 1 : var172);
        } else {
            if (var169 < 0.0) {
                var var178: Int = Std.int(var169 - 0.5);
                var174 = (var178 < var169 ? var178 + 1 : var178);
            } else {
                var174 = 0;
            }
        }
        var var186: Int = Std.int(var165 - var174 / 2.0);
        var var191: Float = this.viewport.wid / 24.0;
        var var196: Int;
        if (var191 > 0.0) {
            var var194: Int = Std.int(var191 + 0.5);
            var196 = (var194 < var191 ? var194 + 1 : var194);
        } else {
            if (var191 < 0.0) {
                var var200: Int = Std.int(var191 - 0.5);
                var196 = (var200 < var191 ? var200 + 1 : var200);
            } else {
                var196 = 0;
            }
        }
        var var209: Float = this.viewport.hei / 24.0;
        var var26: Int;
        var var215: Int;
        if (var209 > 0.0) {
            var var212: Int = Std.int(var209 + 0.5);
            var215=(var212 < var209 ? var212 + 1 : var212);
        } else {
            if (var209 < 0.0) {
                var var219: Int = Std.int(var209 - 0.5);
                var215=(var219 < var209 ? var219 + 1 : var219);
            } else {
                var215 = 0;
            }
        }
        qTree2.query(new tool.quadTree.QtRectangle(var161, var186, var196, var215), cast this.listCurrentQuadElements);
        {    var var225: Int = 0;
            var critters2: Array<Critter> = cast this.critters;
            while (var225 < critters2.length) {
                var e = critters2[var225];
                var225++;
                if (e.active) {
                    e.preUpdate();
                }
            }}
        {    var var228: Int = 0;
            var qTreeEntities2: Array<Entity> = cast this.qTreeEntities;
            while (var228 < qTreeEntities2.length) {
                var e11 = qTreeEntities2[var228];
                var228++;
                e11.updateCulling();
            }}
        {    var var232: Int = 0;
            var listCurrentQuadElements2: Array<Entity> = cast this.listCurrentQuadElements;
            while (var232 < listCurrentQuadElements2.length) {
                var element = listCurrentQuadElements2[var232];
                var232++;
                if (!element.destroyed) {
                    element.preUpdate();
                }
            }}
        {    var var237: Int = 0;
            var entities2: Array<Entity> = cast this.entities;
            while (var237 < entities2.length) {
                var e11 = entities2[var237];
                var237++;
                if (!e11.destroyed) {
                    e11.preUpdate();
                }
            }}
        {    var var242: Int = 0;
            var loreManagers2: Array<LoreManager> = cast this.loreManagers;
            while (var242 < loreManagers2.length) {
                var e2 = loreManagers2[var242];
                var242++;
                e2.preUpdate(this.tmod);
            }}
        this.accu += this.tmod;
        while (this.accu >= 2.0) {
            this.resolveCircularCollisions();
            {        var var252: Int = 0;
                var entities3: Array<Entity> = cast this.entities;
                while (var252 < entities3.length) {
                    var e11 = entities3[var252];
                    var252++;
                    if (!e11.destroyed && e11.canUpdate()) {
                        e11.fixedUpdate();
                    }
                }}
            {        var var258: Int = 0;
                var listCurrentQuadElements3: Array<Entity> = cast this.listCurrentQuadElements;
                while (var258 < listCurrentQuadElements3.length) {
                    var element = listCurrentQuadElements3[var258];
                    var258++;
                    if (!element.destroyed) {
                        element.fixedUpdate();
                    }
                }}
            {        var var263: Int = 0;
                var var265: Dynamic = pr.Level.inlineL41(this.entitiesByClass, 63654);
                var var266: Array<en.inter.Elevator> = var265;
                while (var263 < var266.length) {
                    var e1: en.inter.Elevator = var266[var263];
                    var263++;
                    if (!e1.destroyed && e1.canUpdate()) {
                        e1.afterFixedUpdate();
                    }
                }}
            {        var var271: Int = 0;
                var critters3: Array<Critter> = cast this.critters;
                while (var271 < critters3.length) {
                    var e = critters3[var271];
                    var271++;
                    if (e.active) {
                        e.fixedUpdate();
                    } else {
                        e.inactiveFixedUpdate();
                    }
                }}
            {        var var276: Int = 0;
                var splatters2: Array<Splatter> = cast this.splatters;
                while (var276 < splatters2.length) {
                    var e3: Splatter = splatters2[var276];
                    var276++;
                    e3.fixedUpdate();
                }}
            {        var var280: Int = 0;
                var loreManagers3: Array<LoreManager> = cast this.loreManagers;
                while (var280 < loreManagers3.length) {
                    var e2 = loreManagers3[var280];
                    var280++;
                    e2.fixedUpdate();
                }}
            this.accu -= 2.0;
        }
        {    var var287: Int = 0;
            var areaAffects2: Array<tool.LevelAreaAffect> = cast this.areaAffects;
            var var61: Int;
            while (var287 < areaAffects2.length) {
                var e4: tool.LevelAreaAffect = areaAffects2[var287];
                var287++;
                var tmod2: Float = this.tmod;
                if (e4.frames > 0.0) {
                    var var28: Int;
                    var var43: Int;
                    var var57: Int;
                    switch (e4.a) {
                        case 88:
                            var levelCd: Cooldown = e4.level.cd;
                            var var296: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var300: Float = 0.09 * e4.level.cd.baseFps;
                            var exists2: Bool = levelCd.fastCheck.exists(var296);
                            var var46: Bool;
                            if (exists2) {
                                var46 = true;
                            } else {
                                levelCd._setCd(var296, var300, false, null);
                                var46 = false;
                            }
                            if (!var46) {
                                var levelMap2: LevelMap = e4.level.map;
                                var bit=5; var index=e4.cx+e4.cy*levelMap2.wid; var var59:Bool; if(index>=levelMap2.fastSpots.length){var59=false;}else{ var spot=levelMap2.fastSpots[index]; if(spot!=null){if(((bit>31?spot.high:spot.low)&(1<<bit))==0) var59=false;else var59=true;
                                    } else {
                                        var59 = false;
                                    }
                                }
                                var levelFx: Fx = e4.level.fx;
                                levelFx.aoeFire((e4.cx+0.5)*24.0,((e4.cy+1)*24:Float)-(var59?16.799999999999997:0.0),e4.prevAffect==94);
                                var exists3:Bool = e4.level.cd.fastCheck.exists(759169024 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303));
                                if (!exists3) {
                                    var levelCd4: Cooldown = e4.level.cd;
                                    {var key:Int=759169024 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);var cd3=e4.level.cd;levelCd4._setCd(key,(0.2 + Math.random() * 0.2) * cd3.baseFps, false, null);}
                                    var e4Level15: pr.Level = e4.level;
                                    FlashLight.create(e4Level15, (e4.cx+0.5)*24.0, (e4.cy+0.5)*24.0 - Math.random()*20.0, e4.prevAffect==94?7809494:14823709, 70.0+Math.random()*30.0,1.5+Math.random()*0.5,0.6+Math.random()*0.4,null);
                                }
                            }
                        case 90:
                            var levelCd5: Cooldown = e4.level.cd;
                            var var434: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var439: Float = 0.09 * e4.level.cd.baseFps;
                            var exists4: Bool = levelCd5.fastCheck.exists(var434);
                            var var442: Bool;
                            if (exists4) {
                                var442 = true;
                            } else {
                                levelCd5._setCd(var434, var439, false, null);
                                var442 = false;
                            }
                            if (!var442) {
                                var var482: Float = e4.frames / 60.0;
                                var var39:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx-1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var var75:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx+1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var var79:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy-1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var var84:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy+1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};
                                var levelFx2: Fx = e4.level.fx;
                                levelFx2.aoePoisonOptimized((e4.cx + 0.5) * 24.0, (e4.cy + 0.5) * 24.0, (var482 < 0.3 ? 0.3 : (var482 > 1.0 ? 1.0 : var482)), (var39 != null && var39.a == 90 ? 1 : 0) + (var75 != null && var75.a == 90 ? 1 : 0) + (var79 != null && var79.a == 90 ? 1 : 0) + (var84 != null && var84.a == 90 ? 1 : 0));
                            }
                        case 92:
                            var levelCd7: Cooldown = e4.level.cd;
                            var var562: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var567: Float = 0.09 * e4.level.cd.baseFps;
                            var exists5: Bool = levelCd7.fastCheck.exists(var562);
                            var var570: Bool;
                            if (exists5) {
                                var570 = true;
                            } else {
                                levelCd7._setCd(var562, var567, false, null);
                                var570 = false;
                            }
                            if (!var570) {
                                var levelFx3: Fx = e4.level.fx;
                                levelFx3.aoeIce((e4.cx+0.5)*24.0,(e4.cy+0.5)*24.0);
                            }
                        case 93:
                            var levelCd9: Cooldown = e4.level.cd;
                            var var625: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var630: Float = 0.09 * e4.level.cd.baseFps;
                            var exists6: Bool = levelCd9.fastCheck.exists(var625);
                            var var633: Bool;
                            if (exists6) {
                                var633 = true;
                            } else {
                                levelCd9._setCd(var625, var630, false, null);
                                var633 = false;
                            }
                            if (!var633) {
                                var levelFx4: Fx = e4.level.fx;
                                levelFx4.aoeElectricity((e4.cx+0.5)*24.0,(e4.cy+0.5)*24.0);
                                if(e4.prevAffect==137) {
                                    var levelFx5: Fx = e4.level.fx;
                                    levelFx5.aoeOil((e4.cx+0.5)*24.0,(e4.cy+1)*24,52977,24045);
                                }
                            }
                        case 94:
                            var levelCd11: Cooldown = e4.level.cd;
                            var var699: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var704: Float = 0.09 * e4.level.cd.baseFps;
                            var exists7: Bool = levelCd11.fastCheck.exists(var699);
                            var var707: Bool;
                            if (exists7) {
                                var707 = true;
                            } else {
                                levelCd11._setCd(var699, var704, false, null);
                                var707 = false;
                            }
                            if (!var707) {
                                var levelMap4:LevelMap=e4.level.map;var bit2=5;var index2=e4.cx+e4.cy*levelMap4.wid;var var750:Bool;if(index2>=levelMap4.fastSpots.length){var750=false;}else{var spot2=levelMap4.fastSpots[index2];if(spot2!=null){if(((bit2>31?spot2.high:spot2.low)&(1<<bit2))==0) var750=false;else var750=true;}else var750=false;}
                                var levelFx6: Fx = e4.level.fx;
                                levelFx6.aoeOil((e4.cx+0.5)*24.0,((e4.cy+1)*24:Float)-(var750?19.200000000000003:0.0));
                            }
                        case 119:
                            var levelCd13: Cooldown = e4.level.cd;
                            var var779: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var784: Float = 0.4 * e4.level.cd.baseFps;
                            var exists8: Bool = levelCd13.fastCheck.exists(var779);
                            var var787: Bool;
                            if (exists8) {
                                var787 = true;
                            } else {
                                levelCd13._setCd(var779, var784, false, null);
                                var787 = false;
                            }
                            if (!var787) {
                                var var827: Float = e4.frames / 60.0;
                                var var839:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx-1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var var856:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx+1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var var875:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy-1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var var892:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy+1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};
                                var levelFx7: Fx = e4.level.fx;
                                levelFx7.aoeBleedOptimized((e4.cx + 0.5) * 24.0, (e4.cy + 0.5) * 24.0, (var827 < 0.4 ? 0.4 : (var827 > 1.2 ? 1.2 : var827)), (var839 != null && var839.a == 90 ? 1 : 0) + (var856 != null && var856.a == 90 ? 1 : 0) + (var875 != null && var875.a == 90 ? 1 : 0) + (var892 != null && var892.a == 90 ? 1 : 0));
                            }
                        case 137:
                            var levelCd15: Cooldown = e4.level.cd;
                            var var932: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var var937: Float = 0.09 * e4.level.cd.baseFps;
                            var exists9: Bool = levelCd15.fastCheck.exists(var932);
                            var var940: Bool;
                            if (exists9) {
                                var940 = true;
                            } else {
                                levelCd15._setCd(var932, var937, false, null);
                                var940 = false;
                            }
                            if (!var940) {
                                var levelFx8: Fx = e4.level.fx;
                                levelFx8.aoeOil((e4.cx+0.5)*24.0,(e4.cy+1)*24,52977,24045);
                            }
                    }
                    var var1045: Bool;
                    if(e4.a==88){
                        var levelCd17: Cooldown = e4.level.cd;
                        var var998: Int = 0 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                        var var1003: Float = 0.15 * e4.level.cd.baseFps;
                        var exists10: Bool = levelCd17.fastCheck.exists(var998);
                        var var1006: Bool;
                        if (exists10) {
                            var1006 = true;
                        } else {
                            levelCd17._setCd(var998, var1003, false, null);
                            var1006 = false;
                        }
                        var1045 = !var1006;
                    } else {
                        var1045 = false;
                    }
                    if (var1045) {
                        e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+-2,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+-2,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+-1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+-1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+2,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+2,e4.a,e4.aDurationS,e4.aValue);
                    }
                    e4.frames -= tmod2;
                    if (e4.frames <= 0.0 && e4.cx + e4.cy * e4.level.map.wid < e4.level.fastAoeAccess.length) {
                        e4.level.fastAoeAccess[e4.cx+e4.cy*e4.level.map.wid]=null;
                    }
                }
            }}
        {    var var1135: Int = 0;
            var loreManagers4: Array<LoreManager> = cast this.loreManagers;
            while (var1135 < loreManagers4.length) {
                var e2 = loreManagers4[var1135];
                var1135++;
                var e2Viewport: Viewport = e2.get_viewport();
                var left:Float = e2.r.x*24; var top:Float=e2.r.y*24;var pad:Int=100;  var visible:Bool;  if(e2Viewport.x+(e2Viewport.wid>>1)+pad<left || e2Viewport.x-(e2Viewport.wid>>1)-pad>left+e2.r.wid*24) visible=false;else if(e2Viewport.y+(e2Viewport.hei>>1)+pad<top || e2Viewport.y-(e2Viewport.hei>>1)-pad>top+e2.r.hei*24)visible=false;else visible=true;  e2.set_visible(visible);
                if (e2.visible) {
                    e2.postUpdate(this.tmod);
                }
            }}
        this.powersLocked = true;
        {    var var1186: Int = 0;
            var powers2: Array<Power> = cast this.powers;
            while (var1186 < powers2.length) {
                var p: Power = powers2[var1186];
                var1186++;
                if (!p.destroyed) {
                    p.preUpdate();
                }
                if (!p.destroyed) {
                    p.update();
                }
            }}
        this.powersLocked = false;
        {    var var1193: Int = 0;
            var flashLights2: Array<FlashLight> = cast this.flashLights;
            while (var1193 < flashLights2.length) {
                var e5: FlashLight = flashLights2[var1193];
                var1193++;
                e5.update();
            }}
        this.newViewportRect.xMin = 0;
        this.newViewportRect.yMin = 0;
        this.newViewportRect.xMax = 99999;
        this.newViewportRect.yMax = 99999;
        {    var var1204: Int = 0;
            var localViewportLimits2: Array<tool.CRect> = cast this.localViewportLimits;
            while (var1204 < localViewportLimits2.length) {
                var limit: tool.CRect = localViewportLimits2[var1204];
                var1204++;
                var viewport10: Viewport = this.viewport;
                var viewportTop: Float = viewport10.realY - viewport10.hei * 0.5;
                var bottomP=(limit.cy+limit.hei-1)*24;
                var viewport2: Viewport = this.viewport;
                var realY2: Float = viewport2.realY;
                var var1218:Float=viewport2.hei;
                var viewportBottom: Float = realY2 + var1218 * 0.5;
                var topP:Int=limit.cy*24;
                var viewport3: Viewport = this.viewport;
                var var1227: Float = viewport3.realY - viewport3.hei * 0.5;
                var topIsInside: Bool;
                if ((limit.cy + limit.hei - 1) * 24 >= var1227) {
                    var viewport4: Viewport = this.viewport;
                    topIsInside = viewport4.realY - viewport4.hei * 0.5 >= limit.cy * 24;
                } else {
                    topIsInside = false;
                }
                var viewport11: Viewport = this.viewport;
                var var1254: Float = viewport11.realY + viewport11.hei * 0.5;
                var botIsInside: Bool;
                if ((limit.cy + limit.hei - 1) * 24 >= var1254) {
                    var viewport5: Viewport = this.viewport;
                    botIsInside = viewport5.realY + viewport5.hei * 0.5 >= limit.cy * 24;
                } else {
                    botIsInside = false;
                }
                var limitCy5: Float = limit.cy;
                var var1282: Int = Std.int(limitCy5 + limit.hei * 0.5);
                var var1286: Int = var1282 * 24;
                var viewport12: Viewport = this.viewport;
                var topBotEncapsulated: Bool;
                if (var1286 >= viewport12.realY - viewport12.hei * 0.5) {
                    var limitCy7: Float = limit.cy;
                    var var1300: Int = Std.int(limitCy7 + limit.hei * 0.5);
                    var bound1227:Int = var1300*24;            var viewport6: Viewport = this.viewport;
                    topBotEncapsulated = bound1227 <= viewport6.realY + viewport6.hei * 0.5;
                } else {
                    topBotEncapsulated = false;
                }
                if (topIsInside || botIsInside || topBotEncapsulated) {
                    var viewport13: Viewport = this.viewport;
                    var var1317: Float = viewport13.oldRealX - viewport13.wid * 0.5;
                    if (var1317 >= (limit.cx + limit.wid - 1) * 24) {
                        var viewport7: Viewport = this.viewport;
                        var var1331: Float = viewport7.realX - viewport7.wid * 0.5;
                        if ((limit.cx + limit.wid - 1) * 24 + 24 >= var1331 && this.newViewportRect.xMin < limit.cx + limit.wid - 1) {
                            var newViewportRect2: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            newViewportRect2 = this.newViewportRect;
                            newViewportRect2.xMin = limit.cx + limit.wid - 1;
                        }
                    } else {
                        var viewport14: Viewport = this.viewport;
                        var var1361: Float = viewport14.oldRealX + viewport14.wid * 0.5;
                        if (limit.cx * 24 >= var1361) {var vp=this.viewport;if(vp.realX + vp.wid * 0.5 >= limit.cx * 24 - 24 && this.newViewportRect.xMax > limit.cx) {
                                this.newViewportRect.xMax = limit.cx;
                            }}
                    }
                }
                var viewport15: Viewport = this.viewport;
                var var1389: Float = viewport15.realX + viewport15.wid * 0.5;
                var rightIsInside: Bool;
                if (var1389 >= limit.cx * 24) {
                    var viewport16: Viewport = this.viewport;
                    rightIsInside = viewport16.realX + viewport16.wid * 0.5 <= (limit.cx + limit.wid - 1) * 24;
                } else {
                    rightIsInside = false;
                }
                var viewport17: Viewport = this.viewport;
                var var1416: Float = viewport17.realX - viewport17.wid * 0.5;
                var leftIsInside: Bool;
                if (var1416 >= limit.cx * 24) {
                    var viewport18: Viewport = this.viewport;
                    leftIsInside = viewport18.realX - viewport18.wid * 0.5 <= (limit.cx + limit.wid - 1) * 24;
                } else {
                    leftIsInside = false;
                }
                var limitCx5: Float = limit.cx;
                var var1444: Int = Std.int(limitCx5 + limit.wid * 0.5);
                var var1448: Int = var1444 * 24;
                var viewport19: Viewport = this.viewport;
                var sidesEncapsulated: Bool;
                if (var1448 >= viewport19.realX - viewport19.wid * 0.5) {
                    var limitCx7: Float = limit.cx;
                    var var1462: Int = Std.int(limitCx7 + limit.wid * 0.5);
                    var bound1279:Int = var1462*24;            var viewport8: Viewport = this.viewport;
                    sidesEncapsulated = bound1279 <= viewport8.realX + viewport8.wid * 0.5;
                } else {
                    sidesEncapsulated = false;
                }
                if(rightIsInside || leftIsInside || sidesEncapsulated){
                    var viewport20: Viewport = this.viewport;
                    var var1478: Float = viewport20.oldRealY - viewport20.hei * 0.5;
                    if (var1478 >= (limit.cy + limit.hei - 1) * 24) {
                        var viewport9: Viewport = this.viewport;
                        var var1492: Float = viewport9.realY - viewport9.hei * 0.5;
                        if ((limit.cy + limit.hei - 1) * 24 + 24 >= var1492 && this.newViewportRect.yMin < limit.cy + limit.hei - 1) {
                            var newViewportRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            newViewportRect3 = this.newViewportRect;
                            newViewportRect3.yMin = limit.cy + limit.hei - 1;
                        }
                    } else {
                        var viewport21: Viewport = this.viewport;
                        var var1522: Float = viewport21.oldRealY + viewport21.hei * 0.5;
                        if (limit.cy * 24 >= var1522) {var vp=this.viewport;if(vp.realY + vp.hei * 0.5 >= limit.cy * 24 - 24 && this.newViewportRect.yMax > limit.cy) {
                                this.newViewportRect.yMax = limit.cy;
                            }}
                    }
                }}}
        this.map.dynamicViewportRect = this.newViewportRect;
        if (Main.ME.options.debug != null) {
            var input1307=this.controller;        if (!input1307.isInputLocked() && input1307.parent.gc != null && input1307.parent.gc.isPressed(12)) {
                var viewportDebug2: Bool = this.viewportDebug;
                this.viewportDebug = !viewportDebug2;
                if (this.viewportDebug) {
                    this.viewport.stopTracking();
                    this.controller.rightDeadZone = 0.2;
                    this.viewport.dx = this.viewport.dy = 0.0;
                } else {
                    if (this.game.hero != null && this.game.hero._level == this) {
                        this.viewport.track(this.game.hero, false);
                    }
                }
            }
            if (this.viewportDebug) {
                var inputSpeed:Int=1;var baseX:Float=0.0;var baseY:Float=0.0;            var controller3: tool.Controller.ControllerAccess = this.controller;
                var var1583: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller3.getCameraSticks(null);
                var offsetX1:Float;{var back:Int=30;var forward:Int=32;var deadZone:Null<Float>=controller3.rightDeadZone; if(controller3.isInputLocked()) {var f:Float=0.0;offsetX1=f;} else if(controller3.parent.isHeld(back)){var f:Float=-1.0*var1583;offsetX1=f;}else if(controller3.parent.isHeld(forward)) {var f:Float=1.0*var1583;offsetX1=f;}else if(controller3.parent.gc==null){var f:Float=0.0;offsetX1=f;}else {var total:Float=0.0;for(stick in cameraSticks)total+=controller3.parent.gc.stickValue(stick,deadZone);{var f:Float=total*var1583;offsetX1=f;}}}
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var var1781: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller2.getCameraSticks(true);
                var offsetY1:Float;{var back:Int=31;var forward:Int=29;var deadZone:Null<Float>=controller2.rightDeadZone; if(controller2.isInputLocked()) {var f:Float=0.0;offsetY1=f;} else if(controller2.parent.isHeld(back)){var f:Float=-1.0*var1781;offsetY1=f;}else if(controller2.parent.isHeld(forward)) {var f:Float=1.0*var1781;offsetY1=f;}else if(controller2.parent.gc==null){var f:Float=0.0;offsetY1=f;}else {var total:Float=0.0;for(stick in cameraSticks2)total+=controller2.parent.gc.stickValue(stick,deadZone);{var f:Float=total*var1781;offsetY1=f;}}}
                var input1540=this.controller;            if (!input1540.isInputLocked() && input1540.parent.gc != null && input1540.parent.gc.isPressed(13) && this.game.hero != null && this.game.hero._level == this) {
                    this.game.hero.setPosCase(Std.int(this.viewport.tx / 24.0), Std.int(this.viewport.ty / 24.0), null, null);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.scroller.minScale = Main.ME.pixelScale * this.viewport.minZoom;
        var scroller2: LightedLayers = this.scroller;
        var var33: Float = Main.ME.pixelScale * this.viewport.zoom;
        scroller2.posChanged = true;
        scroller2.scaleX = var33;
        scroller2.posChanged = true;
        scroller2.scaleY = var33;
        var scroller3: LightedLayers = this.scroller;
        scroller3.posChanged = true;
        scroller3.x = -(this.viewport.realX - this.viewport.wid * 0.5) * this.scroller.scaleX;
        var scroller4: LightedLayers = this.scroller;
        scroller4.posChanged = true;
        scroller4.y = -(this.viewport.realY - this.viewport.hei * 0.5) * this.scroller.scaleY;
        this.needMapFow = true;
        var e: Entity = null;
        for (e_it in this.entities) {
            e = e_it;
            if (!e.destroyed) {
                if (e.canUpdate()) {
                    e.postUpdate();
                    e.beforeRender();
                } else {
                    e.outOfGameUpdate();
                }
            }
        }
        for (e in this.listCurrentQuadElements) {
            if (!e.destroyed) {
                if (e.canUpdate()) {
                    e.postUpdate();
                    e.beforeRender();
                } else {
                    e.outOfGameUpdate();
                }
            }
        }
        for (e1 in this.critters) {
            if (e1.active) {
                e1.postUpdate();
            }
        }
        this.powersLocked = true;
        var p: Power;
        var p: Power;
        for (p_it in this.powers) {
            p = p_it;
            if (!p.destroyed) {
                p.postUpdate();
            }
        }
        var i: Int = 0;
        while (i < this.powers.length) {
            p = this.powers[i];
            if (p.destroyed) {
                p.onDispose();
                this.powers.splice(i, 1);
            } else {
                i++;
            }
        }
        this.powersLocked = false;
        this.runEntitiesGC();
        for (l in this.entityLights) {
            l.update(this.tmod);
        }
        for (e2 in this.onionSkins) {
            if (e2.visible) {
                e2.update(this.tmod);
            }
        }
        if (this.mask.visible) {
            var mask2: h2d.Bitmap = this.mask;
            mask2.posChanged = true;
            mask2.scaleX = this.viewport.wid + 10;
            var mask3: h2d.Bitmap = this.mask;
            mask3.posChanged = true;
            mask3.scaleY = this.viewport.hei + 10;
            var mask4: h2d.Bitmap = this.mask;
            mask4.posChanged = true;
            mask4.x = this.viewport.x - this.mask.scaleX * 0.5;
            var mask5: h2d.Bitmap = this.mask;
            mask5.posChanged = true;
            mask5.y = this.viewport.y - this.mask.scaleY * 0.5;
        }
        if (this.bgDarkener.visible) {
            var bgDarkener2: h2d.Bitmap = this.bgDarkener;
            bgDarkener2.posChanged = true;
            bgDarkener2.scaleX = this.viewport.wid + 10;
            var bgDarkener3: h2d.Bitmap = this.bgDarkener;
            bgDarkener3.posChanged = true;
            bgDarkener3.scaleY = this.viewport.hei + 10;
            var bgDarkener4: h2d.Bitmap = this.bgDarkener;
            bgDarkener4.posChanged = true;
            bgDarkener4.x = this.viewport.x - this.bgDarkener.scaleX * 0.5;
            var bgDarkener5: h2d.Bitmap = this.bgDarkener;
            bgDarkener5.posChanged = true;
            bgDarkener5.y = this.viewport.y - this.bgDarkener.scaleY * 0.5;
        }
    }

    public function fillCircularCollisionEntitiesBuffer(entities: Array<Entity>): Void {
        for (entity in entities) {
            if (!entity.destroyed && entity.hasEntityTouchChecks && entity.canUpdate()) {
                if (this.currentCirColEntitiesCount >= pr.Level.cirColBufferMaxCount) {
                    tool.log.LogUtils.logWarning("Exceed circular collision entities buffer size. Will only compute the " + pr.Level.cirColBufferMaxCount + " first collisions.", cast { fileName: "src/pr/Level.hx", lineNumber: 2608, className: "pr.Level", methodName: "fillCircularCollisionEntitiesBuffer" });
                    this.currentCirColEntitiesCount = pr.Level.cirColBufferMaxCount;
                    return;
                }
                this.cirColEntitiesBuffer[this.currentCirColEntitiesCount] = entity;
                this.currentCirColEntitiesCount++;
            }
        }
    }

    public function resolveCircularCollisions(): Void {
        this.currentCirColEntitiesCount = 0;
        var entityA: Entity = null;
        var entityB: Entity = null;
        this.fillCircularCollisionEntitiesBuffer(this.entities);
        this.fillCircularCollisionEntitiesBuffer(this.listCurrentQuadElements);
        for (i in 0...this.currentCirColEntitiesCount) {
            entityA = this.cirColEntitiesBuffer[i];
            for (j in i + 1...this.currentCirColEntitiesCount) {
                entityB = this.cirColEntitiesBuffer[j];
                var var248: Bool = (entityA.colLayer & cast(CollisionLayersData.collisionLayers.get(entityB.colLayer), Int)) != 0;
                if (!var248) {
                    continue;
                }
                var currentCollisionData2: { var combinedRadius: Float; var combinedSquareDistance: Float; var distX: Float; var distY: Float; var hasCollision: Bool; };
                currentCollisionData2 = this.currentCollisionData;
                var var21: Float = 0.0;
                var var22: Float = 0.0;
                var var206: Float = 3.0;
                var var24: Float = 1.0;
                if (entityA.useRectHitbox && (entityB.cx + entityB.xr) * 24.0 >= (entityA.cx + entityA.xr) * 24.0 - entityA.radius && (entityA.cx + entityA.xr) * 24.0 + entityA.radius >= (entityB.cx + entityB.xr) * 24.0 && (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 >= (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 - entityA.hei * 0.5 && (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 < (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 + entityA.hei * 0.5 || entityB.useRectHitbox && (entityA.cx + entityA.xr) * 24.0 >= (entityB.cx + entityB.xr) * 24.0 - entityB.radius && (entityB.cx + entityB.xr) * 24.0 + entityB.radius >= (entityA.cx + entityA.xr) * 24.0 && (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 >= (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 - entityB.hei * 0.5 && (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 < (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 + entityB.hei * 0.5) {
                    var206 = 0.0;
                } else {
                    var21 = (entityB.cx + entityB.xr) * 24.0 - (entityA.cx + entityA.xr) * 24.0;
                    var22 = (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 - ((entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5);
                    var206 = var21 * var21 + var22 * var22;
                    var24 = entityA.radius + entityB.radius;
                }
                var248 = var206 <= var24 * var24;
                if (currentCollisionData2 != null) {
                    currentCollisionData2.hasCollision = var248;
                    currentCollisionData2.combinedSquareDistance = var206;
                    currentCollisionData2.combinedRadius = var24;
                    currentCollisionData2.distX = var21;
                    currentCollisionData2.distY = var22;
                }
                if (var248) {
                    entityA.onTouch(entityB);
                    entityB.onTouch(entityA);
                    if (entityA.canApplyRepelling() && entityB.canApplyRepelling() && entityA.canHaveRepellingWith(entityB)) {
                        var currentCollisionDataCombinedSquareDistance: Float = this.currentCollisionData.combinedSquareDistance;
                        var currentCollisionDataCombinedRadius: Float = this.currentCollisionData.combinedRadius;
                        var var258: Float = Math.atan2(this.currentCollisionData.distY, this.currentCollisionData.distX);
                        var var262: Float = entityA.circularRepel * (currentCollisionDataCombinedRadius - Math.sqrt(currentCollisionDataCombinedSquareDistance)) * 0.041666666666666664;
                        var var264: Float = Math.cos(var258) * var262;
                        var var269: Float = entityA.get_weight() * entityA.getAdjustedWeightFactor(entityB) / (entityB.get_weight() * entityB.getAdjustedWeightFactor(entityA));
                        if (var269 <= 0.2) {
                            var269 = 0.0;
                        }
                        if (var269 >= 0.8) {
                            var269 = 1.0;
                        }
                        entityB.dx += var264 * var269;
                        var entityBCd: tool.Cooldown = entityB.cd;
                        var var280: Int = 1709178880 | (entityA.__uid & 2097151);
                        var var287: Float = Math.ffloor(0.1 * entityB.cd.baseFps * 1000.0) / 1000.0;
                        var get2: tool.Cooldown.CdInst = entityBCd.fastCheck.get(var280);
                        if (get2 != null && var287 < get2.frames && false) {
                            continue;
                        }
                        if (var287 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                entityBCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                entityBCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var287;
                            } else {
                                var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(var280, var287);
                                entityBCd.fastCheck.set(var280, cdInst);
                                entityBCd.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
    }

    public function getMouse(): { var cx: Int; var cy: Int; var gx: Int; var gy: Int; var sx: Int; var sy: Int; } {
        var gx: Int = hxd.Window.getInstance().get_mouseX();
        var gy: Int = hxd.Window.getInstance().get_mouseY();
        var sx: Int = Std.int((gx - this.scroller.x) / this.scroller.scaleX);
        var sy: Int = Std.int((gy - this.scroller.y) / this.scroller.scaleY);
        return { gx: gx, gy: gy, sx: sx, sy: sy, cx: Std.int(sx / 24), cy: Std.int(sy / 24) };
    }

    public function onMouseMove(e: hxd.Event): Void {
        var controller = this.controller;
        if ((controller.manualLock || controller.parent.isLocked || (controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id) || Sys.time() < controller.parent.suspendTimer)
            && (this.game.hero == null || !this.game.hero.controlsLocked())) {
            return;
        }
        var m = this.getMouse();
        if (this.oldMouseX == m.gx && this.oldMouseY == m.gy) {
            return;
        }
        this.oldMouseX = m.gx;
        this.oldMouseY = m.gy;
    }

    public function onMouseDown(e: hxd.Event): Void {
        var controller = this.controller;
        if ((controller.manualLock || controller.parent.isLocked || (controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id) || Sys.time() < controller.parent.suspendTimer)
            && this.game.hero != null && this.game.hero.awake && !this.game.hero.controlsLocked()) {
            return;
        }
    }

    public function onMouseUp(e: hxd.Event): Void {
        var controller = this.controller;
        if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer)
            && this.game.hero != null && !this.game.hero.awake) {
            return;
        }
    }

    public function spawnCustomEntity(r: Room, m: Marker, cx: Int, cy: Int): Void {
        var mCustomId: String = m.customId;
        if (mCustomId == null) {
            tool.log.LogUtils.logWarning('Unknown custom entity ${m.customId} in room ${r.tplName}', cast { fileName: "src/pr/Level.hx", lineNumber: 2950, className: "pr.Level", methodName: "spawnCustomEntity" });
        } else {
            var cm: en.inter.CureMachine;
            var userStory: tool.StoryManager;
            var var38: Null<Int>;
            var var52: Array<Marker>;
            var var594: Int;
            var rMarkers: Array<Marker>;
            var e: en.deco.HLDAltar;
            var var612: Null<Int>;
            var var618: Null<Int>;
            var dmgTier: Int;
            var lifeTier: Int;
            var var628: Null<Float>;
            var s: Skinner;
            var e1: en.deco.SkulBonePile;
            var tab: en.inter.TrainingArmoryButton;
            var mCustomId2: String;
            var tier: String;
            var weaponSpawner: en.inter.TrainingWeaponSpawner;
            switch (mCustomId) {
                case "FriendsSkinUnlockNote":
                    if (this.game.canSpawnEvents() && !this.game.hasRevealedAllFriendsSkin()) {
                        (new en.inter.FriendsSkinUnlockNote(this, cx, cy)).init();
                    }
                case "MIChallengeRoom":
                    (new en.MIChallengeRoom(this, cx, cy, this.game.hero)).init();
                case "PiggyBank":
                    (new en.inter.PiggyBank(this, cx, cy)).init();
                case "ShovelCampFire":
                    (new en.inter.ShovelCampFire(this, cx, cy)).init();
                case "amazonManager":
                    (new en.AmazonManager(this, cx, cy, this.game.hero)).init();
                case "armoryButton":
                    (new en.inter.ArmoryButton(this, cx, cy)).init();
                case "bloodFountain":
                    (new en.inter.BloodFountain(this, cx, cy)).init();
                case "bossRushStatue":
                    (new en.deco.BossRushStatue(this, cx, cy)).init();
                case "bossRushTierButton":
                    (new en.inter.button.BossRushTierButton(this, cx, cy, null, null)).init();
                case "bossRushTierHotel":
                    (new en.deco.BossRushTierHotel(this, cx, cy)).init();
                case "candle":
                    (new en.inter.CandleLighthouse(this, cx, cy)).init();
                case "carmillamask":
                    (new en.inter.CarmillaMask(this, cx, cy)).init();
                case "cemeteryGraveCave":
                    (new en.inter.CemeteryGraveCave(this, cx, cy)).init();
                case "collectorDoorSign":
                    (new en.inter.CollectorDoorSign(this, cx, cy)).init();
                case "crowManager":
                    (new en.CrowManager(this, cx, cy, this.game.hero)).init();
                case "cureMachine":
                    cm = new en.inter.CureMachine(this, cx, cy);
                    cm.init();
                    userStory = this.game.user.story;
                    if (userStory.counters.exists("collectorMet")) {
                        var38 = userStory.counters.get("collectorMet");
                    } else {
                        var38 = 0;
                    }
                    if (var38 != 1) {
                        var c: en.inter.npc.Collector;
                        c = new en.inter.npc.Collector(this, r);
                        c.init();
                        if (c.onDirChange != null && c.dir != 1) {
                            c.onDirChange(1);
                        }
                        c.dir = 1;
                        c.setPosPixel((cm.cx + cm.xr) * 24.0 - 192.0 - 4.0, (cm.cy + cm.yr) * 24.0);
                    }
                case "dancingGhosts":
                    (new en.inter.DancingGhosts(this, cx, cy)).init();
                case "deadGardener":
                    (new en.inter.Gardener(this, cx, cy)).init();
                case "dookuInteractionsManager":
                    (new en.dookuInteractions.DookuInteractionsManager(this, cx, cy, this.game.hero)).init();
                case "dookuManager":
                    (new en.DookuManager(this, cx, cy, this.game.hero)).init();
                case "entranceTeleport":
                    (new en.inter.EntranceTeleporter(this, cx, cy)).init();
                case "flaskGoggles":
                    var52 = ([] : Array<Marker>);
                    var594 = 0;
                    rMarkers = cast r.markers;
                    while (true) {
                        if (var594 >= rMarkers.length) {
                            break;
                        }
                        var var6: Marker;
                        var6 = rMarkers[var594];
                        var594++;
                        if (var6.kind == "Flasks") {
                            var52.push(var6);
                        }
                    }
                    (new en.inter.FlaskGoggles(this, cx, cy, var52)).init();
                case "flower":
                    (new en.inter.Flower(this, cx, cy)).init();
                case "gift":
                    (new en.inter.Gift(this, cx, cy)).init();
                case "harpoon":
                    (new en.inter.Harpoon(this, cx, cy)).init();
                case "hldAltar":
                    e = new en.deco.HLDAltar(this, cx, cy);
                    e.init();
                    e.setPosCase(cx, cy, m.xr, m.yr);
                case "homonFountain":
                    (new en.inter.HomonFountain(this, cx, cy)).init();
                case "lustre":
                    (new en.inter.Lustre(this, cx, cy)).init();
                case "mariaDoor":
                    (new en.inter.door.MariaDoor(this, cx, cy, "MariaCatKey", m.customId)).init();
                case "mirror":
                    if (this.game.user.itemMeta.hasUnlockedItem("MirrorUnlock")) {
                        (new en.inter.Mirror(this, cx, cy)).init();
                    }
                case "mushroom":
                    (new en.mob.boss.gardener.Mushroom(this, cx, cy, null, 0)).init();
                case "mushroomSideLeft":
                    var612 = 1;
                    if (var612 == null) {
                        var612 = 0;
                    }
                    (new en.mob.boss.gardener.Mushroom(this, cx, cy, null, var612)).init();
                case "mushroomSideRight":
                    var618 = -1;
                    if (var618 == null) {
                        var618 = 0;
                    }
                    (new en.mob.boss.gardener.Mushroom(this, cx, cy, null, var618)).init();
                case "AmazonFatalFalls", "behindDoor", "dashMode", "noChase", "noChaseBelow", "slowScroll", "unlockSanic", "verticalGate":
                case "nunchuckShrooms":
                    dmgTier = this.map.mobDmgTier;
                    lifeTier = this.map.mobLifeTier;
                    (new en.mob.NunchuckPitcher(this, cx - 1, cy, dmgTier, lifeTier)).init();
                    (new en.mob.ThrowableMushroom.NunchuckThrowableMushroom(this, cx + 1, cy, dmgTier, lifeTier)).init();
                case "pileOfGold":
                    (new en.inter.PileOfGold(this, cx, cy)).init();
                case "prisonFountain":
                    var628 = m.yr;
                    if (var628 == null) {
                        var628 = 0.5;
                    }
                    (new en.deco.PrisonFountain(this, cx, cy, m.dir, m.xr, var628)).init();
                case "purpleBridge":
                    (new en.inter.PurpleBridge(this, cx, cy)).init();
                case "purpleElevatorButton":
                    (new PurpleElevatorButton(this, cx, cy)).init();
                case "queenCine":
                case "richterExit":
                    (new en.inter.ExitToRichterCastle(this, cx, cy)).init();
                case "rockPile":
                    (new en.inter.RockPile(this, cx, cy)).init();
                case "scoringDoor":
                    (new en.inter.ScoringDoor(this, cx, cy)).init();
                case "scoringLimit":
                    (new en.inter.ScoringLimit(this, cx, cy)).init();
                case "skinner":
                    s = new Skinner(this, cx, cy);
                    s.init();
                    s.setPosPixel((s.cx + s.xr) * 24.0 + 7.0, (s.cy + s.yr) * 24.0);
                case "skulBonePile":
                    e1 = new en.deco.SkulBonePile(this, cx, cy);
                    e1.init();
                    e1.setPosCase(cx, cy, m.xr, m.yr);
                case "skulTomb":
                    if (!this.game.user.itemMeta.hasRevealedItem("Skul") && !this.game.hero.hasBlueprint("Skul")) {
                        (new en.inter.SkulTomb(this, cx, cy)).init();
                    }
                case "staphyRoomManager":
                    (new en.StaphyRoomManager(this, cx, cy, this.game.hero)).init();
                case "tentacleNote":
                    if (cast(this.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) <= 1) {
                        var note: en.inter.TentacleNote;
                        note = new en.inter.TentacleNote(this, cx, cy);
                        note.init();
                        if (this.game.user.story.getNpcProgress(NpcId.Fisherfish) == 0) {
                            note.hide();
                        }
                    }
                case "terrariaSoulsEaterCorpse":
                    (new en.deco.TerrariaSoulsEaterCorpse(this, cx, cy)).init();
                case "throne":
                    (new en.inter.Throne(this, cx, cy)).init();
                case "topLighthouseGetAway":
                    (new en.inter.TopLighthouseGetAway(this, cx, cy)).init();
                case "trainingArmoryButton":
                    tab = new en.inter.TrainingArmoryButton(this, cx, cy);
                    tab.init();
                    tab.setPosCase(cx, cy, m.xr, m.yr);
                case "trainingDifficultyChooser":
                    (new en.inter.TrainingDifficultyChooser(this, cx, cy)).init();
                case "trainingDoor":
                    (new en.inter.TrainingDoor(this, cx, cy)).init();
                case "trainingMobPreset":
                    (new en.inter.TrainingMobPresetBook(this, cx, cy)).init();
                case "trainingMobSpawner":
                    (new en.inter.TrainingMobSpawnerStatue(this, cx, cy)).init();
                case "trainingMobSwitch":
                    (new en.inter.TrainingMobSwitch(this, cx, cy)).init();
                case "trainingTierChooser":
                    (new en.inter.TrainingTierChooser(this, cx, cy)).init();
                case "trainingWeaponSpawnerBrutality", "trainingWeaponSpawnerSurvival", "trainingWeaponSpawnerTactic":
                    mCustomId2 = m.customId;
                    if (mCustomId2 == null) {
                        tier = "Brutality";
                    } else {
                        tier = switch (mCustomId2) {
                            case "trainingWeaponSpawnerBrutality": "Brutality";
                            case "trainingWeaponSpawnerSurvival": "Survival";
                            case "trainingWeaponSpawnerTactic": "Tactic";
                            default: "Brutality";
                        }
                    }
                    weaponSpawner = new en.inter.TrainingWeaponSpawner(this, cx, cy, this.map.seed, tier, 12);
                    weaponSpawner.init();
                    weaponSpawner.setPosCase(cx, cy, m.xr, m.yr);
                case "triggerTorch":
                    (new en.deco.TriggerTorch(this, cx, cy, m.dir == 1)).init();
                case "wip":
                    (new en.inter.WorkInProgress(this, cx, cy, GetText.inlineL113(Lang.t, "\"Travaux en cours\", impossible de continuer par là.", null))).init();
                case "wipEnd":
                    (new en.inter.WorkInProgress(this, cx, cy, GetText.inlineL113(Lang.t, "\"TRAVAUX EN COURS\"\nBravo ! Vous avez atteint la fin (actuelle) du jeu !", null))).init();
                default:
                    tool.log.LogUtils.logWarning('Unknown custom entity ${m.customId} in room ${r.tplName}', cast { fileName: "src/pr/Level.hx", lineNumber: 2950, className: "pr.Level", methodName: "spawnCustomEntity" });
            }
        }
    }

    public function spawnNpc(r: Room, m: Marker, cx: Int, cy: Int): Void {
        if (m.customId == null) {
            return;
        }
        var toLowerCase2: String = m.customId.toLowerCase();
        var var200: Bool;
        switch (toLowerCase2) {
            case "architect":
                (new en.inter.npc.Architect(this, r)).init();
            case "aspect":
                if (this.game.user.itemMeta.hasUnlockedItem("TrainingUnlock")) {
                    (new en.inter.npc.AspectMaster(this, r)).init();
                }
            case "banker":
                (new en.inter.npc.Banker(this, r)).init();
            case "blacksmith":
                (new en.inter.npc.Blacksmith(this, r)).init();
            case "bossrushnpc":
                (new en.inter.npc.BossRushNPC(this, r)).init();
            case "collec", "collector":
                var var25: Null<Int> = 6;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
                if (null != null) {
                    var200 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var25 != null) {
                        var200 = infosFlagsProps.lootFlags & 1 << cast(var25, Int) != 0;
                    } else {
                        if (null != null) {
                            var200 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var200 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var200 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (var200) {
                    var var228: Int;
                    var228 = cy - this.map.toCeilY(cx, cy, true);
                    var toCeilY2: Int;
                    toCeilY2 = this.map.toCeilY(cx, cy, true);
                    var hiddenTrigger: en.inter.HiddenTrigger;
                    hiddenTrigger = new en.inter.HiddenTrigger(this, cx, var228, 5, toCeilY2);
                    hiddenTrigger.init();
                    hiddenTrigger.genericEventId = "autoValidBP";
                } else {
                    if (this.map.infos.dlc == "Purple") {
                        (new en.inter.npc.CollectorShanoa(this, r)).init();
                    } else {
                        if (this.game.user.br_numActivated() != 5) {
                            (new en.inter.npc.Collector(this, r)).init();
                        } else {
                            (new en.inter.npc.CollectorIntern(this, r)).init();
                        }
                    }
                }
            case "fisherfish":
                (new en.inter.npc.Fisherfish(this, r)).init();
            case "ghost":
                (new en.inter.npc.ChallengeGuy(this, r)).init();
            case "guillainhidden":
                (new en.inter.npc.GuillainHidden(this, r)).init();
            case "guillainmimic":
                (new en.inter.npc.GuillainMimic(this, r)).init();
            case "librarian":
                (new en.inter.npc.GuillainLibrarian(this, r)).init();
            case "maria":
                (new en.inter.npc.Maria(this, r)).init();
            case "perk":
                (new en.inter.npc.PerkMaster(this, r)).init();
            case "piggybankkid":
                (new en.inter.npc.PiggyBankKid(this, r)).init();
            case "smallblacksmith":
                if (this.game.data.cgData == null || !this.game.data.cgData.forgeUndergroundDisabled) {
                    var userStory: tool.StoryManager;
                    userStory = this.game.user.story;
                    var var254: Null<Int> = (userStory.counters.exists("sawForge") ? userStory.counters.get("sawForge") : 0);
                    if (var254 == 1) {
                        (new en.inter.npc.SmallBlacksmith(this, r)).init();
                    }
                }
            case "soulknightbug":
                (new en.inter.npc.SoulKnightBug(this, r)).init();
            case "stsneow":
                (new en.inter.npc.SlayTheSpireNeow(this, r)).init();
            case "tailor":
                (new en.inter.npc.Tailor(this, r)).init();
            case "tailordaughter":
                (new en.inter.npc.TailorDaughter(this, r)).init();
            case "trainingknightboss":
                if (this.game.isTraining()) {
                    (new en.inter.npc.TrainingKnightBoss(this, r)).init();
                }
            default:
                tool.log.LogUtils.logDebug('Unknown npc ${m.customId} in room ${r.tplName} (might be used for Npc.autoPlace)', cast { fileName: "src/pr/Level.hx", lineNumber: 3017, className: "pr.Level", methodName: "spawnNpc" });
        }
    }

    public function spawnTrainingBossDoor(m: Marker, cx: Int, cy: Int): Void {
        var customBossName: Bool = false;
        var mCustomId: String = m.customId;
        var destLevel: String;
        var color: Int;
        var bossKind: String;
        var bossName: String;
        var doorName: String;
        if (mCustomId == null) {
            destLevel = (cast Data.level.byId.get("Bridge") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
            color = cast((cast Data.level.byId.get("Bridge") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
            bossKind = (cast Data.mob.byId.get("Behemoth") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
            bossName = (cast Data.mob.byId.get("Behemoth") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
            doorName = "exitDoorBridge";
        } else {
            switch (mCustomId) {
                case "behemoth":
                    destLevel = (cast Data.level.byId.get("Bridge") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("Bridge") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Behemoth") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Behemoth") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorBridge";
                case "beholder":
                    destLevel = (cast Data.level.byId.get("BeholderPit") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("BeholderPit") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Beholder") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Beholder") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorBeholderPit";
                case "collector":
                    destLevel = (cast Data.level.byId.get("Observatory") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("Observatory") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Collector") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Collector") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorAstrolab";
                case "death":
                    destLevel = (cast Data.level.byId.get("DeathArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("DeathArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Death") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Death") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorDeathArena";
                case "dooku":
                    destLevel = (cast Data.level.byId.get("DookuArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("DookuArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Dooku") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Dooku") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorDookuCastle";
                case "dookuBeast":
                    destLevel = (cast Data.level.byId.get("DookuArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("DookuArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("DookuBeast") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("DookuBeast") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorDookuCastle";
                case "gardener":
                    destLevel = (cast Data.level.byId.get("GardenerStage") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("GardenerStage") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("GardenerBoss") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("GardenerBoss") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorCliff";
                case "giant":
                    destLevel = (cast Data.level.byId.get("Giant") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("Giant") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Giant") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Giant") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorCavern";
                case "kingsHand":
                    destLevel = (cast Data.level.byId.get("Throne") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("Throne") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("KingsHand") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("KingsHand") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorThrone";
                case "mamaTick":
                    destLevel = (cast Data.level.byId.get("SwampHeart") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("SwampHeart") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("MamaTick") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("MamaTick") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorSwamp";
                case "queen":
                    destLevel = (cast Data.level.byId.get("QueenArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("QueenArena") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Queen") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Queen") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorLighthouse";
                case "servants":
                    destLevel = (cast Data.level.byId.get("Lighthouse") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("Lighthouse") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("AmazonSurvival") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = GetText.inlineL113(Lang.t, "U28_SERVANTS", null);
                    customBossName = true;
                    doorName = "exitDoorLighthouse";
                case "timeKeeper":
                    destLevel = (cast Data.level.byId.get("TopClockTower") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("TopClockTower") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("TimeKeeper") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("TimeKeeper") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorTopClockTower";
                default:
                    destLevel = (cast Data.level.byId.get("Bridge") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).id;
                    color = cast((cast Data.level.byId.get("Bridge") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Behemoth") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).id;
                    bossName = (cast Data.mob.byId.get("Behemoth") : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name;
                    doorName = "exitDoorBridge";
            }
        }
        (new en.inter.exit.TrainingBossDoor(this, cx, cy, destLevel, null, color, null, bossKind, bossName, doorName, customBossName)).init();
    }

    public function spawnSpikes(m: Marker, cx: Int, cy: Int): Bool {
        var ang: Float = 0.0;
        var tIn: Float = -1.0;
        var tOut: Float = -1.0;
        var customId: String;
        var natural: Bool = this.map.biome.id == "Greenhouse" || m.customId == "natural";
        var variant: String = "";
        if (this.map.biome.id == "PurpleGarden") {
            variant = "Garden";
        }
        if (this.map.biome.id == "DookuCastle") {
            variant = "DookuCastle";
        }
        if (m.kind == "AutoRetractableSpikes" || m.kind == "RetractableSpikes" || m.kind == "RetractableSpikesChallenge") {
            tIn = (m.customId != null ? Std.parseFloat(m.customId.split("-")[0]) : -1.0);
            tOut = (m.customId != null ? Std.parseFloat(m.customId.split("-")[1]) : -1.0);
        }
        var spikeDirection: Int = 9;
        if (m.width == 1 && m.height == 1) {
            if (this.map.hasCollEq(cx, cy + 1, 225, 1)) {
                ang = 0.0;
            } else if (this.map.hasCollEq(cx, cy - 1, 225, 1)) {
                ang = -Math.PI;
                spikeDirection = 1;
            } else if (this.map.hasCollEq(cx - 1, cy, 225, 1)) {
                ang = Math.PI * 0.5;
                spikeDirection = 6;
            } else if (this.map.hasCollEq(cx + 1, cy, 225, 1)) {
                ang = -Math.PI * 0.5;
                spikeDirection = 4;
            } else {
                return true;
            }
        } else if (m.width > m.height) {
            if (this.map.hasCollEq(cx, cy + 1, 225, 1) && this.map.hasCollEq(cx + 1, cy + 1, 225, 1)) {
                ang = 0.0;
            } else if (this.map.hasCollEq(cx, cy - 1, 225, 1) && this.map.hasCollEq(cx + 1, cy - 1, 225, 1)) {
                ang = -Math.PI;
                spikeDirection = 1;
            } else {
                return true;
            }
        } else if (m.height > m.width) {
            if (this.map.hasCollEq(cx + 1, cy, 225, 1) && this.map.hasCollEq(cx + 1, cy + 1, 225, 1)) {
                ang = -Math.PI * 0.5;
                spikeDirection = 4;
            } else if (this.map.hasCollEq(cx - 1, cy, 225, 1) && this.map.hasCollEq(cx - 1, cy + 1, 225, 1)) {
                ang = Math.PI * 0.5;
                spikeDirection = 6;
            } else {
                return true;
            }
        } else {
            tool.log.LogUtils.logError('Can\'t spawn spike at position $cx:$cy.', cast { fileName: "src/pr/Level.hx", lineNumber: 3180, className: "pr.Level", methodName: "spawnSpikes" });
            return false;
        }
        for (i in 0...m.width) {
            for (j in 0...m.height) {
                var mKind: String = m.kind;
                var var41: Null<Bool>;
                var var401: Null<Bool>;
                var var408: Null<Bool>;
                var var416: Null<Bool>;
                var var417: String;
                var inGround: Bool;
                var var428: Null<Bool>;
                var var429: Null<Bool>;
                var triggeredSpike: en.ltrap.TriggeredSpikes;
                switch (mKind) {
                    case "AutoRetractableSpikes":
                        var41 = natural;
                        if (var41 == null) {
                            var41 = false;
                        }
                        (new en.ltrap.AutoRetractableSpikes(this, cx + i, cy + j, ang, spikeDirection, var41, variant, tIn, tOut)).init();
                    case "RetractableSpikes":
                        var401 = natural;
                        if (var401 == null) {
                            var401 = false;
                        }
                        (new en.ltrap.RetractableSpikes(this, cx + i, cy + j, ang, spikeDirection, var401, variant, tIn, tOut)).init();
                    case "RetractableSpikesChallenge":
                        var408 = natural;
                        if (var408 == null) {
                            var408 = false;
                        }
                        (new en.ltrap.RetractableSpikesChallenge(this, cx + i, cy + j, ang, spikeDirection, var408, variant, tIn, tOut)).init();
                    case "Spikes":
                        var416 = natural;
                        var417 = variant;
                        if (variant == null) {
                            var417 = "";
                        }
                        if (var416 == null) {
                            var416 = false;
                        }
                        (new en.ltrap.Spikes(this, cx + i, cy + j, ang, spikeDirection, var416, false, var417)).init();
                    case "TriggeredSpikes":
                        inGround = false;
                        customId = m.customId;
                        if (customId != null) {
                            var startsWith2: Bool = StringTools.startsWith(customId, "out");
                            if (!startsWith2) {
                                inGround = true;
                            } else {
                                customId = customId.substr(3, null);
                            }
                        }
                        var428 = natural;
                        var429 = inGround;
                        if (var429 == null) {
                            var429 = true;
                        }
                        if (var428 == null) {
                            var428 = false;
                        }
                        triggeredSpike = new en.ltrap.TriggeredSpikes(this, cx + i, cy + j, ang, spikeDirection, var428, var429, variant);
                        triggeredSpike.init();
                        if (customId == null || customId == "") {
                            continue;
                        }
                        triggeredSpike.triggerId = customId;
                    default:
                        break;
                }
            }
        }
        return false;
    }

    public function spawnEntitiesFromMarkers(r: Room, rseed: Rand, trapSpots: Array<{ var m: Marker; var r: Room; }>): Int {
        var randomWeaponSpawnersCount: Int = 0;
        for (m in r.markers) {
            var cx: Int = m.cx + r.x;
            var cy: Int = m.cy + r.y;
            var mKind: String = m.kind;
            switch (mKind) {
                case "ATDoorOrange":
                    (new en.inter.door.ATDoor(this, cx, cy, m.kind == "ATDoorBlue", m.xr)).init();
                case "ATMDoor":
                    (new en.inter.door.BankMoneyCheckDoor(this, cx, cy)).init();
                case "ATMMachine":
                    if (this.map.id != "Bank") {
                        break;
                    }
                    (new en.inter.BankATMButton(this, cx, cy, m.customId == "1")).init();
                case "ATSwitch":
                    (new en.inter.button.ATSwitch(this, cx, cy)).init();
                case "AmbientAudio":
                    var load2: hxd.res.Any = hxd.Res.load(m.customId);
                    var sound: hxd.res.Sound = load2.toSound();
                    var volume: Int = 1;
                    if (m.width > 1 && m.height > 1) {
                        this.lAudio.addAmbientZone(sound,cx,cy,cx+m.width,cy+m.height,volume);
                    } else {
                        if (m.width > 1) {
                            this.lAudio.addAmbientSegment(sound,false,cy,(volume:Float),(cx*24:Float),((cx+m.width)*24:Float));
                        } else {
                            if (m.height > 1) {
                                this.lAudio.addAmbientSegment(sound,true,cx,(volume:Float),(cy*24:Float),((cy+m.height)*24:Float));
                            } else {
                                this.lAudio.addAmbientPoint(sound, cx * 24, cy * 24, (volume : Float));
                            }
                        }
                    }
                case "BankEntrance":
                    var pt = r.getMarkerCenterByType("BankEntrance", null);
                    (new en.inter.BankEntrance(this, (pt.cx), pt.cy)).init();
                case "BankNpcDoor":
                    (new en.inter.door.BankNpcDoor(this, cx, cy, m.customId == "main")).init();
                case "BankSubTeleport":
                    var e=new en.inter.BankSubTeleporter(this,cx,cy,cast(r.genData.subTeleportTo,Int),m.customId);
                    e.init();
                case "Barrel":
                    var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this, cx, cy, false, false);
                    barrel.init();
                    barrel.setPosPixel((cx+0.5)*24.0,(cy+0.5)*24.0);
                    barrel.duration = 99999.0;
                    barrel.durationOverriden = true;
                    barrel.activate();
                case "BarrelSpawner":
                    var args: Array<String> = m.customId.split(",");
                    var cooldown = Std.parseFloat(args[0]);
                    var lifeSpan=args.length<2?-1.0:Std.parseFloat(args[1]);
                    var delay=args.length<3?-1.0:Std.parseFloat(args[2]);
                    (new en.BarrelSpawner(this,Std.int(cx+m.width*0.5),Std.int(cy+m.height*0.5),m.dir,cooldown,lifeSpan,delay)).init();
                case "BossDoor":
                    var d=new en.inter.door.BossDoor(this,cx,cy,m.customId=="main");
                    d.init();
                    if(this.map.infos.id=="Swamp"){
                        var var8: Room;
                        if (d._level == null) {
                            var8 = null;
                        } else {
                            var8 = ((d._level == null ? null : d._level.map)).getRoomAt(d.cx, d.cy);
                        }
                        d.openAndUnlock(var8.parent.rGroup==71 && (d._level==null?null:(d._level==null?null:d._level.map).getRoomAt(d.cx,d.cy)).parent.rType=="Combat"?1:-1);
                    }            case "BossRushDoor":
                    var pt = r.getMarkerCenterByType("BossRushDoor", m.customId);
                    (new en.inter.door.BossRushDoor(this, (pt.cx), (pt.cy), m.customId)).init();
                case "BossSpot":
                    continue;
                case "BreakableGround":
                    if (m.customId == "triggered") {
                        (new en.inter.BreakableGroundTriggered(this, cx, cy, (m.width), m.height)).init();
                    } else {
                        (new en.inter.BreakableGround(this, cx, cy, (m.width), m.height)).init();
                    }
                    this.reparsePlatformPointsNeeded = null;
                case "BreakableGroundConditional":
                    if (m.customId == "triggered") {
                        (new en.inter.BreakableGroundTriggered(this, cx, cy, (m.width), m.height)).init();
                    } else {
                        (new en.inter.BreakableGroundConditional(this, cx, cy, (m.width), (m.height), ((m.itemId == null ? "GenericKey" : m.itemId)), ((m.customId == null ? "minimapBreakableGround" : m.customId)))).init();
                    }
                    this.reparsePlatformPointsNeeded = null;
                case "BreakableOneWay":
                    for (i in cx...(m.width + cx)) {
                        (new en.inter.BreakableOneWay(this, i, cy, 1, m.height, m.customId == null || m.customId == "")).init();
                    }
                case "BreakableTile":
                    for (i in 0...(m.width)) {
                        for (j in 0...(m.height)) {
                            var horizontal: Bool = false;
                            if (m.width > m.height) {
                                horizontal = true;
                            }
                            var bTile: en.inter.BreakableTile = new en.inter.BreakableTile(this, cx + i, cy + j, 1, 1, horizontal);
                            bTile.init();
                        }
                    }
                    this.reparsePlatformPointsNeeded = null;
                case "BreakableWall":
                    var breakableWall: en.inter.BreakableWall = new en.inter.BreakableWall(this, cx, cy, (m.width), m.height);
                    breakableWall.init();
                    this.reparsePlatformPointsNeeded = null;
                case "BulletBomb":
                    (new en.ltrap.BulletBomb(this, cx, cy)).init();
                case "CardLockedDoor":
                    (new en.inter.door.CardLockedDoor(this, cx, cy, m.itemId==null?"GenericKey":m.itemId, m.customId)).init();
                case "CarnivorousPlant":
                    (new en.ltrap.CarnivorousPlant(this, cx, cy, null)).init();
                case "CellShrine":
                    (new en.inter.CellShrine(this, cx, cy)).init();
                case "CustomEntity":
                    this.spawnCustomEntity(r, m, cx, cy);
                case "DarknessRemover":
                    var map5: LevelMap = this.map;
                    var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=3;var meta:Null<Int>=null;var visual:Null<Int>=null;
                    var fp=map5.infos.flagsProps;
                    if ((if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true) || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && map5.infos.group != 3 && map5.infos.group != 1) {
                        var radius: Float = Std.parseFloat(m.customId);
                        if (Math.isNaN(radius) || radius == 0.0) {
                            radius = cast 8;
                        }
                        var var90: Null<Bool> = radius < 0.0;
                        if (var90 == null) {
                            var90 = false;
                        }
                        (new en.inter.DarknessRemover(this, ((r.x + m.cx) + (m.width >> 1)), (r.y + m.cy) + (m.height >> 1), ((radius < 0.0 ? -radius : radius):Float), var90)).init();}
                case "DookuBreakableFloor":
                    var dookuBreakableFloor: en.inter.DookuBreakableFloor = new en.inter.DookuBreakableFloor(this, cx, cy, (m.customId), (0), (cast 0:Float));
                    dookuBreakableFloor.init();
                    this.reparsePlatformPointsNeeded = null;
                case "Door":
                    (new en.inter.door.BasicDoor(this, cx, cy, m.xr)).init();
                case "Elevator":
                    if (m.customId == "purpleElevator") {
                        (new en.inter.elevator.PurpleElevator(this, (m.cx + r.x), (m.cy + r.y), (m.width), (m.height), false)).init();
                    } else {
                        (new SimpleElevator(this, (m.cx + r.x), (m.cy + r.y), (m.width), (m.height), m.customId == "top" || m.customId == "up")).init();
                    }
                    var map6: LevelMap = this.map;
                    var var901: Int = (r.x + m.cx) + (m.width >> 1);
                    var var906: Int = (r.y + m.cy) + m.height-1;
                    var var23 = m.width * 0.5;
                    var var915: Int;
                    if (var23 > 0.0) {
                        var var912: Int = Std.int(var23 + 0.5);
                        var915 = (var912 < var23 ? var912 + 1 : var912);
                    } else {
                        if (var23 < 0.0) {
                            var var918: Int = Std.int(var23 - 0.5);
                            var915 = (var918 < var23 ? var918 + 1 : var918);
                        } else {
                            var915 = 0;
                        }
                    }
                    map6.addPlatformOccupation(var901, var906, var915);
                case "ElevatorDoor":
                    var e1: en.inter.door.ElevatorDoor = new en.inter.door.ElevatorDoor(this, cx, cy);
                    e1.init();
                case "Examinable":
                    var e2: en.inter.Examinable = new en.inter.Examinable(this, cx, cy, m.customId);
                    e2.init();
                    e2.setPosCase(cx,cy,m.xr,m.yr+1.0);            case "ExplosiveBarrel":
                    (new en.inter.ExplosiveBarrel(this, cx, cy, false, false)).init();
                case "FireAreaEmitter":
                    var isBlue: Bool = m.customId == "blue";
                    (new en.deco.FireAreaEmitter(this, cx, cy, m.width, isBlue)).init();
                case "FlipPF":
                    (new en.ltrap.FlipPF(this, cx, cy, m.width)).init();
                case "FocusCamera":
                    (new en.FocusEntity(this, cx, cy, m.customId == "noSightCheck")).init();
                case "ForceField":
                    if (this.map.infos.id == "SwampHeart") {
                        (new en.mob.boss.mamaTick.TickWall(this, cx, cy, false)).init();
                    } else {
                        if (this.map.infos.id == "DeathArena") {
                            (new en.mob.boss.death.DeathArenaWall(this, cx, cy, m.customId == "close" || m.customId == "closed")).init();
                        } else {
                            (new en.inter.ForceField(this, cx, cy, m.customId == "close" || m.customId == "closed")).init();
                        }
                    }
                case "GenericEventTrigger":
                    var e3 = new en.inter.HiddenTrigger(this, cx, cy, (m.width), m.height);
                    e3.init();
                    e3.genericEventId = m.customId;
                    var map9: LevelMap = this.map;
                    var e3Cx: Int = e3.cx;
                    var e3Cy: Int = e3.cy;
                    var var23 = m.width * 0.5;
                    var var964: Int;
                    if (var23 > 0.0) {
                        var var961: Int = Std.int(var23 + 0.5);
                        var964 = (var961 < var23 ? var961 + 1 : var961);
                    } else {
                        if (var23 < 0.0) {
                            var var967: Int = Std.int(var23 - 0.5);
                            var964 = (var967 < var23 ? var967 + 1 : var967);
                        } else {
                            var964 = 0;
                        }
                    }
                    map9.addPlatformOccupation(e3Cx, e3Cy, var964);
                case "HiddenTrigger":
                    var e3 = new en.inter.HiddenTrigger(this, cx, cy, (m.width), m.height);
                    e3.init();
                    var map10: LevelMap = this.map;
                    var e3Cx2: Int = e3.cx;
                    var e3Cy2: Int = e3.cy;
                    var var23 = m.width * 0.5;
                    var var983: Int;
                    if (var23 > 0.0) {
                        var var980: Int = Std.int(var23 + 0.5);
                        var983 = (var980 < var23 ? var980 + 1 : var980);
                    } else {
                        if (var23 < 0.0) {
                            var var986: Int = Std.int(var23 - 0.5);
                            var983 = (var986 < var23 ? var986 + 1 : var986);
                        } else {
                            var983 = 0;
                        }
                    }
                    map10.addPlatformOccupation(e3Cx2, e3Cy2, var983);
                case "Invisible":
                    for (i in 0...(m.width)) {
                        for (j in 0...(m.height)) {
                            var map11: LevelMap = this.map;
                            var colData: Int = map11.collisions[cx + i + (cy + j) * map11.wid];
                            colData = colData | 32;
                            var map3: LevelMap = this.map;
                            var collisions2: Array<Int> = map3.collisions;
                            collisions2[cx + i + (cy + j) * map3.wid] = colData;
                        }
                    }
                case "KeyLockedDoor":
                    (new en.inter.door.LockedDoor(this, cx, cy, m.itemId==null?"GenericKey":m.itemId, m.customId)).init();
                case "Lava":
                    (new en.ltrap.Lava(this, cx, cy, (m.width), m.height)).init();
                case "LavaGiant":
                    (new en.ltrap.LavaGiant(this, cx, cy, (m.width), m.height)).init();
                case "LevelTeleport":
                    var x = (r.x + m.cx) + (m.width >> 1);
                    var y = (r.y + m.cy) + m.height - 1;
                    var teleport: en.inter.Teleport = new en.inter.Teleport(this, x, y);
                    teleport.init();
                    this.map.addPlatformOccupation(x, y, 3);
                case "LightningWall":
                    var lightningWall: en.ltrap.LightningWall = new en.ltrap.LightningWall(this, cx, cy, m.customId);
                    lightningWall.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "LightningWallChallenge":
                    var lightningWallChallenge: en.ltrap.LightningWallChallenge = new en.ltrap.LightningWallChallenge(this, cx, cy, (m.customId), false, (cast 0:Float), (m.playMode != "OutOfChallenge"));
                    lightningWallChallenge.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "LocalViewportLimit":
                    this.localViewportLimits.push(new tool.CRect(cx, cy, (m.width + 1), m.height + 1));
                case "MoneyDoor":            case "MultiFloorElevator":
                    var multiFloorElevator: en.inter.elevator.MultiFloorElevator = new en.inter.elevator.MultiFloorElevator(this, (m.cx + r.x), (m.cy + r.y), (m.width), (m.height), m.customId=="top" || m.customId=="up");
                    multiFloorElevator.init();
                    var map12: LevelMap = this.map;
                    var var1079: Int = (r.x + m.cx) + (m.width >> 1);
                    var var1084: Int = (r.y + m.cy) + m.height-1;
                    var var33 = m.width * 0.5;
                    var var1096: Int;
                    if (var33 > 0.0) {
                        var var1092: Int = Std.int(var33 + 0.5);
                        var1096 = (var1092 < var33 ? var1092 + 1 : var1092);
                    } else {
                        if (var33 < 0.0) {
                            var var1100: Int = Std.int(var33 - 0.5);
                            var1096 = (var1100 < var33 ? var1100 + 1 : var1100);
                        } else {
                            var1096 = 0;
                        }
                    }
                    map12.addPlatformOccupation(var1079, var1084, var1096);
                case "MultiPressurePlate":
                    var e4 = new en.inter.PressurePlate(this, cx, cy);
                    e4.init();
                    e4.multiUse = true;
                    if (m.customId != null && m.customId != "") {                e4.triggerId = m.customId;}
                case "Npc":
                    this.spawnNpc(r, m, cx, cy);
                case "PullBomb":
                    var pullBomb: en.ltrap.PullBomb = new en.ltrap.PullBomb(this, cx, cy);
                    pullBomb.init();
                    if (this.map.getGroundY(cx, cy) - cy <= 5) {                this.map.addPlatformOccupation(cx, this.map.getGroundY(cx, cy), 3);}
                case "Pulley":
                    var dir = (m.customId == "left" ? -1 : 1);
                    var var119 = r.flags.value & 4 != 0;
                    var groundY: Int = this.map.getGroundY(cx + -(2 * dir), cy + 1);
                    var var1135: Null<Int> = Std.int((groundY - cy:Float));
                    if (var1135 == null) {
                        var1135 = 4;
                    }
                    var trap: en.ltrap.Pulley = new en.ltrap.Pulley(this, cx, cy, var119, dir, var1135);
                    trap.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                    var trapAttach: en.inter.PulleyAttachPoint = new en.inter.PulleyAttachPoint(this, cx - 2 * dir, this.map.getGroundY(cx-2*dir,cy+1), trap);
                    trapAttach.init();
                    trap.triggerPlate = trapAttach;
                case "RandomActivableSpawner":
                    var spawner: en.inter.RandomActivableSpawner = new en.inter.RandomActivableSpawner(this, cx, cy, (m.customId), this.map.seed, randomWeaponSpawnersCount);
                    spawner.init();
                    spawner.setPosCase(cx, cy, m.xr, m.yr);
                    randomWeaponSpawnersCount++;
                case "RandomBowSpawner":
                    var spawner1: en.inter.RandomBowSpawner = new en.inter.RandomBowSpawner(this, cx, cy, (m.customId), this.map.seed, randomWeaponSpawnersCount);
                    spawner1.init();
                    spawner1.setPosCase(cx, cy, m.xr, m.yr);
                    randomWeaponSpawnersCount++;
                case "RandomCCSpawner":
                    var spawner2: en.inter.RandomCCSpawner = new en.inter.RandomCCSpawner(this, cx, cy, (m.customId), this.map.seed, randomWeaponSpawnersCount);
                    spawner2.init();
                    spawner2.setPosCase(cx, cy, m.xr, m.yr);
                    randomWeaponSpawnersCount++;
                case "RandomLevelSpecificTrap":
                    trapSpots.push({ r: r, m: m });
                case "RandomShieldSpawner":
                    var spawner3: en.inter.RandomShieldSpawner = new en.inter.RandomShieldSpawner(this, cx, cy, (m.customId), this.map.seed, randomWeaponSpawnersCount);
                    spawner3.init();
                    spawner3.setPosCase(cx, cy, m.xr, m.yr);
                    randomWeaponSpawnersCount++;
                case "RedTeleporter":
                    var e5: en.inter.RedTeleporter;
                    if (this.map.id == "T_Castle") {
                        if (cast(this.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) >= 3) {
                            e5 = new en.inter.RedTeleporter(this, ((r.x + m.cx) + (m.width >> 1)), ((r.y + m.cy) + m.height) - 1);
                            e5.init();}
                    } else {
                        e5 = new en.inter.RedTeleporter(this, ((r.x + m.cx) + (m.width >> 1)), ((r.y + m.cy) + m.height) - 1);
                        e5.init();
                    }
                case "RetractableLightningWallChallenge":
                    var lightningWallChallenge2: en.ltrap.LightningWallChallenge = new en.ltrap.LightningWallChallenge(this, cx, cy, (m.customId), true, m.offset==null?0.0:Std.parseFloat(m.offset), (m.playMode != "OutOfChallenge"));
                    lightningWallChallenge2.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "AutoRetractableSpikes", "RetractableSpikes", "RetractableSpikesChallenge", "Spikes", "TriggeredSpikes":
                    var shouldContinue: Bool = this.spawnSpikes(m, cx, cy);
                    if (shouldContinue) {
                        continue;
                    }
                    continue;
                case "RotatingAxes":
                    var var1223: Int;
                    if (m.customId != null) {
                        var1223 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var var1228: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var1228;
                        var1223 = ((Std.int(var1228) & 1073741823) : Int) % 4;
                    }
                    var rotatingAxes: en.ltrap.RotatingAxes = new en.ltrap.RotatingAxes(this, cx, cy, var1223, (4));
                    rotatingAxes.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "RotatingBall":
                    var var1243: Int;
                    if (m.customId != null) {
                        var1243 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var var1248: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var1248;
                        var1243 = ((Std.int(var1248) & 1073741823) : Int) % 4;
                    }
                    var rotatingBall: en.ltrap.RotatingBall = new en.ltrap.RotatingBall(this, cx, cy, var1243, (3.5));
                    rotatingBall.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "RotatingBallChallenge":
                    var var1263: Int;
                    if (m.customId != null) {
                        var1263 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var var1268: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var1268;
                        var1263 = ((Std.int(var1268) & 1073741823) : Int) % 4;
                    }
                    var var1276:Null<Float>=m.offset==null?3.5:Std.parseFloat(m.offset);var var1282:Null<Float>=m.playSpeed==null?(cast 1:Float):Std.parseFloat(m.playSpeed);
                    if (var1282 == null) {
                        var1282 = cast 1;
                    }
                    if (var1276 == null) {
                        var1276 = 3.5;
                    }
                    var rotatingBallChallenge: en.ltrap.RotatingBallChallenge = new en.ltrap.RotatingBallChallenge(this, cx, cy, var1263, var1276, var1282, (m.dir), (m.playMode != "OutOfChallenge"));
                    rotatingBallChallenge.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "SecretArea":
                    var e3 = new en.inter.HiddenTrigger(this, cx, cy, (m.width), m.height);
                    e3.init();
                    e3.genericEventId = "secret";
                case "Shooter":
                    if (m.customId != null) {
                        var split = m.customId.split("_");
                        var ang: Float;
                        switch ((split[0])) {
                            case "down":
                                ang = Math.PI * 0.5;
                            case "left":
                                var var1343: Float;
                                if (r.flags.value & 4 != 0) {
                                    var1343 = 0.0;
                                } else {
                                    var1343 = Math.PI;
                                }
                                ang = var1343;
                            case "right":
                                var var1351: Float;
                                if (r.flags.value & 4 != 0) {
                                    var1351 = Math.PI;
                                } else {
                                    var1351 = 0.0;
                                }
                                ang = var1351;
                            case "up":
                                ang = -Math.PI * 0.5;
                            default:
                                throw "this pattern for shooter is not recognizable or missing!";
                        }
                        var cooldown = Std.parseFloat(split[1]);
                        (new en.ltrap.Shooter(this, cx, cy, ang, (((Math.isNaN(cooldown)) ? null : cooldown)))).init();
                    } else {
                        var errorMsg: String = ((("Shooter marke with invalid customId in room: \"" + r.rTemplate) + "\", in room group :\"") + (Data.Room_group.NAMES)[r.rGroup]) + "\"";
                        throw errorMsg;
                    }
                case "SinglePressurePlate":
                    var e4 = new en.inter.PressurePlate(this, cx, cy);
                    e4.init();
                    e4.multiUse = false;
                    if (m.customId != null && m.customId != "") {                e4.triggerId = m.customId;}
                case "SubTeleport":
                    var e6: en.inter.SubTeleporter = new en.inter.SubTeleporter(this, cx, cy, cast(r.genData.subTeleportTo,Int), m.customId);
                    e6.init();
                case "TimedDoor":
                    if (r.genData.mins == null) {
                        throw "missing genData for TimedDoor in " + Std.string(r);
                    }
                    (new en.inter.door.TimedDoor(this, cx, cy, cast(r.genData.mins, Float) * 60.0)).init();
                case "TimedShooter":
                    this.attachTimedShooter(r, m);
                case "TrainingBossDoor":
                    this.spawnTrainingBossDoor(m, cx, cy);
                case "TrainingScarecrow":
                    (new en.mob.Scarecrow(this, cx, cy, this.map.mobDmgTier, this.map.mobLifeTier)).init();
                case "TriggerTrap":
                    var dir = (m.customId == "right" ? 1 : -1);
                    var triggerTrap: en.ltrap.TriggerTrap = new en.ltrap.TriggerTrap(this, cx, cy, r.flags.value & 4 != 0, dir, (4));
                    triggerTrap.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                    (new en.inter.TriggerTrapPressurePlate(this, cx, this.map.getGroundY(cx, cy + 1), triggerTrap)).init();
                case "TriggeredDoor":
                    var shouldBeOpened = false;
                    var customId = m.customId;
                    if (customId != null && StringTools.startsWith(customId, "open")) {
                        customId=customId.substr(4,null);
                        shouldBeOpened = true;
                    }
                    var door = new en.inter.door.TriggeredDoor(this, cx, cy, customId, shouldBeOpened);
                    door.init();
                    if (customId != null && customId != "") {                door.triggerId = customId;}
                case "TriggeredPF":
                    for (i in 0...(m.width)) {
                        var shouldBeOpened = false;
                        var customId = m.customId;
                        if (customId != null && StringTools.startsWith(customId, "open")) {
                            customId=customId.substr(4,null);
                            shouldBeOpened = true;
                        }
                        var var1450: Bool;
                        if (i == 0) {
                            var map25: LevelMap = this.map;
                            var var151: Bool;
                            var edge=cx - 1;                        if (edge >= 0 && edge < map25.wid && cy >= 0 && cy < map25.hei) {
                                var151 = map25.collisions[edge + cy * map25.wid] & 1 != 0;
                            } else {
                                var151 = true;
                            }
                            var1450 = !var151;
                        } else {
                            var1450 = false;
                        }
                        var var1476: Bool;
                        if (i == (m.width : Int) - 1) {
                            var map26: LevelMap = this.map;
                            var var152: Bool;
                            var edge=cx + i + 1;                        if (edge >= 0 && edge < map26.wid && cy >= 0 && cy < map26.hei) {
                                var152 = map26.collisions[edge + cy * map26.wid] & 1 != 0;
                            } else {
                                var152 = true;
                            }
                            var1476 = !var152;
                        } else {
                            var1476 = false;
                        }
                        var var1478: Null<Bool> = shouldBeOpened;
                        if (var1478 == null) {
                            var1478 = false;
                        }
                        var triggeredPF: en.ltrap.TriggeredPF = new en.ltrap.TriggeredPF(this, cx + i, cy, var1450, var1476, var1478);
                        triggeredPF.init();
                        if (customId != null && customId != "") {
                            triggeredPF.triggerId = customId;
                        }
                    }
                case "TumulusTimedShooter":
                    this.attachTumulusTimedShooter(r, m);
                case "TwitchDoor":
                    (new en.inter.door.TwitchDoor(this, cx, cy)).init();
                case "UnstableGround":
                    (new en.ltrap.UnstableGround(this, cx, cy, m.width)).init();
                case "UnstablePF":
                    for (i in 0...(m.width)) {
                        var var1508: Bool;
                        if (i == 0) {
                            var map27: LevelMap = this.map;
                            var var1506: Bool;
                            var edge=cx - 1;                        if (edge >= 0 && edge < map27.wid && cy >= 0 && cy < map27.hei) {
                                var1506 = map27.collisions[edge + cy * map27.wid] & 1 != 0;
                            } else {
                                var1506 = true;
                            }
                            var1508 = !var1506;
                        } else {
                            var1508 = false;
                        }
                        var var1535: Bool;
                        if (i == (m.width : Int) - 1) {
                            var map28: LevelMap = this.map;
                            var var1533: Bool;
                            var edge=cx + i + 1;                        if (edge >= 0 && edge < map28.wid && cy >= 0 && cy < map28.hei) {
                                var1533 = map28.collisions[edge + cy * map28.wid] & 1 != 0;
                            } else {
                                var1533 = true;
                            }
                            var1535 = !var1533;
                        } else {
                            var1535 = false;
                        }
                        var unstablePF: en.ltrap.UnstablePF = new en.ltrap.UnstablePF(this, cx + i, cy, var1508, var1535);
                        unstablePF.init();
                        this.map.addPlatformOccupation(cx + i, cy, null);
                    }
                case "VineLadderDown":
                    var e7 = new en.inter.VineLadder(this, cx, cy, false);
                    e7.init();
                case "VineLadderUp":
                    var e7 = new en.inter.VineLadder(this, cx, cy, true);
                    e7.init();
                default:
                    continue;
            }
        }
        return randomWeaponSpawnersCount;
    }

    public function attachZDoors(r: Room, rseed: Rand): Void {
        if (r.zLinks == null || r.zLinks.length == 0) return;
        if (r.rTemplate == "PrisonMonsterDoor" || r.rTemplate == "GiantEscaped" || r.rTemplate == "GiantEscapedEmpty") {
            if (r.zLinks.length != 1) {
                throw "It must be only on ZDoor link in PrisonMonsterRoom";
            }
            var markers = r.getMarkersOfType("ZDoor");
            var p = r.getMarkerCenter(markers[0]);
            var l = r.zLinks[0];
            (new en.inter.MonsterDoor(this, p.cx, p.cy, l.map, l.id, r.rTemplate == "GiantEscaped" || r.rTemplate == "GiantEscapedEmpty")).init();
            return;
        }
        var m:Marker;
        if (r.genData == null || r.genData.zDoorType == null) {
            var markers = r.getMarkersOfType("ZDoor");
            for (link in r.zLinks) {
                if (link.doorId != null) {
                    continue;
                }
                m = markers.shift();
                if (m == null) {
                    continue;
                }
                var p = r.getMarkerCenter(m);
                (new en.inter.ZDoor(this, p.cx, p.cy, link.map, link.id, false)).init();
                var darkMap = this.map;
                var gen:Null<Int> = null; var loot:Null<Int> = null;var gameFlag:Null<Int> = 3;var meta:Null<Int> = null;var vis:Null<Int> = null;
                var flags=darkMap.infos.flagsProps;
                if((gen!=null ? flags.genFlags & 1<<cast(gen,Int)!=0 : loot!=null ? flags.lootFlags & 1<<cast(loot,Int)!=0 : gameFlag!=null ? flags.gameplayFlags & 1<<cast(gameFlag,Int)!=0 : meta!=null ? flags.metaFlags & 1<<cast(meta,Int)!=0 : vis!=null ? flags.visualFlags & 1<<cast(vis,Int)!=0 : true) || (pr.Game.ME!=null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && darkMap.infos.group != 3 && darkMap.infos.group != 1)) {
                    var force:Null<Bool> = true;
                    if(force==null)force=false;
                    (new en.inter.DarknessRemover(this,p.cx-2,p.cy,null,force)).init();
                }
            }
            return;
        }
        var genDataZDoorType: ZDoorType = r.genData.zDoorType;
        switch (genDataZDoorType) {
            case BossRune(req):
                var var148: Int = 0;
                var markersOfType: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var148 >= markersOfType.length) {
                        break;
                    }
                    var m = markersOfType[var148];
                    var148++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    var runicZDoor: en.inter.zdoor.RunicZDoor = new en.inter.zdoor.RunicZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], req);
                    runicZDoor.init();
                    var darkMap = this.map;
                    var gen:Null<Int> = null; var loot:Null<Int> = null;var gameFlag:Null<Int> = 3;var meta:Null<Int> = null;var vis:Null<Int> = null;
                    var flags=darkMap.infos.flagsProps;
                    if((gen!=null ? flags.genFlags & 1<<cast(gen,Int)!=0 : loot!=null ? flags.lootFlags & 1<<cast(loot,Int)!=0 : gameFlag!=null ? flags.gameplayFlags & 1<<cast(gameFlag,Int)!=0 : meta!=null ? flags.metaFlags & 1<<cast(meta,Int)!=0 : vis!=null ? flags.visualFlags & 1<<cast(vis,Int)!=0 : true) || (pr.Game.ME!=null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && darkMap.infos.group != 3 && darkMap.infos.group != 1)) {
                        var force:Null<Bool> = true;
                        if(force==null)force=false;
                        (new en.inter.DarknessRemover(this,pt.cx-2,pt.cy,null,force)).init();
                    }
                }
            case PerfectKills(_):
                var var231: Int = 0;
                var markersOfType2: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var231 >= markersOfType2.length) {
                        break;
                    }
                    var m = markersOfType2[var231];
                    var231++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.ChallengeZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType)).init();
                }
            case Timed(_):
                var var256: Int = 0;
                var markersOfType3: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var256 >= markersOfType3.length) {
                        break;
                    }
                    var m = markersOfType3[var256];
                    var256++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.ChallengeZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType)).init();
                }
            case Conditional:
                var var283: Int = 0;
                var markersOfType4: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var283 >= markersOfType4.length) {
                        break;
                    }
                    var m = markersOfType4[var283];
                    var283++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    var willOpen: Bool = r.rTemplate == "PrisonFlaskRoom" && this.game.user.itemMeta.canUseSkinRoom();
                    (new en.inter.zdoor.ConditionalZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], willOpen)).init();
                }
            case TumulusAntichamber:
                var var310: Int = 0;
                var markersOfType5: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var310 >= markersOfType5.length) {
                        break;
                    }
                    var m = markersOfType5[var310];
                    var310++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    var axeStatueNb: Int = 0;
                    var var322: Int = 0;
                    var markersOfType6: Array<Marker> = r.getMarkersOfType("ForcedMob");
                    while (true) {
                        if (var322 >= markersOfType6.length) {
                            break;
                        }
                        var m = markersOfType6[var322];
                        var322++;
                        if (m.mobId == "AxeStatue") {
                            axeStatueNb++;
                        }
                    }
                    (new en.inter.zdoor.TumulusAntichamberZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType, axeStatueNb)).init();
                }
            case CliffEnigma:
                var runes: Array<en.inter.zdoor.CliffRuneCombo> = [en.inter.zdoor.CliffRuneCombo.AB, en.inter.zdoor.CliffRuneCombo.BC, en.inter.zdoor.CliffRuneCombo.AC];
                var var352: Int = 0;
                var markersOfType7: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var352 >= markersOfType7.length) {
                        break;
                    }
                    var m = markersOfType7[var352];
                    var352++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    var rune: en.inter.zdoor.CliffRuneCombo = rseed.arraySplice((cast runes : Array<Dynamic>));
                    if (rune == null) {
                        break;
                    }
                    var linkId: Int = (rune == this.getCliffEnigmaAnswer() ? l.id : -1);
                    (new en.inter.zdoor.CliffEnigmaZDoor(this, pt.cx, pt.cy, l.map, linkId, this != this.game.subLevels[0], rune)).init();
                }
            case TrainingArena:
                var var375: Int = 0;
                var markersOfType8: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var375 >= markersOfType8.length) {
                        break;
                    }
                    var m = markersOfType8[var375];
                    var375++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.TrainingArenaZDoor(this, pt.cx, pt.cy, l.map, l.id)).init();
                }
            case PurpleTeleport:
                var var391: Int = 0;
                var markersOfType9: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var391 >= markersOfType9.length) {
                        break;
                    }
                    var m = markersOfType9[var391];
                    var391++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.PurpleTeleportZDoor(this, pt.cx, pt.cy, l.map, l.id)).init();
                }
            case BossRushTeleport:
                var var407: Int = 0;
                var markersOfType10: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (var407 >= markersOfType10.length) {
                        break;
                    }
                    var m = markersOfType10[var407];
                    var407++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.TeleportZDoor(this, pt.cx, pt.cy, l.map, l.id, false)).init();
                }
        }
    }

    public function attachSpecialEquipments(r: Room, rseed: Rand, cineTrans: cine.LevelTransition): Void {
        var rRType: String = r.rType;
        switch (rRType) {
            case "ATInterRoom": case "AncientTempleCells": case "AncientTempleSwitch":
            case "BankEntrance":
                var pt = r.getMarkerCenterByType("SpecialEquipment", null);
                (new en.inter.BankEntrance(this, pt.cx, pt.cy)).init();
                this.map.addPlatformOccupation(pt.cx, pt.cy, 3);
            case "BasicKeyDoor":        case "Boss":
                if (this.game.isScoring()) {
                    var c: Room = r;
                    var p: Room = r.parent;
                    while (p != null) {
                        if(p.children.length>1){for(l in p.links){
                                if (l.peer == c) {
                                    new en.deco.BossSign(this,p.x+l.cx,p.y+l.cy,l.dir).init();
                                    break;
                                }
                            }
                        }
                        c = p;
                        p = p.parent;
                    }
                }
            case "BossRushTreasure":
                if (this.game.isBossRush() && !this.game.bossRush.get_isCustomRoute()) {
                    var pt = r.getMarkerCenterByType("SpecialEquipment", null);
                    (new en.inter.BossRushChest(this, pt.cx, pt.cy)).init();
                    this.map.addPlatformOccupation(pt.cx, pt.cy, 3);
                }
            case "BuyableCellBonus","BuyableTreasure": case "CellTreasure":        case "Collector":
                if (this.game.user.br_numActivated() != 5) {
                    var pt = r.getMarkerCenterByType("SpecialEquipment", null);
                    (new en.deco.GodRay(this, pt.cx, pt.cy, 0.5, 0.2, 0.03, en.deco.Dust.Collector, 6962688)).init();
                }
            case "Combat": case "Corridor":        case "CursedTreasure":
                var pt = r.getMarkerCenterByType("SpecialEquipment", null);
                (new en.inter.CursedChest(this, pt.cx, pt.cy, null)).init();
                this.map.addPlatformOccupation(pt.cx, pt.cy, 3);
            case "EliteJail":        case "Entrance":
                var m = r.getMarker("SpecialEquipment", null);
                this.lastHeroCX = r.x+m.cx+(m.width>>1);
                this.lastHeroCY = r.y + m.cy + m.height - 1;
                if (this.game.isScoring()) {
                    (new en.inter.ScoringDoor(this, this.lastHeroCX, this.lastHeroCY)).init();
                } else {
                    if (this.game.isTraining() && r.rTemplate == "TrainingEntrance") {
                        (new en.inter.TrainingDoor(this, this.lastHeroCX, this.lastHeroCY)).init();
                    } else {
                        if (this.isSecret) {
                            var p1 = new en.inter.Portal(this, this.lastHeroCX, this.lastHeroCY, this.from.map, true);
                            p1.init();
                            p1.visible = true;
                        } else {
                            var e:en.inter.Exit = null;
                            var wx=if(m.dir>0){
                                var u=this.map.viewportRect.xMin-2;u<0?0:u;
                            } else {var u=this.map.viewportRect.xMax+2;var w=this.map.wid-1;w<u?w:u;};
                            var mCustomId: String = m.customId;
                            if (mCustomId == null) {
                                var mapId: String = this.map.id;
                                var var50: Null<Bool> = mapId == "Greenhouse";
                                if (var50 == null) {
                                    var50 = false;
                                }
                                var bgDoor: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var50);
                                bgDoor.init();
                                e = bgDoor;
                                e.close(1200,400);
                            } else {
                                switch (mCustomId) {
                                    case "billboard":
                                        var billboard2: en.inter.exit.Billboard = new en.inter.exit.Billboard(this, this.lastHeroCX, this.lastHeroCY, null, m.dir);
                                        billboard2.init();
                                        e = billboard2;
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(wx, this.lastHeroCX, null);
                                        }
                                    case "deathArena":
                                        this.delayer.addF(null, function():Void {new EnterDeathArena(this.game.hero);}, 0.1);
                                    case "dooku":
                                        var bossRushDookuBeast: Bool = this.game.isBossRush() && (this.game.bossRush.currentBossRushData.bossData : Data.BossRush_bosses).boss.id == "DookuBeast";
                                        var trainingDookuBeast: Bool = this.game.isTraining() && this.game.training.curBossKind == "DookuBeast";
                                        if(bossRushDookuBeast||trainingDookuBeast){
                                            this.delayer.addF(null, function() {
                                                for (dookuManager in (cast pr.Level.inlineL41(this.entitiesByClass, 23126) : Array<en.DookuManager>)) {
                                                    var dookuManagerCd: tool.Cooldown = dookuManager.cd;
                                                    var cdTime:Float=0.0;        var var22: Float = Math.ffloor(cdTime * 1000.0) / 1000.0;
                                                    var get2: tool.Cooldown.CdInst = dookuManagerCd.fastCheck.get(799014912);
                                                    if (!(get2 != null && var22 < get2.frames && false)) {
                                                        if (var22 <= 0.0 && get2 != null) {
                                                            if (get2 != null) {
                                                                dookuManagerCd.cdList.remove(get2);
                                                                get2.frames = 0.0;
                                                                dookuManagerCd.fastCheck.remove(get2.k);
                                                            }
                                                        } else {
                                                            if (get2 != null) {
                                                                get2.frames = var22;
                                                            } else {
                                                                var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(799014912, var22);
                                                                dookuManagerCd.fastCheck.set(799014912, cdInst);
                                                                dookuManagerCd.cdList.push(cdInst);
                                                            }
                                                        }
                                                    }}
                                            }, 1.0);
                                        }else{                                        if (cineTrans != null) {                                            cineTrans.entranceWalk(this.lastHeroCX, r.x + m.cx, null);                                        }}
                                    case "fall":
                                        this.delayer.addF(null, function() {
                                            var diveAttackData: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.getDiveAttackData();
                                            var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(this.game.hero, this.game, diveAttackData);
                                            diveSkill.prepare();
                                        }, 1.0);
                                    case "jumpDoor":
                                        var jumpDoor2: en.inter.exit.JumpDoor = new en.inter.exit.JumpDoor(this, this.lastHeroCX, this.lastHeroCY, null);
                                        jumpDoor2.init();
                                        e = jumpDoor2;
                                        if (cineTrans != null) {
                                            cineTrans.entranceJump(jumpDoor2.cx, jumpDoor2.cy, jumpDoor2);
                                        }
                                    case "lighthouseExitDoor":
                                        var var465: Null<Bool> = false;
                                        if (var465 == null) {
                                            var465 = false;
                                        }
                                        var lighthouseExitDoor2: en.inter.exit.LighthouseExitDoor = new en.inter.exit.LighthouseExitDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var465);
                                        lighthouseExitDoor2.init();
                                        e = lighthouseExitDoor2;
                                        e.close(1200,400);
                                    case "nothing":
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(wx, this.lastHeroCX, null);
                                        }
                                    case "richterMode":
                                        var mapId3: String = this.map.id;
                                        var var476: Null<Bool> = mapId3 == "Greenhouse";
                                        if (var476 == null) {
                                            var476 = false;
                                        }
                                        var bgDoor3: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var476);
                                        bgDoor3.init();
                                        e = bgDoor3;
                                        e.close(1200,400);
                                        this.delayer.addF(null, function():Void {new EnterRichterCastle(this.game.hero);}, 0.1);
                                    case "rockDoor":
                                        var var488: Null<Bool> = false;
                                        var var489: Null<Bool> = false;
                                        if (var489 == null) {
                                            var489 = true;
                                        }
                                        if (var488 == null) {
                                            var488 = false;
                                        }
                                        var rockDoor2: en.inter.exit.RockDoor = new en.inter.exit.RockDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var488, var489);
                                        rockDoor2.init();
                                        e = rockDoor2;
                                        e.close(1200,400);
                                    case "sideDoor":
                                        var sideDoor2: en.inter.exit.SideDoor = new en.inter.exit.SideDoor(this, this.lastHeroCX, this.lastHeroCY, null);
                                        sideDoor2.init();
                                        e = sideDoor2;
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(this.lastHeroCX - 1, this.lastHeroCX + 1, sideDoor2);
                                        }
                                    case "tower":
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(r.x + m.cx, this.lastHeroCX, null);
                                        }
                                    default:
                                        var mapId2: String = this.map.id;
                                        var var434: Null<Bool> = mapId2 == "Greenhouse";
                                        if (var434 == null) {
                                            var434 = false;
                                        }
                                        var bgDoor2: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var434);
                                        bgDoor2.init();
                                        e = bgDoor2;
                                        e.close(1200,400);
                                }
                            }
                            if (e != null) {
                                var var509: Int = (m.dir >= 0 ? 1 : -1);
                                if (e.onDirChange != null && e.dir != var509) {
                                    e.onDirChange(var509);
                                }
                                e.dir = var509;
                            }
                        }
                    }
                }
                var map2: LevelMap = this.map;
                var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=3;var meta:Null<Int>=null;var visual:Null<Int>=null;
                var fp=map2.infos.flagsProps;
                if (((if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true) || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && map2.infos.group != 3 && map2.infos.group != 1) && this.map.id != "Crypt") {
                    var var556: Null<Bool> = true;
                    if (var556 == null) {
                        var556 = false;
                    }
                    (new en.inter.DarknessRemover(this, this.lastHeroCX + 3, this.lastHeroCY, cast 5, var556)).init();
                }
            case "EntranceTeleport":
                var pt = r.getMarkerCenterByType("SpecialEquipment", null);
                (new en.inter.EntranceTeleporter(this, pt.cx, pt.cy)).init();
            case "Exit":
                var el: String = r.exitLevel;
                var m = r.getMarker("SpecialEquipment", null);
                if (!this.game.isScoring()) {
                    if (this.isSecret) {
                        var p1 = new en.inter.Portal(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, this.from.map, true);
                        p1.init();
                        p1.visible = true;
                    } else {
                        var e:en.inter.Exit = null;
                        var canFlip: Bool = true;
                        var mCustomId2: String = m.customId;
                        if (mCustomId2 == null) {
                            if (el != null) {
                                var bgDoor4: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                bgDoor4.init();
                                e = bgDoor4;
                                canFlip = false;
                            } else {
                                tool.log.LogUtils.logError("Trying to spawn BgDoor with no destLevel from room " + r.name, cast { fileName: "src/pr/Level.hx", lineNumber: 3937, className: "pr.Level", methodName: "attachSpecialEquipments" });
                            }
                        } else {
                            switch (mCustomId2) {
                                case "DookuCastleExit":
                                    var dookuCastleExit: en.inter.exit.DookuCastleExit = new en.inter.exit.DookuCastleExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    dookuCastleExit.init();
                                    e = dookuCastleExit;
                                case "billboard":
                                    var billboard3: en.inter.exit.Billboard = new en.inter.exit.Billboard(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, m.dir);
                                    billboard3.init();
                                    e = billboard3;
                                case "exitToDeath":
                                    (new en.inter.ExitToDeathTrigger(this, r.x + m.cx, r.y + m.cy, m.width, m.height, m.dir)).init();
                                case "exitToDooku":
                                    (new en.inter.ExitToDookuTrigger(this, r.x + m.cx, r.y + m.cy, m.width, m.height, m.dir)).init();
                                case "exitToQueen":
                                    (new en.inter.ExitToQueenTrigger(this, r.x + m.cx, r.y + m.cy, m.width, m.height, m.levelId)).init();
                                case "fallToNextLevel":
                                    if (m.levelId == null) {
                                        throw "There is no level specified for this fall exit";
                                    }
                                    (new en.inter.FallToLevelTrigger(this, r.x + m.cx, r.y + m.cy, m.width, m.height, m.levelId)).init();
                                case "fisherBarqueExit":
                                    var fisherBarqueExit2: en.inter.exit.FisherBarqueExit = new en.inter.exit.FisherBarqueExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    fisherBarqueExit2.init();
                                    e = fisherBarqueExit2;
                                case "jumpDoor":
                                    var jumpDoor3: en.inter.exit.JumpDoor = new en.inter.exit.JumpDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    jumpDoor3.init();
                                    e = jumpDoor3;
                                case "lighthouseExitDoor":
                                    var var827: Null<Bool> = true;
                                    if (var827 == null) {
                                        var827 = false;
                                    }
                                    var lighthouseExitDoor3: en.inter.exit.LighthouseExitDoor = new en.inter.exit.LighthouseExitDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, var827);
                                    lighthouseExitDoor3.init();
                                    e = lighthouseExitDoor3;
                                case "richterCastleExit":
                                    var richterCastleExit2: en.inter.exit.RichterCastleExit = new en.inter.exit.RichterCastleExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                    richterCastleExit2.init();
                                    e = richterCastleExit2;
                                case "rockDoor":
                                    var var863: Null<Bool> = true;
                                    if (var863 == null) {
                                        var863 = false;
                                    }
                                    var rockDoor3: en.inter.exit.RockDoor = new en.inter.exit.RockDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, var863, true);
                                    rockDoor3.init();
                                    e = rockDoor3;
                                case "rockDoorCultist":
                                    var rockDoorWithCultistStatues: en.inter.exit.RockDoorWithCultistStatues = new en.inter.exit.RockDoorWithCultistStatues(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                    rockDoorWithCultistStatues.init();
                                    e = rockDoorWithCultistStatues;
                                case "sideDoor":
                                    var sideDoor3: en.inter.exit.SideDoor = new en.inter.exit.SideDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    sideDoor3.init();
                                    e = sideDoor3;
                                case "tpStone":
                                    var teleportExit: en.inter.exit.TeleportExit = new en.inter.exit.TeleportExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, null, null);
                                    teleportExit.init();
                                    e = teleportExit;
                                default:
                                    if (el != null) {
                                        var bgDoor5: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                        bgDoor5.init();
                                        e = bgDoor5;
                                        canFlip = false;
                                    } else {
                                        tool.log.LogUtils.logError("Trying to spawn BgDoor with no destLevel from room " + r.name, cast { fileName: "src/pr/Level.hx", lineNumber: 3937, className: "pr.Level", methodName: "attachSpecialEquipments" });
                                    }
                            }
                        }
                        if (e != null) {
                            if (cast(r.genData.locked, Bool)) {
                                e.lock();
                            }
                            if (canFlip) {
                                var var934: Int = (m.dir >= 0 ? 1 : -1);
                                if (e.onDirChange != null && e.dir != var934) {
                                    e.onDirChange(var934);
                                }
                                e.dir = var934;
                            }
                            this.map.addPlatformOccupation(e.cx, e.cy, 5);
                        }
                    }
                }
            case "FlaskRoom":
                var m = r.getMarker("FlaskAlcove", null, false);
                if (m != null && (this.game.data.cgData == null || this.game.data.cgData.numBossCells == -1)) {
                    (new en.inter.SwitchBossRune(this, r.x + m.cx, r.y + m.cy)).init();
                }
                if(m!=null && {                var map3: LevelMap = this.map;var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=3;var meta:Null<Int>=null;var visual:Null<Int>=null; var fp=map3.infos.flagsProps;                (if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true) || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && map3.infos.group != 3 && map3.infos.group != 1;}){
                    var var1011: Null<Bool> = true;
                    if (var1011 == null) {
                        var1011 = false;
                    }
                    (new en.inter.DarknessRemover(this, r.x + m.cx - 13, r.y + m.cy, cast 20, var1011)).init();
                    var var1027: Null<Bool> = true;
                    if (var1027 == null) {
                        var1027 = false;
                    }
                    (new en.inter.DarknessRemover(this, r.x + m.cx + 13, r.y + m.cy, cast 20, var1027)).init();
                }
            case "GenericZDoor": case "HealPotion":        case "Healing":
                var p2 = r.getMarker("SpecialEquipment", null);
                (new en.inter.Fountain(this, r.x + p2.cx + (p2.width >> 1), r.y + p2.cy + p2.height - 1, r.genData.broken != null && cast(r.genData.broken, Bool))).init();
            case "ImmortalityShrine": case "BlueGate","BreakableGroundGate","LadderGate","TeleportGate","WallJumpGate":        case "Lore":
                this.configureLoreRoomSpecialEquipment(r);
            case "MetaBreakableGroundKey","MetaLadderKey","MetaTeleportKey","MetaWallJumpKey":        case "MultiTreasure":
                var rect: tool.CRect = r.getMarkerRect("SpecialEquipment", null);
                this.map.addPlatformOccupation(Std.int(rect.cx + rect.wid * 0.5), rect.cy + rect.hei - 1, 7);
            case "ScoreDoor": case "ScoringTreasure": case "Shop": case "ShopMimic": case "Blacksmith","SmallBlacksmith": case "Special": case "NoScrollsParent","SpecialPauseGameTime":        case "SubLevelTreasure":
                for(m in r.getMarkersOfType("SpecialEquipment")) {
                    if (m.customId == "treasure") {
                        new en.inter.TreasureChest(this,r.x+m.cx+(m.width>>1),r.y+m.cy+m.height-1,null).init();
                    }
                }
            case "SubTeleport":        case "Teleport":
                var markers: Array<Marker> = r.getMarkersOfType("SpecialEquipment");
                var gen:Null<Int>=10;var loot:Null<Int>=null;var gameplay:Null<Int>=null;var meta:Null<Int>=null;var visual:Null<Int>=null;
                var fp=this.map.infos.flagsProps;
                var var67=if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;
                if (!var67) {
                    markers = [rseed.arrayPick((cast markers : Array<Dynamic>))];
                }
                for(m in markers){var x=r.x+m.cx+(m.width>>1);var y=r.y+m.cy+m.height-1;
                    var teleport: en.inter.Teleport = new en.inter.Teleport(this, x, y);
                    teleport.init();
                    this.map.addPlatformOccupation(x, y, 3);
                }
            case "TimedDoor": case "TimedTreasure": case "Trap_1","Trap_2","Trap_3","Trap_Chall":        case "Treasure":
                var p2 = r.getMarker("SpecialEquipment", null);
                var var1177: Int = r.x + p2.cx + (p2.width >> 1);
                var var1184: Int = r.y + p2.cy + p2.height - 1;
                if (this.game.data._twitchMode && this.game.data.twitchChest && !p2.ignoreTwitch) {
                    (new en.inter.TwitchChest(this, var1177, var1184)).init();
                } else {
                    (new en.inter.TreasureChest(this, var1177, var1184, null)).init();
                }
                this.map.addPlatformOccupation(var1177, var1184, 3);
                if (this.isSecret) {
                    var dir = r.getEnter().cx > p2.cx+(p2.width>>1)?-1:1;
                    var portal: en.inter.Portal = new en.inter.Portal(this, var1177 + 10 * dir, var1184, this.from.map, true);
                    portal.init();
                    portal.visible = true;
                }
            case "TubeEntrance":
                var m = r.getMarker("TubeSpawn", null);
                if (!this.game.hero.awake) {
                    var bm: Marker = r.getMarker("UsableBody", "main");
                    var mainBody: en.UsableBody = new en.UsableBody(this, r.x + bm.cx, r.y + bm.cy, 1, this.game.user.heroSkin);
                    mainBody.init();
                    var flush: en.deco.HomunculusFlush = new en.deco.HomunculusFlush(this, r.x + m.cx, this.map.getCeilY(r.x + m.cx, r.y + m.cy, null, null) - 1);
                    flush.init();
                    var game2: pr.Game = this.game;
                    var var1241: Null<Int> = 0;
                    if (var1241 == null) {
                        var1241 = 16711680;
                    }
                    if (ui.Console.ME.flags.exists("noVignette")) {
                        var outlineColor2: h3d.Vector = game2.outlineColor;
                        var var1248: Null<Float> = cast 0;
                        if (var1248 == null) {
                            var1248 = 1.0;
                        }
                        var var1257: Int = Std.int(cast(var1248, Float) * 255.0) << 24 | 0;
                        outlineColor2.x = (var1257 >> 16 & 255) / 255.0;
                        outlineColor2.y = (var1257 >> 8 & 255) / 255.0;
                        outlineColor2.z = (var1257 & 255) / 255.0;
                        outlineColor2.w = (var1257 >>> 24) / 255.0;
                    } else {
                        var outlineColor3: h3d.Vector = game2.outlineColor;
                        var var1284: Null<Float> = 0.85;
                        if (var1284 == null) {
                            var1284 = 1.0;
                        }
                        var var1294: Int = Std.int(cast(var1284, Float) * 255.0) << 24 | cast(var1241, Int);
                        outlineColor3.x = (var1294 >> 16 & 255) / 255.0;
                        outlineColor3.y = (var1294 >> 8 & 255) / 255.0;
                        outlineColor3.z = (var1294 & 255) / 255.0;
                        outlineColor3.w = (var1294 >>> 24) / 255.0;
                    }
                    var hom: en.Homunculus = new en.Homunculus(this, r.x + m.cx, this.map.getCeilY(r.x + m.cx, r.y + m.cy, null, null), true, false, null);
                    hom.init();
                    new HomunculusAnal(hom, mainBody, false, this.game.user.heroSkin);
                    m = r.getMarker("PreviousMoney", null);
                    if (this.game.user.deathMoney > 0) {
                        (new en.inter.ItemDrop(this, r.x + m.cx, r.y + m.cy, tool.InventItem.fromItem("DeathMoney", null), true, false)).init();
                    }
                    if (this.game.user.deathCells > 0) {
                        (new en.inter.ItemDrop(this, r.x + m.cx + 2, r.y + m.cy, tool.InventItem.fromItem("DeathCells", null), true, false)).init();
                    }
                }
            case "TwitchDoor":    }
    }

    public function attachNpcs(r: Room): Void {
        for (n in r.npcs) {
            var knight: en.inter.npc.Knight;
            var e: en.inter.Npc;
            switch ((n : NpcId)) {
                case Knight:
                    knight = new en.inter.npc.Knight(this, r);
                    knight.init();
                    e = knight;
                case Scribe:
                    e = new en.inter.npc.Scribe(this, r);
                    e.init();
                case Collector:
                    e = new en.inter.npc.Collector(this, r);
                    e.init();
                case Docker:
                    e = new en.inter.npc.Docker(this, r);
                    e.init();
                case PlagueDoctor:
                    e = new en.inter.npc.PlagueDoctor(this, r);
                    e.init();
                case SewerCreature:
                    e = new en.inter.npc.SewerCreature(this, r);
                    e.init();
                case CryptDemon:
                    e = new en.inter.npc.CryptDemon(this, r);
                    e.init();
                case Sign:
                    e = null;
                case Berserk:
                    e = null;
                case ScoringGuy:
                    e = new en.inter.npc.ScoringGuy(this, r);
                    e.init();
                case InternMerchant:
                    e = new en.inter.npc.InternMerchant(this, r);
                    e.init();
                case Blacksmith:
                    e = new en.inter.npc.Blacksmith(this, r);
                    e.init();
                case PerkMaster:
                    e = new en.inter.npc.PerkMaster(this, r);
                    e.init();
                case SmallBlacksmith:
                    e = new en.inter.npc.SmallBlacksmith(this, r);
                    e.init();
                case ChallengeGuy:
                    e = new en.inter.npc.ChallengeGuy(this, r);
                    e.init();
                case Tailor:
                    e = new en.inter.npc.Tailor(this, r);
                    e.init();
                case GlitchedKnight:
                    e = new en.inter.npc.GlitchedKnight(this, r);
                    e.init();
                case TickPriest:
                    e = new en.inter.npc.TickPriest(this, r);
                    e.init();
                case CollectorIntern:
                    e = new en.inter.npc.CollectorIntern(this, r);
                    e.init();
                case TrainingKnight:
                    e = new en.inter.npc.TrainingKnight(this, r, false);
                    e.init();
                case TrainingKnightBoss:
                    e = new en.inter.npc.TrainingKnightBoss(this, r);
                    e.init();
                case AspectMaster:
                    e = new en.inter.npc.AspectMaster(this, r);
                    e.init();
                case Fisherfish:
                    e = new en.inter.npc.Fisherfish(this, r);
                    e.init();
                case Banker:
                    e = new en.inter.npc.Banker(this, r);
                    e.init();
                case PiggyBankKid:
                    e = new en.inter.npc.PiggyBankKid(this, r);
                    e.init();
                case GuillainLibrarian:
                    e = new en.inter.npc.GuillainLibrarian(this, r);
                    e.init();
                case GuillainMimic:
                    e = new en.inter.npc.GuillainMimic(this, r);
                    e.init();
                case GuillainHidden:
                    e = new en.inter.npc.GuillainHidden(this, r);
                    e.init();
                case SoulKnightBug:
                    e = new en.inter.npc.SoulKnightBug(this, r);
                    e.init();
                case BossRushNPC:
                    e = new en.inter.npc.BossRushNPC(this, r);
                    e.init();
                case Architect:
                    e = new en.inter.npc.Architect(this, r);
                    e.init();
                case SlayTheSpireNeow:
                    e = new en.inter.npc.SlayTheSpireNeow(this, r);
                    e.init();
                case AlucardNpc:
                    e = new en.inter.npc.AlucardNpc(this, r);
                    e.init();
                case RichterNpc:
                    e = new en.inter.npc.RichterNpc(this, r);
                    e.init();
                case CollectorShanoa:
                    e = new en.inter.npc.CollectorShanoa(this, r);
                    e.init();
                case Maria:
                    e = new en.inter.npc.Maria(this, r);
                    e.init();
                case TailorDaughter:
                    e = new en.inter.npc.TailorDaughter(this, r);
                    e.init();
            }
            if (e != null) {
                this.map.addPlatformOccupation(e.cx, e.cy, 5);
            }
        }
    }

    public function adjustLavaBounds(): Void {
        var var1: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }> = ([] : Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>);
        for (var11 in (cast pr.Level.inlineL41(this.entitiesByClass, 5471) : Array<en.ltrap.Lava>)) {
            var1.push({ e: var11, rect: new tool.CRect(var11.cx, var11.cy, var11.cwid, var11.chei) });
        }
        var lavaRects: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }> = var1;
        en.ltrap.Lava.adjustLavaBounds(this.map, lavaRects);
        for (l in lavaRects) {
            l.e.finalizeBounds(l.rect.cx, l.rect.cy, l.rect.wid, l.rect.hei);
        }
    }

    public function attachFreeDarknessRemovers(r: Room, rseed: Rand): Void {
        var map2: LevelMap = this.map;
        var var8: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = map2.infos.flagsProps;
        var var14: Bool;
        if (null != null) {
            var14 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var14 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var8 != null) {
                    var14 = infosFlagsProps.gameplayFlags & 1 << cast(var8, Int) != 0;
                } else {
                    if (null != null) {
                        var14 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var14 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (!var14 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || map2.infos.group == 3 || map2.infos.group == 1) || r.rType != "Combat" && r.rType != "Trap_1" && r.rType != "Trap_2" && r.rType != "Trap_3") {
            return;
        }
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var pt: tool.CPoint;
        for (pf in this.map.getRoomPlatforms(r.id, true)) {
            var var107: Int = pf.wid - pf.occupiedCount;
            if ((var107 < 0 ? 0 : var107) >= 2 && pf.wid >= 3) {
                for (pt in pf.getFreePoints()) {
                    pts.push(pt);
                }
            }
        }
        var n: Int;
        if (r.rType == "Combat") {
            var var123: Float = Math.sqrt(r.wid * r.hei) / 13.0;
            if (var123 >= 0.0) {
                n = Std.int(var123);
            } else {
                var var125: Int = Std.int(var123);
                n = (var123 == var125 ? var125 : var125 - 1);
            }
        } else {
            n = 1;
        }
        var placeds: Array<Entity> = ([] : Array<Entity>);
        var i: Int = 0;
        while (i < n) {
            i++;
            var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
            dh.score(function(element1) {
                element1;
                var var153: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var153;
                return ((Std.int(var153) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            });
            for (e in placeds) {
                dh.remove(function(element2) {
                    var var187: Float = e.cx + e.xr;
                    var var195: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var var199: Float = element2.cx + 0.5;
                    var var202: Float = element2.cy + 0.5;
                    return Math.sqrt((var187 - var199) * (var187 - var199) + (var195 - var202) * (var195 - var202)) <= 14.0;
                });
                dh.score(function(element3) {
                    var var235: Float = e.cx + e.xr;
                    var var243: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var var247: Float = element3.cx + 0.5;
                    var var251: Float = element3.cy + 0.5;
                    return -Math.sqrt((var235 - var247) * (var235 - var247) + (var243 - var251) * (var243 - var251));
                });
            }
            pt = dh.getBest();
            if (pt != null) {
                var e1: en.inter.DarknessRemover = new en.inter.DarknessRemover(this, pt.cx, pt.cy, null, false);
                e1.init();
                placeds.push(e1);
                this.map.addPlatformOccupation(pt.cx, pt.cy, null);
            }
        }
    }

    public function getReverbPreset(kind: Int): hxd.snd.effect.ReverbPreset {
        switch (kind) {
            case 0:
                return hxd.snd.effect.ReverbPreset.GENERIC;
            case 1:
                return hxd.snd.effect.ReverbPreset.PADDEDCELL;
            case 2:
                return hxd.snd.effect.ReverbPreset.ROOM;
            case 3:
                return hxd.snd.effect.ReverbPreset.BATHROOM;
            case 4:
                return hxd.snd.effect.ReverbPreset.LIVINGROOM;
            case 5:
                return hxd.snd.effect.ReverbPreset.STONEROOM;
            case 6:
                return hxd.snd.effect.ReverbPreset.AUDITORIUM;
            case 7:
                return hxd.snd.effect.ReverbPreset.CONCERTHALL;
            case 8:
                return hxd.snd.effect.ReverbPreset.CAVE;
            case 9:
                return hxd.snd.effect.ReverbPreset.ARENA;
            case 10:
                return hxd.snd.effect.ReverbPreset.HANGAR;
            case 11:
                return hxd.snd.effect.ReverbPreset.CARPETEDHALLWAY;
            case 12:
                return hxd.snd.effect.ReverbPreset.HALLWAY;
            case 13:
                return hxd.snd.effect.ReverbPreset.STONECORRIDOR;
            case 14:
                return hxd.snd.effect.ReverbPreset.ALLEY;
            case 15:
                return hxd.snd.effect.ReverbPreset.FOREST;
            case 16:
                return hxd.snd.effect.ReverbPreset.CITY;
            case 17:
                return hxd.snd.effect.ReverbPreset.MOUNTAINS;
            case 18:
                return hxd.snd.effect.ReverbPreset.QUARRY;
            case 19:
                return hxd.snd.effect.ReverbPreset.PLAIN;
            case 20:
                return hxd.snd.effect.ReverbPreset.PARKINGLOT;
            case 21:
                return hxd.snd.effect.ReverbPreset.SEWERPIPE;
            case 22:
                return hxd.snd.effect.ReverbPreset.UNDERWATER;
            case 23:
                return hxd.snd.effect.ReverbPreset.DRUGGED;
            case 24:
                return hxd.snd.effect.ReverbPreset.DIZZY;
            case 25:
                return hxd.snd.effect.ReverbPreset.PSYCHOTIC;
            case 26:
                return hxd.snd.effect.ReverbPreset.CASTLE_SMALLROOM;
            case 27:
                return hxd.snd.effect.ReverbPreset.CASTLE_SHORTPASSAGE;
            case 28:
                return hxd.snd.effect.ReverbPreset.CASTLE_MEDIUMROOM;
            case 29:
                return hxd.snd.effect.ReverbPreset.CASTLE_LARGEROOM;
            case 30:
                return hxd.snd.effect.ReverbPreset.CASTLE_LONGPASSAGE;
            case 31:
                return hxd.snd.effect.ReverbPreset.CASTLE_HALL;
            case 32:
                return hxd.snd.effect.ReverbPreset.CASTLE_CUPBOARD;
            case 33:
                return hxd.snd.effect.ReverbPreset.CASTLE_COURTYARD;
            case 34:
                return hxd.snd.effect.ReverbPreset.CASTLE_ALCOVE;
            case 35:
                return hxd.snd.effect.ReverbPreset.FACTORY_SMALLROOM;
            case 36:
                return hxd.snd.effect.ReverbPreset.FACTORY_SHORTPASSAGE;
            case 37:
                return hxd.snd.effect.ReverbPreset.FACTORY_MEDIUMROOM;
            case 38:
                return hxd.snd.effect.ReverbPreset.FACTORY_LARGEROOM;
            case 39:
                return hxd.snd.effect.ReverbPreset.FACTORY_LONGPASSAGE;
            case 40:
                return hxd.snd.effect.ReverbPreset.FACTORY_HALL;
            case 41:
                return hxd.snd.effect.ReverbPreset.FACTORY_CUPBOARD;
            case 42:
                return hxd.snd.effect.ReverbPreset.FACTORY_COURTYARD;
            case 43:
                return hxd.snd.effect.ReverbPreset.FACTORY_ALCOVE;
            case 44:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_SMALLROOM;
            case 45:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_SHORTPASSAGE;
            case 46:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_MEDIUMROOM;
            case 47:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_LARGEROOM;
            case 48:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_LONGPASSAGE;
            case 49:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_HALL;
            case 50:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_CUPBOARD;
            case 51:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_COURTYARD;
            case 52:
                return hxd.snd.effect.ReverbPreset.ICEPALACE_ALCOVE;
            case 53:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_SMALLROOM;
            case 54:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_SHORTPASSAGE;
            case 55:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_MEDIUMROOM;
            case 56:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_LARGEROOM;
            case 57:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_LONGPASSAGE;
            case 58:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_HALL;
            case 59:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_CUPBOARD;
            case 60:
                return hxd.snd.effect.ReverbPreset.SPACESTATION_ALCOVE;
            case 61:
                return hxd.snd.effect.ReverbPreset.WOODEN_SMALLROOM;
            case 62:
                return hxd.snd.effect.ReverbPreset.WOODEN_SHORTPASSAGE;
            case 63:
                return hxd.snd.effect.ReverbPreset.WOODEN_MEDIUMROOM;
            case 64:
                return hxd.snd.effect.ReverbPreset.WOODEN_LARGEROOM;
            case 65:
                return hxd.snd.effect.ReverbPreset.WOODEN_LONGPASSAGE;
            case 66:
                return hxd.snd.effect.ReverbPreset.WOODEN_HALL;
            case 67:
                return hxd.snd.effect.ReverbPreset.WOODEN_CUPBOARD;
            case 68:
                return hxd.snd.effect.ReverbPreset.WOODEN_COURTYARD;
            case 69:
                return hxd.snd.effect.ReverbPreset.WOODEN_ALCOVE;
            case 70:
                return hxd.snd.effect.ReverbPreset.SPORT_EMPTYSTADIUM;
            case 71:
                return hxd.snd.effect.ReverbPreset.SPORT_SQUASHCOURT;
            case 72:
                return hxd.snd.effect.ReverbPreset.SPORT_SMALLSWIMMINGPOOL;
            case 73:
                return hxd.snd.effect.ReverbPreset.SPORT_LARGESWIMMINGPOOL;
            case 74:
                return hxd.snd.effect.ReverbPreset.SPORT_GYMNASIUM;
            case 75:
                return hxd.snd.effect.ReverbPreset.SPORT_FULLSTADIUM;
            case 76:
                return hxd.snd.effect.ReverbPreset.SPORT_STADIUMTANNOY;
            case 77:
                return hxd.snd.effect.ReverbPreset.PREFAB_WORKSHOP;
            case 78:
                return hxd.snd.effect.ReverbPreset.PREFAB_SCHOOLROOM;
            case 79:
                return hxd.snd.effect.ReverbPreset.PREFAB_PRACTISEROOM;
            case 80:
                return hxd.snd.effect.ReverbPreset.PREFAB_OUTHOUSE;
            case 81:
                return hxd.snd.effect.ReverbPreset.PREFAB_CARAVAN;
            case 82:
                return hxd.snd.effect.ReverbPreset.DOME_TOMB;
            case 83:
                return hxd.snd.effect.ReverbPreset.PIPE_SMALL;
            case 84:
                return hxd.snd.effect.ReverbPreset.DOME_SAINTPAULS;
            case 85:
                return hxd.snd.effect.ReverbPreset.PIPE_LONGTHIN;
            case 86:
                return hxd.snd.effect.ReverbPreset.PIPE_LARGE;
            case 87:
                return hxd.snd.effect.ReverbPreset.PIPE_RESONANT;
            case 88:
                return hxd.snd.effect.ReverbPreset.OUTDOORS_BACKYARD;
            case 89:
                return hxd.snd.effect.ReverbPreset.OUTDOORS_ROLLINGPLAINS;
            case 90:
                return hxd.snd.effect.ReverbPreset.OUTDOORS_DEEPCANYON;
            case 91:
                return hxd.snd.effect.ReverbPreset.OUTDOORS_CREEK;
            case 92:
                return hxd.snd.effect.ReverbPreset.OUTDOORS_VALLEY;
            case 93:
                return hxd.snd.effect.ReverbPreset.MOOD_HEAVEN;
            case 94:
                return hxd.snd.effect.ReverbPreset.MOOD_HELL;
            case 95:
                return hxd.snd.effect.ReverbPreset.MOOD_MEMORY;
            case 96:
                return hxd.snd.effect.ReverbPreset.DRIVING_COMMENTATOR;
            case 97:
                return hxd.snd.effect.ReverbPreset.DRIVING_PITGARAGE;
            case 98:
                return hxd.snd.effect.ReverbPreset.DRIVING_INCAR_RACER;
            case 99:
                return hxd.snd.effect.ReverbPreset.DRIVING_INCAR_SPORTS;
            case 100:
                return hxd.snd.effect.ReverbPreset.DRIVING_INCAR_LUXURY;
            case 101:
                return hxd.snd.effect.ReverbPreset.DRIVING_FULLGRANDSTAND;
            case 102:
                return hxd.snd.effect.ReverbPreset.DRIVING_EMPTYGRANDSTAND;
            case 103:
                return hxd.snd.effect.ReverbPreset.DRIVING_TUNNEL;
            case 104:
                return hxd.snd.effect.ReverbPreset.CITY_STREETS;
            case 105:
                return hxd.snd.effect.ReverbPreset.CITY_SUBWAY;
            case 106:
                return hxd.snd.effect.ReverbPreset.CITY_MUSEUM;
            case 107:
                return hxd.snd.effect.ReverbPreset.CITY_LIBRARY;
            case 108:
                return hxd.snd.effect.ReverbPreset.CITY_UNDERPASS;
            case 109:
                return hxd.snd.effect.ReverbPreset.CITY_ABANDONED;
            case 110:
                return hxd.snd.effect.ReverbPreset.DUSTYROOM;
            case 111:
                return hxd.snd.effect.ReverbPreset.CHAPEL;
            case 112:
                return hxd.snd.effect.ReverbPreset.SMALLWATERROOM;
            default:
                return null;
        }
    }

    public function getCLID(): Int {
        return pr.Level.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.map);
        __ctx.addKnownRef(this.game);
        __ctx.addKnownRef(this.teamHero);
        __ctx.addKnownRef(this.teamMob);
        __ctx.addKnownRef(this.teamProp);
        __ctx.addKnownRef(this.boss);
        var nbTotalMobs2: Int = this.nbTotalMobs;
        if (nbTotalMobs2 >= 0 && nbTotalMobs2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = nbTotalMobs2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), nbTotalMobs2);
            @:privateAccess out4.pos += 4;
        }
        var nbMobsLeft2: Int = this.nbMobsLeft;
        if (nbMobsLeft2 >= 0 && nbMobsLeft2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = nbMobsLeft2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), nbMobsLeft2);
            @:privateAccess out7.pos += 4;
        }
        var savedEntities2: Array<Entity> = cast this.savedEntities;
        if (savedEntities2 == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var var110: Int = savedEntities2.length + 1;
            if (var110 >= 0 && var110 < 128) {
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out9.b);
                var pos7: Int;
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = var110;
            } else {
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out10.b);
                var pos8: Int;
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 128;
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), var110);
                @:privateAccess out11.pos += 4;
            }
            for (var16 in savedEntities2) {
                __ctx.addKnownRef(var16);
            }
        }
        var nbTeleportOpened2: Int = this.nbTeleportOpened;
        if (nbTeleportOpened2 >= 0 && nbTeleportOpened2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = nbTeleportOpened2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out13.b);
            var pos10: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos10 + 1;
            b10[pos10] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), nbTeleportOpened2);
            @:privateAccess out14.pos += 4;
        }
        var loreManagers2: Array<LoreManager> = cast this.loreManagers;
        if (loreManagers2 == null) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = 0;
        } else {
            var var188: Int = loreManagers2.length + 1;
            if (var188 >= 0 && var188 < 128) {
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out16.b);
                var pos12: Int;
                pos12 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos12 + 1;
                b12[pos12] = var188;
            } else {
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out17.b);
                var pos13: Int;
                pos13 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos13 + 1;
                b13[pos13] = 128;
                var out18: haxe.io.BytesBuffer;
                out18 = __ctx.out;
                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                    (@:privateAccess out18.__expand(0));
                }
                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var188);
                @:privateAccess out18.pos += 4;
            }
            for (var19 in loreManagers2) {
                __ctx.addKnownRef(var19);
            }
        }
        var areaAffects2: Array<tool.LevelAreaAffect> = cast this.areaAffects;
        if (areaAffects2 == null) {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out19.b);
            var pos14: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos14 + 1;
            b14[pos14] = 0;
        } else {
            var var237: Int = areaAffects2.length + 1;
            if (var237 >= 0 && var237 < 128) {
                var out20: haxe.io.BytesBuffer;
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                var b15: hl.Bytes;
                b15 = (@:privateAccess out20.b);
                var pos15: Int;
                pos15 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos15 + 1;
                b15[pos15] = var237;
            } else {
                var out21: haxe.io.BytesBuffer;
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                var b16: hl.Bytes;
                b16 = (@:privateAccess out21.b);
                var pos16: Int;
                pos16 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos16 + 1;
                b16[pos16] = 128;
                var out22: haxe.io.BytesBuffer;
                out22 = __ctx.out;
                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                    (@:privateAccess out22.__expand(0));
                }
                (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var237);
                @:privateAccess out22.pos += 4;
            }
            for (var20 in areaAffects2) {
                __ctx.addKnownRef(var20);
            }
        }
        __ctx.addKnownRef(this.from);
        var lastHeroCX2: Int = this.lastHeroCX;
        if (lastHeroCX2 >= 0 && lastHeroCX2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out23.b);
            var pos17: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos17 + 1;
            b17[pos17] = lastHeroCX2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out24.b);
            var pos18: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos18 + 1;
            b18[pos18] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), lastHeroCX2);
            @:privateAccess out25.pos += 4;
        }
        var lastHeroCY2: Int = this.lastHeroCY;
        if (lastHeroCY2 >= 0 && lastHeroCY2 < 128) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out26.b);
            var pos19: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos19 + 1;
            b19[pos19] = lastHeroCY2;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out27.b);
            var pos20: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos20 + 1;
            b20[pos20] = 128;
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), lastHeroCY2);
            @:privateAccess out28.pos += 4;
        }
        var powers2: Array<Power> = cast this.powers;
        if (powers2 == null) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out29.b);
            var pos21: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos21 + 1;
            b21[pos21] = 0;
        } else {
            var var349: Int = powers2.length + 1;
            if (var349 >= 0 && var349 < 128) {
                var out30: haxe.io.BytesBuffer;
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out30.b);
                var pos22: Int;
                pos22 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos22 + 1;
                b22[pos22] = var349;
            } else {
                var out31: haxe.io.BytesBuffer;
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                var b23: hl.Bytes;
                b23 = (@:privateAccess out31.b);
                var pos23: Int;
                pos23 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos23 + 1;
                b23[pos23] = 128;
                var out32: haxe.io.BytesBuffer;
                out32 = __ctx.out;
                if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                    (@:privateAccess out32.__expand(0));
                }
                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), var349);
                @:privateAccess out32.pos += 4;
            }
            for (var22 in powers2) {
                __ctx.addKnownRef(var22);
            }
        }
        var newLoots2: Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }> = cast this.newLoots;
        if (newLoots2 == null) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out33.b);
            var pos24: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos24 + 1;
            b24[pos24] = 0;
        } else {
            var var398: Int = newLoots2.length + 1;
            if (var398 >= 0 && var398 < 128) {
                var out34: haxe.io.BytesBuffer;
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                var b25: hl.Bytes;
                b25 = (@:privateAccess out34.b);
                var pos25: Int;
                pos25 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos25 + 1;
                b25[pos25] = var398;
            } else {
                var out35: haxe.io.BytesBuffer;
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                var b26: hl.Bytes;
                b26 = (@:privateAccess out35.b);
                var pos26: Int;
                pos26 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos26 + 1;
                b26[pos26] = 128;
                var out36: haxe.io.BytesBuffer;
                out36 = __ctx.out;
                if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                    (@:privateAccess out36.__expand(0));
                }
                (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), var398);
                @:privateAccess out36.pos += 4;
            }
            for (var23 in newLoots2) {
                if (var23 == null) {
                    var out37: haxe.io.BytesBuffer;
                    out37 = __ctx.out;
                    if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                        (@:privateAccess out37.__expand(0));
                    }
                    var b27: hl.Bytes;
                    b27 = (@:privateAccess out37.b);
                    var pos27: Int;
                    pos27 = (@:privateAccess out37.pos);
                    @:privateAccess out37.pos = pos27 + 1;
                    b27[pos27] = 0;
                } else {
                    var var443: Int;
                    var443 = 0;
                    if (var23.k != null) {
                        var443 = var443 | 1;
                    }
                    var var447: Int;
                    var447 = var443 + 1;
                    if (var443 + 1 >= 0 && var443 + 1 < 128) {
                        var out38: haxe.io.BytesBuffer;
                        out38 = __ctx.out;
                        if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                            (@:privateAccess out38.__expand(0));
                        }
                        var b28: hl.Bytes;
                        b28 = (@:privateAccess out38.b);
                        var pos28: Int;
                        pos28 = (@:privateAccess out38.pos);
                        @:privateAccess out38.pos = pos28 + 1;
                        b28[pos28] = var447;
                    } else {
                        var out39: haxe.io.BytesBuffer;
                        out39 = __ctx.out;
                        if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                            (@:privateAccess out39.__expand(0));
                        }
                        var b29: hl.Bytes;
                        b29 = (@:privateAccess out39.b);
                        var pos29: Int;
                        pos29 = (@:privateAccess out39.pos);
                        @:privateAccess out39.pos = pos29 + 1;
                        b29[pos29] = 128;
                        var out40: haxe.io.BytesBuffer;
                        out40 = __ctx.out;
                        if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                            (@:privateAccess out40.__expand(0));
                        }
                        (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), var447);
                        @:privateAccess out40.pos += 4;
                    }
                    var cx2: Int;
                    cx2 = var23.cx;
                    if (cx2 >= 0 && cx2 < 128) {
                        var out41: haxe.io.BytesBuffer;
                        out41 = __ctx.out;
                        if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                            (@:privateAccess out41.__expand(0));
                        }
                        var b30: hl.Bytes;
                        b30 = (@:privateAccess out41.b);
                        var pos30: Int;
                        pos30 = (@:privateAccess out41.pos);
                        @:privateAccess out41.pos = pos30 + 1;
                        b30[pos30] = cx2;
                    } else {
                        var out42: haxe.io.BytesBuffer;
                        out42 = __ctx.out;
                        if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                            (@:privateAccess out42.__expand(0));
                        }
                        var b31: hl.Bytes;
                        b31 = (@:privateAccess out42.b);
                        var pos31: Int;
                        pos31 = (@:privateAccess out42.pos);
                        @:privateAccess out42.pos = pos31 + 1;
                        b31[pos31] = 128;
                        var out43: haxe.io.BytesBuffer;
                        out43 = __ctx.out;
                        if ((@:privateAccess out43.size) < (@:privateAccess out43.pos) + 4) {
                            (@:privateAccess out43.__expand(0));
                        }
                        (@:privateAccess out43.b).setI32((@:privateAccess out43.pos), cx2);
                        @:privateAccess out43.pos += 4;
                    }
                    var cy2: Int;
                    cy2 = var23.cy;
                    if (cy2 >= 0 && cy2 < 128) {
                        var out44: haxe.io.BytesBuffer;
                        out44 = __ctx.out;
                        if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                            (@:privateAccess out44.__expand(0));
                        }
                        var b32: hl.Bytes;
                        b32 = (@:privateAccess out44.b);
                        var pos32: Int;
                        pos32 = (@:privateAccess out44.pos);
                        @:privateAccess out44.pos = pos32 + 1;
                        b32[pos32] = cy2;
                    } else {
                        var out45: haxe.io.BytesBuffer;
                        out45 = __ctx.out;
                        if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                            (@:privateAccess out45.__expand(0));
                        }
                        var b33: hl.Bytes;
                        b33 = (@:privateAccess out45.b);
                        var pos33: Int;
                        pos33 = (@:privateAccess out45.pos);
                        @:privateAccess out45.pos = pos33 + 1;
                        b33[pos33] = 128;
                        var out46: haxe.io.BytesBuffer;
                        out46 = __ctx.out;
                        if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                            (@:privateAccess out46.__expand(0));
                        }
                        (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), cy2);
                        @:privateAccess out46.pos += 4;
                    }
                    if (var443 & 1 != 0) {
                        hxbit.enumSer.Macros.LootType.doSerialize(__ctx, var23.k);
                    }
                    var t2: Float;
                    t2 = var23.t;
                    var out47: haxe.io.BytesBuffer;
                    out47 = __ctx.out;
                    if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                        (@:privateAccess out47.__expand(0));
                    }
                    if ((@:privateAccess out47.pos) & 3 == 0) {
                        (@:privateAccess out47.b).setF32((@:privateAccess out47.pos), t2);
                    } else {
                        var bytesAlignBuffer: hl.Bytes;
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, t2);
                        ((@:privateAccess out47.b)).blit((@:privateAccess out47.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out47.pos += 4;
                }
            }
        }
        var mapFow2: haxe.io.Bytes = this.mapFow;
        if (mapFow2 == null) {
            var out48: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            var b34: hl.Bytes = (@:privateAccess out48.b);
            var pos34: Int = (@:privateAccess out48.pos);
            @:privateAccess out48.pos = pos34 + 1;
            b34[pos34] = 0;
        } else {
            var var576: Int = mapFow2.length + 1;
            if (var576 >= 0 && var576 < 128) {
                var out49: haxe.io.BytesBuffer;
                out49 = __ctx.out;
                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                    (@:privateAccess out49.__expand(0));
                }
                var b35: hl.Bytes;
                b35 = (@:privateAccess out49.b);
                var pos35: Int;
                pos35 = (@:privateAccess out49.pos);
                @:privateAccess out49.pos = pos35 + 1;
                b35[pos35] = var576;
            } else {
                var out50: haxe.io.BytesBuffer;
                out50 = __ctx.out;
                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                    (@:privateAccess out50.__expand(0));
                }
                var b36: hl.Bytes;
                b36 = (@:privateAccess out50.b);
                var pos36: Int;
                pos36 = (@:privateAccess out50.pos);
                @:privateAccess out50.pos = pos36 + 1;
                b36[pos36] = 128;
                var out51: haxe.io.BytesBuffer;
                out51 = __ctx.out;
                if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                    (@:privateAccess out51.__expand(0));
                }
                (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), var576);
                @:privateAccess out51.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess mapFow2.b), 0, mapFow2.length));
        }
        __ctx.addKnownRef(this.slm);
        var var612: Int = (this.isSecret ? 1 : 0);
        var out52: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
            (@:privateAccess out52.__expand(0));
        }
        var b37: hl.Bytes = (@:privateAccess out52.b);
        var pos37: Int = (@:privateAccess out52.pos);
        @:privateAccess out52.pos = pos37 + 1;
        b37[pos37] = var612;
        var var622: Int = (this.activated ? 1 : 0);
        var out53: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
            (@:privateAccess out53.__expand(0));
        }
        var b38: hl.Bytes = (@:privateAccess out53.b);
        var pos38: Int = (@:privateAccess out53.pos);
        @:privateAccess out53.pos = pos38 + 1;
        b38[pos38] = var622;
        __ctx.addKnownRef(this.atManager);
        __ctx.addKnownRef(this.viewport);
        var localViewportLimits2: Array<tool.CRect> = cast this.localViewportLimits;
        if (localViewportLimits2 == null) {
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out54.b);
            var pos39: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos39 + 1;
            b39[pos39] = 0;
        } else {
            var var645: Int = localViewportLimits2.length + 1;
            if (var645 >= 0 && var645 < 128) {
                var out55: haxe.io.BytesBuffer;
                out55 = __ctx.out;
                if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                    (@:privateAccess out55.__expand(0));
                }
                var b40: hl.Bytes;
                b40 = (@:privateAccess out55.b);
                var pos40: Int;
                pos40 = (@:privateAccess out55.pos);
                @:privateAccess out55.pos = pos40 + 1;
                b40[pos40] = var645;
            } else {
                var out56: haxe.io.BytesBuffer;
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                var b41: hl.Bytes;
                b41 = (@:privateAccess out56.b);
                var pos41: Int;
                pos41 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos41 + 1;
                b41[pos41] = 128;
                var out57: haxe.io.BytesBuffer;
                out57 = __ctx.out;
                if ((@:privateAccess out57.size) < (@:privateAccess out57.pos) + 4) {
                    (@:privateAccess out57.__expand(0));
                }
                (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), var645);
                @:privateAccess out57.pos += 4;
            }
            for (var35 in localViewportLimits2) {
                __ctx.addKnownRef(var35);
            }
        }
        var var683: Int = (this.isSubLevel ? 1 : 0);
        var out58: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
            (@:privateAccess out58.__expand(0));
        }
        var b42: hl.Bytes = (@:privateAccess out58.b);
        var pos42: Int = (@:privateAccess out58.pos);
        @:privateAccess out58.pos = pos42 + 1;
        b42[pos42] = var683;
        var var693: Int = (this.isCursed ? 1 : 0);
        var out59: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
            (@:privateAccess out59.__expand(0));
        }
        var b43: hl.Bytes = (@:privateAccess out59.b);
        var pos43: Int = (@:privateAccess out59.pos);
        @:privateAccess out59.pos = pos43 + 1;
        b43[pos43] = var693;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("map");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.LevelMap"));
        schema.fieldsNames.push("game");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Game"));
        schema.fieldsNames.push("teamHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Team"));
        schema.fieldsNames.push("teamMob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Team"));
        schema.fieldsNames.push("teamProp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Team"));
        schema.fieldsNames.push("boss");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Boss"));
        schema.fieldsNames.push("nbTotalMobs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("nbMobsLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("savedEntities");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.fieldsNames.push("nbTeleportOpened");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("loreManagers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.LoreManager") : Dynamic)));
        schema.fieldsNames.push("areaAffects");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("tool.LevelAreaAffect") : Dynamic)));
        schema.fieldsNames.push("from");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.fieldsNames.push("lastHeroCX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lastHeroCY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("powers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("Power") : Dynamic)));
        schema.fieldsNames.push("newLoots");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj([{ name: "cx", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "cy", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "k", opt: false, type: hxbit.PropTypeDesc.PEnum("LootType") }, { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat }]) : Dynamic)));
        schema.fieldsNames.push("mapFow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBytes);
        schema.fieldsNames.push("slm");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.ChallengeManager"));
        schema.fieldsNames.push("isSecret");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("atManager");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.AncientTempleManager"));
        schema.fieldsNames.push("viewport");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Viewport"));
        schema.fieldsNames.push("localViewportLimits");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.CRect") : Dynamic)));
        schema.fieldsNames.push("isSubLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isCursed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(pr.Level.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.nbTeleportOpened = 0;
        this.needMapFow = false;
        this.localViewportLimits = ([] : Array<tool.CRect>);
        this.viewportDebug = false;
        this.isSubLevel = false;
        this.currentCirColEntitiesCount = 0;
        this.currentCollisionData = { hasCollision: false, combinedSquareDistance: 0.0, combinedRadius: 0.0, distX: 0.0, distY: 0.0 };
        this.freezeIdCooldown = 0;
        this.newViewportRect = null;
        this.isCursed = false;
        this.isBlur = false;
        this.listCurrentQuadElements = ([] : Array<Entity>);
        this.debugPath = null;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.map = (cast __ctx.getRef(LevelMap, LevelMap.__clid) : LevelMap);
        this.game = (cast __ctx.getRef(pr.Game, pr.Game.__clid) : pr.Game);
        this.teamHero = (cast __ctx.getRef(tool.Team, tool.Team.__clid) : tool.Team);
        this.teamMob = (cast __ctx.getRef(tool.Team, tool.Team.__clid) : tool.Team);
        this.teamProp = (cast __ctx.getRef(tool.Team, tool.Team.__clid) : tool.Team);
        this.boss = (cast __ctx.getRef(en.mob.Boss, en.mob.Boss.__clid) : en.mob.Boss);
        var v1: Int = __ctx.input.get(__ctx.inPos++);
        if (v1 == 128) {
            v1 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbTotalMobs = v1;
        var v2: Int = __ctx.input.get(__ctx.inPos++);
        if (v2 == 128) {
            v2 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbMobsLeft = v2;
        var n3: Int = __ctx.input.get(__ctx.inPos++);
        if (n3 == 128) {
            n3 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len3: Int = n3;
        this.savedEntities = if (n3 == 0) null else {
            len3--;
            var a3: Array<Entity> = ([] : Array<Entity>);
            for (i in 0...len3) {
                var e3: Entity = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                a3[i] = e3;
            }
            a3;
        };
        var v4: Int = __ctx.input.get(__ctx.inPos++);
        if (v4 == 128) {
            v4 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbTeleportOpened = v4;
        var n5: Int = __ctx.input.get(__ctx.inPos++);
        if (n5 == 128) {
            n5 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len5: Int = n5;
        this.loreManagers = if (n5 == 0) null else {
            len5--;
            var a5: Array<LoreManager> = ([] : Array<LoreManager>);
            for (i in 0...len5) {
                var e5: LoreManager = (cast __ctx.getRef(LoreManager, LoreManager.__clid) : LoreManager);
                a5[i] = e5;
            }
            a5;
        };
        var n6: Int = __ctx.input.get(__ctx.inPos++);
        if (n6 == 128) {
            n6 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len6: Int = n6;
        this.areaAffects = if (n6 == 0) null else {
            len6--;
            var a6: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
            if (len6 > 0) {
                a6[len6 - 1] = cast null;
            }
            var arr6: Array<tool.LevelAreaAffect> = a6;
            for (i in 0...len6) {
                var e6: tool.LevelAreaAffect = (cast __ctx.getRef(tool.LevelAreaAffect, tool.LevelAreaAffect.__clid) : tool.LevelAreaAffect);
                arr6[i] = e6;
            }
            arr6;
        };
        this.from = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var v7: Int = __ctx.input.get(__ctx.inPos++);
        if (v7 == 128) {
            v7 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastHeroCX = v7;
        var v8: Int = __ctx.input.get(__ctx.inPos++);
        if (v8 == 128) {
            v8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastHeroCY = v8;
        var n9: Int = __ctx.input.get(__ctx.inPos++);
        if (n9 == 128) {
            n9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len9: Int = n9;
        this.powers = if (n9 == 0) null else {
            len9--;
            var a9: Array<Power> = ([] : Array<Power>);
            for (i in 0...len9) {
                var e9: Power = (cast __ctx.getRef(Power, Power.__clid) : Power);
                a9[i] = e9;
            }
            a9;
        };
        var n10: Int = __ctx.input.get(__ctx.inPos++);
        if (n10 == 128) {
            n10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len10: Int = n10;
        this.newLoots = if (n10 == 0) null else {
            len10--;
            var a10: Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }> = ([] : Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }>);
            for (i in 0...len10) {
                var n11: Int = __ctx.input.get(__ctx.inPos++);
                if (n11 == 128) {
                    n11 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var bits: Int = n11;
                var e11: { var cx: Int; var cy: Int; var k: LootType; var t: Float; } = if (n11 == 0) null else {
                    bits--;
                    var k: LootType = null;
                    var cx: Int = __ctx.input.get(__ctx.inPos++);
                    if (cx == 128) {
                        cx = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    var cy: Int = __ctx.input.get(__ctx.inPos++);
                    if (cy == 128) {
                        cy = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    if (bits & 1 != 0) {
                        k = hxbit.enumSer.Macros.LootType.doUnserialize(__ctx);
                    }
                    var t: Float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    { cx: cx, cy: cy, k: k, t: t };
                };
                a10[i] = e11;
            }
            a10;
        };
        var n12: Int = __ctx.input.get(__ctx.inPos++);
        if (n12 == 128) {
            n12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len12: Int = n12;
        this.mapFow = if (n12 == 0) null else {
            len12--;
            var bytes: haxe.io.Bytes = __ctx.input.sub(__ctx.inPos, len12);
            __ctx.inPos += len12;
            bytes;
        };
        this.slm = (cast __ctx.getRef(pr.ChallengeManager, pr.ChallengeManager.__clid) : pr.ChallengeManager);
        this.isSecret = __ctx.input.get(__ctx.inPos++) != 0;
        this.activated = __ctx.input.get(__ctx.inPos++) != 0;
        this.atManager = (cast __ctx.getRef(pr.AncientTempleManager, pr.AncientTempleManager.__clid) : pr.AncientTempleManager);
        this.viewport = (cast __ctx.getRef(Viewport, Viewport.__clid) : Viewport);
        var n13: Int = __ctx.input.get(__ctx.inPos++);
        if (n13 == 128) {
            n13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var len13: Int = n13;
        this.localViewportLimits = if (n13 == 0) null else {
            len13--;
            var a13: Array<tool.CRect> = ([] : Array<tool.CRect>);
            for (i in 0...len13) {
                var e13: tool.CRect = (cast __ctx.getRef(tool.CRect, tool.CRect.__clid) : tool.CRect);
                a13[i] = e13;
            }
            a13;
        };
        this.isSubLevel = __ctx.input.get(__ctx.inPos++) != 0;
        this.isCursed = __ctx.input.get(__ctx.inPos++) != 0;
    }



    public static inline function inlineL41(v0: haxe.ds.IntMap<Dynamic>, v1: Int): Dynamic {
        return v0.get(v1);
    }



}
