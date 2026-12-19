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
        var var96: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var96;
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
        var var16: Bool = false;
        this.activated = false;
        this.loreManagers = ([] : Array<LoreManager>);
        Boot.tryRender();
        var var132: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
        var132[511] = cast null;
        this.areaAffects = var132;
        var areaAffectsLength: Int = this.areaAffects.length;
        for (i in 0...areaAffectsLength) {
            var areaAffects2: Array<tool.LevelAreaAffect>;
            areaAffects2 = cast this.areaAffects;
            var levelAreaAffect: tool.LevelAreaAffect;
            levelAreaAffect = new tool.LevelAreaAffect(this);
            areaAffects2[i] = levelAreaAffect;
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
                var lDisp2: LevelDisp;
                lDisp2 = this.lDisp;
                var disp: AncientTemple = (Std.is(lDisp2, AncientTemple) ? (cast lDisp2 : AncientTemple) : null);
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
                var var196: Array<Room>;
                var196 = ([] : Array<Room>);
                for (var42 in map.rooms) {
                    if (var42.rType == "Combat") {
                        var196.push(var42);
                    }
                }
                var allRooms: Array<Room>;
                allRooms = var196;
                n = 4;
                var bellId: Int;
                bellId = 0;
                while (n > 0) {
                    if (allRooms.length <= 0) {
                        break;
                    }
                    r = rseed.arraySplice((cast allRooms : Array<Dynamic>));
                    var pts: Array<tool.CPoint>;
                    pts = ([] : Array<tool.CPoint>);
                    var var213: Int;
                    var213 = r.x + r.wid;
                    for (cx in r.x...var213) {
                        var var214: Int;
                        var214 = r.y + r.hei;
                        for (cy in r.y...var214) {
                            var var52: Bool = (!(map.hasColl(cx, cy)) ? map.hasColl(cx, cy - 1) : false);
                            var var261: Bool = (var52 ? !(map.hasColl(cx - 1, cy)) : false);
                            var var280: Bool = (var261 ? !(map.hasColl(cx + 1, cy)) : false);
                            var var299: Bool = (var280 ? !(map.hasColl(cx - 2, cy)) : false);
                            var var318: Bool = (var299 ? !(map.hasColl(cx + 2, cy)) : false);
                            if (var318 && map.getGroundY(cx, cy) - cy >= 5 && map.getGroundY(cx - 1, cy) - cy >= 5 && map.getGroundY(cx + 1, cy) - cy >= 5) {
                                var var366: Bool;
                                if (cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei) {
                                    if (map.collisions[cx + cy * map.wid] & 16 == 0) {
                                        var366 = !(cx - 1 >= 0 && cx - 1 < map.wid && cy >= 0 && cy < map.hei && map.collisions[cx - 1 + cy * map.wid] & 16 != 0);
                                    } else {
                                        var366 = false;
                                    }
                                } else {
                                    var366 = !(cx - 1 >= 0 && cx - 1 < map.wid && cy >= 0 && cy < map.hei && map.collisions[cx - 1 + cy * map.wid] & 16 != 0);
                                }
                                var var385: Bool = (var366 ? !(cx + 1 >= 0 && cx + 1 < map.wid && cy >= 0 && cy < map.hei && map.collisions[cx + 1 + cy * map.wid] & 16 != 0) : false);
                                if (var385) {
                                    pts.push(new tool.CPoint(cx, cy));
                                }
                            }
                        }
                    }
                    var dh: tool.DecisionHelper;
                    dh = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                    var dhElementsCount: Int;
                    dhElementsCount = dh.elementsCount;
                    for (var390 in 0...dhElementsCount) {
                        if (!dh.all[var390].out) {
                            var var396: tool.DecisionHelper.DecisionElement;
                            var396 = dh.all[var390];
                            dh.all[var390].item;
                            var var408: Float;
                            var408 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = var408;
                            var396.score += ((Std.int(var408) & 1073741823) : Int) % 10007 / 10007.0;
                        }
                    }
                    var dhElementsCount2: Int;
                    dhElementsCount2 = dh.elementsCount;
                    for (var419 in 0...dhElementsCount2) {
                        if (!dh.all[var419].out) {
                            var var427: tool.DecisionHelper.DecisionElement;
                            var427 = dh.all[var419];
                            var score2: Float;
                            score2 = var427.score;
                            var item2: tool.CPoint;
                            item2 = dh.all[var419].item;
                            var var444: Float;
                            if (map.getGroundY(item2.cx, item2.cy) - item2.cy > 8) {
                                var444 = -5.0;
                            } else {
                                if (map.getGroundY(item2.cx, item2.cy) - item2.cy >= 7) {
                                    var444 = 5.0;
                                } else {
                                    var444 = (map.getGroundY(item2.cx, item2.cy) - item2.cy <= 5 ? -5.0 : 0.0);
                                }
                            }
                            var427.score = score2 + var444;
                        }
                    }
                    for (e in (cast pr.Level.inlineL41(this.entitiesByClass, 55333) : Array<en.inter.BigBell>)) {
                        var dhElementsCount3: Int;
                        dhElementsCount3 = dh.elementsCount;
                        for (var468 in 0...dhElementsCount3) {
                            if (!dh.all[var468].out) {
                                var var475: tool.DecisionHelper.DecisionElement;
                                var475 = dh.all[var468];
                                var score3: Float;
                                score3 = var475.score;
                                var item3: tool.CPoint;
                                item3 = dh.all[var468].item;
                                var eCx: Null<Float>;
                                eCx = (e.cx : Float);
                                var eCy: Null<Float>;
                                eCy = (e.cy : Float);
                                var var501: Float;
                                if (null != null) {
                                    var cx2: Float;
                                    cx2 = item3.cx;
                                    var cy3: Float;
                                    cy3 = item3.cy;
                                    var cx3: Float;
                                    cx3 = null.cx;
                                    var cy2: Float;
                                    cy2 = null.cy;
                                    var501 = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                                } else {
                                    var cx4: Float;
                                    cx4 = item3.cx;
                                    var cy4: Float;
                                    cy4 = item3.cy;
                                    var var506: Float;
                                    var506 = cast(eCx, Float);
                                    var var507: Float;
                                    var507 = cast(eCy, Float);
                                    var501 = Math.sqrt((cx4 - var506) * (cx4 - var506) + (cy4 - var507) * (cy4 - var507));
                                }
                                var475.score = score3 + (var501 >= 1600.0 ? 10.0 : 0.0);
                            }
                        }
                    }
                    var pt: tool.CPoint;
                    pt = dh.getBest();
                    if (pt != null) {
                        var bigBell: en.inter.BigBell;
                        bigBell = new en.inter.BigBell(this, pt.cx, pt.cy + 3, bellId);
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
                var var555: Int;
                var555 = Std.int(var544 - 0.5);
                n = (var555 < var544 ? var555 + 1 : var555);
            } else {
                n = 0;
            }
        }
        var splice2: Array<{ var m: Marker; var r: Room; }> = trapSpots.splice(0, n);
        trapSpots = splice2;
        for (s in trapSpots) {
            var var570: Int;
            var570 = s.r.x + s.m.cx;
            cy = s.r.y + s.m.cy;
            var infosProps: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; };
            infosProps = map.infos.props;
            var levelSpecificTrap2: Null<Int>;
            levelSpecificTrap2 = infosProps.levelSpecificTrap;
            var levelSpecificTrap3: Int;
            levelSpecificTrap3 = cast(infosProps.levelSpecificTrap, Int);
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
        for (skill in (cast (cast Data.hero.byId.get("Beheaded") : { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; }).skills : Array<{ var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }>)) {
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
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.map.platforms : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var20 in 0...dhElementsCount) {
                if (!dh.all[var20].out) {
                    dh.all[var20].item;
                    var var57: tool.DecisionHelper.DecisionElement;
                    var57 = dh.all[var20];
                    var57.score += Std.random(4);
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var64 in 0...dhElementsCount2) {
                if (!dh.all[var64].out) {
                    if ((dh.all[var64].item : Platform).wid < 4) {
                        dh.all[var64].out = true;
                    }
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var88 in 0...dhElementsCount3) {
                var var125: Bool;
                if (!dh.all[var88].out) {
                    var item2: Platform;
                    item2 = dh.all[var88].item;
                    var map2: LevelMap;
                    map2 = this.map;
                    var var112: Int;
                    var112 = Std.int(item2.left + item2.wid * 0.5) + item2.walkY * map2.wid;
                    var var32: Bool;
                    if (var112 >= map2.fastSpots.length) {
                        var32 = false;
                    } else {
                        var var33: SpotFlags;
                        var33 = map2.fastSpots[var112];
                        var spotK: Int = 29;
                        if (var33 != null && (spotK > 31 ? var33.high : var33.low) & 1 << spotK != 0) { var32 = true; } else { var32 = false; }
                    }
                    var125 = !var32;
                } else {
                    var125 = false;
                }
                if (var125) {
                    dh.all[var88].out = true;
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var135 in 0...dhElementsCount4) {
                var var156: Bool;
                if (!dh.all[var135].out) {
                    var item3: Platform;
                    item3 = dh.all[var135].item;
                    var156 = !(item3.isInRoomGroup(86) || item3.isInRoomGroup(87) || item3.isInRoomGroup(88));
                } else {
                    var156 = false;
                }
                if (var156) {
                    dh.all[var135].out = true;
                }
            }
            var i: Int = 0;
            while (i < 10) {
                i++;
                var platform: Platform;
                platform = dh.getBest();
                if (platform == null) {
                    break;
                }
                this.attachDeadCultistToPlatform(platform);
                var dhElementsCount5: Int;
                dhElementsCount5 = dh.elementsCount;
                for (var167 in 0...dhElementsCount5) {
                    if (!dh.all[var167].out) {
                        if (dh.all[var167].item == platform) {
                            dh.all[var167].out = true;
                        }
                    }
                }
            }
        }
    }

    public function attachDeadCultistToPlatform(platform: Platform): Void {
        var cx: Int;
        var cy: Int;
        var dir: Int = 1;
        var deadCultistID: Int = 1;
        var map2: LevelMap = this.map;
        var var39: Int = platform.left - 1;
        var platformWalkY: Int = platform.walkY;
        var var68: Bool;
        if (map2.hasColl(var39, platformWalkY)) {
            var map3: LevelMap = this.map;
            var var58: Int = platform.left - 1 + platform.walkY * map3.wid;
            var var21: Bool;
            if (var58 >= map3.fastSpots.length) {
                var21 = false;
            } else {
                var var22: SpotFlags;
                var22 = map3.fastSpots[var58];
                var spotK2: Int = 4;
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
            var map5: LevelMap = this.map;
            var var75: Int = platform.left + platform.wid;
            var platformWalkY2: Int = platform.walkY;
            var var114: Bool;
            if (map5.hasColl(var75, platformWalkY2)) {
                var map4: LevelMap;
                map4 = this.map;
                var var99: Int;
                var99 = platform.left + platform.wid + platform.walkY * map4.wid;
                var var102: Bool;
                if (var99 >= map4.fastSpots.length) {
                    var102 = false;
                } else {
                    var var105: SpotFlags;
                    var105 = map4.fastSpots[var99];
                    var spotK3: Int = 4;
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
                var var133: Int;
                var133 = platform.left + platform.wid - 1;
                for (x in platform.left + 1...var133) {
                    var125.push(x);
                }
                var dh: tool.DecisionHelper;
                dh = new tool.DecisionHelper((cast var125 : Array<Dynamic>));
                var dhElementsCount: Int;
                dhElementsCount = dh.elementsCount;
                for (var137 in 0...dhElementsCount) {
                    var var155: Bool;
                    if (!dh.all[var137].out) {
                        var map6: LevelMap;
                        map6 = this.map;
                        var var152: Int;
                        var152 = cast(dh.all[var137].item, Int) + platform.collY * map6.wid;
                        if (var152 >= map6.fastSpots.length) {
                            var155 = false;
                        } else {
                            var var158: SpotFlags;
                            var158 = map6.fastSpots[var152];
                            var spotK4: Int = 22;
                            if (var158 != null && (spotK4 > 31 ? var158.high : var158.low) & 1 << spotK4 != 0) { var155 = true; } else { var155 = false; }
                        }
                    } else {
                        var155 = false;
                    }
                    if (var155) {
                        dh.all[var137].out = true;
                    }
                }
                var dhElementsCount2: Int;
                dhElementsCount2 = dh.elementsCount;
                for (var175 in 0...dhElementsCount2) {
                    var var197: Bool;
                    if (!dh.all[var175].out) {
                        var map7: LevelMap;
                        map7 = this.map;
                        var var194: Int;
                        var194 = cast(dh.all[var175].item, Int) + platform.collY * map7.wid;
                        if (var194 >= map7.fastSpots.length) {
                            var197 = false;
                        } else {
                            var var200: SpotFlags;
                            var200 = map7.fastSpots[var194];
                            var spotK5: Int = 23;
                            if (var200 != null && (spotK5 > 31 ? var200.high : var200.low) & 1 << spotK5 != 0) { var197 = true; } else { var197 = false; }
                        }
                    } else {
                        var197 = false;
                    }
                    if (var197) {
                        dh.all[var175].out = true;
                    }
                }
                var dhElementsCount3: Int;
                dhElementsCount3 = dh.elementsCount;
                for (var217 in 0...dhElementsCount3) {
                    if (!dh.all[var217].out) {
                        cast(dh.all[var217].item, Int);
                        var var233: tool.DecisionHelper.DecisionElement;
                        var233 = dh.all[var217];
                        var233.score += Std.random(4);
                    }
                }
                cx = cast(dh.getBest(), Int);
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
            var var27: String = split[0];
            var ang: Float;
            var var56: Float;
            var var64: Float;
            switch (var27) {
                case "down":
                    ang = Math.PI * 0.5;
                case "left":
                    if (room.flags.value & 4 != 0) {
                        var56 = 0.0;
                    } else {
                        var56 = Math.PI;
                    }
                    ang = var56;
                case "right":
                    if (room.flags.value & 4 != 0) {
                        var64 = Math.PI;
                    } else {
                        var64 = 0.0;
                    }
                    ang = var64;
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
                    var cx: Int;
                    cx = m.cx + r.x;
                    var cy: Int;
                    cy = m.cy + r.y;
                    var var23: Int = (m.customId != null ? cast(Std.parseInt(m.customId), Int) : 0);
                    (new en.inter.door.MoneyDoor(this, cx, cy, var23)).init();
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
            if (var17.rType != "Combat" && var17.rType != "Corridor" && var17.rType != "Teleport" && var17.rType != "LadderGate" && var17.rType != "TeleportGate" && var17.rType != "Treasure" && var17.rType != "CursedTreasure" && var17.rType != "CellTreasure") {
                continue;
            }
            var10.push(var17);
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
                var map2: LevelMap;
                map2 = this.map;
                var var93: Int;
                var93 = pf.left + pf.walkY * map2.wid;
                var var25: Bool;
                if (var93 >= map2.fastSpots.length) {
                    var25 = false;
                } else {
                    var var26: SpotFlags;
                    var26 = map2.fastSpots[var93];
                    var spotK6: Int = 26;
                    if (var26 != null && (spotK6 > 31 ? var26.high : var26.low) & 1 << spotK6 != 0) { var25 = true; } else { var25 = false; }
                }
                if (var25) {
                    continue;
                }
                var xs: Array<Int>;
                xs = pf.listFreeXs(null, null, function(spotCX: Int, spotCY: Int): Bool {
        var arg0Map: LevelMap = this.map;
        var var15: Int = (spotCX >= 0 && spotCX < arg0Map.wid && spotCY >= 0 && spotCY < arg0Map.hei ? arg0Map.decoGrid[spotCX + spotCY * arg0Map.wid] : 0);
        return var15 & 2 == 0;
    });
                var var107: Float;
                var107 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var107;
                if (((Std.int(var107) & 1073741823) : Int) % 100 >= 60 && xs.length > 0) {
                    var var118: Int;
                    var118 = pf.wid - pf.occupiedCount;
                    var var122: Float;
                    var122 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var122;
                    var var129: Int;
                    var129 = ((Std.int(var122) & 1073741823) : Int) % ((var118 < 0 ? 0 : var118) : Int) + 1;
                    var n: Int;
                    n = (var129 > 8 ? 8 : var129);
                    var i: Int;
                    i = 0;
                    while (i < n) {
                        i++;
                        (new en.inter.BreakableProp(this, cast(rseed.arrayPick((cast xs : Array<Dynamic>)), Int), pf.walkY, 0)).init();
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
        var var37: Null<Int> = 0;
        var ldatFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = ldat.flagsProps;
        var var40: Bool;
        if (null != null) {
            var40 = ldatFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var40 = ldatFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var40 = ldatFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var40 = ldatFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var40 = var37 == null || ldatFlagsProps.visualFlags & 1 << cast(var37, Int) != 0;
                    }
                }
            }
        }
        this.scroller = new LightedLayers(this, var40);
        this.scroller.backgroundColor = Std.int(255.0) << 24 | 11265535;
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
            case "AncientTemple":
                var66 = new AncientTemple(this, this.map, biome);
            case "Astrolab":
                var66 = new Astrolab(this, this.map);
            case "Bank":
                var66 = new Bank(this, this.map);
            case "BeholderPit":
                var66 = new BeholderPit(this, this.map, biome);
            case "BossRushZone":
                var66 = new BossRushZone(this, this.map);
            case "Bridge":
                var66 = new Bridge(this, this.map);
            case "BridgeBoatDock":
                var66 = new Docks(this, this.map);
            case "Castle":
                var66 = new Castle(this, this.map, biome);
            case "CastleAlchemy":
                var66 = new CastleAlchemy(this, this.map, biome);
            case "CastleTorture":
                var66 = new CastleTorture(this, this.map, biome);
            case "CastleVegan":
                var66 = new CastleVegan(this, this.map, biome);
            case "Cavern":
                var66 = new Cavern(this, this.map, biome);
            case "Cemetery", "CemeteryInt":
                var66 = new Cemetery(this, this.map, biome);
            case "Cliff":
                var66 = new Cliff(this, this.map, biome, "Cliff_outside");
            case "ClockTower":
                var66 = new ClockTower(this, this.map, biome);
            case "Crypt":
                var66 = new Crypt(this, this.map);
            case "DeathArena":
                var66 = new DeathArena(this, this.map);
            case "Distillery":
                var66 = new Distillery(this, this.map);
            case "DookuArena":
                var66 = new DookuArena(this, this.map, biome, "DookuBeastArena");
            case "DookuCastle":
                var66 = new DookuCastle(this, this.map);
            case "GardenerStage":
                var66 = new GardenerStage(this, this.map, biome, "Gardener_outside");
            case "Giant":
                var66 = new Cavern(this, this.map, biome);
            case "Greenhouse":
                var66 = new Greenhouse(this, this.map, biome, "Greenhouse_underground");
            case "LighthouseBottom":
                var66 = new Lighthouse(this, this.map, biome, "LighthouseTop");
            case "LighthouseTop":
                var66 = new Lighthouse(this, this.map, biome, "LighthouseTop");
            case "Observatory":
                var66 = new Observatory(this, this.map);
            case "Ossuary":
                var66 = new Ossuary(this, this.map);
            case "PhotoRoom":
                var66 = new PhotoRoom(this, this.map, null);
            case "PrisonCorrupt":
                var66 = new Prison(this, this.map, biome);
            case "PrisonCourtyard":
                var66 = new PrisonCourtyard(this, this.map, biome);
            case "PrisonCourtyard2":
                var66 = new PrisonCourtyard(this, this.map, biome);
            case "PrisonDepths":
                var66 = new Prison(this, this.map, biome);
            case "PrisonHub":
                var66 = new Prison(this, this.map, biome);
            case "PrisonRoof":
                var66 = new PrisonRoof(this, this.map);
            case "PrisonRoofCorrupt":
                var66 = new PrisonRoof(this, this.map);
            case "PrisonStart":
                var66 = new Prison(this, this.map, biome);
            case "PurpleGarden":
                var66 = new PurpleGarden(this, this.map);
            case "QueenArena":
                var66 = new QueenArena(this, this.map, biome);
            case "RichterCastle":
                var66 = new RichterCastle(this, this.map);
            case "SecretRooms":
                var66 = new SecretRooms(this, this.map);
            case "Sewer":
                var66 = new Sewer(this, this.map);
            case "SewerOld":
                var66 = new Sewer(this, this.map, true);
            case "Shipwreck", "Shipwreck_underground":
                var66 = new Shipwreck(this, this.map, biome, "Shipwreck_underground");
            case "SkinningBiome":
                var66 = new Prison(this, this.map, biome);
            case "StiltVillage", "StiltVillageInt":
                var66 = new StiltVillage(this, this.map);
            case "Swamp":
                var66 = new Swamp(this, this.map);
            case "SwampHeart":
                var66 = new SwampHeart(this, this.map);
            case "Template":
                var66 = new Template(this, this.map);
            case "Throne":
                var66 = new Throne(this, this.map);
            case "TopClockTower":
                var66 = new TopClockTower(this, this.map, biome);
            case "Tumulus", "TumulusInt":
                var66 = new Tumulus(this, this.map, biome);
            default:
                throw "no disp specified for this biome " + biome;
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
        if (null != null) {
            var932 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var932 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var932 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var932 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var932 = var146 == null || infosFlagsProps.visualFlags & 1 << cast(var146, Int) != 0;
                    }
                }
            }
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
                        case "bats":
                            var988 = m1.width / 10.0;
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
                        case "crow":
                            var1065 = m1.width / 10.0;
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
                        default:
                            continue;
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
        var var10: Int = Std.int(fx / 24.0);
        var var13: Int = Std.int(fy / 24.0);
        var var14: Int = Std.int(tx / 24.0);
        var var15: Int = Std.int(ty / 24.0);
        var var16: Int = var15 - var13;
        var var17: Int = var14 - var10;
        var var18: Int = (var16 < 0 ? -var16 : var16);
        var var38: Int = (var17 < 0 ? -var17 : var17);
        var var19: Bool = var18 > var38;
        if (var18 > var38) {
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
            var var27: Int = var14 + 1;
            for (var51 in var10...var27) {
                this.addTickAreaAffectS(var24, var51 + -1, a, aDurationS, aValue);
                this.addTickAreaAffectS(var24, var51, a, aDurationS, aValue);
                this.addTickAreaAffectS(var24, var51 + 1, a, aDurationS, aValue);
                var var29: Int;
                var29 = var50 - var46;
                var50 = var29;
                if (var29 < 0) {
                    var24 += var25;
                    var50 += var43;
                }
            }
        } else {
            var var59: Int = var14 + 1;
            for (var60 in var10...var59) {
                this.addTickAreaAffectS(var60, var24 + -1, a, aDurationS, aValue);
                this.addTickAreaAffectS(var60, var24, a, aDurationS, aValue);
                this.addTickAreaAffectS(var60, var24 + 1, a, aDurationS, aValue);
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
        if (cx < 0 || cx >= this.map.wid || cy < 0 || cy >= this.map.hei) {
            return;
        }
        var cur: tool.LevelAreaAffect = (cx >= 0 && cx < this.map.wid && cy >= 0 && cy < this.map.hei ? this.fastAoeAccess[cx + cy * this.map.wid] : null);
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
        var var33: String;
        var var32: String;
        var var109: String;
        var drop: en.inter.ItemDrop;
        var var218: String;
        var var26: Int;
        var iKind2: tool.InventItemKind;
        var var289: Int;
        var var21: Array<en.inter.HiddenTrigger>;
        var ht: en.inter.HiddenTrigger;
        var roomAt: Room;
        var marker: Marker;
        var var321: Int;
        var markers2: Array<Marker>;
        var m: Marker;
        var mCx: Int;
        var roomAt2: Room;
        var x2: Int;
        var mcx: Int;
        var mCy: Int;
        var roomAt3: Room;
        var y2: Int;
        var mcy: Int;
        var startsWith2: Bool;
        var unlockId: String;
        var storyCounters: haxe.ds.StringMap<Int>;
        var var347: Array<en.inter.door.LockedDoor>;
        var var348: Int;
        var var53: Array<en.inter.door.LockedDoor>;
        var var65: en.inter.door.LockedDoor;
        var doors: Array<en.inter.door.LockedDoor>;
        var var357: Int;
        var door: en.inter.door.LockedDoor;
        var var364: Int;
        var var368: Array<en.inter.TreasureChest>;
        var e: en.inter.TreasureChest;
        var var374: Int;
        var var376: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var387: Int;
        var var392: Int;
        var i1: Int;
        var var399: Int;
        var var403: Int;
        var var405: Int;
        var var409: Array<en.inter.CursedChest>;
        var e1: en.inter.CursedChest;
        var var416: Int;
        var var418: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var var431: Int;
        var var437: Int;
        var item: tool.InventItem;
        var var442: Int;
        var var446: Array<en.inter.TwitchChest>;
        var e2: en.inter.TwitchChest;
        var var453: Int;
        var var455: LevelMap;
        var e2Cx: Int;
        var e2Cy: Int;
        var var468: Int;
        var var473: Int;
        var var481: Int;
        var var485: Array<en.inter.CellShrine>;
        var e3: en.inter.CellShrine;
        var var492: Int;
        var var494: LevelMap;
        var e3Cx: Int;
        var e3Cy: Int;
        var var506: Int;
        var quarterUpsBC3: Int = this.map.infos.quarterUpsBC3;
        var var83: Bool;
        if (pr.Game.ME != null) {
            var var79: pr.Game = pr.Game.ME;
            var83 = var79.bonusQuarterScrollLevels != null && cast(var79.bonusQuarterScrollLevels.get(this.map.infos.id), Bool);
        } else {
            var83 = false;
        }
        if (var83) {
            quarterUpsBC3++;
        }
        for (r in this.map.rooms) {
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                var cy: Int;
                var cx: Int;
                var i: tool.InventItem;
                var cx1: Int;
                var iKind: tool.InventItemKind;
                switch ((kind : RoomLoot)) {
                    case GoldNugget(enumParam413, enumParam412, v):
                        cy = enumParam412;
                        cx = enumParam413;
                        (new en.inter.GoldNugget(this, enumParam413, enumParam412, v)).init();
                    case FreeItem(enumParam416, enumParam415, enumParam414, onAltar):
                        i = enumParam414;
                        cy = enumParam415;
                        cx1 = enumParam416;
                        iKind = i.kind;
                        switch (iKind) {
                            case Weapon(var91):
                                var33 = var91;
                                var32 = var91;
                            case Active(var92):
                                var33 = var92;
                                var32 = var92;
                            case Talisman(var93):
                                var33 = var93;
                                var32 = var93;
                            case BagItem(var94):
                                var33 = var94;
                                var32 = var94;
                            case __D_Passive:
                                var32 = null;
                            case Consumable(var96):
                                var33 = var96;
                                var32 = var96;
                            case PreciousLoot(var97):
                                var33 = var97;
                                var32 = var97;
                            case Meta(var98):
                                var33 = var98;
                                var32 = var98;
                            case Perk(var99):
                                var33 = var99;
                                var32 = var99;
                            case Skin(var100):
                                var33 = var100;
                                var32 = var100;
                            case Head(var101):
                                var33 = var101;
                                var32 = var101;
                            case Aspect(var102):
                                var33 = var102;
                                var32 = var102;
                            case BossRushStatueUnlock(var103):
                                var33 = var103;
                                var32 = var103;
                        }
                        if (var32 == null) {
                            var33 = "MultiTreasure";
                            if (r.rType != "MultiTreasure") {
                                var33 = "ScoringTreasure";
                                if (r.rType != "ScoringTreasure") {
                                    if (this.game.isScoring()) {
                                        var33 = "Entrance";
                                        if (r.rType != "Entrance" && !onAltar) {
                                            var109 = r.rTemplate;
                                            var33 = "PrisonArmory";
                                            drop = new en.inter.ItemDrop(this, enumParam416, enumParam415, enumParam414, true, var109 == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory");
                                            drop.init();
                                            continue;
                                        }
                                    } else {
                                        if (!onAltar) {
                                            var109 = r.rTemplate;
                                            var33 = "PrisonArmory";
                                            drop = new en.inter.ItemDrop(this, enumParam416, enumParam415, enumParam414, true, var109 == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory");
                                            drop.init();
                                            continue;
                                        }
                                    }
                                }
                            }
                            (new en.inter.ItemAltar(this, cx1, cy, i)).init();
                        } else {
                            switch (var32) {
                                case "AllUp", "BossRushUp":
                                    if (r.rType == "MultiTreasure") {
                                        (new en.inter.ItemAltar(this, enumParam416, enumParam415, enumParam414)).init();
                                    } else {
                                        (new en.inter.UpgradeShrine(this, enumParam416, enumParam415, enumParam414)).init();
                                    }
                                case "ComboMultDrop":
                                    (new en.loot.ComboMultDrop(this, enumParam416, enumParam415)).init();
                                case "QuarterUp":
                                    var26 = quarterUpsBC3;
                                    quarterUpsBC3--;
                                    (new en.inter.RunicShrine(this, enumParam416, enumParam415, enumParam414, (var26 > 0 ? 3 : 4))).init();
                                case "RichterDashKey", "RichterUppercutKey":
                                    (new en.inter.VaniaAltar(this, enumParam416, enumParam415, enumParam414)).init();
                                case "AnyUp", "BSUp", "BTUp", "BrutalityUp", "SurvivalUp", "TSUp", "TacticUp", "TwitchAnyUp", "TwitchBSUp", "TwitchBTUp", "TwitchTSUp":
                                    if (this.game.data._twitchMode && this.game.data.twitchCommunityScroll) {
                                        iKind2 = i.kind;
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
                                        if (var33 != null) {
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
                                    var33 = "MultiTreasure";
                                    if (r.rType != "MultiTreasure") {
                                        var33 = "ScoringTreasure";
                                        if (r.rType != "ScoringTreasure") {
                                            if (this.game.isScoring()) {
                                                var33 = "Entrance";
                                                if (r.rType != "Entrance" && !onAltar) {
                                                    var218 = r.rTemplate;
                                                    var33 = "PrisonArmory";
                                                    (new en.inter.ItemDrop(this, enumParam416, enumParam415, enumParam414, true, var218 == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory")).init();
                                                    continue;
                                                }
                                            } else {
                                                if (!onAltar) {
                                                    var218 = r.rTemplate;
                                                    var33 = "PrisonArmory";
                                                    (new en.inter.ItemDrop(this, enumParam416, enumParam415, enumParam414, true, var218 == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory")).init();
                                                    continue;
                                                }
                                            }
                                        }
                                    }
                                    (new en.inter.ItemAltar(this, cx1, cy, i)).init();
                            }
                        }
                    case FreeBlueprint(enumParam418, enumParam417, k, alt):
                        cy = enumParam417;
                        cx1 = enumParam418;
                        if (!this.game.user.itemMeta.hasRevealedItem(k) && !this.game.hero.hasBlueprint(k)) {
                            var32 = k;
                            (new en.loot.Blueprint(this, enumParam418, enumParam417, k)).init();
                        } else {
                            var32 = r.rType;
                            var33 = "FlaskRoom";
                            if (var32 == "FlaskRoom") {
                                continue;
                            }
                            var32 = r.rType;
                            var33 = "TubeEntrance";
                            if (var32 != "TubeEntrance") {
                                if (alt != null) {
                                    (new en.inter.ItemDrop(this, enumParam418, enumParam417, alt, true, false)).init();
                                    var289 = 0;
                                    var21 = pr.Level.inlineL41(this.entitiesByClass, 60264);
                                    while (true) {
                                        if (var289 >= var21.length) {
                                            break;
                                        }
                                        ht = var21[var289];
                                        var289++;
                                        if (enumParam418 * 24 >= ht.r.x && ht.r.x + ht.r.w >= enumParam418 * 24 && enumParam417 * 24 >= ht.r.y && ht.r.y + ht.r.h >= enumParam417 * 24) {
                                            ht.used = true;
                                        }
                                    }
                                }
                                roomAt = this.map.getRoomAt(cx1, cy);
                                var32 = "FixedBlueprint";
                                if (!roomAt.hasMarkerAt("FixedBlueprint", cx1, cy)) {
                                    continue;
                                }
                                marker = null;
                                var321 = 0;
                                markers2 = cast this.map.getRoomAt(cx1, cy).markers;
                                while (true) {
                                    if (var321 >= markers2.length) {
                                        break;
                                    }
                                    m = markers2[var321];
                                    var321++;
                                    mCx = m.cx;
                                    roomAt2 = this.map.getRoomAt(cx1, cy);
                                    x2 = roomAt2.x;
                                    mcx = mCx + roomAt2.x;
                                    mCy = m.cy;
                                    roomAt3 = this.map.getRoomAt(cx1, cy);
                                    y2 = roomAt3.y;
                                    mcy = mCy + roomAt3.y;
                                    var32 = m.kind;
                                    var33 = "FixedBlueprint";
                                    if (var32 == "FixedBlueprint" && mcx == cx1 && mcy == cy) {
                                        var32 = m.itemId;
                                        var33 = k;
                                        if (var32 == k) {
                                            marker = m;
                                            break;
                                        }
                                    }
                                }
                                if (marker != null) {
                                    var32 = marker.customId;
                                    if (var32 == null) {
                                        continue;
                                    }
                                    var32 = marker.customId;
                                    var33 = "unlockKeyDoors-";
                                    startsWith2 = StringTools.startsWith(var32, "unlockKeyDoors-");
                                    if (startsWith2) {
                                        var32 = marker.customId;
                                        unlockId = marker.customId.substring("unlockKeyDoors-".length, null);
                                        storyCounters = this.game.user.story.counters;
                                        var33 = marker.customId;
                                        storyCounters.set(var33, 1);
                                        var347 = ([] : Array<en.inter.door.LockedDoor>);
                                        var348 = 0;
                                        var53 = pr.Level.inlineL41(this.entitiesByClass, 13827);
                                        while (true) {
                                            if (var348 >= var53.length) {
                                                break;
                                            }
                                            var65 = var53[var348];
                                            var348++;
                                            if (var65.unlockId == unlockId) {
                                                var347.push(var65);
                                            }
                                        }
                                        doors = var347;
                                        var357 = 0;
                                        while (true) {
                                            if (var357 >= doors.length) {
                                                break;
                                            }
                                            door = doors[var357];
                                            var357++;
                                            door.open(-1, null, null);
                                        }
                                    } else {
                                        continue;
                                    }
                                } else {
                                    continue;
                                }
                            } else {
                                continue;
                            }
                        }
                    case Chest(items, trapped):
                        var364 = 0;
                        var368 = pr.Level.inlineL41(this.entitiesByClass, 5789);
                        while (true) {
                            if (var364 >= var368.length) {
                                break;
                            }
                            e = var368[var364];
                            var364++;
                            if (e._level == null) {
                                var374 = -1;
                            } else {
                                if (e._level == null) {
                                    var376 = null;
                                } else {
                                    var376 = e._level.map;
                                }
                                eCx = e.cx;
                                eCy = e.cy;
                                if (eCx >= 0 && eCx < var376.wid && eCy >= 0 && eCy < var376.hei) {
                                    var387 = var376.cellToRoom[eCx + eCy * var376.wid];
                                } else {
                                    var387 = -1;
                                }
                                var374 = var387;
                            }
                            if (var374 == r.id) {
                                var392 = 0;
                                while (true) {
                                    if (var392 >= items.length) {
                                        break;
                                    }
                                    i = items[var392];
                                    var392++;
                                    e.addContent(i);
                                }
                                if (trapped) {
                                    e.isTrapped = true;
                                    i1 = 0;
                                    var399 = Std.int(cast 5);
                                    while (i1 < var399) {
                                        i1++;
                                        e.addMobContent("Zombie");
                                    }
                                    i1 = 0;
                                    var403 = Std.int(cast 12);
                                    while (i1 < var403) {
                                        i1++;
                                        e.addMobContent("S_Fly");
                                    }
                                }
                                break;
                            }
                        }
                        var405 = 0;
                        var409 = pr.Level.inlineL41(this.entitiesByClass, 9101);
                        while (true) {
                            if (var405 >= var409.length) {
                                break;
                            }
                            e1 = var409[var405];
                            var405++;
                            if (e1._level == null) {
                                var416 = -1;
                            } else {
                                if (e1._level == null) {
                                    var418 = null;
                                } else {
                                    var418 = e1._level.map;
                                }
                                e1Cx = e1.cx;
                                e1Cy = e1.cy;
                                if (e1Cx >= 0 && e1Cx < var418.wid && e1Cy >= 0 && e1Cy < var418.hei) {
                                    var431 = var418.cellToRoom[e1Cx + e1Cy * var418.wid];
                                } else {
                                    var431 = -1;
                                }
                                var416 = var431;
                            }
                            if (var416 == r.id && !e1.isFullOfContent()) {
                                var437 = 0;
                                while (true) {
                                    if (var437 >= items.length) {
                                        break;
                                    }
                                    item = items[var437];
                                    var437++;
                                    e1.addContent(item);
                                }
                                break;
                            }
                        }
                        var442 = 0;
                        var446 = pr.Level.inlineL41(this.entitiesByClass, 34542);
                        while (true) {
                            if (var442 >= var446.length) {
                                break;
                            }
                            e2 = var446[var442];
                            var442++;
                            if (e2._level == null) {
                                var453 = -1;
                            } else {
                                if (e2._level == null) {
                                    var455 = null;
                                } else {
                                    var455 = e2._level.map;
                                }
                                e2Cx = e2.cx;
                                e2Cy = e2.cy;
                                if (e2Cx >= 0 && e2Cx < var455.wid && e2Cy >= 0 && e2Cy < var455.hei) {
                                    var468 = var455.cellToRoom[e2Cx + e2Cy * var455.wid];
                                } else {
                                    var468 = -1;
                                }
                                var453 = var468;
                            }
                            if (var453 == r.id) {
                                var473 = 0;
                                while (true) {
                                    if (var473 >= items.length) {
                                        break;
                                    }
                                    i = items[var473];
                                    var473++;
                                    e2.addContent(i);
                                }
                                break;
                            }
                        }
                    case LoreEventGlobalDrop(_):
                    case LoreEventExaminableDrop(_, _):
                    case HiddenBlock(enumParam421, enumParam420, dir, enumParam419):
                        i = enumParam419;
                        cy = enumParam420;
                        cx = enumParam421;
                        if (dir == 0) {
                            (new en.inter.HiddenGroundBlock(this, enumParam421, enumParam420, enumParam419)).init();
                        } else {
                            (new en.inter.HiddenBlock(this, enumParam421, enumParam420, dir, enumParam419)).init();
                        }
                    case Cells(n):
                        var481 = 0;
                        var485 = pr.Level.inlineL41(this.entitiesByClass, 27191);
                        while (true) {
                            if (var481 >= var485.length) {
                                break;
                            }
                            e3 = var485[var481];
                            var481++;
                            if (e3._level == null) {
                                var492 = -1;
                            } else {
                                if (e3._level == null) {
                                    var494 = null;
                                } else {
                                    var494 = e3._level.map;
                                }
                                e3Cx = e3.cx;
                                e3Cy = e3.cy;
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
                        cy = enumParam422;
                        cx1 = enumParam423;
                        i = enumParam424;
                        (new en.inter.LegendaryAltar(this, enumParam423, enumParam422, enumParam424)).init();
                        this.map.addPlatformOccupation(enumParam423, enumParam422, 2);
                }
            }
        }
    }

    public function attachMerchants(): Void {
        var var10: Dynamic;
        var mdat: MerchantData;
        var m: Marker;
        var dx: Int;
        var nitems: Int;
        var ox: Int;
        var item: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        var cx: Int;
        var var35: Int;
        var cy: Int;
        var var126: Null<Int>;
        var mapSeed: Int;
        var var130: Int;
        var rng: Rand;
        var enter: RoomLink;
        var dir: Int;
        var mCx: Int;
        var var142: Int;
        var mWidth: Int;
        var var146: Int;
        var mCy: Int;
        var var149: Int;
        var mHeight: Int;
        var var152: Int;
        var shopStall: en.deco.ShopStall;
        var mWidth2: Int;
        var offX: Int;
        var mCx2: Int;
        var mCy2: Int;
        var baseX: Int;
        var hasReroll: Bool;
        var hasShopCat: Bool;
        var mdatItems: Array<{ @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; }>;
        var var202: Int;
        var groups: Array<Int>;
        var var207: hl.Bytes;
        var var209: Int;
        var var215: hl.Bytes;
        var var217: Int;
        var var222: Int;
        var group: Int;
        var oldShopCategory: en.inter.OldShopCategory;
        var var39: Int;
        var gid: String;
        var shopCategory: en.inter.ShopCategory;
        var shopCategory2: en.inter.ShopCategory;
        var shopCategory3: en.inter.ShopCategory;
        var shopReroll: en.inter.ShopReroll;
        var n: Int;
        var mi: { @:optional var cat: String; @:optional var i: tool.InventItem; @:optional var oldCat: Null<Int>; var p: Int; };
        var var36: Int;
        var cy1: Int;
        var miI: tool.InventItem;
        var var59: Int;
        var shopBooth: en.inter.ShopBooth;
        var var249: Int;
        var merchant2: en.inter.Merchant;
        var var251: Int;
        var var258: Float;
        var var65: Float;
        var var66: Float;
        var var67: Float;
        var bounds: h2d.col.Bounds;
        var nsigns: Int;
        var var70: Float;
        var xmid: Float;
        var var73: Float;
        var var74: Float;
        var var72: Float;
        var var75: Float;
        var var76: Float;
        var points: Array<h2d.col.Point>;
        var voronoi: h2d.col.Voronoi;
        var diag: h2d.col.Voronoi.Diagram = cast null;
        var relax2: h2d.col.Voronoi.Diagram = cast null;
        var signDeck: RandDeck = cast null;
        var groups1: haxe.ds.StringMap<LibGroup>;
        var k: { function hasNext(): Bool; function next(): String; } = null;
        var k1: String;
        var frames: Array<FrameData>;
        var assetsCommon: SpriteLib = cast null;
        var c: h2d.col.Voronoi.Cell = cast null;
        var p: h2d.col.Point = cast null;
        var t: h2d.Tile = cast null;
        var lDispGroupBackWallProps: StaticGeometryGroup = cast null;
        var var90: Int;
        var var100: Int;
        var var102: Float;
        var var103: Float;
        var l: PointLight = cast null;
        var ishop: Int = -1;
        for (r in this.map.rooms) {
            if (r.merchant == null) {
                continue;
            }
            var isMimic: Bool;
            isMimic = r.merchant.isMimic;
            var type: MerchantType;
            type = r.merchant.type;
            var var17: Main;
            var17 = Main.ME;
            var options2: Options;
            options2 = var17.options;
            var debugOptions: { @:optional var autoLoad: Null<Bool>; @:optional var forceLoad: Null<Bool>; @:optional var forceShopType: String; @:optional var gotoTitleScreen: Null<Bool>; @:optional var hideCineBars: Null<Bool>; @:optional var isInCustomMode: Null<Bool>; @:optional var isInTwitchMode: Null<Bool>; @:optional var isLevelCursed: Null<Bool>; @:optional var level: String; @:optional var levelHistory: Array<DynElem>; @:optional var neverLoadGame: Null<Bool>; @:optional var resetUser: Null<Bool>; @:optional var seed: Null<Int>; @:optional var speedDeco: Null<Bool>; };
            debugOptions = var17.options.debug;
            if (debugOptions != null && debugOptions.forceShopType != null && Type.getEnumConstructs(MerchantType).indexOf(debugOptions.forceShopType, null) >= 0) {
                var10 = Type.createEnum(MerchantType, debugOptions.forceShopType, null);
                type = var10;
            }
            switch (type) {
                case Mini:
                    mdat = r.merchant;
                    m = r.getMarker("SpecialEquipment", null);
                    dx = 4;
                    nitems = mdat.items.length;
                    ox = r.x + m.cx + (m.width - ((nitems - 1) * dx + 1) >> 1);
                    for (i in 0...nitems) {
                        item = mdat.items[i];
                        cx = ox + i * dx;
                        var35 = r.y;
                        cy = this.map.getGroundY(cx, r.y + m.cy);
                        (new en.inter.ShopBooth(this, cx, cy, item.i, item.p)).init();
                    }
                    (new en.inter.npc.InternMerchant(this, r)).init();
                case Actives, Heals, Weapons, Talismans:
                    ishop++;
                    var126 = ishop;
                    if (var126 == null) {
                        var126 = 0;
                    }
                    mapSeed = this.map.seed;
                    var130 = cast(var126, Int);
                    rng = new Rand(mapSeed + var130);
                    mdat = r.merchant;
                    m = r.getMarker("SpecialEquipment", null);
                    enter = r.getEnter();
                    dir = (enter != null && m.cx + (m.width >> 1) < enter.cx ? 1 : -1);
                    mCx = m.cx;
                    var142 = r.x + m.cx;
                    mWidth = m.width;
                    var146 = var142 + (m.width >> 1);
                    mCy = m.cy;
                    var149 = r.y + m.cy;
                    mHeight = m.height;
                    var152 = m.height - 1;
                    shopStall = new en.deco.ShopStall(this, var146, var149 + var152, dir, type);
                    shopStall.init();
                    nitems = Std.int(cast 3);
                    mWidth2 = m.width;
                    offX = m.width - (3 * (nitems - 1) + 1 + 6) >> 1;
                    mCx2 = m.cx;
                    cx = r.x + m.cx + offX + (dir == 1 ? 0 : 6);
                    mCy2 = m.cy;
                    cy = this.map.getGroundY(cx, r.y + m.cy);
                    baseX = cx;
                    hasReroll = type != MerchantType.Heals && this.game.user.itemMeta.hasUnlockedItem("ShopRerolls") && (this.game.data.cgData == null || !this.game.data.cgData.itemIsLocked("ShopRerolls"));
                    hasShopCat = type != MerchantType.Heals && this.game.user.itemMeta.hasUnlockedItem("ShopCategories") && (this.game.data.cgData == null || !this.game.data.cgData.itemIsLocked("ShopCategories")) && !this.game.isBossRush();
                    mdatItems = cast mdat.items;
                    if (mdat.items.length > 0) {
                        if (hasShopCat) {
                            if (this.game.data.cgData != null && this.game.data.cgData.oldShopCategories) {
                                var202 = Type.enumIndex(mdat.type);
                                switch (var202) {
                                    case 1:
                                        var207 = new hl.Bytes(12);
                                        var207.setI32(0 << 2, 0);
                                        var209 = 0 + 1;
                                        var207.setI32(var209 << 2, 1);
                                        var207.setI32(var209 + 1 << 2, 3);
                                        groups = cast hl.types.ArrayBase.allocI32(var207, 3);
                                    case 3:
                                        var215 = new hl.Bytes(12);
                                        var215.setI32(0 << 2, 4);
                                        var217 = 0 + 1;
                                        var215.setI32(var217 << 2, 5);
                                        var215.setI32(var217 + 1 << 2, 6);
                                        groups = cast hl.types.ArrayBase.allocI32(var215, 3);
                                    default:
                                        groups = ([] : Array<Int>);
                                }
                                var222 = 0;
                                while (true) {
                                    if (var222 >= groups.length) {
                                        break;
                                    }
                                    group = groups[var222];
                                    var222++;
                                    oldShopCategory = new en.inter.OldShopCategory(this, cx, cy, group);
                                    oldShopCategory.init();
                                    var39 = Std.int(cast 3);
                                    cx += var39;
                                }
                                (new en.inter.OldShopCategory(this, cx, cy, null)).init();
                            } else {
                                gid = "Brutality";
                                shopCategory = new en.inter.ShopCategory(this, cx, cy, gid);
                                shopCategory.init();
                                cx += Std.int(cast 3);
                                gid = "Tactic";
                                shopCategory2 = new en.inter.ShopCategory(this, cx, cy, gid);
                                shopCategory2.init();
                                cx += Std.int(cast 3);
                                gid = "Survival";
                                shopCategory3 = new en.inter.ShopCategory(this, cx, cy, gid);
                                shopCategory3.init();
                                cx += Std.int(cast 3);
                                (new en.inter.ShopCategory(this, cx, cy, null)).init();
                            }
                            if (hasReroll) {
                                var35 = Std.int(cast 3);
                                var35 *= Std.int(cast 3);
                                shopReroll = new en.inter.ShopReroll(this, baseX + var35, cy, baseX);
                                shopReroll.init();
                                shopReroll.visible = false;
                            }
                        } else {
                            n = Std.int(cast 3);
                            while (n > 0) {
                                if (mdat.items.length <= 0) {
                                    break;
                                }
                                var10 = mdat.items.shift();
                                mi = var10;
                                var36 = r.y;
                                cy1 = this.map.getGroundY(cx, r.y + m.cy);
                                miI = mi.i;
                                if (this.game.isBossRush()) {
                                    var59 = Std.int(cast 1750);
                                } else {
                                    var59 = mi.p;
                                }
                                shopBooth = new en.inter.ShopBooth(this, cx, cy1, miI, var59);
                                shopBooth.init();
                                var39 = Std.int(cast 3);
                                cx += var39;
                                n--;
                            }
                            if (hasReroll) {
                                var36 = Std.int(cast 3);
                                var36 *= Std.int(cast 3);
                                (new en.inter.ShopReroll(this, baseX + var36, cy, baseX)).init();
                            }
                        }
                    }
                    if (dir == 1) {
                        var35 = 1;
                        var249 = cx + 1 + (!hasReroll && !hasShopCat ? 0 : 3);
                    } else {
                        var249 = baseX - 4;
                    }
                    var35 = m.cy;
                    var35 = m.cy + r.y;
                    var36 = m.height;
                    var35 += var36;
                    var35 -= 1;
                    merchant2 = new en.inter.Merchant(this, var249, var35, dir, type);
                    merchant2.init();
                    if (isMimic) {
                        var251 = m.cx + r.x;
                        var35 = m.cy;
                        (new en.ShopMimicManager(this, var251, m.cy + r.y, this.game.hero, type)).init();
                    }
                    if (type == MerchantType.Heals) {
                        continue;
                    }
                    var258 = (r.x + m.cx + 1) * 24;
                    var65 = (r.y + m.cy + 1) * 24;
                    var66 = (m.width - 2) * 24;
                    var67 = (m.height >> 1) * 24;
                    bounds = new h2d.col.Bounds();
                    bounds.xMin = var258;
                    bounds.yMin = var65;
                    bounds.xMax = var258 + var66;
                    bounds.yMax = var65 + var67;
                    nsigns = 8;
                    var70 = bounds.xMax;
                    xmid = (bounds.xMin + var70) * 0.5;
                    var70 = Const.VORONOI_EPSILON;
                    var73 = bounds.yMax;
                    var74 = bounds.yMin;
                    var73 -= var74;
                    var73 *= 0.5;
                    var72 = xmid - var73;
                    var73 = bounds.yMin;
                    var73 = bounds.yMin + 24.0;
                    var75 = bounds.yMax;
                    var76 = bounds.yMin;
                    var75 -= var76;
                    var75 *= 0.5;
                    var74 = xmid + var75;
                    var75 = bounds.yMax;
                    var75 = bounds.yMax - 24.0;
                    points = tool.VoronoiExt.genPoints(rng, var70, var72, var73, var74, var75, nsigns);
                    voronoi = new h2d.col.Voronoi(Const.VORONOI_EPSILON);
                    try {
                        diag = voronoi.compute(points, bounds);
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
                        relax2 = tool.VoronoiExt.relax(voronoi, diag, bounds);
                        diag = relax2;
                        signDeck = new RandDeck(rng.random);
                        groups1 = Assets.common.groups;
                        k = groups1.keys();
                        while (k.hasNext()) {
                            k1 = k.next();
                            var10 = groups1.get(k1);
                            frames = cast (var10 : LibGroup).frames;
                            if (k1.indexOf("billboard", null) == 0) {
                                var36 = frames.length;
                                for (i in 0...var36) {
                                    if (frames[i] != null) {
                                        assetsCommon = Assets.common;
                                        var59 = i;
                                        signDeck.push(assetsCommon.getTile(k1, i, 0.5, 0.5, null));
                                        continue;
                                    }
                                }
                            }
                        }
                        signDeck.shuffle();
                        for (i in 0...nsigns) {
                            c = diag.cells[i];
                            p = tool.VoronoiExt.cellCentroid(c);
                            var10 = signDeck.pop();
                            t = var10;
                            lDispGroupBackWallProps = this.lDisp.groupBackWallProps;
                            var74 = p.x;
                            var90 = Std.int(var74);
                            var75 = p.y;
                            var100 = Std.int(var75);
                            lDispGroupBackWallProps.add(var90, var100, t);
                            var76 = p.x;
                            var76 = p.x + 12.0;
                            var102 = p.y;
                            var102 = p.y + 12.0;
                            var100 = t.width;
                            var103 = var100;
                            var103 *= 0.75;
                            var103 /= 24.0;
                            l = this.lDisp.addLight(var76, var102, 16777215, var103, 0.75, null, null);
                            l.depth = 0.76;
                            continue;
                        }
                        continue;
                    } catch (var10:Dynamic) {
                    }
            }
        }
    }

    public function generateSecretExit(rseed: Rand): Void {
        for (r in this.map.rooms) {
            for (item in (cast r.secretLevels : Array<tool.InventItem>)) {
                var pfs: Array<Platform>;
                pfs = this.map.getRoomPlatforms(r.id, false);
                var pts: Array<{ var cx: Int; var cy: Int; var pf: Platform; }>;
                pts = ([] : Array<{ var cx: Int; var cy: Int; var pf: Platform; }>);
                var pf: Platform = null;
                for (pf_it in pfs) {
                    pf = pf_it;
                    var pfLeft: Int;
                    pfLeft = pf.left;
                    var rX: Int;
                    rX = r.x;
                    var var23: Int = (rX < pfLeft ? pfLeft : rX);
                    var var80: Int;
                    var80 = pf.left + pf.wid - 1;
                    var var82: Int;
                    var82 = r.x + r.wid;
                    var var83: Int = (var80 < var82 ? var80 : var82);
                    for (cx in var23...var83) {
                        var var145: Bool;
                        if (pf.occupations != null && pf.occupations.exists(cx - pf.left) || cx - pf.left < 1 || pf.left + pf.wid - 1 - cx < 1) {
                            var145 = false;
                        } else {
                            var map3: LevelMap;
                            map3 = this.map;
                            var pfCollY: Int;
                            pfCollY = pf.collY;
                            var var37: Bool;
                            if (cx >= 0 && cx < map3.wid && pfCollY >= 0 && pfCollY < map3.hei) {
                                if (map3.collisions[cx + pfCollY * map3.wid] & 8 != 0) {
                                    if (map3.hasColl(cx, pfCollY + 1)) {
                                        var37 = cx >= 0 && cx < map3.wid && pfCollY - 1 >= 0 && pfCollY - 1 < map3.hei && map3.collisions[cx + (pfCollY - 1) * map3.wid] & 512 != 0;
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
                        }
                        var var165: Bool;
                        if (var145) {
                            var map4: LevelMap;
                            map4 = this.map;
                            var var152: Int;
                            var152 = cx + pf.walkY * map4.wid;
                            var var154: Bool;
                            if (var152 >= map4.fastSpots.length) {
                                var154 = false;
                            } else {
                                var var40: SpotFlags;
                                var40 = map4.fastSpots[var152];
                                var spotK10: Int = 25;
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
                var dh: tool.DecisionHelper;
                dh = new tool.DecisionHelper(var44);
                var dhElementsCount: Int;
                dhElementsCount = dh.elementsCount;
                for (var171 in 0...dhElementsCount) {
                    if (!dh.all[var171].out) {
                        if ((cast dh.all[var171].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 1) {
                            dh.all[var171].out = true;
                        }
                    }
                }
                var dhElementsCount2: Int;
                dhElementsCount2 = dh.elementsCount;
                for (var194 in 0...dhElementsCount2) {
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
                var dhElementsCount3: Int;
                dhElementsCount3 = dh.elementsCount;
                for (var225 in 0...dhElementsCount3) {
                    if (!dh.all[var225].out) {
                        var var234: tool.DecisionHelper.DecisionElement;
                        var234 = dh.all[var225];
                        var234.score += ((cast dh.all[var225].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.occupiedCount == 0 ? 5.0 : 0.0);
                    }
                }
                var dhElementsCount4: Int;
                dhElementsCount4 = dh.elementsCount;
                for (var249 in 0...dhElementsCount4) {
                    if (!dh.all[var249].out) {
                        var var258: tool.DecisionHelper.DecisionElement;
                        var258 = dh.all[var249];
                        var258.score += ((cast dh.all[var249].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 2 ? -10.0 : 0.0);
                    }
                }
                var dhElementsCount5: Int;
                dhElementsCount5 = dh.elementsCount;
                for (var276 in 0...dhElementsCount5) {
                    if (!dh.all[var276].out) {
                        var var285: tool.DecisionHelper.DecisionElement;
                        var285 = dh.all[var276];
                        var285.score += ((cast dh.all[var276].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid == 3 ? 10.0 : 0.0);
                    }
                }
                var dhElementsCount6: Int;
                dhElementsCount6 = dh.elementsCount;
                for (var303 in 0...dhElementsCount6) {
                    if (!dh.all[var303].out) {
                        var var312: tool.DecisionHelper.DecisionElement;
                        var312 = dh.all[var303];
                        var312.score += ((cast dh.all[var303].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 4 ? 2.0 : 0.0);
                    }
                }
                var dhElementsCount7: Int;
                dhElementsCount7 = dh.elementsCount;
                for (var330 in 0...dhElementsCount7) {
                    if (!dh.all[var330].out) {
                        var var339: tool.DecisionHelper.DecisionElement;
                        var339 = dh.all[var330];
                        var339.score += ((cast dh.all[var330].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 6 ? 1.0 : 0.0);
                    }
                }
                var dhElementsCount8: Int;
                dhElementsCount8 = dh.elementsCount;
                for (var357 in 0...dhElementsCount8) {
                    if (!dh.all[var357].out) {
                        var var366: tool.DecisionHelper.DecisionElement;
                        var366 = dh.all[var357];
                        dh.all[var357].item;
                        var var380: Float;
                        var380 = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var380;
                        var366.score += ((Std.int(var380) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
                    }
                }
                var best: Dynamic;
                best = dh.getBest();
                var pt: { var cx: Int; var cy: Int; var pf: Platform; };
                pt = best;
                if (pt == null) {
                    continue;
                }
                var lcx: Int;
                lcx = pt.cx;
                var lcy: Int;
                lcy = pt.cy;
                var lpf: Platform;
                lpf = pt.pf;
                pts = ([] : Array<{ var cx: Int; var cy: Int; var pf: Platform; }>);
                for (pf in pfs) {
                    var pfLeft2: Int;
                    pfLeft2 = pf.left;
                    var rX2: Int;
                    rX2 = r.x;
                    var var402: Int = (rX2 < pfLeft2 ? pfLeft2 : rX2);
                    var var406: Int;
                    var406 = pf.left + pf.wid - 1;
                    var var409: Int;
                    var409 = r.x + r.wid;
                    var var410: Int = (var406 < var409 ? var406 : var409);
                    for (cx in var402...var410) {
                        var var446: Bool;
                        if (pf.occupations != null && pf.occupations.exists(cx - pf.left) || cx - pf.left < 2 || pf.left + pf.wid - 1 - cx < 2) {
                            var446 = false;
                        } else {
                            var map5: LevelMap;
                            map5 = this.map;
                            var var431: Int;
                            var431 = cx + pf.walkY * map5.wid;
                            var var433: Bool;
                            if (var431 >= map5.fastSpots.length) {
                                var433 = false;
                            } else {
                                var var436: SpotFlags;
                                var436 = map5.fastSpots[var431];
                                var spotK11: Int = 25;
                                if (var436 != null && (spotK11 > 31 ? var436.high : var436.low) & 1 << spotK11 != 0) { var433 = true; } else { var433 = false; }
                            }
                            var446 = !var433;
                        }
                        if (var446) {
                            pts.push({ cx: cx, cy: pf.walkY, pf: pf });
                        }
                    }
                }
                dh = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                var dhElementsCount9: Int;
                dhElementsCount9 = dh.elementsCount;
                for (var453 in 0...dhElementsCount9) {
                    var var481: Bool;
                    if (!dh.all[var453].out) {
                        var item3: { var cx: Int; var cy: Int; var pf: Platform; };
                        item3 = dh.all[var453].item;
                        var cx2: Float;
                        cx2 = item3.cx;
                        var cy2: Float;
                        cy2 = item3.cy;
                        var481 = (cx2 - lcx) * (cx2 - lcx) + (cy2 - lcy) * (cy2 - lcy) <= 25.0;
                    } else {
                        var481 = false;
                    }
                    if (var481) {
                        dh.all[var453].out = true;
                    }
                }
                var dhElementsCount10: Int;
                dhElementsCount10 = dh.elementsCount;
                for (var490 in 0...dhElementsCount10) {
                    var var534: Bool;
                    if (!dh.all[var490].out) {
                        var item4: { var cx: Int; var cy: Int; var pf: Platform; };
                        item4 = dh.all[var490].item;
                        var map6: LevelMap;
                        map6 = this.map;
                        var var510: Int;
                        var510 = item4.cx + item4.cy * map6.wid;
                        var var513: Bool;
                        if (var510 >= map6.fastSpots.length) {
                            var513 = false;
                        } else {
                            var var516: SpotFlags;
                            var516 = map6.fastSpots[var510];
                            var spotK12: Int = 0;
                            if (var516 != null && (spotK12 > 31 ? var516.high : var516.low) & 1 << spotK12 != 0) { var513 = true; } else { var513 = false; }
                        }
                        if (!var513) {
                            var map2: LevelMap;
                            map2 = this.map;
                            var var530: Int;
                            var530 = item4.cx + item4.cy * map2.wid;
                            if (var530 >= map2.fastSpots.length) {
                                var534 = false;
                            } else {
                                var var537: SpotFlags;
                                var537 = map2.fastSpots[var530];
                                var var546: Bool;
                                var spotK13: Int = 1;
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
                var dhElementsCount11: Int;
                dhElementsCount11 = dh.elementsCount;
                for (var557 in 0...dhElementsCount11) {
                    if (!dh.all[var557].out) {
                        var item5: { var cx: Int; var cy: Int; var pf: Platform; };
                        item5 = dh.all[var557].item;
                        var cx3: Float;
                        cx3 = item5.cx;
                        var cy3: Float;
                        cy3 = item5.cy;
                        var var577: tool.DecisionHelper.DecisionElement;
                        var577 = dh.all[var557];
                        var577.score += -Math.sqrt((cx3 - lcx) * (cx3 - lcx) + (cy3 - lcy) * (cy3 - lcy));
                    }
                }
                var dhElementsCount12: Int;
                dhElementsCount12 = dh.elementsCount;
                for (var596 in 0...dhElementsCount12) {
                    if (!dh.all[var596].out) {
                        var var605: tool.DecisionHelper.DecisionElement;
                        var605 = dh.all[var596];
                        dh.all[var596].item;
                        var var619: Float;
                        var619 = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var619;
                        var605.score += ((Std.int(var619) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
                    }
                }
                var dhElementsCount13: Int;
                dhElementsCount13 = dh.elementsCount;
                for (var634 in 0...dhElementsCount13) {
                    if (!dh.all[var634].out) {
                        var item6: { var cx: Int; var cy: Int; var pf: Platform; };
                        item6 = dh.all[var634].item;
                        var pf2: Platform;
                        pf2 = item6.pf;
                        var cx4: Int;
                        cx4 = item6.cx;
                        var var59: Null<Int> = (cx4 - pf2.left >= 0 && cx4 - pf2.left < pf2.heights.length ? pf2.heights[cx4 - pf2.left] : null);
                        var var667: Float;
                        if (cast(var59, Int) <= 3) {
                            var667 = -10.0;
                        } else {
                            var pf3: Platform;
                            pf3 = item6.pf;
                            var cx5: Int;
                            cx5 = item6.cx;
                            var var676: Null<Int> = (cx5 - pf3.left >= 0 && cx5 - pf3.left < pf3.heights.length ? pf3.heights[cx5 - pf3.left] : null);
                            var667 = (cast(var676, Int) <= 4 ? -3.0 : 0.0);
                        }
                        var var690: tool.DecisionHelper.DecisionElement;
                        var690 = dh.all[var634];
                        var690.score += var667;
                    }
                }
                pt = dh.getBest();
                if (pt == null) {
                    continue;
                }
                var pcx: Int;
                pcx = pt.cx;
                var pcy: Int;
                pcy = pt.cy;
                var map7: LevelMap;
                map7 = this.map;
                var ppf: Platform;
                ppf = map7.platformGrid[pcx + pcy * map7.wid];
                lpf.addOccupation(lcx, null);
                ppf.addOccupation(pcx, null);
                var portal: en.inter.Portal;
                portal = new en.inter.Portal(this, pcx, pcy, this.game.genSecretLevel(this, item), false);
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
        var var9: ((Dynamic, Dynamic) -> Int) = (((a, b) -> -Reflect.compare(cast((Reflect.field(haxe.rtti.Meta.getFields(LootType), Type.enumConstructor(a)) : Dynamic).dropPrio[0], Int), cast((Reflect.field(haxe.rtti.Meta.getFields(LootType), Type.enumConstructor(b)) : Dynamic).dropPrio[0], Int))) == null ? null : (a, b) -> -Reflect.compare(cast((Reflect.field(haxe.rtti.Meta.getFields(LootType), Type.enumConstructor(a)) : Dynamic).dropPrio[0], Int), cast((Reflect.field(haxe.rtti.Meta.getFields(LootType), Type.enumConstructor(b)) : Dynamic).dropPrio[0], Int)));
        all.sort(var9);
        var t: Null<Float> = delayS;
        var var35: Float = all.length * 0.3;
        var var40: Int = Std.int((var35 > 0.0 ? var35 + 0.5 : (var35 < 0.0 ? var35 - 0.5 : 0.0)));
        var maxDist: Int = (var40 < 4 ? 4 : (var40 > 10 ? 10 : var40));
        var cxs: Array<Int> = ([] : Array<Int>);
        var var28: { var cx: Int; var cy: Int; @:optional var k: LootType; @:optional var t: Null<Float>; };
        var var58: Int;
        var initCxs: (Void -> Void) = () -> {
        var map2: LevelMap;
        var var56: pr.Level;
        var var57: Int;
        var var58: Int;
        var var59: Int;
        var var14: Int;
        var map3: LevelMap;
        var var17: LevelMap;
        var var122: Bool;
        var var123: Bool;
        var var124: Bool;
        var var125: Int;
        var var126: Int;
        var var127: Int;
        var var128: Int;
        var var129: Bool;
        var var130: Int;
        var var131: Int;
        var var132: Int;
        var var133: Int;
        var var134: Int;
        var var135: Int;
        var var138: Int;
        var var28: Int;
        var var29: Int;
        var var23: Bool;
        var var32: Int;
        var map4: LevelMap;
        var var171: Int;
        var var177: Int;
        var map5: LevelMap;
        var var214: Int;
        var var41: Int = cx + maxDist + 1;
        for (x in cx - maxDist...var41) {
            map2 = this.map;
            if (!(map2.hasColl(x, cy))) {
                var56 = this;
                var57 = cx;
                var58 = cy;
                var59 = x;
                var14 = cy;
                map3 = var56.map;
                if (var57 >= 0 && var57 < map3.wid && var58 >= 0 && var58 < map3.hei) {
                    if (map3.hasColl(var57, var58)) {
                        if (map3.collisions[var57 + var58 * map3.wid] & 4 != 0) {
                            var17 = var56.map;
                            if (x >= 0 && x < var17.wid && var14 >= 0 && var14 < var17.hei) {
                                var122 = !(var17.hasColl(x, var14)) || var17.collisions[x + var14 * var17.wid] & 4 != 0;
                            } else {
                                var122 = false;
                            }
                            var123 = !var122;
                        } else {
                            var123 = true;
                        }
                    } else {
                        var17 = var56.map;
                        if (x >= 0 && x < var17.wid && var14 >= 0 && var14 < var17.hei) {
                            var122 = !(var17.hasColl(x, var14)) || var17.collisions[x + var14 * var17.wid] & 4 != 0;
                        } else {
                            var122 = false;
                        }
                        var123 = !var122;
                    }
                } else {
                    var123 = true;
                }
                if (var123) {
                    var124 = false;
                } else {
                    var125 = var14 - var58;
                    var126 = x - var57;
                    var127 = (var125 < 0 ? -var125 : var125);
                    var128 = (var126 < 0 ? -var126 : var126);
                    var129 = var127 > var128;
                    if (var127 > var128) {
                        var130 = var57;
                        var57 = var58;
                        var58 = var130;
                        var59 = var14;
                        var14 = x;
                    }
                    if (var59 < var57) {
                        var131 = var57;
                        var57 = var59;
                        var59 = var131;
                        var132 = var58;
                        var58 = var14;
                        var14 = var132;
                    }
                    var133 = var59 - var57;
                    var134 = var14 - var58;
                    var var135T: Int = (var134 < 0 ? -var134 : var134);
                    var135 = Math.floor(var135T);
                    var138 = Math.floor(var133 / 2.0);
                    var28 = var58;
                    var29 = (var58 < var14 ? 1 : -1);
                    var23 = true;
                    if (var129) {
                        var32 = var59 + 1;
                        for (var139 in var57...var32) {
                            map4 = var56.map;
                            if (var28 >= 0 && var28 < map4.wid && var139 >= 0 && var139 < map4.hei) {
                                if (map4.hasColl(var28, var139)) {
                                    if (map4.collisions[var28 + var139 * map4.wid] & 4 == 0) {
                                        var23 = false;
                                        break;
                                    }
                                }
                                var171 = var138 - var135;
                                var138 = var171;
                                if (var171 < 0) {
                                    var28 += var29;
                                    var138 += var133;
                                }
                            } else {
                                var23 = false;
                                break;
                            }
                        }
                    } else {
                        var177 = var59 + 1;
                        for (var178 in var57...var177) {
                            map5 = var56.map;
                            if (var178 >= 0 && var178 < map5.wid && var28 >= 0 && var28 < map5.hei) {
                                if (map5.hasColl(var178, var28)) {
                                    if (map5.collisions[var178 + var28 * map5.wid] & 4 == 0) {
                                        var23 = false;
                                        break;
                                    }
                                }
                                var214 = var138 - var135;
                                var138 = var214;
                                if (var214 < 0) {
                                    var28 += var29;
                                    var138 += var133;
                                }
                            } else {
                                var23 = false;
                                break;
                            }
                        }
                    }
                    var124 = var23;
                }
            } else {
                var124 = false;
            }
            if (var124) {
                cxs.push(x);
            }
        }
        var length2: Int = cxs.length;
        if (length2 == 0) {
            cxs.push(cx);
        }
        return;
    };
        for (l in all) {
            if (cxs.length == 0) {
                initCxs();
            }
            var tx: Int;
            tx = (cast cxs.splice(Std.random(cxs.length), 1) : Array<Int>)[0];
            var newLoots2: Array<{ var cx: Int; var cy: Int; @:optional var k: LootType; @:optional var t: Null<Float>; }>;
            newLoots2 = cast this.newLoots;
            var28 = cast {};
            var28.cx = tx;
            if (this.map.getGroundY(tx, cy) - cy <= 3) {
                var58 = this.map.getGroundY(tx, cy);
            } else {
                var58 = cy;
            }
            var28.cy = var58;
            var28.k = l;
            var28.t = t;
            newLoots2.push(var28);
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
            var var73: Float;
            var73 = cast(t, Float);
            t = var73 + var62;
        }
    }

    public function freezeEntities(duration: Float = 0.0, affectedTypes: Array<Dynamic>, ignoredTypes: Array<Dynamic>, freezeAnim: Bool = false): Void {
        if (duration == 0.0) {
            duration = 99999.0;
        }
        new hl.NativeArray<Entity>(0);
        var isAffected = function(var0: Entity, var1: Array<Dynamic>): Bool {
        for (var4 in var1) {
            if ((Std.is(var0, var4) ? var0 : null) != null) {
                return true;
            }
        }
        return false;
    };
        var applyFreeze = function(var0: Bool, var1: Float, var2: Bool, var3: Array<Dynamic>): Void {
        for (var7 in (cast var3 : Array<Entity>)) {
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
        var var19: Array<Entity>;
        var var45: Array<Entity>;
        if (affectedTypes != null) {
            var19 = ([] : Array<Entity>);
            for (var23 in this.entities) {
                if (isAffected(var23, cast affectedTypes)) {
                    var19.push(var23);
                }
            }
            var45 = var19;
        } else {
            if (ignoredTypes != null) {
                var19 = ([] : Array<Entity>);
                for (var53 in this.entities) {
                    if (!isAffected(var53, cast ignoredTypes)) {
                        var19.push(var53);
                    }
                }
                var45 = var19;
            } else {
                var19 = cast this.entities;
                var45 = var19;
            }
        }
        applyFreeze(true, duration, freezeAnim, var19);
        if (duration > 0.0 && duration < 99999.0) {
            var cd2: Cooldown = this.cd;
            var var65: Int = 612368384 | (this.freezeIdCooldown & 4194303);
            var var67: Float = duration * this.cd.baseFps;
            var var28: (Void -> Void) = function(): Void {

        cast applyFreeze(false, 0.0, freezeAnim, cast var19);
    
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
                        applyFreeze(false, 0.0, freezeAnim, var45);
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
                var var153: Int;
                var153 = Std.int(var145 - 0.5);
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
                var var178: Int;
                var178 = Std.int(var169 - 0.5);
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
                var var200: Int;
                var200 = Std.int(var191 - 0.5);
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
            var var214: Int;
            if (var212 < var209) {
                var26 = 1;
                var214 = var212 + var26;
            } else {
                var214 = var212;
            }
            var215 = var214;
        } else {
            if (var209 < 0.0) {
                var var219: Int;
                var219 = Std.int(var209 - 0.5);
                var var221: Int;
                if (var219 < var209) {
                    var26 = 1;
                    var221 = var219 + var26;
                } else {
                    var221 = var219;
                }
                var215 = var221;
            } else {
                var215 = 0;
            }
        }
        qTree2.query(new tool.quadTree.QtRectangle(var161, var186, var196, var215), cast this.listCurrentQuadElements);
        var var225: Int = 0;
        var critters2: Array<Critter> = cast this.critters;
        var e: Critter;
        while (true) {
            var26 = critters2.length;
            if (var225 >= var26) {
                break;
            }
            e = critters2[var225];
            var225++;
            if (e.active) {
                e.preUpdate();
            }
        }
        var var228: Int = 0;
        var qTreeEntities2: Array<Entity> = cast this.qTreeEntities;
        var e11: Entity;
        while (true) {
            var26 = qTreeEntities2.length;
            if (var228 >= var26) {
                break;
            }
            e11 = qTreeEntities2[var228];
            var228++;
            e11.updateCulling();
        }
        var var232: Int = 0;
        var listCurrentQuadElements2: Array<Entity> = cast this.listCurrentQuadElements;
        var element: Entity;
        while (true) {
            var26 = listCurrentQuadElements2.length;
            if (var232 >= var26) {
                break;
            }
            element = listCurrentQuadElements2[var232];
            var232++;
            if (!element.destroyed) {
                element.preUpdate();
            }
        }
        var var237: Int = 0;
        var entities2: Array<Entity> = cast this.entities;
        while (true) {
            var26 = entities2.length;
            if (var237 >= var26) {
                break;
            }
            e11 = entities2[var237];
            var237++;
            if (!e11.destroyed) {
                e11.preUpdate();
            }
        }
        var var242: Int = 0;
        var loreManagers2: Array<LoreManager> = cast this.loreManagers;
        var e2: LoreManager;
        while (true) {
            var26 = loreManagers2.length;
            if (var242 >= var26) {
                break;
            }
            e2 = loreManagers2[var242];
            var242++;
            e2.preUpdate(this.tmod);
        }
        this.accu += this.tmod;
        while (this.accu >= 2.0) {
            this.resolveCircularCollisions();
            var var252: Int = 0;
            var entities3: Array<Entity> = cast this.entities;
            while (true) {
                var26 = entities3.length;
                if (var252 >= var26) {
                    break;
                }
                e11 = entities3[var252];
                var252++;
                if (!e11.destroyed && e11.canUpdate()) {
                    e11.fixedUpdate();
                }
            }
            var var258: Int = 0;
            var listCurrentQuadElements3: Array<Entity> = cast this.listCurrentQuadElements;
            while (true) {
                var26 = listCurrentQuadElements3.length;
                if (var258 >= var26) {
                    break;
                }
                element = listCurrentQuadElements3[var258];
                var258++;
                if (!element.destroyed) {
                    element.fixedUpdate();
                }
            }
            var var263: Int = 0;
            var entitiesByClass2: haxe.ds.IntMap<Dynamic> = this.entitiesByClass;
            var var265: Dynamic = pr.Level.inlineL41(this.entitiesByClass, 63654);
            var var266: Array<en.inter.Elevator> = var265;
            while (true) {
                var26 = var266.length;
                if (var263 >= var26) {
                    break;
                }
                var e1: en.inter.Elevator;
                e1 = var266[var263];
                var263++;
                if (!e1.destroyed && e1.canUpdate()) {
                    e1.afterFixedUpdate();
                }
            }
            var var271: Int = 0;
            var critters3: Array<Critter> = cast this.critters;
            while (true) {
                var26 = critters3.length;
                if (var271 >= var26) {
                    break;
                }
                e = critters3[var271];
                var271++;
                if (e.active) {
                    e.fixedUpdate();
                } else {
                    e.inactiveFixedUpdate();
                }
            }
            var var276: Int = 0;
            var splatters2: Array<Splatter> = cast this.splatters;
            while (true) {
                var26 = splatters2.length;
                if (var276 >= var26) {
                    break;
                }
                var e3: Splatter = splatters2[var276];
                var276++;
                e3.fixedUpdate();
            }
            var var280: Int = 0;
            var loreManagers3: Array<LoreManager> = cast this.loreManagers;
            while (true) {
                var26 = loreManagers3.length;
                if (var280 >= var26) {
                    break;
                }
                e2 = loreManagers3[var280];
                var280++;
                e2.fixedUpdate();
            }
            var accu2: Float = this.accu;
            this.accu -= 2.0;
        }
        var var287: Int = 0;
        var areaAffects2: Array<tool.LevelAreaAffect> = cast this.areaAffects;
        var var61: Int;
        while (true) {
            var26 = areaAffects2.length;
            if (var287 >= var26) {
                break;
            }
            var26 = areaAffects2.length;
            var e4: tool.LevelAreaAffect;
            e4 = areaAffects2[var287];
            var287++;
            var tmod2: Float = this.tmod;
            if (e4.frames > 0.0) {
                var e4A: Int = e4.a;
                var e4Level: pr.Level;
                var levelCd: Cooldown;
                var var28: Int;
                var e4Level6: pr.Level;
                var var43: Int;
                var var296: Int;
                var e4Level7: pr.Level;
                var levelCd2: Cooldown;
                var baseFps2: Float;
                var var300: Float;
                var fastCheck2: haxe.ds.IntMap<Dynamic>;
                var exists2: Bool;
                var var46: Bool;
                var var57: Int;
                var e4Level16: pr.Level;
                var levelCd5: Cooldown;
                var e4Level17: pr.Level;
                var var434: Int;
                var e4Level18: pr.Level;
                var levelCd6: Cooldown;
                var baseFps4: Float;
                var var439: Float;
                var fastCheck5: haxe.ds.IntMap<Dynamic>;
                var exists4: Bool;
                var var442: Bool;
                var e4Level20: pr.Level;
                var levelCd7: Cooldown;
                var e4Level21: pr.Level;
                var var562: Int;
                var e4Level22: pr.Level;
                var levelCd8: Cooldown;
                var baseFps5: Float;
                var var567: Float;
                var fastCheck7: haxe.ds.IntMap<Dynamic>;
                var exists5: Bool;
                var var570: Bool;
                var e4Level24: pr.Level;
                var levelCd9: Cooldown;
                var e4Level25: pr.Level;
                var var625: Int;
                var e4Level26: pr.Level;
                var levelCd10: Cooldown;
                var baseFps6: Float;
                var var630: Float;
                var fastCheck9: haxe.ds.IntMap<Dynamic>;
                var exists6: Bool;
                var var633: Bool;
                var e4Level29: pr.Level;
                var levelCd11: Cooldown;
                var e4Level30: pr.Level;
                var var699: Int;
                var e4Level31: pr.Level;
                var levelCd12: Cooldown;
                var baseFps7: Float;
                var var704: Float;
                var fastCheck11: haxe.ds.IntMap<Dynamic>;
                var exists7: Bool;
                var var707: Bool;
                var e4Level34: pr.Level;
                var levelCd13: Cooldown;
                var e4Level35: pr.Level;
                var var779: Int;
                var e4Level36: pr.Level;
                var levelCd14: Cooldown;
                var baseFps8: Float;
                var var784: Float;
                var fastCheck13: haxe.ds.IntMap<Dynamic>;
                var exists8: Bool;
                var var787: Bool;
                var e4Level42: pr.Level;
                var levelCd15: Cooldown;
                var e4Level43: pr.Level;
                var var932: Int;
                var e4Level44: pr.Level;
                var levelCd16: Cooldown;
                var baseFps9: Float;
                var var937: Float;
                var fastCheck15: haxe.ds.IntMap<Dynamic>;
                var exists9: Bool;
                var var940: Bool;
                switch (e4A) {
                    case 88:
                        e4Level = e4.level;
                        levelCd = e4.level.cd;
                        var26 = e4.cx;
                        var28 = e4.cy;
                        e4Level6 = e4.level;
                        var43 = e4.level.map.wid;
                        var28 *= var43;
                        var26 += var28;
                        var26 = var26 & 4194303;
                        var296 = 754974720 | var26;
                        e4Level7 = e4.level;
                        levelCd2 = e4.level.cd;
                        baseFps2 = levelCd2.baseFps;
                        var300 = 0.09 * levelCd2.baseFps;
                        fastCheck2 = levelCd.fastCheck;
                        exists2 = levelCd.fastCheck.exists(var296);
                        if (exists2) {
                            var46 = true;
                        } else {
                            var var303: Float;
                            var303 = Math.ffloor(var300 * 1000.0);
                            var var305: Float;
                            var305 = var303 / 1000.0;
                            var var50: CdInst;
                            var50 = levelCd._getCdObject(var296);
                            if (var50 != null && var305 < var50.frames && false) {
                            } else {
                                if (var305 <= 0.0) {
                                    if (var50 != null) {
                                        var cdList2: Array<CdInst>;
                                        cdList2 = cast levelCd.cdList;
                                        levelCd.cdList.remove(var50);
                                        var50.frames = 0.0;
                                        var50.cb = null;
                                        var fastCheck3: haxe.ds.IntMap<Dynamic>;
                                        fastCheck3 = levelCd.fastCheck;
                                        var26 = var50.k;
                                        fastCheck3.remove(var26);
                                    }
                                } else {
                                    levelCd.fastCheck.set(var296, true);
                                    if (var50 != null) {
                                        var50.frames = var305;
                                    } else {
                                        var26 = levelCd.cdList.push(new CdInst(var296, var305));
                                    }
                                }
                                if (null != null) {
                                    if (var305 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var319: CdInst;
                                        var319 = levelCd._getCdObject(var296);
                                        if (var319 == null) {
                                            var26 = var296;
                                            var var54: hl.Ref<Int>;
                                            var54 = new hl.Ref(var26);
                                            var var55: hl.Bytes;
                                            var55 = Native.n6267_itos(var26, var54);
                                            var var320: String;
                                            var320 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var55, var26));
                                            var var322: String;
                                            var322 = var320 + "): cooldown ";
                                            var26 = var296;
                                            var var323: hl.Ref<Int>;
                                            var323 = new hl.Ref(var26);
                                            var var324: hl.Bytes;
                                            var324 = Native.n6267_itos(var26, var323);
                                            throw var322 + (@:privateAccess String.__alloc__(var324, var26)) + " isn't running";
                                        }
                                        var319.cb = null;
                                    }
                                }
                            }
                            var46 = false;
                        }
                        if (!var46) {
                            var e4Level8: pr.Level;
                            e4Level8 = e4.level;
                            var levelMap2: LevelMap;
                            levelMap2 = e4.level.map;
                            var26 = 5;
                            var28 = e4.cx;
                            var43 = e4.cy;
                            var57 = levelMap2.wid;
                            var43 *= var57;
                            var28 += var43;
                            var fastSpots2: Array<SpotFlags>;
                            fastSpots2 = cast levelMap2.fastSpots;
                            var57 = levelMap2.fastSpots.length;
                            var var59: Bool;
                            if (var28 >= var57) {
                                var59 = false;
                            } else {
                                var fastSpots3: Array<SpotFlags>;
                                fastSpots3 = cast levelMap2.fastSpots;
                                var57 = fastSpots3.length;
                                var var60: SpotFlags;
                                var60 = fastSpots3[var28];
                                if (var60 != null) {
                                    var57 = 31;
                                    if (var57 < var26) {
                                        var43 = var60.high;
                                    } else {
                                        var43 = var60.low;
                                    }
                                    var57 = 1;
                                    var57 = var57 << var26;
                                    var43 = var43 & var57;
                                    var57 = 0;
                                    var59 = var43 != var57;
                                } else {
                                    var59 = false;
                                }
                            }
                            var e4Level9: pr.Level;
                            e4Level9 = e4.level;
                            var levelFx: Fx;
                            levelFx = e4.level.fx;
                            var43 = e4.cx;
                            var var336: Float;
                            var336 = var43;
                            var43 = e4.cy;
                            var57 = 1;
                            var43 += var57;
                            var57 = 24;
                            var43 *= var57;
                            var var341: Float;
                            var341 = var43;
                            var var342: Float;
                            var342 = (var59 ? 16.799999999999997 : 0.0);
                            var e4PrevAffect: Null<Int>;
                            e4PrevAffect = e4.prevAffect;
                            var43 = 94;
                            var var64: Null<Int>;
                            var64 = var43;
                            levelFx.aoeFire((var336 + 0.5) * 24.0, var341 - var342, e4PrevAffect == var64);
                            var e4Level10: pr.Level;
                            e4Level10 = e4.level;
                            var cdFastCheck: haxe.ds.IntMap<Dynamic>;
                            cdFastCheck = e4.level.cd.fastCheck;
                            var43 = 759169024;
                            var57 = e4.cx;
                            var61 = e4.cy;
                            var e4Level11: pr.Level;
                            e4Level11 = e4.level;
                            var levelMap: LevelMap;
                            levelMap = e4.level.map;
                            var wid2: Int;
                            wid2 = levelMap.wid;
                            var61 *= levelMap.wid;
                            var57 += var61;
                            var61 = 4194303;
                            var57 = var57 & var61;
                            var43 = var43 | var57;
                            var exists3: Bool;
                            exists3 = cdFastCheck.exists(var43);
                            if (!exists3) {
                                var e4Level12: pr.Level;
                                e4Level12 = e4.level;
                                var levelCd4: Cooldown;
                                levelCd4 = e4.level.cd;
                                var43 = 759169024;
                                var57 = e4.cx;
                                var61 = e4.cy;
                                var e4Level13: pr.Level;
                                e4Level13 = e4.level;
                                var levelMap3: LevelMap;
                                levelMap3 = e4.level.map;
                                var wid3: Int;
                                wid3 = levelMap3.wid;
                                var61 *= levelMap3.wid;
                                var57 += var61;
                                var61 = 4194303;
                                var57 = var57 & var61;
                                var43 = var43 | var57;
                                var e4Level14: pr.Level;
                                e4Level14 = e4.level;
                                var levelCd3: Cooldown;
                                levelCd3 = e4.level.cd;
                                var random2: Float;
                                random2 = Math.random();
                                var var360: Float;
                                var360 = 0.2 + random2 * 0.2;
                                var baseFps3: Float;
                                baseFps3 = levelCd3.baseFps;
                                var var366: Float;
                                var366 = Math.ffloor(var360 * levelCd3.baseFps * 1000.0);
                                var var368: Float;
                                var368 = var366 / 1000.0;
                                var var370: CdInst;
                                var370 = levelCd4._getCdObject(var43);
                                if (var370 != null && var368 < var370.frames && false) {
                                } else {
                                    if (var368 <= 0.0) {
                                        if (var370 != null) {
                                            var cdList3: Array<CdInst>;
                                            cdList3 = cast levelCd4.cdList;
                                            levelCd4.cdList.remove(var370);
                                            var370.frames = 0.0;
                                            var370.cb = null;
                                            var fastCheck4: haxe.ds.IntMap<Dynamic>;
                                            fastCheck4 = levelCd4.fastCheck;
                                            var57 = var370.k;
                                            fastCheck4.remove(var57);
                                        }
                                    } else {
                                        levelCd4.fastCheck.set(var43, true);
                                        if (var370 != null) {
                                            var370.frames = var368;
                                        } else {
                                            var cdList4: Array<CdInst>;
                                            cdList4 = cast levelCd4.cdList;
                                            var cdInst: CdInst;
                                            cdInst = new CdInst(var43, var368);
                                            var57 = cdList4.push(cdInst);
                                        }
                                    }
                                    if (null != null) {
                                        if (var368 <= 0.0) {
                                            (null : () -> Dynamic)();
                                        } else {
                                            var var386: CdInst;
                                            var386 = levelCd4._getCdObject(var43);
                                            if (var386 == null) {
                                                var57 = var43;
                                                var var388: hl.Ref<Int>;
                                                var388 = new hl.Ref(var57);
                                                var var389: hl.Bytes;
                                                var389 = Native.n6267_itos(var57, var388);
                                                var var391: String;
                                                var391 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var389, var57));
                                                var var393: String;
                                                var393 = var391 + "): cooldown ";
                                                var57 = var43;
                                                var var394: hl.Ref<Int>;
                                                var394 = new hl.Ref(var57);
                                                var var395: hl.Bytes;
                                                var395 = Native.n6267_itos(var57, var394);
                                                throw var393 + (@:privateAccess String.__alloc__(var395, var57)) + " isn't running";
                                            }
                                            var386.cb = null;
                                        }
                                    }
                                }
                                var e4Level15: pr.Level;
                                e4Level15 = e4.level;
                                var43 = e4.cx;
                                var var401: Float;
                                var401 = var43;
                                var43 = e4.cy;
                                var var406: Float;
                                var406 = var43;
                                var var410: Float;
                                var410 = (var406 + 0.5) * 24.0;
                                var random3: Float;
                                random3 = Math.random();
                                var var413: Float;
                                var413 = var410 - random3 * 20.0;
                                var e4PrevAffect2: Null<Int>;
                                e4PrevAffect2 = e4.prevAffect;
                                var43 = 94;
                                var var415: Null<Int>;
                                var415 = var43;
                                var43 = (e4PrevAffect2 == var415 ? 7809494 : 14823709);
                                var random4: Float;
                                random4 = Math.random();
                                var random5: Float;
                                random5 = Math.random();
                                var var71: Null<Float>;
                                var71 = 1.5 + random5 * 0.5;
                                var random6: Float;
                                random6 = Math.random();
                                FlashLight.create(e4Level15, (var401 + 0.5) * 24.0, var413, var43, 70.0 + random4 * 30.0, var71, 0.6 + random6 * 0.4, null);
                            }
                        }
                    case 90:
                        e4Level16 = e4.level;
                        levelCd5 = e4.level.cd;
                        var26 = e4.cx;
                        var28 = e4.cy;
                        e4Level17 = e4.level;
                        var43 = e4.level.map.wid;
                        var28 *= var43;
                        var26 += var28;
                        var26 = var26 & 4194303;
                        var434 = 754974720 | var26;
                        e4Level18 = e4.level;
                        levelCd6 = e4.level.cd;
                        baseFps4 = levelCd6.baseFps;
                        var439 = 0.09 * levelCd6.baseFps;
                        fastCheck5 = levelCd5.fastCheck;
                        exists4 = levelCd5.fastCheck.exists(var434);
                        if (exists4) {
                            var442 = true;
                        } else {
                            var var446: Float;
                            var446 = Math.ffloor(var439 * 1000.0);
                            var var448: Float;
                            var448 = var446 / 1000.0;
                            var var450: CdInst;
                            var450 = levelCd5._getCdObject(var434);
                            if (var450 != null && var448 < var450.frames && false) {
                            } else {
                                if (var448 <= 0.0) {
                                    if (var450 != null) {
                                        var cdList5: Array<CdInst>;
                                        cdList5 = cast levelCd5.cdList;
                                        levelCd5.cdList.remove(var450);
                                        var450.frames = 0.0;
                                        var450.cb = null;
                                        var fastCheck6: haxe.ds.IntMap<Dynamic>;
                                        fastCheck6 = levelCd5.fastCheck;
                                        var26 = var450.k;
                                        fastCheck6.remove(var26);
                                    }
                                } else {
                                    levelCd5.fastCheck.set(var434, true);
                                    if (var450 != null) {
                                        var450.frames = var448;
                                    } else {
                                        var26 = levelCd5.cdList.push(new CdInst(var434, var448));
                                    }
                                }
                                if (null != null) {
                                    if (var448 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var466: CdInst;
                                        var466 = levelCd5._getCdObject(var434);
                                        if (var466 == null) {
                                            var26 = var434;
                                            var var468: hl.Ref<Int>;
                                            var468 = new hl.Ref(var26);
                                            var var469: hl.Bytes;
                                            var469 = Native.n6267_itos(var26, var468);
                                            var var471: String;
                                            var471 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var469, var26));
                                            var var473: String;
                                            var473 = var471 + "): cooldown ";
                                            var26 = var434;
                                            var var474: hl.Ref<Int>;
                                            var474 = new hl.Ref(var26);
                                            var var475: hl.Bytes;
                                            var475 = Native.n6267_itos(var26, var474);
                                            throw var473 + (@:privateAccess String.__alloc__(var475, var26)) + " isn't running";
                                        }
                                        var466.cb = null;
                                    }
                                }
                            }
                            var442 = false;
                        }
                        if (!var442) {
                            var e4Frames: Float;
                            e4Frames = e4.frames;
                            var var482: Float;
                            var482 = e4.frames / 60.0;
                            var e4Level19: pr.Level;
                            e4Level19 = e4.level;
                            var26 = e4.cx;
                            var26 -= 1;
                            var28 = e4.cy;
                            var map5: LevelMap;
                            map5 = e4Level19.map;
                            var57 = 0;
                            var var39: tool.LevelAreaAffect;
                            if (var26 >= var57 && var26 < map5.wid && var28 >= 0 && var28 < map5.hei) {
                                var fastAoeAccess2: Array<tool.LevelAreaAffect>;
                                fastAoeAccess2 = cast e4Level19.fastAoeAccess;
                                var map6: LevelMap;
                                map6 = e4Level19.map;
                                var61 = e4Level19.map.wid;
                                var57 = var28 * var61;
                                var43 = var26 + var57;
                                var39 = fastAoeAccess2[var43];
                            } else {
                                var39 = null;
                            }
                            var e4Level2: pr.Level;
                            e4Level2 = e4.level;
                            var43 = e4.cx;
                            var57 = 1;
                            var43 += var57;
                            var57 = e4.cy;
                            var var75: tool.LevelAreaAffect;
                            if (var43 >= 0 && var43 < e4Level2.map.wid && var57 >= 0 && var57 < e4Level2.map.hei) {
                                var fastAoeAccess3: Array<tool.LevelAreaAffect>;
                                fastAoeAccess3 = cast e4Level2.fastAoeAccess;
                                var map2: LevelMap;
                                map2 = e4Level2.map;
                                var var495: Int;
                                var495 = var57 * e4Level2.map.wid;
                                var61 = var43 + var495;
                                var75 = fastAoeAccess3[var61];
                            } else {
                                var75 = null;
                            }
                            var e4Level3: pr.Level;
                            e4Level3 = e4.level;
                            var61 = e4.cx;
                            var e4Cy: Int;
                            e4Cy = e4.cy;
                            var var501: Int;
                            var501 = e4.cy - 1;
                            var var79: tool.LevelAreaAffect;
                            if (var61 >= 0 && var61 < e4Level3.map.wid && var501 >= 0 && var501 < e4Level3.map.hei) {
                                var fastAoeAccess4: Array<tool.LevelAreaAffect>;
                                fastAoeAccess4 = cast e4Level3.fastAoeAccess;
                                var map3: LevelMap;
                                map3 = e4Level3.map;
                                var var508: Int;
                                var508 = var61 + var501 * e4Level3.map.wid;
                                var79 = fastAoeAccess4[var508];
                            } else {
                                var79 = null;
                            }
                            var e4Level4: pr.Level;
                            e4Level4 = e4.level;
                            var e4Cx: Int;
                            e4Cx = e4.cx;
                            var e4Cy2: Int;
                            e4Cy2 = e4.cy;
                            var var515: Int;
                            var515 = e4.cy + 1;
                            var var84: tool.LevelAreaAffect;
                            if (e4Cx >= 0 && e4Cx < e4Level4.map.wid && var515 >= 0 && var515 < e4Level4.map.hei) {
                                var map4: LevelMap;
                                map4 = e4Level4.map;
                                var84 = e4Level4.fastAoeAccess[e4Cx + var515 * e4Level4.map.wid];
                            } else {
                                var84 = null;
                            }
                            var e4Level5: pr.Level;
                            e4Level5 = e4.level;
                            var levelFx2: Fx;
                            levelFx2 = e4.level.fx;
                            var e4Cx2: Int;
                            e4Cx2 = e4.cx;
                            var e4Cx3: Float;
                            e4Cx3 = e4.cx;
                            var e4Cy3: Int;
                            e4Cy3 = e4.cy;
                            levelFx2.aoePoisonOptimized((e4Cx3 + 0.5) * 24.0, (e4.cy + 0.5) * 24.0, (var482 < 0.3 ? 0.3 : (var482 > 1.0 ? 1.0 : var482)), (var39 != null && var39.a == 90 ? 1 : 0) + (var75 != null && var75.a == 90 ? 1 : 0) + (var79 != null && var79.a == 90 ? 1 : 0) + (var84 != null && var84.a == 90 ? 1 : 0));
                        }
                    case 92:
                        e4Level20 = e4.level;
                        levelCd7 = e4.level.cd;
                        var26 = e4.cx;
                        var28 = e4.cy;
                        e4Level21 = e4.level;
                        var43 = e4.level.map.wid;
                        var28 *= var43;
                        var26 += var28;
                        var26 = var26 & 4194303;
                        var562 = 754974720 | var26;
                        e4Level22 = e4.level;
                        levelCd8 = e4.level.cd;
                        baseFps5 = levelCd8.baseFps;
                        var567 = 0.09 * levelCd8.baseFps;
                        fastCheck7 = levelCd7.fastCheck;
                        exists5 = levelCd7.fastCheck.exists(var562);
                        if (exists5) {
                            var570 = true;
                        } else {
                            var var574: Float;
                            var574 = Math.ffloor(var567 * 1000.0);
                            var var576: Float;
                            var576 = var574 / 1000.0;
                            var var578: CdInst;
                            var578 = levelCd7._getCdObject(var562);
                            if (var578 != null && var576 < var578.frames && false) {
                            } else {
                                if (var576 <= 0.0) {
                                    if (var578 != null) {
                                        var cdList6: Array<CdInst>;
                                        cdList6 = cast levelCd7.cdList;
                                        levelCd7.cdList.remove(var578);
                                        var578.frames = 0.0;
                                        var578.cb = null;
                                        var fastCheck8: haxe.ds.IntMap<Dynamic>;
                                        fastCheck8 = levelCd7.fastCheck;
                                        var26 = var578.k;
                                        fastCheck8.remove(var26);
                                    }
                                } else {
                                    levelCd7.fastCheck.set(var562, true);
                                    if (var578 != null) {
                                        var578.frames = var576;
                                    } else {
                                        var26 = levelCd7.cdList.push(new CdInst(var562, var576));
                                    }
                                }
                                if (null != null) {
                                    if (var576 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var594: CdInst;
                                        var594 = levelCd7._getCdObject(var562);
                                        if (var594 == null) {
                                            var26 = var562;
                                            var var596: hl.Ref<Int>;
                                            var596 = new hl.Ref(var26);
                                            var var597: hl.Bytes;
                                            var597 = Native.n6267_itos(var26, var596);
                                            var var599: String;
                                            var599 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var597, var26));
                                            var var601: String;
                                            var601 = var599 + "): cooldown ";
                                            var26 = var562;
                                            var var602: hl.Ref<Int>;
                                            var602 = new hl.Ref(var26);
                                            var var603: hl.Bytes;
                                            var603 = Native.n6267_itos(var26, var602);
                                            throw var601 + (@:privateAccess String.__alloc__(var603, var26)) + " isn't running";
                                        }
                                        var594.cb = null;
                                    }
                                }
                            }
                            var570 = false;
                        }
                        if (!var570) {
                            var e4Level23: pr.Level;
                            e4Level23 = e4.level;
                            var levelFx3: Fx;
                            levelFx3 = e4.level.fx;
                            var26 = e4.cx;
                            var var610: Float;
                            var610 = var26;
                            var26 = e4.cy;
                            var var615: Float;
                            var615 = var26;
                            levelFx3.aoeIce((var610 + 0.5) * 24.0, (var615 + 0.5) * 24.0);
                        }
                    case 93:
                        e4Level24 = e4.level;
                        levelCd9 = e4.level.cd;
                        var26 = e4.cx;
                        var28 = e4.cy;
                        e4Level25 = e4.level;
                        var43 = e4.level.map.wid;
                        var28 *= var43;
                        var26 += var28;
                        var26 = var26 & 4194303;
                        var625 = 754974720 | var26;
                        e4Level26 = e4.level;
                        levelCd10 = e4.level.cd;
                        baseFps6 = levelCd10.baseFps;
                        var630 = 0.09 * levelCd10.baseFps;
                        fastCheck9 = levelCd9.fastCheck;
                        exists6 = levelCd9.fastCheck.exists(var625);
                        if (exists6) {
                            var633 = true;
                        } else {
                            var var637: Float;
                            var637 = Math.ffloor(var630 * 1000.0);
                            var var639: Float;
                            var639 = var637 / 1000.0;
                            var var641: CdInst;
                            var641 = levelCd9._getCdObject(var625);
                            if (var641 != null && var639 < var641.frames && false) {
                            } else {
                                if (var639 <= 0.0) {
                                    if (var641 != null) {
                                        var cdList7: Array<CdInst>;
                                        cdList7 = cast levelCd9.cdList;
                                        levelCd9.cdList.remove(var641);
                                        var641.frames = 0.0;
                                        var641.cb = null;
                                        var fastCheck10: haxe.ds.IntMap<Dynamic>;
                                        fastCheck10 = levelCd9.fastCheck;
                                        var26 = var641.k;
                                        fastCheck10.remove(var26);
                                    }
                                } else {
                                    levelCd9.fastCheck.set(var625, true);
                                    if (var641 != null) {
                                        var641.frames = var639;
                                    } else {
                                        var26 = levelCd9.cdList.push(new CdInst(var625, var639));
                                    }
                                }
                                if (null != null) {
                                    if (var639 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var657: CdInst;
                                        var657 = levelCd9._getCdObject(var625);
                                        if (var657 == null) {
                                            var26 = var625;
                                            var var659: hl.Ref<Int>;
                                            var659 = new hl.Ref(var26);
                                            var var660: hl.Bytes;
                                            var660 = Native.n6267_itos(var26, var659);
                                            var var662: String;
                                            var662 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var660, var26));
                                            var var664: String;
                                            var664 = var662 + "): cooldown ";
                                            var26 = var625;
                                            var var665: hl.Ref<Int>;
                                            var665 = new hl.Ref(var26);
                                            var var666: hl.Bytes;
                                            var666 = Native.n6267_itos(var26, var665);
                                            throw var664 + (@:privateAccess String.__alloc__(var666, var26)) + " isn't running";
                                        }
                                        var657.cb = null;
                                    }
                                }
                            }
                            var633 = false;
                        }
                        if (!var633) {
                            var e4Level27: pr.Level;
                            e4Level27 = e4.level;
                            var levelFx4: Fx;
                            levelFx4 = e4.level.fx;
                            var26 = e4.cx;
                            var var673: Float;
                            var673 = var26;
                            var26 = e4.cy;
                            var var678: Float;
                            var678 = var26;
                            levelFx4.aoeElectricity((var673 + 0.5) * 24.0, (var678 + 0.5) * 24.0);
                            var e4PrevAffect3: Null<Int>;
                            e4PrevAffect3 = e4.prevAffect;
                            var26 = 137;
                            var var684: Null<Int>;
                            var684 = var26;
                            if (e4PrevAffect3 == var684) {
                                var e4Level28: pr.Level;
                                e4Level28 = e4.level;
                                var levelFx5: Fx;
                                levelFx5 = e4.level.fx;
                                var26 = e4.cx;
                                var var687: Float;
                                var687 = var26;
                                var26 = e4.cy;
                                var26 += 1;
                                var26 *= 24;
                                var var692: Float;
                                var692 = var26;
                                var26 = 52977;
                                levelFx5.aoeOil((var687 + 0.5) * 24.0, var692, var26, 24045);
                            }
                        }
                    case 94:
                        e4Level29 = e4.level;
                        levelCd11 = e4.level.cd;
                        var43 = e4.cx;
                        var57 = e4.cy;
                        e4Level30 = e4.level;
                        var61 = e4.level.map.wid;
                        var57 *= var61;
                        var43 += var57;
                        var57 = 4194303;
                        var43 = var43 & var57;
                        var699 = 754974720 | var43;
                        e4Level31 = e4.level;
                        levelCd12 = e4.level.cd;
                        baseFps7 = levelCd12.baseFps;
                        var704 = 0.09 * levelCd12.baseFps;
                        fastCheck11 = levelCd11.fastCheck;
                        exists7 = levelCd11.fastCheck.exists(var699);
                        if (exists7) {
                            var707 = true;
                        } else {
                            var var711: Float;
                            var711 = Math.ffloor(var704 * 1000.0);
                            var var713: Float;
                            var713 = var711 / 1000.0;
                            var var715: CdInst;
                            var715 = levelCd11._getCdObject(var699);
                            if (var715 != null && var713 < var715.frames && false) {
                            } else {
                                if (var713 <= 0.0) {
                                    if (var715 != null) {
                                        var cdList8: Array<CdInst>;
                                        cdList8 = cast levelCd11.cdList;
                                        levelCd11.cdList.remove(var715);
                                        var715.frames = 0.0;
                                        var715.cb = null;
                                        var fastCheck12: haxe.ds.IntMap<Dynamic>;
                                        fastCheck12 = levelCd11.fastCheck;
                                        var43 = var715.k;
                                        fastCheck12.remove(var43);
                                    }
                                } else {
                                    levelCd11.fastCheck.set(var699, true);
                                    if (var715 != null) {
                                        var715.frames = var713;
                                    } else {
                                        var43 = levelCd11.cdList.push(new CdInst(var699, var713));
                                    }
                                }
                                if (null != null) {
                                    if (var713 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var731: CdInst;
                                        var731 = levelCd11._getCdObject(var699);
                                        if (var731 == null) {
                                            var43 = var699;
                                            var var733: hl.Ref<Int>;
                                            var733 = new hl.Ref(var43);
                                            var var734: hl.Bytes;
                                            var734 = Native.n6267_itos(var43, var733);
                                            var var736: String;
                                            var736 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var734, var43));
                                            var var738: String;
                                            var738 = var736 + "): cooldown ";
                                            var43 = var699;
                                            var var739: hl.Ref<Int>;
                                            var739 = new hl.Ref(var43);
                                            var var740: hl.Bytes;
                                            var740 = Native.n6267_itos(var43, var739);
                                            throw var738 + (@:privateAccess String.__alloc__(var740, var43)) + " isn't running";
                                        }
                                        var731.cb = null;
                                    }
                                }
                            }
                            var707 = false;
                        }
                        if (!var707) {
                            var e4Level32: pr.Level;
                            e4Level32 = e4.level;
                            var levelMap4: LevelMap;
                            levelMap4 = e4.level.map;
                            var43 = 5;
                            var57 = e4.cx;
                            var61 = e4.cy;
                            var wid4: Int;
                            wid4 = levelMap4.wid;
                            var61 *= levelMap4.wid;
                            var57 += var61;
                            var var750: Bool;
                            if (var57 >= levelMap4.fastSpots.length) {
                                var750 = false;
                            } else {
                                var fastSpots4: Array<SpotFlags>;
                                fastSpots4 = cast levelMap4.fastSpots;
                                var var753: SpotFlags;
                                var753 = levelMap4.fastSpots[var57];
                                if (var753 != null) {
                                    if (var43 > 31) {
                                        var61 = var753.high;
                                    } else {
                                        var61 = var753.low;
                                    }
                                    var var758: Int;
                                    var758 = 1 << var43;
                                    var61 = var61 & var758;
                                    var750 = var61 != 0;
                                } else {
                                    var750 = false;
                                }
                            }
                            var e4Level33: pr.Level;
                            e4Level33 = e4.level;
                            var levelFx6: Fx;
                            levelFx6 = e4.level.fx;
                            var61 = e4.cx;
                            var var762: Float;
                            var762 = var61;
                            var61 = e4.cy;
                            var61 += 1;
                            var61 *= 24;
                            var var769: Float;
                            var769 = var61;
                            levelFx6.aoeOil((var762 + 0.5) * 24.0, var769 - (var750 ? 19.200000000000003 : 0.0));
                        }
                    case 119:
                        e4Level34 = e4.level;
                        levelCd13 = e4.level.cd;
                        var43 = e4.cx;
                        var57 = e4.cy;
                        e4Level35 = e4.level;
                        var61 = e4.level.map.wid;
                        var57 *= var61;
                        var43 += var57;
                        var57 = 4194303;
                        var43 = var43 & var57;
                        var779 = 754974720 | var43;
                        e4Level36 = e4.level;
                        levelCd14 = e4.level.cd;
                        baseFps8 = levelCd14.baseFps;
                        var784 = 0.4 * levelCd14.baseFps;
                        fastCheck13 = levelCd13.fastCheck;
                        exists8 = levelCd13.fastCheck.exists(var779);
                        if (exists8) {
                            var787 = true;
                        } else {
                            var var791: Float;
                            var791 = Math.ffloor(var784 * 1000.0);
                            var var793: Float;
                            var793 = var791 / 1000.0;
                            var var795: CdInst;
                            var795 = levelCd13._getCdObject(var779);
                            if (var795 != null && var793 < var795.frames && false) {
                            } else {
                                if (var793 <= 0.0) {
                                    if (var795 != null) {
                                        var cdList9: Array<CdInst>;
                                        cdList9 = cast levelCd13.cdList;
                                        levelCd13.cdList.remove(var795);
                                        var795.frames = 0.0;
                                        var795.cb = null;
                                        var fastCheck14: haxe.ds.IntMap<Dynamic>;
                                        fastCheck14 = levelCd13.fastCheck;
                                        var43 = var795.k;
                                        fastCheck14.remove(var43);
                                    }
                                } else {
                                    levelCd13.fastCheck.set(var779, true);
                                    if (var795 != null) {
                                        var795.frames = var793;
                                    } else {
                                        var43 = levelCd13.cdList.push(new CdInst(var779, var793));
                                    }
                                }
                                if (null != null) {
                                    if (var793 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var811: CdInst;
                                        var811 = levelCd13._getCdObject(var779);
                                        if (var811 == null) {
                                            var43 = var779;
                                            var var813: hl.Ref<Int>;
                                            var813 = new hl.Ref(var43);
                                            var var814: hl.Bytes;
                                            var814 = Native.n6267_itos(var43, var813);
                                            var var816: String;
                                            var816 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var814, var43));
                                            var var818: String;
                                            var818 = var816 + "): cooldown ";
                                            var43 = var779;
                                            var var819: hl.Ref<Int>;
                                            var819 = new hl.Ref(var43);
                                            var var820: hl.Bytes;
                                            var820 = Native.n6267_itos(var43, var819);
                                            throw var818 + (@:privateAccess String.__alloc__(var820, var43)) + " isn't running";
                                        }
                                        var811.cb = null;
                                    }
                                }
                            }
                            var787 = false;
                        }
                        if (!var787) {
                            var e4Frames2: Float;
                            e4Frames2 = e4.frames;
                            var var827: Float;
                            var827 = e4.frames / 60.0;
                            var e4Level37: pr.Level;
                            e4Level37 = e4.level;
                            var43 = e4.cx;
                            var57 = 1;
                            var43 -= var57;
                            var57 = e4.cy;
                            var var839: tool.LevelAreaAffect;
                            if (var43 >= 0 && var43 < e4Level37.map.wid && var57 >= 0 && var57 < e4Level37.map.hei) {
                                var fastAoeAccess5: Array<tool.LevelAreaAffect>;
                                fastAoeAccess5 = cast e4Level37.fastAoeAccess;
                                var map7: LevelMap;
                                map7 = e4Level37.map;
                                var var837: Int;
                                var837 = var57 * e4Level37.map.wid;
                                var61 = var43 + var837;
                                var839 = fastAoeAccess5[var61];
                            } else {
                                var839 = null;
                            }
                            var e4Level38: pr.Level;
                            e4Level38 = e4.level;
                            var61 = e4.cx;
                            var61 += 1;
                            var e4Cy4: Int;
                            e4Cy4 = e4.cy;
                            var var856: tool.LevelAreaAffect;
                            if (var61 >= 0 && var61 < e4Level38.map.wid && e4Cy4 >= 0 && e4Cy4 < e4Level38.map.hei) {
                                var fastAoeAccess6: Array<tool.LevelAreaAffect>;
                                fastAoeAccess6 = cast e4Level38.fastAoeAccess;
                                var map8: LevelMap;
                                map8 = e4Level38.map;
                                var var854: Int;
                                var854 = var61 + e4Cy4 * e4Level38.map.wid;
                                var856 = fastAoeAccess6[var854];
                            } else {
                                var856 = null;
                            }
                            var e4Level39: pr.Level;
                            e4Level39 = e4.level;
                            var e4Cx4: Int;
                            e4Cx4 = e4.cx;
                            var e4Cy5: Int;
                            e4Cy5 = e4.cy;
                            var var863: Int;
                            var863 = e4.cy - 1;
                            var var875: tool.LevelAreaAffect;
                            if (e4Cx4 >= 0 && e4Cx4 < e4Level39.map.wid && var863 >= 0 && var863 < e4Level39.map.hei) {
                                var map9: LevelMap;
                                map9 = e4Level39.map;
                                var875 = e4Level39.fastAoeAccess[e4Cx4 + var863 * e4Level39.map.wid];
                            } else {
                                var875 = null;
                            }
                            var e4Level40: pr.Level;
                            e4Level40 = e4.level;
                            var e4Cx5: Int;
                            e4Cx5 = e4.cx;
                            var e4Cy6: Int;
                            e4Cy6 = e4.cy;
                            var var882: Int;
                            var882 = e4.cy + 1;
                            var var892: tool.LevelAreaAffect;
                            if (e4Cx5 >= 0 && e4Cx5 < e4Level40.map.wid && var882 >= 0 && var882 < e4Level40.map.hei) {
                                var map10: LevelMap;
                                map10 = e4Level40.map;
                                var892 = e4Level40.fastAoeAccess[e4Cx5 + var882 * e4Level40.map.wid];
                            } else {
                                var892 = null;
                            }
                            var e4Level41: pr.Level;
                            e4Level41 = e4.level;
                            var levelFx7: Fx;
                            levelFx7 = e4.level.fx;
                            var e4Cx6: Int;
                            e4Cx6 = e4.cx;
                            var e4Cx7: Float;
                            e4Cx7 = e4.cx;
                            var e4Cy7: Int;
                            e4Cy7 = e4.cy;
                            levelFx7.aoeBleedOptimized((e4Cx7 + 0.5) * 24.0, (e4.cy + 0.5) * 24.0, (var827 < 0.4 ? 0.4 : (var827 > 1.2 ? 1.2 : var827)), (var839 != null && var839.a == 90 ? 1 : 0) + (var856 != null && var856.a == 90 ? 1 : 0) + (var875 != null && var875.a == 90 ? 1 : 0) + (var892 != null && var892.a == 90 ? 1 : 0));
                        }
                    case 137:
                        e4Level42 = e4.level;
                        levelCd15 = e4.level.cd;
                        var43 = e4.cx;
                        var57 = e4.cy;
                        e4Level43 = e4.level;
                        var61 = e4.level.map.wid;
                        var57 *= var61;
                        var43 += var57;
                        var57 = 4194303;
                        var43 = var43 & var57;
                        var932 = 754974720 | var43;
                        e4Level44 = e4.level;
                        levelCd16 = e4.level.cd;
                        baseFps9 = levelCd16.baseFps;
                        var937 = 0.09 * levelCd16.baseFps;
                        fastCheck15 = levelCd15.fastCheck;
                        exists9 = levelCd15.fastCheck.exists(var932);
                        if (exists9) {
                            var940 = true;
                        } else {
                            var var944: Float;
                            var944 = Math.ffloor(var937 * 1000.0);
                            var var946: Float;
                            var946 = var944 / 1000.0;
                            var var948: CdInst;
                            var948 = levelCd15._getCdObject(var932);
                            if (var948 != null && var946 < var948.frames && false) {
                            } else {
                                if (var946 <= 0.0) {
                                    if (var948 != null) {
                                        var cdList10: Array<CdInst>;
                                        cdList10 = cast levelCd15.cdList;
                                        levelCd15.cdList.remove(var948);
                                        var948.frames = 0.0;
                                        var948.cb = null;
                                        var fastCheck16: haxe.ds.IntMap<Dynamic>;
                                        fastCheck16 = levelCd15.fastCheck;
                                        var43 = var948.k;
                                        fastCheck16.remove(var43);
                                    }
                                } else {
                                    levelCd15.fastCheck.set(var932, true);
                                    if (var948 != null) {
                                        var948.frames = var946;
                                    } else {
                                        var43 = levelCd15.cdList.push(new CdInst(var932, var946));
                                    }
                                }
                                if (null != null) {
                                    if (var946 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var964: CdInst;
                                        var964 = levelCd15._getCdObject(var932);
                                        if (var964 == null) {
                                            var43 = var932;
                                            var var966: hl.Ref<Int>;
                                            var966 = new hl.Ref(var43);
                                            var var967: hl.Bytes;
                                            var967 = Native.n6267_itos(var43, var966);
                                            var var969: String;
                                            var969 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var967, var43));
                                            var var971: String;
                                            var971 = var969 + "): cooldown ";
                                            var43 = var932;
                                            var var972: hl.Ref<Int>;
                                            var972 = new hl.Ref(var43);
                                            var var973: hl.Bytes;
                                            var973 = Native.n6267_itos(var43, var972);
                                            throw var971 + (@:privateAccess String.__alloc__(var973, var43)) + " isn't running";
                                        }
                                        var964.cb = null;
                                    }
                                }
                            }
                            var940 = false;
                        }
                        if (!var940) {
                            var e4Level45: pr.Level;
                            e4Level45 = e4.level;
                            var levelFx8: Fx;
                            levelFx8 = e4.level.fx;
                            var43 = e4.cx;
                            var var980: Float;
                            var980 = var43;
                            var43 = e4.cy;
                            var57 = 1;
                            var43 += var57;
                            var57 = 24;
                            var43 *= var57;
                            var var985: Float;
                            var985 = var43;
                            var43 = 52977;
                            var57 = 24045;
                            levelFx8.aoeOil((var980 + 0.5) * 24.0, var985, var43, var57);
                        }
                }
                var e4A2: Int = e4.a;
                var61 = 88;
                var var1045: Bool;
                if (e4A2 == var61) {
                    var e4Level46: pr.Level;
                    e4Level46 = e4.level;
                    var levelCd17: Cooldown;
                    levelCd17 = e4.level.cd;
                    var61 = e4.cx;
                    var e4Level47: pr.Level;
                    e4Level47 = e4.level;
                    var levelMap5: LevelMap;
                    levelMap5 = e4.level.map;
                    var wid5: Int;
                    wid5 = levelMap5.wid;
                    var61 += e4.cy * levelMap5.wid;
                    var61 = var61 & 4194303;
                    var var998: Int;
                    var998 = 0 | var61;
                    var e4Level48: pr.Level;
                    e4Level48 = e4.level;
                    var levelCd18: Cooldown;
                    levelCd18 = e4.level.cd;
                    var baseFps10: Float;
                    baseFps10 = levelCd18.baseFps;
                    var var1003: Float;
                    var1003 = 0.15 * levelCd18.baseFps;
                    var fastCheck17: haxe.ds.IntMap<Dynamic>;
                    fastCheck17 = levelCd17.fastCheck;
                    var exists10: Bool;
                    exists10 = levelCd17.fastCheck.exists(var998);
                    var var1006: Bool;
                    if (exists10) {
                        var1006 = true;
                    } else {
                        var var1010: Float;
                        var1010 = Math.ffloor(var1003 * 1000.0);
                        var var1012: Float;
                        var1012 = var1010 / 1000.0;
                        var var1014: CdInst;
                        var1014 = levelCd17._getCdObject(var998);
                        if (var1014 != null && var1012 < var1014.frames && false) {
                        } else {
                            if (var1012 <= 0.0) {
                                if (var1014 != null) {
                                    var cdList11: Array<CdInst>;
                                    cdList11 = cast levelCd17.cdList;
                                    levelCd17.cdList.remove(var1014);
                                    var1014.frames = 0.0;
                                    var1014.cb = null;
                                    var fastCheck18: haxe.ds.IntMap<Dynamic>;
                                    fastCheck18 = levelCd17.fastCheck;
                                    var61 = var1014.k;
                                    fastCheck18.remove(var61);
                                }
                            } else {
                                levelCd17.fastCheck.set(var998, true);
                                if (var1014 != null) {
                                    var1014.frames = var1012;
                                } else {
                                    var61 = levelCd17.cdList.push(new CdInst(var998, var1012));
                                }
                            }
                            if (null != null) {
                                if (var1012 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var var1030: CdInst;
                                    var1030 = levelCd17._getCdObject(var998);
                                    if (var1030 == null) {
                                        var61 = var998;
                                        var var1032: hl.Ref<Int>;
                                        var1032 = new hl.Ref(var61);
                                        var var1033: hl.Bytes;
                                        var1033 = Native.n6267_itos(var61, var1032);
                                        var var1035: String;
                                        var1035 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var1033, var61));
                                        var var1037: String;
                                        var1037 = var1035 + "): cooldown ";
                                        var61 = var998;
                                        var var1038: hl.Ref<Int>;
                                        var1038 = new hl.Ref(var61);
                                        var var1039: hl.Bytes;
                                        var1039 = Native.n6267_itos(var61, var1038);
                                        throw var1037 + (@:privateAccess String.__alloc__(var1039, var61)) + " isn't running";
                                    }
                                    var1030.cb = null;
                                }
                            }
                        }
                        var1006 = false;
                    }
                    var1045 = !var1006;
                } else {
                    var1045 = false;
                }
                if (var1045) {
                    var e4Level49: pr.Level;
                    e4Level49 = e4.level;
                    var e4Cx8: Int;
                    e4Cx8 = e4.cx;
                    var61 = 1;
                    var var1049: Int;
                    var1049 = e4Cx8 - var61;
                    var61 = e4.cy;
                    var61 += -2;
                    var e4AValue: Float;
                    e4AValue = e4.aValue;
                    e4Level49.addTickAreaAffectS(var1049, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level50: pr.Level;
                    e4Level50 = e4.level;
                    var e4Cx9: Int;
                    e4Cx9 = e4.cx;
                    var61 = 1;
                    var var1056: Int;
                    var1056 = e4Cx9 + var61;
                    var61 = e4.cy;
                    var61 += -2;
                    var e4AValue2: Float;
                    e4AValue2 = e4.aValue;
                    e4Level50.addTickAreaAffectS(var1056, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level51: pr.Level;
                    e4Level51 = e4.level;
                    var e4Cx10: Int;
                    e4Cx10 = e4.cx;
                    var61 = 1;
                    var var1063: Int;
                    var1063 = e4Cx10 - var61;
                    var61 = e4.cy;
                    var61 += -1;
                    var e4AValue3: Float;
                    e4AValue3 = e4.aValue;
                    e4Level51.addTickAreaAffectS(var1063, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level52: pr.Level;
                    e4Level52 = e4.level;
                    var e4Cx11: Int;
                    e4Cx11 = e4.cx;
                    var61 = 1;
                    var var1070: Int;
                    var1070 = e4Cx11 + var61;
                    var61 = e4.cy;
                    var61 += -1;
                    var e4AValue4: Float;
                    e4AValue4 = e4.aValue;
                    e4Level52.addTickAreaAffectS(var1070, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level53: pr.Level;
                    e4Level53 = e4.level;
                    var e4Cx12: Int;
                    e4Cx12 = e4.cx;
                    var61 = 1;
                    var var1077: Int;
                    var1077 = e4Cx12 - var61;
                    var61 = e4.cy;
                    var e4AValue5: Float;
                    e4AValue5 = e4.aValue;
                    e4Level53.addTickAreaAffectS(var1077, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level54: pr.Level;
                    e4Level54 = e4.level;
                    var e4Cx13: Int;
                    e4Cx13 = e4.cx;
                    var61 = 1;
                    var var1083: Int;
                    var1083 = e4Cx13 + var61;
                    var61 = e4.cy;
                    var e4AValue6: Float;
                    e4AValue6 = e4.aValue;
                    e4Level54.addTickAreaAffectS(var1083, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level55: pr.Level;
                    e4Level55 = e4.level;
                    var e4Cx14: Int;
                    e4Cx14 = e4.cx;
                    var61 = 1;
                    var var1089: Int;
                    var1089 = e4Cx14 - var61;
                    var61 = e4.cy;
                    var61 += 1;
                    var e4AValue7: Float;
                    e4AValue7 = e4.aValue;
                    e4Level55.addTickAreaAffectS(var1089, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level56: pr.Level;
                    e4Level56 = e4.level;
                    var e4Cx15: Int;
                    e4Cx15 = e4.cx;
                    var61 = 1;
                    var var1096: Int;
                    var1096 = e4Cx15 + var61;
                    var61 = e4.cy;
                    var61 += 1;
                    var e4AValue8: Float;
                    e4AValue8 = e4.aValue;
                    e4Level56.addTickAreaAffectS(var1096, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level57: pr.Level;
                    e4Level57 = e4.level;
                    var e4Cx16: Int;
                    e4Cx16 = e4.cx;
                    var61 = 1;
                    var var1103: Int;
                    var1103 = e4Cx16 - var61;
                    var61 = e4.cy;
                    var61 += 2;
                    var e4AValue9: Float;
                    e4AValue9 = e4.aValue;
                    e4Level57.addTickAreaAffectS(var1103, var61, e4.a, e4.aDurationS, e4.aValue);
                    var e4Level58: pr.Level;
                    e4Level58 = e4.level;
                    var e4Cx17: Int;
                    e4Cx17 = e4.cx;
                    var61 = 1;
                    var var1110: Int;
                    var1110 = e4Cx17 + var61;
                    var61 = e4.cy;
                    var61 += 2;
                    e4Level58.addTickAreaAffectS(var1110, var61, e4.a, e4.aDurationS, e4.aValue);
                }
                var e4Frames3: Float = e4.frames;
                e4.frames -= tmod2;
                if (e4.frames <= 0.0 && e4.cx + e4.cy * e4.level.map.wid < e4.level.fastAoeAccess.length) {
                    var e4Level59: pr.Level;
                    e4Level59 = e4.level;
                    var levelFastAoeAccess: Array<tool.LevelAreaAffect>;
                    levelFastAoeAccess = cast e4.level.fastAoeAccess;
                    var e4Cx18: Int;
                    e4Cx18 = e4.cx;
                    var61 = e4.cy;
                    var e4Level60: pr.Level;
                    e4Level60 = e4.level;
                    var levelMap6: LevelMap;
                    levelMap6 = e4.level.map;
                    var wid6: Int;
                    wid6 = levelMap6.wid;
                    var61 *= levelMap6.wid;
                    var var1132: Int;
                    var1132 = e4Cx18 + var61;
                    var61 = levelFastAoeAccess.length;
                    levelFastAoeAccess[var1132] = null;
                }
            }
        }
        var var1135: Int = 0;
        var loreManagers4: Array<LoreManager> = cast this.loreManagers;
        while (true) {
            var61 = loreManagers4.length;
            if (var1135 >= var61) {
                break;
            }
            var61 = loreManagers4.length;
            if ((var1135 : UInt) >= (var61 : UInt)) {
                e2 = null;
            } else {
                var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast loreManagers4 : hl.types.ArrayObj<Dynamic>).array);
                e2 = loreManagers4[var1135];
            }
            var1135++;
            var e2Level: pr.Level = e2.level;
            var e2Viewport: Viewport = e2.get_viewport();
            var e2R: Room = e2.r;
            var rX: Int = e2.r.x;
            var61 = 24;
            var var1142: Int = rX * var61;
            var var1143: Float = var1142;
            var e2R2: Room = e2.r;
            var rY: Int = e2.r.y;
            var61 = 24;
            var var1146: Int = rY * var61;
            var var1147: Float = var1146;
            var x2: Float = e2Viewport.x;
            var61 = e2Viewport.wid;
            var61 = var61 >> 1;
            var var1151: Float = var61;
            var var1152: Float = x2 + var1151;
            var var1153: Float = cast 100;
            var var1165: Bool;
            if (!(var1152 + var1153 < var1143) && !(var1143 + e2.r.wid * 24 < e2Viewport.x - (e2Viewport.wid >> 1) - (cast 100))) {
                var y2: Float = e2Viewport.y;
                var61 = e2Viewport.hei;
                var61 = var61 >> 1;
                var var1168: Float = var61;
                var1165 = !(y2 + var1168 + (cast 100) < var1147) && !(var1147 + e2.r.hei * 24 < e2Viewport.y - (e2Viewport.hei >> 1) - (cast 100));
            } else {
                var1165 = false;
            }
            e2.set_visible(var1165);
            if (e2.visible) {
                e2.postUpdate(this.tmod);
            }
        }
        this.powersLocked = true;
        var var1186: Int = 0;
        var powers2: Array<Power> = cast this.powers;
        while (true) {
            var61 = powers2.length;
            if (var1186 >= var61) {
                break;
            }
            var61 = powers2.length;
            var p: Power;
            if ((var1186 : UInt) >= (var61 : UInt)) {
                p = null;
            } else {
                var array3: hl.NativeArray<Dynamic> = (@:privateAccess (cast powers2 : hl.types.ArrayObj<Dynamic>).array);
                p = powers2[var1186];
            }
            var1186++;
            if (!p.destroyed) {
                p.preUpdate();
            }
            if (!p.destroyed) {
                p.update();
            }
        }
        this.powersLocked = false;
        var var1193: Int = 0;
        var flashLights2: Array<FlashLight> = cast this.flashLights;
        while (true) {
            var61 = flashLights2.length;
            if (var1193 >= var61) {
                break;
            }
            var61 = flashLights2.length;
            var e5: FlashLight;
            if ((var1193 : UInt) >= (var61 : UInt)) {
                e5 = null;
            } else {
                var array4: hl.NativeArray<Dynamic> = (@:privateAccess (cast flashLights2 : hl.types.ArrayObj<Dynamic>).array);
                e5 = flashLights2[var1193];
            }
            var1193++;
            e5.update();
        }
        this.newViewportRect.xMin = 0;
        this.newViewportRect.yMin = 0;
        this.newViewportRect.xMax = 99999;
        this.newViewportRect.yMax = 99999;
        var var1204: Int = 0;
        var localViewportLimits2: Array<tool.CRect> = cast this.localViewportLimits;
        while (true) {
            var61 = localViewportLimits2.length;
            if (var1204 >= var61) {
                break;
            }
            var61 = localViewportLimits2.length;
            var limit: tool.CRect;
            if ((var1204 : UInt) >= (var61 : UInt)) {
                limit = null;
            } else {
                var array5: hl.NativeArray<Dynamic> = (@:privateAccess (cast localViewportLimits2 : hl.types.ArrayObj<Dynamic>).array);
                limit = localViewportLimits2[var1204];
            }
            var1204++;
            var viewport10: Viewport = this.viewport;
            var hei2: Int = viewport10.hei;
            var viewportTop: Float = viewport10.realY - viewport10.hei * 0.5;
            var limitCy: Int = limit.cy;
            var61 = limit.hei;
            var var1215: Int = limitCy + var61;
            var61 = 1;
            var var1216: Int = var1215 - var61;
            var61 = 24;
            var bottomP: Int = var1216 * var61;
            var viewport2: Viewport = this.viewport;
            var realY2: Float = viewport2.realY;
            var61 = viewport2.hei;
            var var1218: Float = var61;
            var viewportBottom: Float = realY2 + var1218 * 0.5;
            var61 = limit.cy;
            var topP: Int = var61 * 24;
            var viewport3: Viewport = this.viewport;
            var hei3: Int = viewport3.hei;
            var var1227: Float = viewport3.realY - viewport3.hei * 0.5;
            var limitHei: Int = limit.hei;
            var topIsInside: Bool;
            if ((limit.cy + limit.hei - 1) * 24 >= var1227) {
                var viewport4: Viewport = this.viewport;
                var hei4: Int = viewport4.hei;
                var hei5: Float = viewport4.hei;
                var limitCy2: Int = limit.cy;
                topIsInside = viewport4.realY - hei5 * 0.5 >= limit.cy * 24;
            } else {
                topIsInside = false;
            }
            var viewport11: Viewport = this.viewport;
            var hei6: Int = viewport11.hei;
            var var1254: Float = viewport11.realY + viewport11.hei * 0.5;
            var limitHei2: Int = limit.hei;
            var botIsInside: Bool;
            if ((limit.cy + limit.hei - 1) * 24 >= var1254) {
                var viewport5: Viewport = this.viewport;
                var hei7: Int = viewport5.hei;
                var hei8: Float = viewport5.hei;
                var limitCy3: Int = limit.cy;
                botIsInside = viewport5.realY + hei8 * 0.5 >= limit.cy * 24;
            } else {
                botIsInside = false;
            }
            var limitCy4: Int = limit.cy;
            var limitCy5: Float = limit.cy;
            var limitHei3: Int = limit.hei;
            var var1282: Int = Std.int(limitCy5 + limit.hei * 0.5);
            var viewport12: Viewport = this.viewport;
            var var1286: Float = var1282 * 24;
            var hei9: Int = viewport12.hei;
            var topBotEncapsulated: Bool;
            if (var1286 >= viewport12.realY - viewport12.hei * 0.5) {
                var limitCy6: Int = limit.cy;
                var limitCy7: Float = limit.cy;
                var limitHei4: Int = limit.hei;
                var var1300: Int = Std.int(limitCy7 + limit.hei * 0.5);
                var viewport6: Viewport = this.viewport;
                var hei10: Int = viewport6.hei;
                topBotEncapsulated = var1300 * 24 <= viewport6.realY + viewport6.hei * 0.5;
            } else {
                topBotEncapsulated = false;
            }
            if (topIsInside || botIsInside || topBotEncapsulated) {
                var viewport13: Viewport = this.viewport;
                var wid7: Int = viewport13.wid;
                var var1317: Float = viewport13.oldRealX - viewport13.wid * 0.5;
                var limitWid: Int = limit.wid;
                if (var1317 >= (limit.cx + limit.wid - 1) * 24) {
                    var viewport7: Viewport;
                    viewport7 = this.viewport;
                    var wid8: Int;
                    wid8 = viewport7.wid;
                    var var1331: Float;
                    var1331 = viewport7.realX - viewport7.wid * 0.5;
                    var limitWid2: Int;
                    limitWid2 = limit.wid;
                    if ((limit.cx + limit.wid - 1) * 24 + 24 >= var1331 && this.newViewportRect.xMin < limit.cx + limit.wid - 1) {
                        var newViewportRect2: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                        newViewportRect2 = this.newViewportRect;
                        var limitWid3: Int;
                        limitWid3 = limit.wid;
                        newViewportRect2.xMin = limit.cx + limit.wid - 1;
                    }
                } else {
                    var viewport14: Viewport;
                    viewport14 = this.viewport;
                    var wid9: Int;
                    wid9 = viewport14.wid;
                    var var1361: Float;
                    var1361 = viewport14.oldRealX + viewport14.wid * 0.5;
                    var limitCx: Int;
                    limitCx = limit.cx;
                    if (limit.cx * 24 >= var1361 && this.viewport.realX + this.viewport.wid * 0.5 >= limit.cx * 24 - 24 && limit.cx < this.newViewportRect.xMax) {
                        this.newViewportRect.xMax = limit.cx;
                    }
                }
            }
            var viewport15: Viewport = this.viewport;
            var wid10: Int = viewport15.wid;
            var var1389: Float = viewport15.realX + viewport15.wid * 0.5;
            var limitCx2: Int = limit.cx;
            var rightIsInside: Bool;
            if (var1389 >= limit.cx * 24) {
                var viewport16: Viewport = this.viewport;
                var wid11: Int = viewport16.wid;
                var wid12: Float = viewport16.wid;
                var limitWid4: Int = limit.wid;
                rightIsInside = viewport16.realX + wid12 * 0.5 <= (limit.cx + limit.wid - 1) * 24;
            } else {
                rightIsInside = false;
            }
            var viewport17: Viewport = this.viewport;
            var wid13: Int = viewport17.wid;
            var var1416: Float = viewport17.realX - viewport17.wid * 0.5;
            var limitCx3: Int = limit.cx;
            var leftIsInside: Bool;
            if (var1416 >= limit.cx * 24) {
                var viewport18: Viewport = this.viewport;
                var wid14: Int = viewport18.wid;
                var wid15: Float = viewport18.wid;
                var limitWid5: Int = limit.wid;
                leftIsInside = viewport18.realX - wid15 * 0.5 <= (limit.cx + limit.wid - 1) * 24;
            } else {
                leftIsInside = false;
            }
            var limitCx4: Int = limit.cx;
            var limitCx5: Float = limit.cx;
            var limitWid6: Int = limit.wid;
            var var1444: Int = Std.int(limitCx5 + limit.wid * 0.5);
            var viewport19: Viewport = this.viewport;
            var var1448: Float = var1444 * 24;
            var wid16: Int = viewport19.wid;
            var sidesEncapsulated: Bool;
            if (var1448 >= viewport19.realX - viewport19.wid * 0.5) {
                var limitCx6: Int = limit.cx;
                var limitCx7: Float = limit.cx;
                var limitWid7: Int = limit.wid;
                var var1462: Int = Std.int(limitCx7 + limit.wid * 0.5);
                var viewport8: Viewport = this.viewport;
                var wid17: Int = viewport8.wid;
                sidesEncapsulated = var1462 * 24 <= viewport8.realX + viewport8.wid * 0.5;
            } else {
                sidesEncapsulated = false;
            }
            if (!rightIsInside && !leftIsInside && !sidesEncapsulated) {
                continue;
            }
            var viewport20: Viewport = this.viewport;
            var hei11: Int = viewport20.hei;
            var var1478: Float;
            var1478 = viewport20.oldRealY - viewport20.hei * 0.5;
            var limitHei5: Int = limit.hei;
            if (var1478 >= (limit.cy + limit.hei - 1) * 24) {
                var viewport9: Viewport = this.viewport;
                var hei12: Int = viewport9.hei;
                var var1492: Float = viewport9.realY - viewport9.hei * 0.5;
                var limitHei6: Int = limit.hei;
                if ((limit.cy + limit.hei - 1) * 24 + 24 >= var1492 && this.newViewportRect.yMin < limit.cy + limit.hei - 1) {
                    var newViewportRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                    newViewportRect3 = this.newViewportRect;
                    var limitHei7: Int;
                    limitHei7 = limit.hei;
                    newViewportRect3.yMin = limit.cy + limit.hei - 1;
                }
            } else {
                var viewport21: Viewport = this.viewport;
                var hei13: Int = viewport21.hei;
                var var1522: Float = viewport21.oldRealY + viewport21.hei * 0.5;
                var limitCy8: Int = limit.cy;
                if (limit.cy * 24 >= var1522 && this.viewport.realY + this.viewport.hei * 0.5 >= limit.cy * 24 - 24 && limit.cy < this.newViewportRect.yMax) {
                    this.newViewportRect.yMax = limit.cy;
                }
            }
        }
        this.map.dynamicViewportRect = this.newViewportRect;
        if (Main.ME.options.debug != null) {
            if (!this.controller.manualLock && !this.controller.parent.isLocked && (this.controller.parent.exclusiveId == null || this.controller.parent.exclusiveId == this.controller.id) && !(Sys.time() < this.controller.parent.suspendTimer) && this.controller.parent.gc != null && this.controller.parent.gc.isPressed(12)) {
                var viewportDebug2: Bool;
                viewportDebug2 = this.viewportDebug;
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
                var boost: Int;
                boost = 1;
                var offsetX: Float;
                offsetX = 0.0;
                var offsetY: Float;
                offsetY = 0.0;
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var var1583: Int;
                var1583 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller3.getCameraSticks(null);
                var61 = 30;
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller3.rightDeadZone;
                var offsetX1: Float;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller3.parent;
                    var var1601: Int;
                    var1601 = parent3.get_bindings().primary[var61];
                    var var1610: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1601 >= 0 ? hxd.Key.isDown(var1601) : false);
                    var var1624: Bool;
                    if (!var1610) {
                        var var1614: Int;
                        var1614 = parent3.get_bindings().secondary[var61];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1614 >= 0) {
                            var1624 = hxd.Key.isDown(var1614);
                        } else {
                            var1624 = false;
                        }
                    } else {
                        var1624 = true;
                    }
                    var var1638: Bool;
                    if (!var1624) {
                        var var1628: Int;
                        var1628 = parent3.get_bindings().third[var61];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1628 >= 0) {
                            var1638 = hxd.Key.isDown(var1628);
                        } else {
                            var1638 = false;
                        }
                    } else {
                        var1638 = true;
                    }
                    if (!var1638) {
                        var var1642: Int;
                        var1642 = parent3.get_bindings().padA[var61];
                        var padIsDown2: Bool;
                        padIsDown2 = parent3.padIsDown(var1642);
                        if (!padIsDown2) {
                            var var1650: Int;
                            var1650 = parent3.get_bindings().padB[var61];
                            var padIsDown3: Bool;
                            padIsDown3 = parent3.padIsDown(var1650);
                            if (!padIsDown3) {
                                var var1658: Int;
                                var1658 = parent3.get_bindings().padC[var61];
                                var padIsDown4: Bool;
                                padIsDown4 = parent3.padIsDown(var1658);
                                if (padIsDown4) {
                                    offsetX1 = -1.0 * var1583;
                                } else {
                                    var parent2: tool.Controller;
                                    parent2 = controller3.parent;
                                    var var1669: Int;
                                    var1669 = parent2.get_bindings().primary[32];
                                    var var1679: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1669 >= 0 ? hxd.Key.isDown(var1669) : false);
                                    var var1693: Bool;
                                    if (!var1679) {
                                        var var1683: Int;
                                        var1683 = parent2.get_bindings().secondary[32];
                                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1683 >= 0) {
                                            var1693 = hxd.Key.isDown(var1683);
                                        } else {
                                            var1693 = false;
                                        }
                                    } else {
                                        var1693 = true;
                                    }
                                    var var1707: Bool;
                                    if (!var1693) {
                                        var var1697: Int;
                                        var1697 = parent2.get_bindings().third[32];
                                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1697 >= 0) {
                                            var1707 = hxd.Key.isDown(var1697);
                                        } else {
                                            var1707 = false;
                                        }
                                    } else {
                                        var1707 = true;
                                    }
                                    if (!(!var1707 && !parent2.padIsDown(parent2.get_bindings().padA[32]) && !parent2.padIsDown(parent2.get_bindings().padB[32])) || parent2.padIsDown(parent2.get_bindings().padC[32])) {
                                        offsetX1 = 1.0 * var1583;
                                    } else {
                                        if (controller3.parent.gc == null) {
                                            offsetX1 = 0.0;
                                        } else {
                                            var var1737: Float;
                                            var1737 = 0.0;
                                            for (var1741 in cameraSticks) {
                                                var parent4: tool.Controller;
                                                parent4 = controller3.parent;
                                                var parentGc: GamePad;
                                                parentGc = controller3.parent.gc;
                                                var var1748: Float;
                                                if (rightDeadZone2 == null) {
                                                    var1748 = -1.0;
                                                } else {
                                                    var var1749: Float;
                                                    var1749 = cast(rightDeadZone2, Float);
                                                    var1748 = (var1749 < 0.0 ? 0.0 : (var1749 > 1.0 ? 1.0 : var1749));
                                                }
                                                var var1772: Float;
                                                if (parentGc.device != null) {
                                                    var var1755: Int;
                                                    var1755 = GamePad.MAPPING[var1741];
                                                    var var1765: Float;
                                                    if (var1755 > -1 && var1755 < parentGc.device.values.length) {
                                                        var device2: hxd.Pad;
                                                        device2 = parentGc.device;
                                                        var1765 = parentGc.device.values[var1755];
                                                    } else {
                                                        var1765 = 0.0;
                                                    }
                                                    var var1770: Float = (var1748 < 0.0 ? parentGc.deadZone : var1748);
                                                    var1772 = (-var1770 < var1765 && var1765 < var1770 ? 0.0 : var1765);
                                                } else {
                                                    var1772 = 0.0;
                                                }
                                                var1737 += var1772;
                                            }
                                            offsetX1 = var1737 * var1583;
                                        }
                                    }
                                }
                            } else {
                                offsetX1 = -1.0 * var1583;
                            }
                        } else {
                            offsetX1 = -1.0 * var1583;
                        }
                    } else {
                        offsetX1 = -1.0 * var1583;
                    }
                } else {
                    offsetX1 = 0.0;
                }
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var1781: Int;
                var1781 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller2.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller2.rightDeadZone;
                var offsetY1: Float;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller2.parent;
                    var var1803: Int;
                    var1803 = parent5.get_bindings().primary[31];
                    var var1813: Bool = (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1803 >= 0 ? hxd.Key.isDown(var1803) : false);
                    var var1827: Bool;
                    if (!var1813) {
                        var var1817: Int;
                        var1817 = parent5.get_bindings().secondary[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1817 >= 0) {
                            var1827 = hxd.Key.isDown(var1817);
                        } else {
                            var1827 = false;
                        }
                    } else {
                        var1827 = true;
                    }
                    var var1841: Bool;
                    if (!var1827) {
                        var var1831: Int;
                        var1831 = parent5.get_bindings().third[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1831 >= 0) {
                            var1841 = hxd.Key.isDown(var1831);
                        } else {
                            var1841 = false;
                        }
                    } else {
                        var1841 = true;
                    }
                    if (!(!var1841 && !parent5.padIsDown(parent5.get_bindings().padA[31]) && !parent5.padIsDown(parent5.get_bindings().padB[31])) || parent5.padIsDown(parent5.get_bindings().padC[31])) {
                        offsetY1 = -1.0 * var1781;
                    } else {
                        var parent6: tool.Controller;
                        parent6 = controller2.parent;
                        var var1873: Int;
                        var1873 = parent6.get_bindings().primary[29];
                        var var1883: Bool = (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1873 >= 0 ? hxd.Key.isDown(var1873) : false);
                        var var1896: Bool;
                        if (!var1883) {
                            var var1887: Int;
                            var1887 = parent6.get_bindings().secondary[29];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1887 >= 0) {
                                var1896 = hxd.Key.isDown(var1887);
                            } else {
                                var1896 = false;
                            }
                        } else {
                            var1896 = true;
                        }
                        var var1910: Bool;
                        if (!var1896) {
                            var var1900: Int;
                            var1900 = parent6.get_bindings().third[29];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1900 >= 0) {
                                var1910 = hxd.Key.isDown(var1900);
                            } else {
                                var1910 = false;
                            }
                        } else {
                            var1910 = true;
                        }
                        if (!(!var1910 && !parent6.padIsDown(parent6.get_bindings().padA[29]) && !parent6.padIsDown(parent6.get_bindings().padB[29])) || parent6.padIsDown(parent6.get_bindings().padC[29])) {
                            offsetY1 = 1.0 * var1781;
                        } else {
                            if (controller2.parent.gc == null) {
                                offsetY1 = 0.0;
                            } else {
                                var var1941: Float;
                                var1941 = 0.0;
                                for (var1945 in cameraSticks2) {
                                    var parent7: tool.Controller;
                                    parent7 = controller2.parent;
                                    var parentGc2: GamePad;
                                    parentGc2 = controller2.parent.gc;
                                    var var1952: Float;
                                    if (rightDeadZone3 == null) {
                                        var1952 = -1.0;
                                    } else {
                                        var var1953: Float;
                                        var1953 = cast(rightDeadZone3, Float);
                                        var1952 = (var1953 < 0.0 ? 0.0 : (var1953 > 1.0 ? 1.0 : var1953));
                                    }
                                    var var1977: Float;
                                    if (parentGc2.device != null) {
                                        var var1960: Int;
                                        var1960 = GamePad.MAPPING[var1945];
                                        var var1970: Float;
                                        if (var1960 > -1 && var1960 < parentGc2.device.values.length) {
                                            var device3: hxd.Pad;
                                            device3 = parentGc2.device;
                                            var1970 = parentGc2.device.values[var1960];
                                        } else {
                                            var1970 = 0.0;
                                        }
                                        var var1975: Float = (var1952 < 0.0 ? parentGc2.deadZone : var1952);
                                        var1977 = (-var1975 < var1970 && var1970 < var1975 ? 0.0 : var1970);
                                    } else {
                                        var1977 = 0.0;
                                    }
                                    var1941 += var1977;
                                }
                                offsetY1 = var1941 * var1781;
                            }
                        }
                    }
                } else {
                    offsetY1 = 0.0;
                }
                if (!this.controller.manualLock && !this.controller.parent.isLocked && (this.controller.parent.exclusiveId == null || this.controller.parent.exclusiveId == this.controller.id) && !(Sys.time() < this.controller.parent.suspendTimer) && this.controller.parent.gc != null && this.controller.parent.gc.isPressed(13) && this.game.hero != null && this.game.hero._level == this) {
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
        var entityA: Entity;
        var entityB: Entity;
        this.fillCircularCollisionEntitiesBuffer(this.entities);
        this.fillCircularCollisionEntitiesBuffer(this.listCurrentQuadElements);
        var currentCirColEntitiesCount2: Int = this.currentCirColEntitiesCount;
        for (i in 0...currentCirColEntitiesCount2) {
            entityA = this.cirColEntitiesBuffer[i];
            var currentCirColEntitiesCount3: Int;
            currentCirColEntitiesCount3 = this.currentCirColEntitiesCount;
            for (j in i + 1...currentCirColEntitiesCount3) {
                entityB = this.cirColEntitiesBuffer[j];
                var collisionLayersDataCollisionLayers: haxe.ds.IntMap<Dynamic>;
                collisionLayersDataCollisionLayers = CollisionLayersData.collisionLayers;
                var entityBColLayer: Int;
                entityBColLayer = entityB.colLayer;
                if (!(entityA.colLayer & cast(collisionLayersDataCollisionLayers.get(entityB.colLayer), Int) != 0)) {
                    continue;
                }
                var currentCollisionData2: { var combinedRadius: Float; var combinedSquareDistance: Float; var distX: Float; var distY: Float; var hasCollision: Bool; };
                currentCollisionData2 = this.currentCollisionData;
                var var21: Float;
                var21 = 0.0;
                var var22: Float;
                var22 = 0.0;
                var var24: Float;
                var24 = 1.0;
                var var206: Float;
                if (entityA.useRectHitbox && (entityB.cx + entityB.xr) * 24.0 >= (entityA.cx + entityA.xr) * 24.0 - entityA.radius && (entityA.cx + entityA.xr) * 24.0 + entityA.radius >= (entityB.cx + entityB.xr) * 24.0 && (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 >= (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 - entityA.hei * 0.5 && (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 < (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 + entityA.hei * 0.5 || entityB.useRectHitbox && (entityA.cx + entityA.xr) * 24.0 >= (entityB.cx + entityB.xr) * 24.0 - entityB.radius && (entityB.cx + entityB.xr) * 24.0 + entityB.radius >= (entityA.cx + entityA.xr) * 24.0 && (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 >= (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 - entityB.hei * 0.5 && (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 < (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 + entityB.hei * 0.5) {
                    var206 = 0.0;
                } else {
                    var21 = (entityB.cx + entityB.xr) * 24.0 - (entityA.cx + entityA.xr) * 24.0;
                    var22 = (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 - ((entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5);
                    var206 = var21 * var21 + var22 * var22;
                    var24 = entityA.radius + entityB.radius;
                }
                var var248: Bool;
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
                        var currentCollisionDataCombinedSquareDistance: Float;
                        currentCollisionDataCombinedSquareDistance = this.currentCollisionData.combinedSquareDistance;
                        var currentCollisionDataCombinedRadius: Float;
                        currentCollisionDataCombinedRadius = this.currentCollisionData.combinedRadius;
                        var var258: Float;
                        var258 = Math.atan2(this.currentCollisionData.distY, this.currentCollisionData.distX);
                        var var262: Float;
                        var262 = entityA.circularRepel * (currentCollisionDataCombinedRadius - Math.sqrt(currentCollisionDataCombinedSquareDistance)) * 0.041666666666666664;
                        var var264: Float;
                        var264 = Math.cos(var258) * var262;
                        var var269: Float;
                        var269 = entityA.get_weight() * entityA.getAdjustedWeightFactor(entityB) / (entityB.get_weight() * entityB.getAdjustedWeightFactor(entityA));
                        if (var269 <= 0.2) {
                            var269 = 0.0;
                        }
                        if (var269 >= 0.8) {
                            var269 = 1.0;
                        }
                        entityB.dx += var264 * var269;
                        var entityBCd: tool.Cooldown;
                        entityBCd = entityB.cd;
                        var var280: Int;
                        var280 = 1709178880 | (entityA.__uid & 2097151);
                        var var287: Float;
                        var287 = Math.ffloor(0.1 * entityB.cd.baseFps * 1000.0) / 1000.0;
                        var get2: tool.Cooldown.CdInst;
                        get2 = entityBCd.fastCheck.get(var280);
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
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(var280, var287);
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
                case "AmazonFatalFalls", "behindDoor", "dashMode", "noChase", "noChaseBelow", "slowScroll", "unlockSanic", "verticalGate", "queenCine":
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
            var var14: Float = (m.customId != null ? Std.parseFloat(m.customId.split("-")[0]) : -1.0);
            tIn = var14;
            if (m.customId != null) {
                var14 = Std.parseFloat(m.customId.split("-")[1]);
            } else {
                var14 = -1.0;
            }
            tOut = var14;
        }
        var spikeDirection: Int = 9;
        if (m.width == 1 && m.height == 1) {
            var map5: LevelMap = this.map;
            var var21: Bool = (cx >= 0 && cx < map5.wid && cy + 1 >= 0 && cy + 1 < map5.hei ? map5.collisions[cx + (cy + 1) * map5.wid] & 225 == 1 : true);
            if (var21) {
                ang = 0.0;
            } else {
                var map2: LevelMap;
                map2 = this.map;
                if (map2.hasCollEq(cx, cy - 1, 225, 1)) {
                    ang = -Math.PI;
                    spikeDirection = 1;
                } else {
                    var map3: LevelMap;
                    map3 = this.map;
                    if (map3.hasCollEq(cx - 1, cy, 225, 1)) {
                        ang = Math.PI * 0.5;
                        spikeDirection = 6;
                    } else {
                        var map4: LevelMap;
                        map4 = this.map;
                        var var164: Bool = (cx + 1 >= 0 && cx + 1 < map4.wid && cy >= 0 && cy < map4.hei ? map4.collisions[cx + 1 + cy * map4.wid] & 225 == 1 : true);
                        if (var164) {
                            ang = -Math.PI * 0.5;
                            spikeDirection = 4;
                        } else {
                            return true;
                        }
                    }
                }
            }
        } else {
            if (m.height < m.width) {
                var map6: LevelMap;
                map6 = this.map;
                var var189: Bool = (cx >= 0 && cx < map6.wid && cy + 1 >= 0 && cy + 1 < map6.hei ? map6.collisions[cx + (cy + 1) * map6.wid] & 225 == 1 : true);
                var var34: Bool;
                if (var189) {
                    var map7: LevelMap;
                    map7 = this.map;
                    var var192: Int;
                    var192 = cx + 1;
                    var34 = map7.hasCollEq(var192, cy + 1, 225, 1);
                } else {
                    var34 = false;
                }
                if (var34) {
                    ang = 0.0;
                } else {
                    var map8: LevelMap;
                    map8 = this.map;
                    var var35: Bool;
                    if (map8.hasCollEq(cx, cy - 1, 225, 1)) {
                        var map9: LevelMap;
                        map9 = this.map;
                        var var233: Int;
                        var233 = cx + 1;
                        if (var233 >= 0 && var233 < map9.wid && cy - 1 >= 0 && cy - 1 < map9.hei) {
                            var35 = map9.collisions[var233 + (cy - 1) * map9.wid] & 225 == 1;
                        } else {
                            var35 = true;
                        }
                    } else {
                        var35 = false;
                    }
                    if (var35) {
                        ang = -Math.PI;
                        spikeDirection = 1;
                    } else {
                        return true;
                    }
                }
            } else {
                var var276: Bool;
                if (m.width < m.height) {
                    var map10: LevelMap;
                    map10 = this.map;
                    if (cx + 1 >= 0 && cx + 1 < map10.wid && cy >= 0 && cy < map10.hei) {
                        var276 = map10.collisions[cx + 1 + cy * map10.wid] & 225 == 1;
                    } else {
                        var276 = true;
                    }
                } else {
                    tool.log.LogUtils.logError('Can\'t spawn spike at position $cx:$cy.', cast { fileName: "src/pr/Level.hx", lineNumber: 3180, className: "pr.Level", methodName: "spawnSpikes" });
                    return false;
                }
                var var298: Bool;
                if (var276) {
                    var map11: LevelMap;
                    map11 = this.map;
                    var var279: Int;
                    var279 = cx + 1;
                    var298 = map11.hasCollEq(var279, cy + 1, 225, 1);
                } else {
                    var298 = false;
                }
                if (var298) {
                    ang = -Math.PI * 0.5;
                    spikeDirection = 4;
                } else {
                    var map12: LevelMap;
                    map12 = this.map;
                    var var342: Bool;
                    if (map12.hasCollEq(cx - 1, cy, 225, 1)) {
                        var map13: LevelMap;
                        map13 = this.map;
                        var var323: Int;
                        var323 = cx - 1;
                        if (var323 >= 0 && var323 < map13.wid && cy + 1 >= 0 && cy + 1 < map13.hei) {
                            var342 = map13.collisions[var323 + (cy + 1) * map13.wid] & 225 == 1;
                        } else {
                            var342 = true;
                        }
                    } else {
                        var342 = false;
                    }
                    if (var342) {
                        ang = Math.PI * 0.5;
                        spikeDirection = 6;
                    } else {
                        return true;
                    }
                }
            }
        }
        var mWidth: Int = m.width;
        for (i in 0...mWidth) {
            var mHeight: Int;
            mHeight = m.height;
            for (j in 0...mHeight) {
                var mKind: String;
                mKind = m.kind;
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
                            var startsWith2: Bool;
                            startsWith2 = StringTools.startsWith(customId, "out");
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
            var rX: Int;
            var x: Int;
            rX = r.x;
            var cx: Int;
            cx = m.cx + r.x;
            var rY: Int;
            var y: Int;
            rY = r.y;
            var cy: Int;
            cy = m.cy + r.y;
            var mKind: String;
            mKind = m.kind;
            var mKind2: String;
            var map2: LevelMap;
            var mCustomId: String;
            var mCustomId2: String;
            var load2: hxd.res.Any;
            var sound: hxd.res.Sound;
            var volume: Int;
            var var23: Float;
            var var33: Float;
            var pt: tool.CPoint;
            var ptCx: Int;
            var ptCy: Int;
            var mCustomId3: String;
            var rGenData: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
            var genDataSubTeleportTo: Int;
            var mCustomId4: String;
            var e: en.inter.BankSubTeleporter;
            var barrel: en.inter.ExplosiveBarrel;
            var var50: Bool;
            var mCustomId5: String;
            var args: Array<String>;
            var cooldown: Float;
            var lifeSpan: Float;
            var delay: Float;
            var mWidth3: Int;
            var var731: Int;
            var mHeight5: Int;
            var var737: Int;
            var mDir: Int;
            var mCustomId6: String;
            var d: en.inter.door.BossDoor;
            var map4: LevelMap;
            var var8: Room;
            var parent2: Room;
            var var761: Int;
            var mCustomId7: String;
            var ptCx2: Int;
            var ptCy2: Int;
            var mCustomId8: String;
            var mWidth8: Int;
            var var786: Int;
            var mWidth9: Int;
            var mWidth10: Int;
            var mHeight9: Int;
            var breakableWall: en.inter.BreakableWall;
            var var801: String;
            var mCustomId9: String;
            var map5: LevelMap;
            var var82: Null<Int>;
            var infos2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var mCustomId10: String;
            var radius: Float;
            var var90: Null<Bool>;
            var mCx: Int;
            var var852: Int;
            var mWidth11: Int;
            var var856: Int;
            var mCy: Int;
            var var859: Int;
            var mHeight10: Int;
            var mCustomId11: String;
            var var868: Null<Int>;
            var var870: Null<Float>;
            var dookuBreakableFloor: en.inter.DookuBreakableFloor;
            var map6: LevelMap;
            var mCx2: Int;
            var var897: Int;
            var mWidth14: Int;
            var var901: Int;
            var mCy2: Int;
            var var904: Int;
            var mHeight13: Int;
            var var906: Int;
            var mWidth15: Int;
            var var915: Int;
            var e1: en.inter.door.ElevatorDoor;
            var mCustomId13: String;
            var e2: en.inter.Examinable;
            var var924: Null<Float>;
            var mCustomId14: String;
            var isBlue: Bool;
            var mWidth16: Int;
            var mWidth17: Int;
            var mCustomId15: String;
            var map7: LevelMap;
            var mWidth18: Int;
            var mHeight14: Int;
            var e3: en.inter.HiddenTrigger;
            var mCustomId18: String;
            var map9: LevelMap;
            var e3Cx: Int;
            var e3Cy: Int;
            var mWidth19: Int;
            var var964: Int;
            var mWidth20: Int;
            var mHeight15: Int;
            var map10: LevelMap;
            var e3Cx2: Int;
            var e3Cy2: Int;
            var mWidth21: Int;
            var var983: Int;
            var mWidth22: Int;
            var var1018: String;
            var mCustomId19: String;
            var mWidth23: Int;
            var mHeight17: Int;
            var mWidth24: Int;
            var mHeight18: Int;
            var mCx3: Int;
            var var1026: Int;
            var mWidth25: Int;
            var mCy3: Int;
            var var1032: Int;
            var mHeight19: Int;
            var teleport: en.inter.Teleport;
            var mCustomId20: String;
            var lightningWall: en.ltrap.LightningWall;
            var mCustomId21: String;
            var mPlayMode: String;
            var var115: Bool;
            var lightningWallChallenge: en.ltrap.LightningWallChallenge;
            var mWidth26: Int;
            var var1055: Int;
            var mHeight20: Int;
            var rX4: Int;
            var var1062: Int;
            var rY4: Int;
            var var1065: Int;
            var mWidth27: Int;
            var mHeight21: Int;
            var mCustomId22: String;
            var var119: Bool;
            var multiFloorElevator: en.inter.elevator.MultiFloorElevator;
            var map12: LevelMap;
            var mCx4: Int;
            var var1075: Int;
            var mWidth28: Int;
            var var1079: Int;
            var mCy4: Int;
            var var1082: Int;
            var mHeight22: Int;
            var var1084: Int;
            var mWidth29: Int;
            var var1096: Int;
            var e4: en.inter.PressurePlate;
            var pullBomb: en.ltrap.PullBomb;
            var map13: LevelMap;
            var map14: LevelMap;
            var dir: Int;
            var rFlags: hxbit.EnumFlagsProxy.EnumFlagsData;
            var map15: LevelMap;
            var groundY: Int;
            var var1135: Null<Int>;
            var trap: en.ltrap.Pulley;
            var map16: LevelMap;
            var groundY2: Int;
            var trapAttach: en.inter.PulleyAttachPoint;
            var mCustomId23: String;
            var map17: LevelMap;
            var mapSeed: Int;
            var spawner: en.inter.RandomActivableSpawner;
            var var1154: Null<Float>;
            var mCustomId24: String;
            var map18: LevelMap;
            var mapSeed2: Int;
            var spawner1: en.inter.RandomBowSpawner;
            var var1159: Null<Float>;
            var mCustomId25: String;
            var map19: LevelMap;
            var mapSeed3: Int;
            var spawner2: en.inter.RandomCCSpawner;
            var var1164: Null<Float>;
            var mCustomId26: String;
            var map20: LevelMap;
            var mapSeed4: Int;
            var spawner3: en.inter.RandomShieldSpawner;
            var var1170: Null<Float>;
            var map21: LevelMap;
            var e5: en.inter.RedTeleporter;
            var mCustomId27: String;
            var mPlayMode2: String;
            var var124: Bool;
            var lightningWallChallenge2: en.ltrap.LightningWallChallenge;
            var shouldContinue: Bool;
            var var1223: Int;
            var var1235: Null<Int>;
            var rotatingAxes: en.ltrap.RotatingAxes;
            var var1243: Int;
            var var1255: Null<Float>;
            var rotatingBall: en.ltrap.RotatingBall;
            var var1263: Int;
            var var1276: Null<Float>;
            var var1282: Null<Float>;
            var mDir2: Int;
            var mDir3: Null<Int>;
            var mPlayMode3: String;
            var var135: Bool;
            var rotatingBallChallenge: en.ltrap.RotatingBallChallenge;
            var mWidth32: Int;
            var mHeight25: Int;
            var split: Array<String>;
            var rGenData2: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
            var genDataSubTeleportTo2: Int;
            var mCustomId32: String;
            var e6: en.inter.SubTeleporter;
            var rGenData3: { @:optional var altarItemGroup: Null<Int>; @:optional var brLegendaryMultiTreasure: Null<Bool>; @:optional var broken: Null<Bool>; @:optional var cells: Null<Int>; @:optional var doorCost: Null<Int>; @:optional var doorCurse: Null<Int>; @:optional var flaskRefill: Null<Bool>; @:optional var forcePauseTimer: Null<Bool>; @:optional var forcedMerchantType: MerchantType; @:optional var isCliffPath: Null<Bool>; @:optional var itemInWall: String; @:optional var itemLevelBonus: Null<Int>; @:optional var killsMultiTreasure: Null<Bool>; @:optional var locked: Null<Bool>; @:optional var maxPerks: Null<Int>; @:optional var mins: Null<Float>; @:optional var noHealingShop: Null<Bool>; @:optional var shouldBeFlipped: Null<Bool>; @:optional var specificBiome: String; @:optional var subTeleportTo: Null<Int>; @:optional var timedMultiTreasure: Null<Bool>; @:optional var zDoorLock: Null<Bool>; @:optional var zDoorType: ZDoorType; };
            var map22: LevelMap;
            var mapMobDmgTier: Int;
            var map23: LevelMap;
            var rFlags4: hxbit.EnumFlagsProxy.EnumFlagsData;
            var flagsValue: Int;
            var var1408: Null<Int>;
            var triggerTrap: en.ltrap.TriggerTrap;
            var map24: LevelMap;
            var shouldBeOpened: Bool;
            var customId: String;
            var door: en.inter.door.TriggeredDoor;
            var mWidth33: Int;
            var mWidth35: Int;
            var mWidth36: Int;
            var e7: en.inter.VineLadder;
            switch (mKind) {
                case "ATDoorOrange":
                    mKind2 = m.kind;
                    (new en.inter.door.ATDoor(this, cx, cy, m.kind == "ATDoorBlue", m.xr)).init();
                case "ATMDoor":
                    (new en.inter.door.BankMoneyCheckDoor(this, cx, cy)).init();
                case "ATMMachine":
                    map2 = this.map;
                    if (this.map.id != "Bank") {
                        break;
                    }
                    mCustomId = m.customId;
                    (new en.inter.BankATMButton(this, cx, cy, m.customId == "1")).init();
                case "ATSwitch":
                    (new en.inter.button.ATSwitch(this, cx, cy)).init();
                case "AmbientAudio":
                    mCustomId2 = m.customId;
                    load2 = hxd.Res.load(m.customId);
                    sound = load2.toSound();
                    volume = 1;
                    if (m.width > 1 && m.height > 1) {
                        var23 = cx;
                        var33 = cy;
                        var mWidth: Int;
                        mWidth = m.width;
                        var var34: Float;
                        var34 = cx + m.width;
                        var mHeight3: Int;
                        mHeight3 = m.height;
                        this.lAudio.addAmbientZone(sound, var23, var33, var34, cy + m.height, (volume : Float));
                    } else {
                        if (m.width > 1) {
                            var23 = cy;
                            var33 = volume;
                            var var666: Null<Float>;
                            var666 = var33;
                            var33 = cx * 24;
                            var var38: Null<Float>;
                            var38 = var33;
                            var mWidth2: Int;
                            mWidth2 = m.width;
                            var33 = (cx + m.width) * 24;
                            this.lAudio.addAmbientSegment(sound, false, var23, var666, var38, var33);
                        } else {
                            if (m.height > 1) {
                                var23 = cx;
                                var33 = volume;
                                var var677: Null<Float>;
                                var677 = var33;
                                var33 = cy * 24;
                                var var680: Null<Float>;
                                var680 = var33;
                                var mHeight4: Int;
                                mHeight4 = m.height;
                                var33 = (cy + m.height) * 24;
                                this.lAudio.addAmbientSegment(sound, true, var23, var677, var680, var33);
                            } else {
                                this.lAudio.addAmbientPoint(sound, cx * 24, cy * 24, (volume : Float));
                            }
                        }
                    }
                case "BankEntrance":
                    pt = r.getMarkerCenterByType("BankEntrance", null);
                    ptCx = pt.cx;
                    ptCy = pt.cy;
                    (new en.inter.BankEntrance(this, ptCx, pt.cy)).init();
                case "BankNpcDoor":
                    mCustomId3 = m.customId;
                    (new en.inter.door.BankNpcDoor(this, cx, cy, m.customId == "main")).init();
                case "BankSubTeleport":
                    rGenData = r.genData;
                    genDataSubTeleportTo = cast(r.genData.subTeleportTo, Int);
                    mCustomId4 = m.customId;
                    e = new en.inter.BankSubTeleporter(this, cx, cy, genDataSubTeleportTo, m.customId);
                    e.init();
                case "Barrel":
                    barrel = new en.inter.ExplosiveBarrel(this, cx, cy, false, false);
                    barrel.init();
                    var23 = cx;
                    var23 += 0.5;
                    var23 *= 24.0;
                    var33 = cy;
                    var33 += 0.5;
                    var33 *= 24.0;
                    barrel.setPosPixel(var23, var33);
                    barrel.duration = 99999.0;
                    var50 = true;
                    barrel.durationOverriden = true;
                    barrel.activate();
                case "BarrelSpawner":
                    mCustomId5 = m.customId;
                    args = m.customId.split(",");
                    cooldown = Std.parseFloat(args[0]);
                    if (args.length < 2) {
                        lifeSpan = -1.0;
                    } else {
                        lifeSpan = Std.parseFloat(args[1]);
                    }
                    if (args.length < 3) {
                        delay = -1.0;
                    } else {
                        delay = Std.parseFloat(args[2]);
                    }
                    mWidth3 = m.width;
                    var731 = Std.int(cx + m.width * 0.5);
                    mHeight5 = m.height;
                    var737 = Std.int(cy + m.height * 0.5);
                    mDir = m.dir;
                    (new en.BarrelSpawner(this, var731, var737, m.dir, cooldown, lifeSpan, delay)).init();
                case "BossDoor":
                    mCustomId6 = m.customId;
                    var50 = m.customId == "main";
                    d = new en.inter.door.BossDoor(this, cx, cy, var50);
                    d.init();
                    map4 = this.map;
                    if (this.map.infos.id != "Swamp") {
                        continue;
                    }
                    if (d._level == null) {
                        var8 = null;
                    } else {
                        var var744: LevelMap = (d._level == null ? null : d._level.map);
                        var8 = var744.getRoomAt(d.cx, d.cy);
                    }
                    parent2 = var8.parent;
                    if (var8.parent.rGroup == 71) {
                        var var752: Room;
                        if (d._level == null) {
                            var752 = null;
                        } else {
                            var var754: LevelMap = (d._level == null ? null : d._level.map);
                            var752 = var754.getRoomAt(d.cx, d.cy);
                        }
                        var parent3: Room;
                        parent3 = var752.parent;
                        var761 = (var752.parent.rType == "Combat" ? 1 : -1);
                    } else {
                        var761 = -1;
                    }
                    d.openAndUnlock(var761);
                case "BossRushDoor":
                    mCustomId7 = m.customId;
                    pt = r.getMarkerCenterByType("BossRushDoor", m.customId);
                    ptCx2 = pt.cx;
                    ptCy2 = pt.cy;
                    mCustomId8 = m.customId;
                    (new en.inter.door.BossRushDoor(this, ptCx2, ptCy2, m.customId)).init();
                case "BossSpot", "MoneyDoor":
                    continue;
                case "BreakableGround":
                    if (m.customId == "triggered") {
                        var mWidth4: Int;
                        mWidth4 = m.width;
                        var mHeight: Int;
                        mHeight = m.height;
                        (new en.inter.BreakableGroundTriggered(this, cx, cy, mWidth4, m.height)).init();
                    } else {
                        var mWidth5: Int;
                        mWidth5 = m.width;
                        var mHeight6: Int;
                        mHeight6 = m.height;
                        (new en.inter.BreakableGround(this, cx, cy, mWidth5, m.height)).init();
                    }
                    this.reparsePlatformPointsNeeded = null;
                case "BreakableGroundConditional":
                    if (m.customId == "triggered") {
                        var mWidth6: Int;
                        mWidth6 = m.width;
                        var mHeight7: Int;
                        mHeight7 = m.height;
                        (new en.inter.BreakableGroundTriggered(this, cx, cy, mWidth6, m.height)).init();
                    } else {
                        var mWidth7: Int;
                        mWidth7 = m.width;
                        var mHeight8: Int;
                        mHeight8 = m.height;
                        var var780: String = (m.itemId == null ? "GenericKey" : m.itemId);
                        var var782: String = (m.customId == null ? "minimapBreakableGround" : m.customId);
                        (new en.inter.BreakableGroundConditional(this, cx, cy, mWidth7, mHeight8, var780, var782)).init();
                    }
                    this.reparsePlatformPointsNeeded = null;
                case "BreakableOneWay":
                    mWidth8 = m.width;
                    var786 = m.width + cx;
                    for (i in cx...var786) {
                        (new en.inter.BreakableOneWay(this, i, cy, 1, m.height, m.customId == null || m.customId == "")).init();
                    }
                case "BreakableTile":
                    mWidth9 = m.width;
                    for (i in 0...mWidth9) {
                        var mHeight2: Int;
                        mHeight2 = m.height;
                        for (j in 0...mHeight2) {
                            var horizontal: Bool;
                            horizontal = false;
                            if (m.height < m.width) {
                                horizontal = true;
                            }
                            var bTile: en.inter.BreakableTile;
                            bTile = new en.inter.BreakableTile(this, cx + i, cy + j, 1, 1, horizontal);
                            bTile.init();
                        }
                    }
                    this.reparsePlatformPointsNeeded = null;
                case "BreakableWall":
                    mWidth10 = m.width;
                    mHeight9 = m.height;
                    breakableWall = new en.inter.BreakableWall(this, cx, cy, mWidth10, m.height);
                    breakableWall.init();
                    this.reparsePlatformPointsNeeded = null;
                case "BulletBomb":
                    (new en.ltrap.BulletBomb(this, cx, cy)).init();
                case "CardLockedDoor":
                    if (m.itemId == null) {
                        var801 = "GenericKey";
                    } else {
                        var801 = m.itemId;
                    }
                    mCustomId9 = m.customId;
                    (new en.inter.door.CardLockedDoor(this, cx, cy, var801, m.customId)).init();
                case "CarnivorousPlant":
                    (new en.ltrap.CarnivorousPlant(this, cx, cy, null)).init();
                case "CellShrine":
                    (new en.inter.CellShrine(this, cx, cy)).init();
                case "CustomEntity":
                    this.spawnCustomEntity(r, m, cx, cy);
                case "DarknessRemover":
                    map5 = this.map;
                    var82 = 3;
                    infos2 = (cast map5.infos);
                    infosFlagsProps = map5.infos.flagsProps;
                    if (null != null) {
                        var50 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var50 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (var82 != null) {
                                var50 = infosFlagsProps.gameplayFlags & 1 << cast(var82, Int) != 0;
                            } else {
                                if (null != null) {
                                    var50 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var50 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!var50 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || map5.infos.group == 3 || map5.infos.group == 1)) {
                        continue;
                    }
                    mCustomId10 = m.customId;
                    radius = Std.parseFloat(m.customId);
                    var50 = Math.isNaN(radius);
                    if (var50 || radius == 0.0) {
                        radius = cast 8;
                    }
                    var50 = radius < 0.0;
                    var90 = radius < 0.0;
                    if (var90 == null) {
                        var50 = false;
                        var90 = false;
                    }
                    mCx = m.cx;
                    var852 = r.x + m.cx;
                    mWidth11 = m.width;
                    var856 = var852 + (m.width >> 1);
                    mCy = m.cy;
                    var859 = r.y + m.cy;
                    mHeight10 = m.height;
                    (new en.inter.DarknessRemover(this, var856, var859 + (m.height >> 1), (radius < 0.0 ? -radius : radius), var90)).init();
                case "DookuBreakableFloor":
                    mCustomId11 = m.customId;
                    var868 = 0;
                    var23 = cast 0;
                    var870 = var23;
                    dookuBreakableFloor = new en.inter.DookuBreakableFloor(this, cx, cy, mCustomId11, var868, var870);
                    dookuBreakableFloor.init();
                    this.reparsePlatformPointsNeeded = null;
                case "Door":
                    (new en.inter.door.BasicDoor(this, cx, cy, m.xr)).init();
                case "Elevator":
                    if (m.customId == "purpleElevator") {
                        var rX2: Int;
                        rX2 = r.x;
                        var var876: Int;
                        var876 = m.cx + r.x;
                        var rY2: Int;
                        rY2 = r.y;
                        var var879: Int;
                        var879 = m.cy + r.y;
                        var mWidth12: Int;
                        mWidth12 = m.width;
                        var mHeight11: Int;
                        mHeight11 = m.height;
                        var50 = false;
                        (new en.inter.elevator.PurpleElevator(this, var876, var879, mWidth12, mHeight11, false)).init();
                    } else {
                        var rX3: Int;
                        rX3 = r.x;
                        var var884: Int;
                        var884 = m.cx + r.x;
                        var rY3: Int;
                        rY3 = r.y;
                        var var887: Int;
                        var887 = m.cy + r.y;
                        var mWidth13: Int;
                        mWidth13 = m.width;
                        var mHeight12: Int;
                        mHeight12 = m.height;
                        var mCustomId12: String;
                        mCustomId12 = m.customId;
                        (new SimpleElevator(this, var884, var887, mWidth13, mHeight12, m.customId == "top" || m.customId == "up")).init();
                    }
                    map6 = this.map;
                    mCx2 = m.cx;
                    var897 = r.x + m.cx;
                    mWidth14 = m.width;
                    var901 = var897 + (m.width >> 1);
                    mCy2 = m.cy;
                    var904 = r.y + m.cy;
                    mHeight13 = m.height;
                    var906 = var904 + m.height;
                    mWidth15 = m.width;
                    var23 = m.width;
                    var33 = 0.5;
                    var23 *= 0.5;
                    if (var23 > 0.0) {
                        var var912: Int;
                        var912 = Std.int(var23 + 0.5);
                        var915 = (var912 < var23 ? var912 + 1 : var912);
                    } else {
                        if (var23 < 0.0) {
                            var var918: Int;
                            var918 = Std.int(var23 - 0.5);
                            var915 = (var918 < var23 ? var918 + 1 : var918);
                        } else {
                            var915 = 0;
                        }
                    }
                    map6.addPlatformOccupation(var901, var906 - 1, var915);
                case "ElevatorDoor":
                    e1 = new en.inter.door.ElevatorDoor(this, cx, cy);
                    e1.init();
                case "Examinable":
                    mCustomId13 = m.customId;
                    e2 = new en.inter.Examinable(this, cx, cy, m.customId);
                    e2.init();
                    var23 = m.xr;
                    var924 = var23;
                    var23 = m.yr;
                    var33 = 1.0;
                    var23 += 1.0;
                    e2.setPosCase(cx, cy, var924, var23);
                case "ExplosiveBarrel":
                    var50 = false;
                    (new en.inter.ExplosiveBarrel(this, cx, cy, false, false)).init();
                case "FireAreaEmitter":
                    mCustomId14 = m.customId;
                    isBlue = m.customId == "blue";
                    mWidth16 = m.width;
                    (new en.deco.FireAreaEmitter(this, cx, cy, m.width, isBlue)).init();
                case "FlipPF":
                    mWidth17 = m.width;
                    (new en.ltrap.FlipPF(this, cx, cy, m.width)).init();
                case "FocusCamera":
                    mCustomId15 = m.customId;
                    (new en.FocusEntity(this, cx, cy, m.customId == "noSightCheck")).init();
                case "ForceField":
                    map7 = this.map;
                    if (this.map.infos.id == "SwampHeart") {
                        (new en.mob.boss.mamaTick.TickWall(this, cx, cy, false)).init();
                    } else {
                        var map8: LevelMap;
                        map8 = this.map;
                        if (this.map.infos.id == "DeathArena") {
                            var mCustomId16: String;
                            mCustomId16 = m.customId;
                            (new en.mob.boss.death.DeathArenaWall(this, cx, cy, m.customId == "close" || m.customId == "closed")).init();
                        } else {
                            var mCustomId17: String;
                            mCustomId17 = m.customId;
                            (new en.inter.ForceField(this, cx, cy, m.customId == "close" || m.customId == "closed")).init();
                        }
                    }
                case "GenericEventTrigger":
                    var23 = cx;
                    mWidth18 = m.width;
                    mHeight14 = m.height;
                    e3 = new en.inter.HiddenTrigger(this, var23, cy, mWidth18, m.height);
                    e3.init();
                    mCustomId18 = m.customId;
                    e3.genericEventId = m.customId;
                    map9 = this.map;
                    e3Cx = e3.cx;
                    e3Cy = e3.cy;
                    mWidth19 = m.width;
                    var23 = m.width;
                    var33 = 0.5;
                    var23 *= 0.5;
                    if (var23 > 0.0) {
                        var var961: Int;
                        var961 = Std.int(var23 + 0.5);
                        var964 = (var961 < var23 ? var961 + 1 : var961);
                    } else {
                        if (var23 < 0.0) {
                            var var967: Int;
                            var967 = Std.int(var23 - 0.5);
                            var964 = (var967 < var23 ? var967 + 1 : var967);
                        } else {
                            var964 = 0;
                        }
                    }
                    map9.addPlatformOccupation(e3Cx, e3Cy, var964);
                case "HiddenTrigger":
                    var23 = cx;
                    mWidth20 = m.width;
                    mHeight15 = m.height;
                    e3 = new en.inter.HiddenTrigger(this, var23, cy, mWidth20, m.height);
                    e3.init();
                    map10 = this.map;
                    e3Cx2 = e3.cx;
                    e3Cy2 = e3.cy;
                    mWidth21 = m.width;
                    var23 = m.width;
                    var33 = 0.5;
                    var23 *= 0.5;
                    if (var23 > 0.0) {
                        var var980: Int;
                        var980 = Std.int(var23 + 0.5);
                        var983 = (var980 < var23 ? var980 + 1 : var980);
                    } else {
                        if (var23 < 0.0) {
                            var var986: Int;
                            var986 = Std.int(var23 - 0.5);
                            var983 = (var986 < var23 ? var986 + 1 : var986);
                        } else {
                            var983 = 0;
                        }
                    }
                    map10.addPlatformOccupation(e3Cx2, e3Cy2, var983);
                case "Invisible":
                    mWidth22 = m.width;
                    for (i in 0...mWidth22) {
                        var mHeight16: Int;
                        mHeight16 = m.height;
                        for (j in 0...mHeight16) {
                            var map11: LevelMap;
                            map11 = this.map;
                            var wid2: Int;
                            wid2 = map11.wid;
                            var colData: Int;
                            colData = map11.collisions[cx + i + (cy + j) * map11.wid];
                            colData = colData | 32;
                            var map3: LevelMap;
                            map3 = this.map;
                            var collisions2: Array<Int>;
                            collisions2 = map3.collisions;
                            var wid3: Int;
                            wid3 = map3.wid;
                            collisions2[cx + i + (cy + j) * map3.wid] = colData;
                        }
                    }
                case "KeyLockedDoor":
                    if (m.itemId == null) {
                        var1018 = "GenericKey";
                    } else {
                        var1018 = m.itemId;
                    }
                    mCustomId19 = m.customId;
                    (new en.inter.door.LockedDoor(this, cx, cy, var1018, m.customId)).init();
                case "Lava":
                    mWidth23 = m.width;
                    mHeight17 = m.height;
                    (new en.ltrap.Lava(this, cx, cy, mWidth23, m.height)).init();
                case "LavaGiant":
                    mWidth24 = m.width;
                    mHeight18 = m.height;
                    (new en.ltrap.LavaGiant(this, cx, cy, mWidth24, m.height)).init();
                case "LevelTeleport":
                    mCx3 = m.cx;
                    var1026 = r.x + m.cx;
                    mWidth25 = m.width;
                    x = var1026 + (m.width >> 1);
                    mCy3 = m.cy;
                    var1032 = r.y + m.cy;
                    mHeight19 = m.height;
                    y = var1032 + m.height - 1;
                    teleport = new en.inter.Teleport(this, x, y);
                    teleport.init();
                    this.map.addPlatformOccupation(x, y, 3);
                case "LightningWall":
                    mCustomId20 = m.customId;
                    lightningWall = new en.ltrap.LightningWall(this, cx, cy, m.customId);
                    lightningWall.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "LightningWallChallenge":
                    mCustomId21 = m.customId;
                    var23 = cast 0;
                    mPlayMode = m.playMode;
                    var115 = m.playMode != "OutOfChallenge";
                    lightningWallChallenge = new en.ltrap.LightningWallChallenge(this, cx, cy, mCustomId21, false, var23, var115);
                    lightningWallChallenge.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "LocalViewportLimit":
                    mWidth26 = m.width;
                    var1055 = m.width + 1;
                    mHeight20 = m.height;
                    this.localViewportLimits.push(new tool.CRect(cx, cy, var1055, m.height + 1));
                case "MultiFloorElevator":
                    rX4 = r.x;
                    var1062 = m.cx + r.x;
                    rY4 = r.y;
                    var1065 = m.cy + r.y;
                    mWidth27 = m.width;
                    mHeight21 = m.height;
                    mCustomId22 = m.customId;
                    var119 = m.customId == "top" || m.customId == "up";
                    multiFloorElevator = new en.inter.elevator.MultiFloorElevator(this, var1062, var1065, mWidth27, mHeight21, var119);
                    multiFloorElevator.init();
                    map12 = this.map;
                    mCx4 = m.cx;
                    var1075 = r.x + m.cx;
                    mWidth28 = m.width;
                    var1079 = var1075 + (m.width >> 1);
                    mCy4 = m.cy;
                    var1082 = r.y + m.cy;
                    mHeight22 = m.height;
                    var1084 = var1082 + m.height;
                    mWidth29 = m.width;
                    var33 = m.width;
                    var33 *= 0.5;
                    if (var33 > 0.0) {
                        var var1092: Int;
                        var1092 = Std.int(var33 + 0.5);
                        var1096 = (var1092 < var33 ? var1092 + 1 : var1092);
                    } else {
                        if (var33 < 0.0) {
                            var var1100: Int;
                            var1100 = Std.int(var33 - 0.5);
                            var1096 = (var1100 < var33 ? var1100 + 1 : var1100);
                        } else {
                            var1096 = 0;
                        }
                    }
                    map12.addPlatformOccupation(var1079, var1084 - 1, var1096);
                case "MultiPressurePlate":
                    e4 = new en.inter.PressurePlate(this, cx, cy);
                    e4.init();
                    e4.multiUse = true;
                    if (m.customId == null || m.customId == "") {
                        continue;
                    }
                    e4.triggerId = m.customId;
                case "Npc":
                    this.spawnNpc(r, m, cx, cy);
                case "PullBomb":
                    pullBomb = new en.ltrap.PullBomb(this, cx, cy);
                    pullBomb.init();
                    map13 = this.map;
                    if (this.map.getGroundY(cx, cy) - cy > 5) {
                        continue;
                    }
                    map14 = this.map;
                    this.map.addPlatformOccupation(cx, this.map.getGroundY(cx, cy), 3);
                case "Pulley":
                    dir = (m.customId == "left" ? -1 : 1);
                    rFlags = r.flags;
                    var119 = r.flags.value & 4 != 0;
                    map15 = this.map;
                    groundY = this.map.getGroundY(cx + -(2 * dir), cy + 1);
                    var33 = groundY - cy;
                    var1135 = Std.int(var33);
                    if (var1135 == null) {
                        var1135 = 4;
                    }
                    trap = new en.ltrap.Pulley(this, cx, cy, var119, dir, var1135);
                    trap.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                    map16 = this.map;
                    groundY2 = this.map.getGroundY(cx - 2 * dir, cy + 1);
                    trapAttach = new en.inter.PulleyAttachPoint(this, cx - 2 * dir, groundY2, trap);
                    trapAttach.init();
                    trap.triggerPlate = trapAttach;
                case "RandomActivableSpawner":
                    mCustomId23 = m.customId;
                    map17 = this.map;
                    mapSeed = this.map.seed;
                    spawner = new en.inter.RandomActivableSpawner(this, cx, cy, mCustomId23, mapSeed, randomWeaponSpawnersCount);
                    spawner.init();
                    var33 = m.xr;
                    var1154 = var33;
                    var33 = m.yr;
                    spawner.setPosCase(cx, cy, var1154, var33);
                    randomWeaponSpawnersCount++;
                case "RandomBowSpawner":
                    mCustomId24 = m.customId;
                    map18 = this.map;
                    mapSeed2 = this.map.seed;
                    spawner1 = new en.inter.RandomBowSpawner(this, cx, cy, mCustomId24, mapSeed2, randomWeaponSpawnersCount);
                    spawner1.init();
                    var33 = m.xr;
                    var1159 = var33;
                    var33 = m.yr;
                    spawner1.setPosCase(cx, cy, var1159, var33);
                    randomWeaponSpawnersCount++;
                case "RandomCCSpawner":
                    mCustomId25 = m.customId;
                    map19 = this.map;
                    mapSeed3 = this.map.seed;
                    spawner2 = new en.inter.RandomCCSpawner(this, cx, cy, mCustomId25, mapSeed3, randomWeaponSpawnersCount);
                    spawner2.init();
                    var33 = m.xr;
                    var1164 = var33;
                    var33 = m.yr;
                    spawner2.setPosCase(cx, cy, var1164, var33);
                    randomWeaponSpawnersCount++;
                case "RandomLevelSpecificTrap":
                    trapSpots.push({ r: r, m: m });
                case "RandomShieldSpawner":
                    mCustomId26 = m.customId;
                    map20 = this.map;
                    mapSeed4 = this.map.seed;
                    spawner3 = new en.inter.RandomShieldSpawner(this, cx, cy, mCustomId26, mapSeed4, randomWeaponSpawnersCount);
                    spawner3.init();
                    var33 = m.xr;
                    var1170 = var33;
                    var33 = m.yr;
                    spawner3.setPosCase(cx, cy, var1170, var33);
                    randomWeaponSpawnersCount++;
                case "RedTeleporter":
                    map21 = this.map;
                    if (this.map.id == "T_Castle") {
                        var game2: pr.Game;
                        game2 = this.game;
                        if (cast(this.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) < 3) {
                            continue;
                        }
                        var mCx5: Int;
                        mCx5 = m.cx;
                        var var1181: Int;
                        var1181 = r.x + m.cx;
                        var mWidth30: Int;
                        mWidth30 = m.width;
                        var var1185: Int;
                        var1185 = var1181 + (m.width >> 1);
                        var mCy5: Int;
                        mCy5 = m.cy;
                        var var1188: Int;
                        var1188 = r.y + m.cy;
                        var mHeight23: Int;
                        mHeight23 = m.height;
                        var var1190: Int;
                        var1190 = var1188 + m.height;
                        e5 = new en.inter.RedTeleporter(this, var1185, var1190 - 1);
                        e5.init();
                    } else {
                        var mCx6: Int;
                        mCx6 = m.cx;
                        var var1195: Int;
                        var1195 = r.x + m.cx;
                        var mWidth31: Int;
                        mWidth31 = m.width;
                        var var1199: Int;
                        var1199 = var1195 + (m.width >> 1);
                        var mCy6: Int;
                        mCy6 = m.cy;
                        var var1202: Int;
                        var1202 = r.y + m.cy;
                        var mHeight24: Int;
                        mHeight24 = m.height;
                        var var1204: Int;
                        var1204 = var1202 + m.height;
                        e5 = new en.inter.RedTeleporter(this, var1199, var1204 - 1);
                        e5.init();
                    }
                case "RetractableLightningWallChallenge":
                    mCustomId27 = m.customId;
                    if (m.offset == null) {
                        var33 = 0.0;
                    } else {
                        var33 = Std.parseFloat(m.offset);
                    }
                    mPlayMode2 = m.playMode;
                    var124 = m.playMode != "OutOfChallenge";
                    lightningWallChallenge2 = new en.ltrap.LightningWallChallenge(this, cx, cy, mCustomId27, true, var33, var124);
                    lightningWallChallenge2.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "AutoRetractableSpikes", "RetractableSpikes", "RetractableSpikesChallenge", "Spikes", "TriggeredSpikes":
                    shouldContinue = this.spawnSpikes(m, cx, cy);
                    if (shouldContinue) {
                        continue;
                    }
                    continue;
                case "RotatingAxes":
                    if (m.customId != null) {
                        var mCustomId28: String;
                        mCustomId28 = m.customId;
                        var1223 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var rseedSeed: Float;
                        rseedSeed = rseed.seed;
                        var var1228: Float;
                        var1228 = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var1228;
                        var1223 = ((Std.int(var1228) & 1073741823) : Int) % 4;
                    }
                    var1235 = 4;
                    rotatingAxes = new en.ltrap.RotatingAxes(this, cx, cy, var1223, var1235);
                    rotatingAxes.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "RotatingBall":
                    if (m.customId != null) {
                        var mCustomId29: String;
                        mCustomId29 = m.customId;
                        var1243 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var rseedSeed2: Float;
                        rseedSeed2 = rseed.seed;
                        var var1248: Float;
                        var1248 = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var1248;
                        var1243 = ((Std.int(var1248) & 1073741823) : Int) % 4;
                    }
                    var1255 = 3.5;
                    rotatingBall = new en.ltrap.RotatingBall(this, cx, cy, var1243, var1255);
                    rotatingBall.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "RotatingBallChallenge":
                    if (m.customId != null) {
                        var mCustomId30: String;
                        mCustomId30 = m.customId;
                        var1263 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var rseedSeed3: Float;
                        rseedSeed3 = rseed.seed;
                        var var1268: Float;
                        var1268 = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = var1268;
                        var1263 = ((Std.int(var1268) & 1073741823) : Int) % 4;
                    }
                    if (m.offset == null) {
                        var1276 = 3.5;
                    } else {
                        var mOffset: String;
                        mOffset = m.offset;
                        var1276 = Std.parseFloat(m.offset);
                    }
                    if (m.playSpeed == null) {
                        var1282 = cast 1;
                    } else {
                        var mPlaySpeed: String;
                        mPlaySpeed = m.playSpeed;
                        var1282 = Std.parseFloat(m.playSpeed);
                    }
                    if (var1282 == null) {
                        var1282 = cast 1;
                    }
                    if (var1276 == null) {
                        var1276 = 3.5;
                    }
                    mDir2 = m.dir;
                    mDir3 = m.dir;
                    mPlayMode3 = m.playMode;
                    var135 = m.playMode != "OutOfChallenge";
                    rotatingBallChallenge = new en.ltrap.RotatingBallChallenge(this, cx, cy, var1263, var1276, var1282, mDir3, var135);
                    rotatingBallChallenge.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "SecretArea":
                    mWidth32 = m.width;
                    mHeight25 = m.height;
                    e3 = new en.inter.HiddenTrigger(this, cx, cy, mWidth32, m.height);
                    e3.init();
                    e3.genericEventId = "secret";
                case "Shooter":
                    if (m.customId != null) {
                        var mCustomId31: String;
                        mCustomId31 = m.customId;
                        split = m.customId.split("_");
                        var var1307: String;
                        var1307 = split[0];
                        var ang: Float;
                        var rFlags2: hxbit.EnumFlagsProxy.EnumFlagsData;
                        var var1343: Float;
                        var rFlags3: hxbit.EnumFlagsProxy.EnumFlagsData;
                        var var1351: Float;
                        switch (var1307) {
                            case "down":
                                ang = Math.PI * 0.5;
                            case "left":
                                rFlags2 = r.flags;
                                if (r.flags.value & 4 != 0) {
                                    var1343 = 0.0;
                                } else {
                                    var1343 = Math.PI;
                                }
                                ang = var1343;
                            case "right":
                                rFlags3 = r.flags;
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
                        cooldown = Std.parseFloat(split[1]);
                        var var136: Bool;
                        var136 = Math.isNaN(cooldown);
                        var var1362: Null<Float> = (var136 ? null : cooldown);
                        (new en.ltrap.Shooter(this, cx, cy, ang, var1362)).init();
                    } else {
                        var rRTemplate: String;
                        rRTemplate = r.rTemplate;
                        var var1365: String;
                        var1365 = "Shooter marke with invalid customId in room: \"" + r.rTemplate;
                        var var1367: String;
                        var1367 = var1365 + "\", in room group :\"";
                        var var1368: Array<Dynamic>;
                        var1368 = Data.Room_group.NAMES;
                        var rRGroup: Int;
                        rRGroup = r.rGroup;
                        var var1374: String;
                        var1374 = var1367 + var1368[r.rGroup];
                        var errorMsg: String;
                        errorMsg = var1374 + "\"";
                        throw errorMsg;
                    }
                case "SinglePressurePlate":
                    e4 = new en.inter.PressurePlate(this, cx, cy);
                    e4.init();
                    e4.multiUse = false;
                    if (m.customId == null || m.customId == "") {
                        continue;
                    }
                    e4.triggerId = m.customId;
                case "SubTeleport":
                    rGenData2 = r.genData;
                    genDataSubTeleportTo2 = cast(r.genData.subTeleportTo, Int);
                    mCustomId32 = m.customId;
                    e6 = new en.inter.SubTeleporter(this, cx, cy, genDataSubTeleportTo2, m.customId);
                    e6.init();
                case "TimedDoor":
                    if (r.genData.mins == null) {
                        throw "missing genData for TimedDoor in " + Std.string(r);
                    }
                    rGenData3 = r.genData;
                    (new en.inter.door.TimedDoor(this, cx, cy, cast(r.genData.mins, Float) * 60.0)).init();
                case "TimedShooter":
                    this.attachTimedShooter(r, m);
                case "TrainingBossDoor":
                    this.spawnTrainingBossDoor(m, cx, cy);
                case "TrainingScarecrow":
                    map22 = this.map;
                    mapMobDmgTier = this.map.mobDmgTier;
                    map23 = this.map;
                    (new en.mob.Scarecrow(this, cx, cy, mapMobDmgTier, this.map.mobLifeTier)).init();
                case "TriggerTrap":
                    dir = (m.customId == "right" ? 1 : -1);
                    rFlags4 = r.flags;
                    flagsValue = r.flags.value;
                    var1408 = 4;
                    triggerTrap = new en.ltrap.TriggerTrap(this, cx, cy, flagsValue & 4 != 0, dir, var1408);
                    triggerTrap.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                    map24 = this.map;
                    (new en.inter.TriggerTrapPressurePlate(this, cx, this.map.getGroundY(cx, cy + 1), triggerTrap)).init();
                case "TriggeredDoor":
                    shouldBeOpened = false;
                    customId = m.customId;
                    if (customId != null && StringTools.startsWith(customId, "open")) {
                        var substr2: String;
                        substr2 = customId.substr(4, null);
                        customId = substr2;
                        shouldBeOpened = true;
                    }
                    door = new en.inter.door.TriggeredDoor(this, cx, cy, customId, shouldBeOpened);
                    door.init();
                    if (customId == null || customId == "") {
                        continue;
                    }
                    door.triggerId = customId;
                case "TriggeredPF":
                    mWidth33 = m.width;
                    for (i in 0...mWidth33) {
                        shouldBeOpened = false;
                        customId = m.customId;
                        if (customId != null && StringTools.startsWith(customId, "open")) {
                            var substr3: String;
                            substr3 = customId.substr(4, null);
                            customId = substr3;
                            shouldBeOpened = true;
                        }
                        var var1450: Bool;
                        if (i == 0) {
                            var map25: LevelMap;
                            map25 = this.map;
                            var var1432: Int;
                            var1432 = cx - 1;
                            var var151: Bool;
                            if (cx - 1 >= 0 && cx - 1 < map25.wid && cy >= 0 && cy < map25.hei) {
                                var wid4: Int;
                                wid4 = map25.wid;
                                var151 = map25.collisions[var1432 + cy * map25.wid] & 1 != 0;
                            } else {
                                var151 = true;
                            }
                            var1450 = !var151;
                        } else {
                            var1450 = false;
                        }
                        var mWidth34: Int;
                        mWidth34 = m.width;
                        var var1476: Bool;
                        if (i == (m.width : Int) - 1) {
                            var map26: LevelMap;
                            map26 = this.map;
                            var var1458: Int;
                            var1458 = cx + i + 1;
                            var var152: Bool;
                            if (cx + i + 1 >= 0 && cx + i + 1 < map26.wid && cy >= 0 && cy < map26.hei) {
                                var wid5: Int;
                                wid5 = map26.wid;
                                var152 = map26.collisions[var1458 + cy * map26.wid] & 1 != 0;
                            } else {
                                var152 = true;
                            }
                            var1476 = !var152;
                        } else {
                            var1476 = false;
                        }
                        var var1478: Null<Bool>;
                        var1478 = shouldBeOpened;
                        if (var1478 == null) {
                            var1478 = false;
                        }
                        var triggeredPF: en.ltrap.TriggeredPF;
                        triggeredPF = new en.ltrap.TriggeredPF(this, cx + i, cy, var1450, var1476, var1478);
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
                    mWidth35 = m.width;
                    (new en.ltrap.UnstableGround(this, cx, cy, m.width)).init();
                case "UnstablePF":
                    mWidth36 = m.width;
                    for (i in 0...mWidth36) {
                        var var1508: Bool;
                        if (i == 0) {
                            var map27: LevelMap;
                            map27 = this.map;
                            var var1489: Int;
                            var1489 = cx - 1;
                            var var1506: Bool;
                            if (cx - 1 >= 0 && cx - 1 < map27.wid && cy >= 0 && cy < map27.hei) {
                                var wid6: Int;
                                wid6 = map27.wid;
                                var1506 = map27.collisions[var1489 + cy * map27.wid] & 1 != 0;
                            } else {
                                var1506 = true;
                            }
                            var1508 = !var1506;
                        } else {
                            var1508 = false;
                        }
                        var mWidth37: Int;
                        mWidth37 = m.width;
                        var var1535: Bool;
                        if (i == (m.width : Int) - 1) {
                            var map28: LevelMap;
                            map28 = this.map;
                            var var1516: Int;
                            var1516 = cx + i + 1;
                            var var1533: Bool;
                            if (cx + i + 1 >= 0 && cx + i + 1 < map28.wid && cy >= 0 && cy < map28.hei) {
                                var wid7: Int;
                                wid7 = map28.wid;
                                var1533 = map28.collisions[var1516 + cy * map28.wid] & 1 != 0;
                            } else {
                                var1533 = true;
                            }
                            var1535 = !var1533;
                        } else {
                            var1535 = false;
                        }
                        var unstablePF: en.ltrap.UnstablePF;
                        unstablePF = new en.ltrap.UnstablePF(this, cx + i, cy, var1508, var1535);
                        unstablePF.init();
                        this.map.addPlatformOccupation(cx + i, cy, null);
                    }
                case "VineLadderDown":
                    e7 = new en.inter.VineLadder(this, cx, cy, false);
                    e7.init();
                case "VineLadderUp":
                    e7 = new en.inter.VineLadder(this, cx, cy, true);
                    e7.init();
                default:
                    continue;
            }
        }
        return randomWeaponSpawnersCount;
    }

    public function attachZDoors(r: Room, rseed: Rand): Void {
        if (r.zLinks != null && r.zLinks.length != 0) {
            var l: { var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; };
            var markers: Array<Marker>;
            var p: tool.CPoint;
            if (r.rTemplate != "PrisonMonsterDoor" && r.rTemplate != "GiantEscaped" && r.rTemplate != "GiantEscapedEmpty") {
                var m: Marker;
                if (r.genData != null && r.genData.zDoorType != null) {
                    var genDataZDoorType: ZDoorType;
                    genDataZDoorType = r.genData.zDoorType;
                    var var148: Int;
                    var markersOfType: Array<Marker>;
                    var pt: tool.CPoint;
                    var var231: Int;
                    var markersOfType2: Array<Marker>;
                    var var256: Int;
                    var markersOfType3: Array<Marker>;
                    var var283: Int;
                    var markersOfType4: Array<Marker>;
                    var var310: Int;
                    var markersOfType5: Array<Marker>;
                    var runes: Array<en.inter.zdoor.CliffRuneCombo>;
                    var var352: Int;
                    var markersOfType7: Array<Marker>;
                    var var375: Int;
                    var markersOfType8: Array<Marker>;
                    var var391: Int;
                    var markersOfType9: Array<Marker>;
                    var var407: Int;
                    var markersOfType10: Array<Marker>;
                    switch (genDataZDoorType) {
                        case BossRune(req):
                            var148 = 0;
                            markersOfType = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var148 >= markersOfType.length) {
                                    break;
                                }
                                m = markersOfType[var148];
                                var148++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var ptCx: Int;
                                ptCx = pt.cx;
                                var ptCy: Int;
                                ptCy = pt.cy;
                                var lMap: LevelMap;
                                lMap = l.map;
                                var lId: Int;
                                lId = l.id;
                                var runicZDoor: en.inter.zdoor.RunicZDoor;
                                runicZDoor = new en.inter.zdoor.RunicZDoor(this, ptCx, ptCy, lMap, l.id, this != this.game.subLevels[0], req);
                                runicZDoor.init();
                                var map3: LevelMap;
                                map3 = this.map;
                                var var172: Null<Int>;
                                var172 = 3;
                                var infos2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                                infos2 = (cast map3.infos);
                                var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                infosFlagsProps2 = map3.infos.flagsProps;
                                var var183: Bool;
                                if (null != null) {
                                    var183 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        var183 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        if (var172 != null) {
                                            var183 = infosFlagsProps2.gameplayFlags & 1 << cast(var172, Int) != 0;
                                        } else {
                                            if (null != null) {
                                                var183 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                            } else {
                                                var183 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                            }
                                        }
                                    }
                                }
                                if (!var183 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || map3.infos.group == 3 || map3.infos.group == 1)) {
                                    continue;
                                }
                                var var221: Null<Bool>;
                                var221 = true;
                                if (var221 == null) {
                                    var221 = false;
                                }
                                var ptCx2: Int;
                                ptCx2 = pt.cx;
                                var var227: Int;
                                var227 = pt.cx - 2;
                                var ptCy2: Int;
                                ptCy2 = pt.cy;
                                (new en.inter.DarknessRemover(this, var227, pt.cy, null, var221)).init();
                            }
                        case PerfectKills(_):
                            var231 = 0;
                            markersOfType2 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var231 >= markersOfType2.length) {
                                    break;
                                }
                                m = markersOfType2[var231];
                                var231++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                (new en.inter.zdoor.ChallengeZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType)).init();
                            }
                        case Timed(_):
                            var256 = 0;
                            markersOfType3 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var256 >= markersOfType3.length) {
                                    break;
                                }
                                m = markersOfType3[var256];
                                var256++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                (new en.inter.zdoor.ChallengeZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType)).init();
                            }
                        case Conditional:
                            var283 = 0;
                            markersOfType4 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var283 >= markersOfType4.length) {
                                    break;
                                }
                                m = markersOfType4[var283];
                                var283++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var willOpen: Bool;
                                willOpen = r.rTemplate == "PrisonFlaskRoom" && this.game.user.itemMeta.canUseSkinRoom();
                                (new en.inter.zdoor.ConditionalZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], willOpen)).init();
                            }
                        case TumulusAntichamber:
                            var310 = 0;
                            markersOfType5 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var310 >= markersOfType5.length) {
                                    break;
                                }
                                m = markersOfType5[var310];
                                var310++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var axeStatueNb: Int;
                                axeStatueNb = 0;
                                var var322: Int;
                                var322 = 0;
                                var markersOfType6: Array<Marker>;
                                markersOfType6 = r.getMarkersOfType("ForcedMob");
                                while (true) {
                                    if (var322 >= markersOfType6.length) {
                                        break;
                                    }
                                    m = markersOfType6[var322];
                                    var322++;
                                    if (m.mobId == "AxeStatue") {
                                        axeStatueNb++;
                                    }
                                }
                                (new en.inter.zdoor.TumulusAntichamberZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType, axeStatueNb)).init();
                            }
                        case CliffEnigma:
                            runes = [en.inter.zdoor.CliffRuneCombo.AB, en.inter.zdoor.CliffRuneCombo.BC, en.inter.zdoor.CliffRuneCombo.AC];
                            var352 = 0;
                            markersOfType7 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var352 >= markersOfType7.length) {
                                    break;
                                }
                                m = markersOfType7[var352];
                                var352++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var rune: en.inter.zdoor.CliffRuneCombo;
                                rune = rseed.arraySplice((cast runes : Array<Dynamic>));
                                if (rune == null) {
                                    break;
                                }
                                var linkId: Int = (rune == this.getCliffEnigmaAnswer() ? l.id : -1);
                                (new en.inter.zdoor.CliffEnigmaZDoor(this, pt.cx, pt.cy, l.map, linkId, this != this.game.subLevels[0], rune)).init();
                            }
                        case TrainingArena:
                            var375 = 0;
                            markersOfType8 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var375 >= markersOfType8.length) {
                                    break;
                                }
                                m = markersOfType8[var375];
                                var375++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var ptCx3: Int;
                                ptCx3 = pt.cx;
                                var ptCy3: Int;
                                ptCy3 = pt.cy;
                                (new en.inter.zdoor.TrainingArenaZDoor(this, ptCx3, pt.cy, l.map, l.id)).init();
                            }
                        case PurpleTeleport:
                            var391 = 0;
                            markersOfType9 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var391 >= markersOfType9.length) {
                                    break;
                                }
                                m = markersOfType9[var391];
                                var391++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var ptCx4: Int;
                                ptCx4 = pt.cx;
                                var ptCy4: Int;
                                ptCy4 = pt.cy;
                                (new en.inter.zdoor.PurpleTeleportZDoor(this, ptCx4, pt.cy, l.map, l.id)).init();
                            }
                        case BossRushTeleport:
                            var407 = 0;
                            markersOfType10 = r.getMarkersOfType("ZDoor");
                            while (true) {
                                if (var407 >= markersOfType10.length) {
                                    break;
                                }
                                m = markersOfType10[var407];
                                var407++;
                                l = r.zLinks[0];
                                pt = r.getMarkerCenter(m);
                                var ptCx5: Int;
                                ptCx5 = pt.cx;
                                var ptCy5: Int;
                                ptCy5 = pt.cy;
                                (new en.inter.zdoor.TeleportZDoor(this, ptCx5, pt.cy, l.map, l.id, false)).init();
                            }
                    }
                    return;
                }
                markers = r.getMarkersOfType("ZDoor");
                for (link in r.zLinks) {
                    if (link.doorId != null) {
                        continue;
                    }
                    m = markers.shift();
                    if (m == null) {
                        continue;
                    }
                    p = r.getMarkerCenter(m);
                    (new en.inter.ZDoor(this, p.cx, p.cy, link.map, link.id, false)).init();
                    var map2: LevelMap;
                    map2 = this.map;
                    var var28: Null<Int>;
                    var28 = 3;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    infosFlagsProps = map2.infos.flagsProps;
                    var var33: Bool;
                    if (null != null) {
                        var33 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var33 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (var28 != null) {
                                var33 = infosFlagsProps.gameplayFlags & 1 << cast(var28, Int) != 0;
                            } else {
                                if (null != null) {
                                    var33 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var33 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!var33 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || map2.infos.group == 3 || map2.infos.group == 1)) {
                        continue;
                    }
                    var var37: Null<Bool>;
                    var37 = true;
                    if (var37 == null) {
                        var37 = false;
                    }
                    (new en.inter.DarknessRemover(this, p.cx - 2, p.cy, null, var37)).init();
                }
                return;
            }
            if (r.zLinks.length != 1) {
                throw "It must be only on ZDoor link in PrisonMonsterRoom";
            }
            markers = r.getMarkersOfType("ZDoor");
            p = r.getMarkerCenter(markers[0]);
            l = r.zLinks[0];
            (new en.inter.MonsterDoor(this, p.cx, p.cy, l.map, l.id, r.rTemplate == "GiantEscaped" || r.rTemplate == "GiantEscapedEmpty")).init();
            return;
        }
    }

    public function attachSpecialEquipments(r: Room, rseed: Rand, cineTrans: cine.LevelTransition): Void {
        var rRType: String = r.rType;
        var pt: tool.CPoint;
        var var7: Int;
        var var15: Int;
        var m: Marker;
        var p1: en.inter.Portal;
        var e: en.inter.Exit;
        var var45: Bool;
        var var1009: Bool;
        var p2: Marker;
        var var67: Bool;
        var x: Int;
        var y: Int;
        var dir: Int;
        switch (rRType) {
            case "ATInterRoom", "AncientTempleCells", "AncientTempleSwitch", "BasicKeyDoor", "BuyableCellBonus", "BuyableTreasure", "CellTreasure", "Combat", "Corridor", "EliteJail", "GenericZDoor", "HealPotion", "ImmortalityShrine", "BlueGate", "BreakableGroundGate", "LadderGate", "TeleportGate", "WallJumpGate", "MetaBreakableGroundKey", "MetaLadderKey", "MetaTeleportKey", "MetaWallJumpKey", "ScoreDoor", "ScoringTreasure", "Shop", "ShopMimic", "Blacksmith", "SmallBlacksmith", "Special", "NoScrollsParent", "SpecialPauseGameTime", "SubTeleport", "TimedDoor", "TimedTreasure", "Trap_1", "Trap_2", "Trap_3", "Trap_Chall", "TwitchDoor":
            case "BankEntrance":
                pt = r.getMarkerCenterByType("SpecialEquipment", null);
                (new en.inter.BankEntrance(this, pt.cx, pt.cy)).init();
                this.map.addPlatformOccupation(pt.cx, pt.cy, 3);
            case "Boss":
                if (this.game.isScoring()) {
                    var c: Room;
                    c = r;
                    var p: Room;
                    p = r.parent;
                    while (p != null) {
                        var pChildren: Array<Dynamic>;
                        pChildren = p.children;
                        var7 = p.children.length;
                        if (var7 > 1) {
                            var7 = 0;
                            var pLinks: Array<RoomLink>;
                            pLinks = cast p.links;
                            while (true) {
                                if (var7 >= pLinks.length) {
                                    break;
                                }
                                var15 = pLinks.length;
                                var l: RoomLink;
                                l = pLinks[var7];
                                var7++;
                                if (l.peer == c) {
                                    var var358: Int;
                                    var358 = p.x + l.cx;
                                    var15 = p.y;
                                    var15 = p.y + l.cy;
                                    var lDir: Direction;
                                    lDir = l.dir;
                                    (new en.deco.BossSign(this, var358, var15, l.dir)).init();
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
                    pt = r.getMarkerCenterByType("SpecialEquipment", null);
                    (new en.inter.BossRushChest(this, pt.cx, pt.cy)).init();
                    this.map.addPlatformOccupation(pt.cx, pt.cy, 3);
                }
            case "Collector":
                if (this.game.user.br_numActivated() != 5) {
                    pt = r.getMarkerCenterByType("SpecialEquipment", null);
                    (new en.deco.GodRay(this, pt.cx, pt.cy, 0.5, 0.2, 0.03, en.deco.Dust.Collector, 6962688)).init();
                }
            case "CursedTreasure":
                pt = r.getMarkerCenterByType("SpecialEquipment", null);
                (new en.inter.CursedChest(this, pt.cx, pt.cy, null)).init();
                this.map.addPlatformOccupation(pt.cx, pt.cy, 3);
            case "Entrance":
                m = r.getMarker("SpecialEquipment", null);
                var7 = r.x + m.cx;
                var15 = 1;
                var7 += m.width >> 1;
                this.lastHeroCX = var7;
                this.lastHeroCY = r.y + m.cy + m.height - 1;
                if (this.game.isScoring()) {
                    (new en.inter.ScoringDoor(this, this.lastHeroCX, this.lastHeroCY)).init();
                } else {
                    if (this.game.isTraining() && r.rTemplate == "TrainingEntrance") {
                        (new en.inter.TrainingDoor(this, this.lastHeroCX, this.lastHeroCY)).init();
                    } else {
                        if (this.isSecret) {
                            p1 = new en.inter.Portal(this, this.lastHeroCX, this.lastHeroCY, this.from.map, true);
                            p1.init();
                            p1.visible = true;
                        } else {
                            e = null;
                            var7 = m.dir;
                            var wx: Int;
                            if (var7 > 0) {
                                var7 = this.map.viewportRect.xMin - 2;
                                wx = (var7 < 0 ? 0 : var7);
                            } else {
                                var7 = this.map.viewportRect.xMax + 2;
                                var15 = this.map.wid - 1;
                                var var27: Int = (var15 < var7 ? var15 : var7);
                                wx = var27;
                            }
                            var mCustomId: String;
                            mCustomId = m.customId;
                            if (mCustomId == null) {
                                var mapId: String;
                                mapId = this.map.id;
                                var45 = mapId == "Greenhouse";
                                var var50: Null<Bool>;
                                var50 = mapId == "Greenhouse";
                                if (var50 == null) {
                                    var50 = false;
                                }
                                var bgDoor: en.inter.exit.BgDoor;
                                bgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var50);
                                bgDoor.init();
                                e = bgDoor;
                                bgDoor.close(1200, 400);
                            } else {
                                var mapId2: String;
                                var var434: Null<Bool>;
                                var bgDoor2: en.inter.exit.BgDoor;
                                var billboard2: en.inter.exit.Billboard;
                                var bossRushDookuBeast: Bool;
                                var trainingDookuBeast: Bool;
                                var jumpDoor2: en.inter.exit.JumpDoor;
                                var var465: Null<Bool>;
                                var lighthouseExitDoor2: en.inter.exit.LighthouseExitDoor;
                                var mapId3: String;
                                var var476: Null<Bool>;
                                var bgDoor3: en.inter.exit.BgDoor;
                                var var488: Null<Bool>;
                                var var489: Null<Bool>;
                                var rockDoor2: en.inter.exit.RockDoor;
                                var sideDoor2: en.inter.exit.SideDoor;
                                switch (mCustomId) {
                                    case "billboard":
                                        billboard2 = new en.inter.exit.Billboard(this, this.lastHeroCX, this.lastHeroCY, null, m.dir);
                                        billboard2.init();
                                        e = billboard2;
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(wx, this.lastHeroCX, null);
                                        }
                                    case "deathArena":
                                        this.delayer.addF(null, () -> new EnterDeathArena(this.game.hero), 0.1);
                                    case "dooku":
                                        bossRushDookuBeast = this.game.isBossRush() && (this.game.bossRush.currentBossRushData.bossData : Data.BossRush_bosses).boss.id == "DookuBeast";
                                        trainingDookuBeast = this.game.isTraining() && this.game.training.curBossKind == "DookuBeast";
                                        if (!bossRushDookuBeast && !trainingDookuBeast) {
                                            if (cineTrans != null) {
                                                cineTrans.entranceWalk(this.lastHeroCX, r.x + m.cx, null);
                                            }
                                        } else {
                                            this.delayer.addF(null, function() {
        var dookuManagerCd: tool.Cooldown;
        var var22: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (dookuManager in (cast pr.Level.inlineL41(this.entitiesByClass, 23126) : Array<en.DookuManager>)) {
            dookuManagerCd = dookuManager.cd;
            var22 = Math.ffloor(0.0 * 1000.0) / 1000.0;
            fastCheck2 = dookuManagerCd.fastCheck;
            get2 = dookuManagerCd.fastCheck.get(799014912);
            if (get2 != null && var22 < get2.frames && false) {
                continue;
            }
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
                    cdInst = new tool.Cooldown.CdInst(799014912, var22);
                    dookuManagerCd.fastCheck.set(799014912, cdInst);
                    dookuManagerCd.cdList.push(cdInst);
                }
            }
        }
    }, 1.0);
                                        }
                                    case "fall":
                                        this.delayer.addF(null, function() {
        var diveAttackData: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.getDiveAttackData();
        var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(this.game.hero, this.game, diveAttackData);
        diveSkill.prepare();
    }, 1.0);
                                    case "jumpDoor":
                                        jumpDoor2 = new en.inter.exit.JumpDoor(this, this.lastHeroCX, this.lastHeroCY, null);
                                        jumpDoor2.init();
                                        e = jumpDoor2;
                                        if (cineTrans != null) {
                                            cineTrans.entranceJump(jumpDoor2.cx, jumpDoor2.cy, jumpDoor2);
                                        }
                                    case "lighthouseExitDoor":
                                        var45 = false;
                                        var465 = false;
                                        if (var465 == null) {
                                            var465 = false;
                                        }
                                        lighthouseExitDoor2 = new en.inter.exit.LighthouseExitDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var465);
                                        lighthouseExitDoor2.init();
                                        e = lighthouseExitDoor2;
                                        lighthouseExitDoor2.close(1200, 400);
                                    case "nothing":
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(wx, this.lastHeroCX, null);
                                        }
                                    case "richterMode":
                                        mapId3 = this.map.id;
                                        var45 = mapId3 == "Greenhouse";
                                        var476 = mapId3 == "Greenhouse";
                                        if (var476 == null) {
                                            var476 = false;
                                        }
                                        bgDoor3 = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var476);
                                        bgDoor3.init();
                                        e = bgDoor3;
                                        bgDoor3.close(1200, 400);
                                        this.delayer.addF(null, () -> new EnterRichterCastle(this.game.hero), 0.1);
                                    case "rockDoor":
                                        var488 = false;
                                        var45 = false;
                                        var489 = false;
                                        if (var489 == null) {
                                            var489 = true;
                                        }
                                        if (var488 == null) {
                                            var488 = false;
                                        }
                                        rockDoor2 = new en.inter.exit.RockDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var488, var489);
                                        rockDoor2.init();
                                        e = rockDoor2;
                                        rockDoor2.close(1200, 400);
                                    case "sideDoor":
                                        sideDoor2 = new en.inter.exit.SideDoor(this, this.lastHeroCX, this.lastHeroCY, null);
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
                                        mapId2 = this.map.id;
                                        var45 = mapId2 == "Greenhouse";
                                        var434 = mapId2 == "Greenhouse";
                                        if (var434 == null) {
                                            var434 = false;
                                        }
                                        bgDoor2 = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, var434);
                                        bgDoor2.init();
                                        e = bgDoor2;
                                        bgDoor2.close(1200, 400);
                                }
                            }
                            if (e != null) {
                                var var509: Int;
                                var509 = (m.dir >= 0 ? 1 : -1);
                                if (e.onDirChange != null && e.dir != var509) {
                                    e.onDirChange(var509);
                                }
                                e.dir = var509;
                            }
                        }
                    }
                }
                var map2: LevelMap = this.map;
                var var81: Null<Int> = 3;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = map2.infos.flagsProps;
                if (null != null) {
                    var45 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var45 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var81 != null) {
                            var45 = infosFlagsProps.gameplayFlags & 1 << cast(var81, Int) != 0;
                        } else {
                            if (null != null) {
                                var45 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var45 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if ((var45 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && map2.infos.group != 3 && map2.infos.group != 1) && this.map.id != "Crypt") {
                    var var556: Null<Bool>;
                    var556 = true;
                    if (var556 == null) {
                        var556 = false;
                    }
                    (new en.inter.DarknessRemover(this, this.lastHeroCX + 3, this.lastHeroCY, cast 5, var556)).init();
                }
            case "EntranceTeleport":
                pt = r.getMarkerCenterByType("SpecialEquipment", null);
                (new en.inter.EntranceTeleporter(this, pt.cx, pt.cy)).init();
            case "Exit":
                var el: String = r.exitLevel;
                m = r.getMarker("SpecialEquipment", null);
                if (!this.game.isScoring()) {
                    if (this.isSecret) {
                        p1 = new en.inter.Portal(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, this.from.map, true);
                        p1.init();
                        p1.visible = true;
                    } else {
                        e = null;
                        var canFlip: Bool;
                        canFlip = true;
                        var mCustomId2: String;
                        mCustomId2 = m.customId;
                        if (mCustomId2 == null) {
                            if (el != null) {
                                var bgDoor4: en.inter.exit.BgDoor;
                                bgDoor4 = new en.inter.exit.BgDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                bgDoor4.init();
                                e = bgDoor4;
                                canFlip = false;
                            } else {
                                tool.log.LogUtils.logError("Trying to spawn BgDoor with no destLevel from room " + r.name, cast { fileName: "src/pr/Level.hx", lineNumber: 3937, className: "pr.Level", methodName: "attachSpecialEquipments" });
                            }
                        } else {
                            var dookuCastleExit: en.inter.exit.DookuCastleExit;
                            var billboard3: en.inter.exit.Billboard;
                            var fisherBarqueExit2: en.inter.exit.FisherBarqueExit;
                            var jumpDoor3: en.inter.exit.JumpDoor;
                            var var827: Null<Bool>;
                            var lighthouseExitDoor3: en.inter.exit.LighthouseExitDoor;
                            var richterCastleExit2: en.inter.exit.RichterCastleExit;
                            var var863: Null<Bool>;
                            var rockDoor3: en.inter.exit.RockDoor;
                            var rockDoorWithCultistStatues: en.inter.exit.RockDoorWithCultistStatues;
                            var sideDoor3: en.inter.exit.SideDoor;
                            var teleportExit: en.inter.exit.TeleportExit;
                            switch (mCustomId2) {
                                case "DookuCastleExit":
                                    dookuCastleExit = new en.inter.exit.DookuCastleExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    dookuCastleExit.init();
                                    e = dookuCastleExit;
                                case "billboard":
                                    billboard3 = new en.inter.exit.Billboard(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, m.dir);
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
                                    fisherBarqueExit2 = new en.inter.exit.FisherBarqueExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    fisherBarqueExit2.init();
                                    e = fisherBarqueExit2;
                                case "jumpDoor":
                                    jumpDoor3 = new en.inter.exit.JumpDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    jumpDoor3.init();
                                    e = jumpDoor3;
                                case "lighthouseExitDoor":
                                    var827 = true;
                                    if (var827 == null) {
                                        var827 = false;
                                    }
                                    lighthouseExitDoor3 = new en.inter.exit.LighthouseExitDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, var827);
                                    lighthouseExitDoor3.init();
                                    e = lighthouseExitDoor3;
                                case "richterCastleExit":
                                    richterCastleExit2 = new en.inter.exit.RichterCastleExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                    richterCastleExit2.init();
                                    e = richterCastleExit2;
                                case "rockDoor":
                                    var863 = true;
                                    if (var863 == null) {
                                        var863 = false;
                                    }
                                    rockDoor3 = new en.inter.exit.RockDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, var863, true);
                                    rockDoor3.init();
                                    e = rockDoor3;
                                case "rockDoorCultist":
                                    rockDoorWithCultistStatues = new en.inter.exit.RockDoorWithCultistStatues(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                    rockDoorWithCultistStatues.init();
                                    e = rockDoorWithCultistStatues;
                                case "sideDoor":
                                    sideDoor3 = new en.inter.exit.SideDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    sideDoor3.init();
                                    e = sideDoor3;
                                case "tpStone":
                                    teleportExit = new en.inter.exit.TeleportExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, null, null);
                                    teleportExit.init();
                                    e = teleportExit;
                                default:
                                    if (el != null) {
                                        var bgDoor5: en.inter.exit.BgDoor;
                                        bgDoor5 = new en.inter.exit.BgDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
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
                                var var934: Int;
                                var934 = (m.dir >= 0 ? 1 : -1);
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
                m = r.getMarker("FlaskAlcove", null, false);
                if (m != null && (this.game.data.cgData == null || this.game.data.cgData.numBossCells == -1)) {
                    (new en.inter.SwitchBossRune(this, r.x + m.cx, r.y + m.cy)).init();
                }
                if (m != null) {
                    var map3: LevelMap;
                    map3 = this.map;
                    var var962: Null<Int>;
                    var962 = 3;
                    var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    infosFlagsProps2 = map3.infos.flagsProps;
                    var var109: Bool;
                    if (null != null) {
                        var109 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var109 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (var962 != null) {
                                var109 = infosFlagsProps2.gameplayFlags & 1 << cast(var962, Int) != 0;
                            } else {
                                if (null != null) {
                                    var109 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var109 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    var1009 = var109 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && map3.infos.group != 3 && map3.infos.group != 1;
                } else {
                    var1009 = false;
                }
                if (var1009) {
                    var var1011: Null<Bool>;
                    var1011 = true;
                    if (var1011 == null) {
                        var1011 = false;
                    }
                    (new en.inter.DarknessRemover(this, r.x + m.cx - 13, r.y + m.cy, cast 20, var1011)).init();
                    var var1027: Null<Bool>;
                    var1027 = true;
                    if (var1027 == null) {
                        var1027 = false;
                    }
                    (new en.inter.DarknessRemover(this, r.x + m.cx + 13, r.y + m.cy, cast 20, var1027)).init();
                }
            case "Healing":
                p2 = r.getMarker("SpecialEquipment", null);
                (new en.inter.Fountain(this, r.x + p2.cx + (p2.width >> 1), r.y + p2.cy + p2.height - 1, r.genData.broken != null && cast(r.genData.broken, Bool))).init();
            case "Lore":
                this.configureLoreRoomSpecialEquipment(r);
            case "MultiTreasure":
                var rect: tool.CRect = r.getMarkerRect("SpecialEquipment", null);
                this.map.addPlatformOccupation(Std.int(rect.cx + rect.wid * 0.5), rect.cy + rect.hei - 1, 7);
            case "SubLevelTreasure":
                var var1082: Int = 0;
                var markersOfType: Array<Marker> = r.getMarkersOfType("SpecialEquipment");
                while (true) {
                    if (var1082 >= markersOfType.length) {
                        break;
                    }
                    m = markersOfType[var1082];
                    var1082++;
                    if (m.customId == "treasure") {
                        var mCx: Int;
                        mCx = m.cx;
                        var var1093: Int;
                        var1093 = r.x + m.cx;
                        var mWidth: Int;
                        mWidth = m.width;
                        var var1097: Int;
                        var1097 = var1093 + (m.width >> 1);
                        var mCy: Int;
                        mCy = m.cy;
                        var var1100: Int;
                        var1100 = r.y + m.cy;
                        var mHeight: Int;
                        mHeight = m.height;
                        (new en.inter.TreasureChest(this, var1097, var1100 + m.height - 1, null)).init();
                    }
                }
            case "Teleport":
                var markers: Array<Marker> = r.getMarkersOfType("SpecialEquipment");
                var var1107: Null<Int> = 10;
                var infosFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
                if (var1107 != null) {
                    var67 = infosFlagsProps3.genFlags & 1 << cast(var1107, Int) != 0;
                } else {
                    if (null != null) {
                        var67 = infosFlagsProps3.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var67 = infosFlagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var67 = infosFlagsProps3.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var67 = null == null || infosFlagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (!var67) {
                    markers = [rseed.arrayPick((cast markers : Array<Dynamic>))];
                }
                var var1150: Int = 0;
                while (true) {
                    if (var1150 >= markers.length) {
                        break;
                    }
                    m = markers[var1150];
                    var1150++;
                    var mCx2: Int;
                    mCx2 = m.cx;
                    var var1157: Int;
                    var1157 = r.x + m.cx;
                    var mWidth2: Int;
                    mWidth2 = m.width;
                    x = var1157 + (m.width >> 1);
                    var mCy2: Int;
                    mCy2 = m.cy;
                    var var1163: Int;
                    var1163 = r.y + m.cy;
                    var mHeight2: Int;
                    mHeight2 = m.height;
                    y = var1163 + m.height - 1;
                    var teleport: en.inter.Teleport;
                    teleport = new en.inter.Teleport(this, x, y);
                    teleport.init();
                    this.map.addPlatformOccupation(x, y, 3);
                }
            case "Treasure":
                p2 = r.getMarker("SpecialEquipment", null);
                var var1177: Int = r.x + p2.cx + (p2.width >> 1);
                var var1184: Int = r.y + p2.cy + p2.height - 1;
                if (this.game.data._twitchMode && this.game.data.twitchChest && !p2.ignoreTwitch) {
                    (new en.inter.TwitchChest(this, var1177, var1184)).init();
                } else {
                    (new en.inter.TreasureChest(this, var1177, var1184, null)).init();
                }
                this.map.addPlatformOccupation(var1177, var1184, 3);
                if (this.isSecret) {
                    var enter: RoomLink;
                    enter = r.getEnter();
                    dir = (p2.cx + (p2.width >> 1) < enter.cx ? -1 : 1);
                    var portal: en.inter.Portal;
                    portal = new en.inter.Portal(this, var1177 + 10 * dir, var1184, this.from.map, true);
                    portal.init();
                    portal.visible = true;
                }
            case "TubeEntrance":
                m = r.getMarker("TubeSpawn", null);
                if (!this.game.hero.awake) {
                    var bm: Marker;
                    bm = r.getMarker("UsableBody", "main");
                    var mainBody: en.UsableBody;
                    mainBody = new en.UsableBody(this, r.x + bm.cx, r.y + bm.cy, 1, this.game.user.heroSkin);
                    mainBody.init();
                    var flush: en.deco.HomunculusFlush;
                    flush = new en.deco.HomunculusFlush(this, r.x + m.cx, this.map.getCeilY(r.x + m.cx, r.y + m.cy, null, null) - 1);
                    flush.init();
                    var game2: pr.Game;
                    game2 = this.game;
                    var var1241: Null<Int>;
                    var1241 = 0;
                    if (var1241 == null) {
                        var1241 = 16711680;
                    }
                    if (ui.Console.ME.flags.exists("noVignette")) {
                        var outlineColor2: h3d.Vector;
                        outlineColor2 = game2.outlineColor;
                        var var1248: Null<Float>;
                        var1248 = cast 0;
                        if (var1248 == null) {
                            var1248 = 1.0;
                        }
                        var var1257: Int;
                        var1257 = Std.int(cast(var1248, Float) * 255.0) << 24 | 0;
                        outlineColor2.x = (var1257 >> 16 & 255) / 255.0;
                        outlineColor2.y = (var1257 >> 8 & 255) / 255.0;
                        outlineColor2.z = (var1257 & 255) / 255.0;
                        outlineColor2.w = (var1257 >>> 24) / 255.0;
                    } else {
                        var outlineColor3: h3d.Vector;
                        outlineColor3 = game2.outlineColor;
                        var var1284: Null<Float>;
                        var1284 = 0.85;
                        if (var1284 == null) {
                            var1284 = 1.0;
                        }
                        var var1294: Int;
                        var1294 = Std.int(cast(var1284, Float) * 255.0) << 24 | cast(var1241, Int);
                        outlineColor3.x = (var1294 >> 16 & 255) / 255.0;
                        outlineColor3.y = (var1294 >> 8 & 255) / 255.0;
                        outlineColor3.z = (var1294 & 255) / 255.0;
                        outlineColor3.w = (var1294 >>> 24) / 255.0;
                    }
                    var hom: en.Homunculus;
                    hom = new en.Homunculus(this, r.x + m.cx, this.map.getCeilY(r.x + m.cx, r.y + m.cy, null, null), true, false, null);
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
        }
    }

    public function attachNpcs(r: Room): Void {
        var e: en.inter.Npc = cast null;
        var scribe: en.inter.npc.Scribe;
        var collector: en.inter.npc.Collector;
        var docker: en.inter.npc.Docker;
        var plagueDoctor: en.inter.npc.PlagueDoctor;
        var sewerCreature: en.inter.npc.SewerCreature;
        var cryptDemon: en.inter.npc.CryptDemon;
        var scoringGuy: en.inter.npc.ScoringGuy;
        var internMerchant: en.inter.npc.InternMerchant;
        var blacksmith: en.inter.npc.Blacksmith;
        var perkMaster: en.inter.npc.PerkMaster;
        var smallBlacksmith: en.inter.npc.SmallBlacksmith;
        var challengeGuy: en.inter.npc.ChallengeGuy;
        var tailor: en.inter.npc.Tailor;
        var glitchedKnight: en.inter.npc.GlitchedKnight;
        var tickPriest: en.inter.npc.TickPriest;
        var collectorIntern: en.inter.npc.CollectorIntern;
        var trainingKnight: en.inter.npc.TrainingKnight;
        var trainingKnightBoss: en.inter.npc.TrainingKnightBoss;
        var aspectMaster: en.inter.npc.AspectMaster;
        var fisherfish: en.inter.npc.Fisherfish;
        var banker: en.inter.npc.Banker;
        var piggyBankKid: en.inter.npc.PiggyBankKid;
        var guillainLibrarian: en.inter.npc.GuillainLibrarian;
        var guillainMimic: en.inter.npc.GuillainMimic;
        var guillainHidden: en.inter.npc.GuillainHidden;
        var soulKnightBug: en.inter.npc.SoulKnightBug;
        var bossRushNPC: en.inter.npc.BossRushNPC;
        var architect: en.inter.npc.Architect;
        var slayTheSpireNeow: en.inter.npc.SlayTheSpireNeow;
        var alucardNpc: en.inter.npc.AlucardNpc;
        var richterNpc: en.inter.npc.RichterNpc;
        var collectorShanoa: en.inter.npc.CollectorShanoa;
        var maria: en.inter.npc.Maria;
        var tailorDaughter: en.inter.npc.TailorDaughter;
        for (n in r.npcs) {
            var knight: en.inter.npc.Knight;
            switch ((n : NpcId)) {
                case Knight:
                    knight = new en.inter.npc.Knight(this, r);
                    knight.init();
                    e = knight;
                case Scribe:
                    scribe = new en.inter.npc.Scribe(this, r);
                    scribe.init();
                    e = scribe;
                case Collector:
                    collector = new en.inter.npc.Collector(this, r);
                    collector.init();
                    e = collector;
                case Docker:
                    docker = new en.inter.npc.Docker(this, r);
                    docker.init();
                    e = docker;
                case PlagueDoctor:
                    plagueDoctor = new en.inter.npc.PlagueDoctor(this, r);
                    plagueDoctor.init();
                    e = plagueDoctor;
                case SewerCreature:
                    sewerCreature = new en.inter.npc.SewerCreature(this, r);
                    sewerCreature.init();
                    e = sewerCreature;
                case CryptDemon:
                    cryptDemon = new en.inter.npc.CryptDemon(this, r);
                    cryptDemon.init();
                    e = cryptDemon;
                case Sign:
                    e = null;
                case Berserk:
                    e = null;
                case ScoringGuy:
                    scoringGuy = new en.inter.npc.ScoringGuy(this, r);
                    scoringGuy.init();
                    e = scoringGuy;
                case InternMerchant:
                    internMerchant = new en.inter.npc.InternMerchant(this, r);
                    internMerchant.init();
                    e = internMerchant;
                case Blacksmith:
                    blacksmith = new en.inter.npc.Blacksmith(this, r);
                    blacksmith.init();
                    e = blacksmith;
                case PerkMaster:
                    perkMaster = new en.inter.npc.PerkMaster(this, r);
                    perkMaster.init();
                    e = perkMaster;
                case SmallBlacksmith:
                    smallBlacksmith = new en.inter.npc.SmallBlacksmith(this, r);
                    smallBlacksmith.init();
                    e = smallBlacksmith;
                case ChallengeGuy:
                    challengeGuy = new en.inter.npc.ChallengeGuy(this, r);
                    challengeGuy.init();
                    e = challengeGuy;
                case Tailor:
                    tailor = new en.inter.npc.Tailor(this, r);
                    tailor.init();
                    e = tailor;
                case GlitchedKnight:
                    glitchedKnight = new en.inter.npc.GlitchedKnight(this, r);
                    glitchedKnight.init();
                    e = glitchedKnight;
                case TickPriest:
                    tickPriest = new en.inter.npc.TickPriest(this, r);
                    tickPriest.init();
                    e = tickPriest;
                case CollectorIntern:
                    collectorIntern = new en.inter.npc.CollectorIntern(this, r);
                    collectorIntern.init();
                    e = collectorIntern;
                case TrainingKnight:
                    trainingKnight = new en.inter.npc.TrainingKnight(this, r, false);
                    trainingKnight.init();
                    e = trainingKnight;
                case TrainingKnightBoss:
                    trainingKnightBoss = new en.inter.npc.TrainingKnightBoss(this, r);
                    trainingKnightBoss.init();
                    e = trainingKnightBoss;
                case AspectMaster:
                    aspectMaster = new en.inter.npc.AspectMaster(this, r);
                    aspectMaster.init();
                    e = aspectMaster;
                case Fisherfish:
                    fisherfish = new en.inter.npc.Fisherfish(this, r);
                    fisherfish.init();
                    e = fisherfish;
                case Banker:
                    banker = new en.inter.npc.Banker(this, r);
                    banker.init();
                    e = banker;
                case PiggyBankKid:
                    piggyBankKid = new en.inter.npc.PiggyBankKid(this, r);
                    piggyBankKid.init();
                    e = piggyBankKid;
                case GuillainLibrarian:
                    guillainLibrarian = new en.inter.npc.GuillainLibrarian(this, r);
                    guillainLibrarian.init();
                    e = guillainLibrarian;
                case GuillainMimic:
                    guillainMimic = new en.inter.npc.GuillainMimic(this, r);
                    guillainMimic.init();
                    e = guillainMimic;
                case GuillainHidden:
                    guillainHidden = new en.inter.npc.GuillainHidden(this, r);
                    guillainHidden.init();
                    e = guillainHidden;
                case SoulKnightBug:
                    soulKnightBug = new en.inter.npc.SoulKnightBug(this, r);
                    soulKnightBug.init();
                    e = soulKnightBug;
                case BossRushNPC:
                    bossRushNPC = new en.inter.npc.BossRushNPC(this, r);
                    bossRushNPC.init();
                    e = bossRushNPC;
                case Architect:
                    architect = new en.inter.npc.Architect(this, r);
                    architect.init();
                    e = architect;
                case SlayTheSpireNeow:
                    slayTheSpireNeow = new en.inter.npc.SlayTheSpireNeow(this, r);
                    slayTheSpireNeow.init();
                    e = slayTheSpireNeow;
                case AlucardNpc:
                    alucardNpc = new en.inter.npc.AlucardNpc(this, r);
                    alucardNpc.init();
                    e = alucardNpc;
                case RichterNpc:
                    richterNpc = new en.inter.npc.RichterNpc(this, r);
                    richterNpc.init();
                    e = richterNpc;
                case CollectorShanoa:
                    collectorShanoa = new en.inter.npc.CollectorShanoa(this, r);
                    collectorShanoa.init();
                    e = collectorShanoa;
                case Maria:
                    maria = new en.inter.npc.Maria(this, r);
                    maria.init();
                    e = maria;
                case TailorDaughter:
                    tailorDaughter = new en.inter.npc.TailorDaughter(this, r);
                    tailorDaughter.init();
                    e = tailorDaughter;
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
            var var107: Int;
            var107 = pf.wid - pf.occupiedCount;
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
                var var125: Int;
                var125 = Std.int(var123);
                n = (var123 == var125 ? var125 : var125 - 1);
            }
        } else {
            n = 1;
        }
        var placeds: Array<Entity> = ([] : Array<Entity>);
        var i: Int = 0;
        while (i < n) {
            i++;
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var39 in 0...dhElementsCount) {
                if (!dh.all[var39].out) {
                    var var141: tool.DecisionHelper.DecisionElement;
                    var141 = dh.all[var39];
                    dh.all[var39].item;
                    var var153: Float;
                    var153 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var153;
                    var141.score += ((Std.int(var153) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
                }
            }
            for (e in placeds) {
                var dhElementsCount2: Int;
                dhElementsCount2 = dh.elementsCount;
                for (var171 in 0...dhElementsCount2) {
                    var var48: Bool;
                    if (!dh.all[var171].out) {
                        var item2: tool.CPoint;
                        item2 = dh.all[var171].item;
                        var var187: Float;
                        var187 = e.cx + e.xr;
                        var var195: Float;
                        var195 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                        var var199: Float;
                        var199 = item2.cx + 0.5;
                        var var202: Float;
                        var202 = item2.cy + 0.5;
                        var48 = Math.sqrt((var187 - var199) * (var187 - var199) + (var195 - var202) * (var195 - var202)) <= 14.0;
                    } else {
                        var48 = false;
                    }
                    if (var48) {
                        dh.all[var171].out = true;
                    }
                }
                var dhElementsCount3: Int;
                dhElementsCount3 = dh.elementsCount;
                for (var218 in 0...dhElementsCount3) {
                    if (!dh.all[var218].out) {
                        var item3: tool.CPoint;
                        item3 = dh.all[var218].item;
                        var var235: Float;
                        var235 = e.cx + e.xr;
                        var var243: Float;
                        var243 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                        var var247: Float;
                        var247 = item3.cx + 0.5;
                        var var251: Float;
                        var251 = item3.cy + 0.5;
                        var var254: tool.DecisionHelper.DecisionElement;
                        var254 = dh.all[var218];
                        var254.score += -Math.sqrt((var235 - var247) * (var235 - var247) + (var243 - var251) * (var243 - var251));
                    }
                }
            }
            var best: Dynamic = dh.getBest();
            pt = best;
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
        var input2: haxe.io.Bytes = __ctx.input;
        var var92: Int = input2.get(__ctx.inPos++);
        if (var92 == 128) {
            var92 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbTotalMobs = var92;
        var input3: haxe.io.Bytes = __ctx.input;
        var var103: Int = input3.get(__ctx.inPos++);
        if (var103 == 128) {
            var103 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbMobsLeft = var103;
        var input4: haxe.io.Bytes = __ctx.input;
        var var114: Int = input4.get(__ctx.inPos++);
        if (var114 == 128) {
            var114 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var24: Array<Entity>;
        if (var114 == 0) {
            var24 = null;
        } else {
            var24 = ([] : Array<Entity>);
            var var125: Int = var114 - 1;
            for (var27 in 0...var125) {
                var e0: Entity;
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var24[var27] = e0;
            }
        }
        this.savedEntities = var24;
        var input5: haxe.io.Bytes = __ctx.input;
        var var132: Int = input5.get(__ctx.inPos++);
        if (var132 == 128) {
            var132 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbTeleportOpened = var132;
        var input6: haxe.io.Bytes = __ctx.input;
        var var144: Int = input6.get(__ctx.inPos++);
        if (var144 == 128) {
            var144 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var154: Array<LoreManager>;
        if (var144 == 0) {
            var154 = null;
        } else {
            var154 = ([] : Array<LoreManager>);
            var var160: Int = var144 - 1;
            for (var161 in 0...var160) {
                var e01: LoreManager;
                e01 = (cast __ctx.getRef(LoreManager, LoreManager.__clid) : LoreManager);
                var154[var161] = e01;
            }
        }
        this.loreManagers = var154;
        var input7: haxe.io.Bytes = __ctx.input;
        var var169: Int = input7.get(__ctx.inPos++);
        if (var169 == 128) {
            var169 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var23: Array<tool.LevelAreaAffect>;
        if (var169 == 0) {
            var23 = null;
        } else {
            var var180: Int = var169 - 1;
            var var184: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
            if (var180 > 0) {
                var184[var180 - 1] = cast null;
            }
            for (var193 in 0...var180) {
                var e02: tool.LevelAreaAffect;
                e02 = (cast __ctx.getRef(tool.LevelAreaAffect, tool.LevelAreaAffect.__clid) : tool.LevelAreaAffect);
                var184[var193] = e02;
            }
            var23 = var184;
        }
        this.areaAffects = var23;
        this.from = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var input8: haxe.io.Bytes = __ctx.input;
        var var204: Int = input8.get(__ctx.inPos++);
        if (var204 == 128) {
            var204 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastHeroCX = var204;
        var input9: haxe.io.Bytes = __ctx.input;
        var var216: Int = input9.get(__ctx.inPos++);
        if (var216 == 128) {
            var216 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastHeroCY = var216;
        var input10: haxe.io.Bytes = __ctx.input;
        var var228: Int = input10.get(__ctx.inPos++);
        if (var228 == 128) {
            var228 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var238: Array<Power>;
        if (var228 == 0) {
            var238 = null;
        } else {
            var238 = ([] : Array<Power>);
            var var244: Int = var228 - 1;
            for (var245 in 0...var244) {
                var e03: Power;
                e03 = (cast __ctx.getRef(Power, Power.__clid) : Power);
                var238[var245] = e03;
            }
        }
        this.powers = var238;
        var input11: haxe.io.Bytes = __ctx.input;
        var var252: Int = input11.get(__ctx.inPos++);
        if (var252 == 128) {
            var252 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var262: Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }>;
        if (var252 == 0) {
            var262 = null;
        } else {
            var262 = ([] : Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }>);
            var var268: Int = var252 - 1;
            for (var269 in 0...var268) {
                var input12: haxe.io.Bytes;
                input12 = __ctx.input;
                var var274: Int;
                var274 = input12.get(__ctx.inPos++);
                if (var274 == 128) {
                    var274 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e04: { var cx: Int; var cy: Int; var k: LootType; var t: Float; };
                if (var274 == 0) {
                    e04 = null;
                } else {
                    var var53: LootType;
                    var53 = null;
                    var input13: haxe.io.Bytes;
                    input13 = __ctx.input;
                    var var287: Int;
                    var287 = input13.get(__ctx.inPos++);
                    if (var287 == 128) {
                        var287 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    var input14: haxe.io.Bytes;
                    input14 = __ctx.input;
                    var var297: Int;
                    var297 = input14.get(__ctx.inPos++);
                    if (var297 == 128) {
                        var297 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    if (var274 - 1 & 1 != 0) {
                        var53 = hxbit.enumSer.Macros.LootType.doUnserialize(__ctx);
                    }
                    var float: Float;
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e04 = { cx: var287, cy: var297, k: var53, t: float };
                }
                var262[var269] = e04;
            }
        }
        this.newLoots = var262;
        var input15: haxe.io.Bytes = __ctx.input;
        var var317: Int = input15.get(__ctx.inPos++);
        if (var317 == 128) {
            var317 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var60: haxe.io.Bytes;
        if (var317 == 0) {
            var60 = null;
        } else {
            var60 = __ctx.input.sub(__ctx.inPos, var317 - 1);
            __ctx.inPos += var317 - 1;
        }
        this.mapFow = var60;
        this.slm = (cast __ctx.getRef(pr.ChallengeManager, pr.ChallengeManager.__clid) : pr.ChallengeManager);
        var input16: haxe.io.Bytes = __ctx.input;
        this.isSecret = input16.get(__ctx.inPos++) != 0;
        var input17: haxe.io.Bytes = __ctx.input;
        this.activated = input17.get(__ctx.inPos++) != 0;
        this.atManager = (cast __ctx.getRef(pr.AncientTempleManager, pr.AncientTempleManager.__clid) : pr.AncientTempleManager);
        this.viewport = (cast __ctx.getRef(Viewport, Viewport.__clid) : Viewport);
        var input18: haxe.io.Bytes = __ctx.input;
        var var355: Int = input18.get(__ctx.inPos++);
        if (var355 == 128) {
            var355 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var365: Array<tool.CRect>;
        if (var355 == 0) {
            var365 = null;
        } else {
            var365 = ([] : Array<tool.CRect>);
            var var371: Int = var355 - 1;
            for (var372 in 0...var371) {
                var e05: tool.CRect;
                e05 = (cast __ctx.getRef(tool.CRect, tool.CRect.__clid) : tool.CRect);
                var365[var372] = e05;
            }
        }
        this.localViewportLimits = var365;
        var input19: haxe.io.Bytes = __ctx.input;
        this.isSubLevel = input19.get(__ctx.inPos++) != 0;
        var input20: haxe.io.Bytes = __ctx.input;
        this.isCursed = input20.get(__ctx.inPos++) != 0;
    }



    public static inline function inlineL41(v0: haxe.ds.IntMap<Dynamic>, v1: Int): Dynamic {
        return v0.get(v1);
    }



}
