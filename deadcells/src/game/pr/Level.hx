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

    @:s public var map: LevelMap;
    @:s public var game: pr.Game;
    public var qTree: tool.quadTree.QuadTree;
    @:s public var teamHero: tool.Team;
    @:s public var teamMob: tool.Team;
    @:s public var teamProp: tool.Team;
    @:s public var boss: en.mob.Boss;
    @:s public var nbTotalMobs: Int;
    @:s public var nbMobsLeft: Int;
    public var entities: Array<Entity>;
    public var qTreeEntities: Array<Entity>;
    @:s public var savedEntities: Array<Entity>;
    public var critters: Array<Critter>;
    public var splatters: Array<Splatter>;
    @:s public var nbTeleportOpened: Int = 0;
    public var entitiesByClass: haxe.ds.IntMap<Array<Entity>>;
    public var entityLights: Array<tool.EntityLight>;
    @:s public var loreManagers: Array<LoreManager>;
    @:s public var areaAffects: haxe.ds.Vector<tool.LevelAreaAffect>;
    public var fastAoeAccess: Array<tool.LevelAreaAffect>;
    @:s public var from: pr.Level;
    public var mask: h2d.Bitmap;
    public var bgDarkener: h2d.Bitmap;
    @:s public var lastHeroCX: Int;
    @:s public var lastHeroCY: Int;
    @:s public var powers: Array<Power>;
    public var powersLocked: Bool;
    @:s public var newLoots: Array<{ var cx: Int; var cy: Int; var k: LootType; var t: Float; }>;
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
    @:s public var mapFow: haxe.io.Bytes;
    public var needMapFow: Bool = false;
    @:s public var slm: pr.ChallengeManager;
    @:s public var isSecret: Bool;
    @:s public var activated: Bool;
    @:s public var atManager: pr.AncientTempleManager;
    public var lDisp: LevelDisp;
    public var lAudio: LevelAudio;
    public var scroller: LightedLayers;
    public var permanentTW: Tweenie;
    @:s public var viewport: Viewport;
    @:s public var localViewportLimits: Array<tool.CRect> = ([] : Array<tool.CRect>);
    public var flashLights: Array<FlashLight>;
    public var onionSkins: Array<tool.OnionSkin>;
    public var controller: tool.Controller.ControllerAccess;
    public var accu: Float;
    public var slib: SpriteLib;
    public var norm: h3d.mat.Texture;
    public var cm: Cinematic;
    public var reparsePlatformPointsNeeded: Array<tool.CPoint>;
    public var viewportDebug: Bool = false;
    @:s public var isSubLevel: Bool = false;
    public var levelSignals: tool.signals.LevelSignals;
    public var cirColEntitiesBuffer: Array<Entity>;
    public var currentCirColEntitiesCount: Int = 0;
    public var currentCollisionData: { var combinedRadius: Float; var combinedSquareDistance: Float; var distX: Float; var distY: Float; var hasCollision: Bool; } = { hasCollision: false, combinedSquareDistance: 0.0, combinedRadius: 0.0, distX: 0.0, distY: 0.0 };
    public var freezeIdCooldown: Int = 0;
    public var newViewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = null;
    @:s public var isCursed: Bool = false;

    public dynamic function onMusicInitialized(): Void {
    }

    public var isBlur: Bool = false;
    public var listCurrentQuadElements: Array<Entity> = ([] : Array<Entity>);
    public var oldMouseX: Float;
    public var oldMouseY: Float;
    public var debugPath: tool.Path = null;

    public function new(game: pr.Game, map: LevelMap, from: pr.Level, isSecret: Bool, isSubLevel: Bool = false, cineTrans: cine.LevelTransition) {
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
        var areaAffects3: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
        areaAffects3[511] = cast null;
        this.areaAffects = cast areaAffects3;
        for (i in 0...this.areaAffects.length) {
            var areaAffects: Array<tool.LevelAreaAffect> = cast this.areaAffects;
            areaAffects[i] = new tool.LevelAreaAffect(this);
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
                var rooms: Array<Room> = ([] : Array<Room>);
                for (room in map.rooms) {
                    if (room.rType == "Combat") {
                        rooms.push(room);
                    }
                }
                var allRooms: Array<Room> = rooms;
                n = 4;
                var bellId: Int = 0;
                while (n > 0 && allRooms.length > 0) {
                    r = rseed.arraySplice((cast allRooms : Array<Dynamic>));
                    var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
                    for (cx in r.x...r.x + r.wid) {
                        for (cy in r.y...r.y + r.hei) {
                            var hasColl: Bool = (!(map.hasColl(cx, cy)) ? map.hasColl(cx, cy - 1) : false);
                            var flag: Bool = (hasColl ? !(map.hasColl(cx - 1, cy)) : false);
                            var flag2: Bool = (flag ? !(map.hasColl(cx + 1, cy)) : false);
                            var flag3: Bool = (flag2 ? !(map.hasColl(cx - 2, cy)) : false);
                            var flag4: Bool = (flag3 ? !(map.hasColl(cx + 2, cy)) : false);
                            if (flag4 && map.getGroundY(cx, cy) - cy >= 5 && map.getGroundY(cx - 1, cy) - cy >= 5 && map.getGroundY(cx + 1, cy) - cy >= 5) {
                                var flag5: Bool;
                                flag5 = !((cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei) && (map.collisions[cx + cy * map.wid] & 16 != 0)) && !(({ var probeX: Int = cx - 1; probeX >= 0 && probeX < map.wid && cy >= 0 && cy < map.hei && map.collisions[probeX + cy * map.wid] & 16 != 0; }));
                                var flag6: Bool = (flag5 ? !(({ var probeX: Int = cx + 1; probeX >= 0 && probeX < map.wid && cy >= 0 && cy < map.hei && map.collisions[probeX + cy * map.wid] & 16 != 0; })) : false);
                                if (flag6) {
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
                        var result: Float;
                        var y1: Int = element2.cy;
                        if (map.getGroundY(element2.cx, y1) - y1 > 8) {
                            result = -5.0;
                        } else {
                            var y2: Int = element2.cy;
                            if (map.getGroundY(element2.cx, y2) - y2 >= 7) {
                                result = 5.0;
                            } else {
                                var y3: Int = element2.cy;
                                result = (map.getGroundY(element2.cx, y3) - y3 <= 5 ? -5.0 : 0.0);
                            }
                        }
                        return result;
                    });
                    for (e in (cast pr.Level.inlineL41(this.entitiesByClass, 55333) : Array<en.inter.BigBell>)) {
                        dh.score(function(element3) {
                            var target: tool.CPoint = null;
                            var eCx: Null<Float> = (e.cx : Float);
                            var eCy: Null<Float> = (e.cy : Float);
                            var value: Float;
                            if (target != null) {
                                var cx2: Float = element3.cx;
                                var cy3: Float = element3.cy;
                                var cx3: Float = target.cx;
                                var cy2: Float = target.cy;
                                value = Math.sqrt((cx2 - cx3) * (cx2 - cx3) + (cy3 - cy2) * (cy3 - cy2));
                            } else {
                                var cx4: Float = element3.cx;
                                var cy4: Float = element3.cy;
                                var eCx2: Float = cast(eCx, Float);
                                var eCy2: Float = cast(eCy, Float);
                                value = Math.sqrt((cx4 - eCx2) * (cx4 - eCx2) + (cy4 - eCy2) * (cy4 - eCy2));
                            }
                            return value >= 1600.0 ? 10.0 : 0.0;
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
        var levelTrapFrequency: Null<Float> = (map.infos.props.levelTrapFrequency == null ? 1.0 : map.infos.props.levelTrapFrequency);
        var value2: Float = trapSpotsLength * cast(levelTrapFrequency, Float);
        if (value2 > 0.0) {
            var n2: Int = Std.int(value2 + 0.5);
            n = (n2 < value2 ? n2 + 1 : n2);
        } else {
            if (value2 < 0.0) {
                var n3: Int = Std.int(value2 - 0.5);
                n = (n3 < value2 ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var splice: Array<{ var m: Marker; var r: Room; }> = trapSpots.splice(0, n);
        trapSpots = splice;
        for (s in trapSpots) {
            var n4: Int = s.r.x + s.m.cx;
            cy = s.r.y + s.m.cy;
            var infosProps: Rows.LevelRowProps;
            infosProps = map.infos.props;
            var levelSpecificTrap: Int = cast(infosProps.levelSpecificTrap, Int);
            switch (levelSpecificTrap) {
                case 0:
                    (new en.ltrap.PullBomb(this, n4, cy)).init();
                case 1:
                    (new en.ltrap.BulletBomb(this, n4, cy)).init();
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

    public function getDiveAttackData(): Rows.HeroSkillsRow {
        var hero = (cast Data.hero.byId.get("Beheaded") : { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<Rows.HeroSkillsRow>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; });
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
                var n: Int = 0;
                var roomMarkers: Array<Marker> = cast room.markers;
                while (true) {
                    if (n >= roomMarkers.length) {
                        break;
                    }
                    marker = roomMarkers[n];
                    n++;
                    if (marker.kind == "SpecialEquipment") {
                        cx = room.x + marker.cx + (marker.width >> 1);
                        cy = room.y + marker.cy + marker.height - 1;
                        (new en.inter.TreasureChest(this, cx, cy, null)).init();
                    }
                }
            case "FlyingSword":
                var n2: Int = 0;
                var roomMarkers2: Array<Marker> = cast room.markers;
                while (true) {
                    if (n2 >= roomMarkers2.length) {
                        break;
                    }
                    marker = roomMarkers2[n2];
                    n2++;
                    var dir: Int;
                    if (marker.kind == "SpecialEquipment" && marker.customId == "door") {
                        dir = (room.flags.toInt() & 4 != 0 ? -1 : 1);
                        (new en.FlyingSwordDoor(this, room.x + marker.cx, room.y + marker.cy, dir)).init();
                    } else {
                        if (marker.kind == "SpecialEquipment" && marker.customId == "sword") {
                            dir = (room.flags.toInt() & 4 != 0 ? 1 : -1);
                            (new en.SpeakingFlyingSword(this, room.x + marker.cx, room.y + marker.cy, dir)).init();
                        }
                    }
                }
            case "TumulusSalleTresor":
                var n3: Int = 0;
                var roomMarkers3: Array<Marker> = cast room.markers;
                while (true) {
                    if (n3 >= roomMarkers3.length) {
                        break;
                    }
                    marker = roomMarkers3[n3];
                    n3++;
                    if (marker.kind == "SpecialEquipment") {
                        cx = room.x + marker.cx + (marker.width >> 1);
                        cy = room.y + marker.cy + marker.height - 1;
                        (new en.inter.TreasureChest(this, cx, cy, null)).init();
                    }
                }
            case "TumulusSalleTresorLoot":
                var n4: Int = 0;
                var roomMarkers4: Array<Marker> = cast room.markers;
                while (true) {
                    if (n4 >= roomMarkers4.length) {
                        break;
                    }
                    marker = roomMarkers4[n4];
                    n4++;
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
        for (room in this.map.rooms) {
            if (!room.isInZBranch() && (room.rType == "Combat" || room.rType == "Corridor")) {
                mainLevelRooms.push(room);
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
        var flag: Bool;
        if (this.game.canSpawnEvents()) {
            var n: Null<Int> = 0;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
            var flag2: Bool;
            if (null != null) {
                flag2 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag2 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag2 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (n != null) {
                            flag2 = infosFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                        } else {
                            flag2 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag && this.map.infos.group != 1 && this.map.infos.dlc != "Purple" && !this.game.user.itemMeta.hasRevealedItem("RiskOfRain") && this.map.id != "PrisonStart") {
            pickedPos = this.getFreeRandomMapPos(mainLevelRooms, 20);
            if (pickedPos == null) {
                return;
            }
            (new en.inter.ImpAltar(this, pickedPos.cx, pickedPos.cy)).init();
        }
        var n2: Null<Int> = 0;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
        var flag3: Bool;
        if (null != null) {
            flag3 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag3 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag3 = infosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n2 != null) {
                        flag3 = infosFlagsProps2.metaFlags & 1 << cast(n2, Int) != 0;
                    } else {
                        flag3 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        var installMaskCacheDirty: Bool;
        if (!flag3 && this.map.infos.group != 1 && this.map.id == "PurpleGarden") {
            installMaskCacheDirty = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n3: Int;
                n3 = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n3;
                    }
                    n3 = n3 << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            var purple: tool.DLCId = tool.DLCId.Purple;
            switch (purple) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
        } else {
            installMaskCacheDirty = false;
        }
        var flag4: Bool;
        if (installMaskCacheDirty) {
            var userStory: tool.StoryManager = this.game.user.story;
            var counter: Null<Int> = (userStory.counters.exists("mariaFree") ? userStory.counters.get("mariaFree") : 0);
            flag4 = counter != 1;
        } else {
            flag4 = false;
        }
        if (flag4) {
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
            var n: Int;
            n = pf.wid - 1;
            for (i in 0...n) {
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
                    var value: Float;
                    value = (pf.left + posX) * 24;
                    var value2: Float;
                    value2 = pf.walkY * 24;
                    var value3: Float;
                    value3 = (inter.cx + inter.xr) * 24.0;
                    var value4: Float;
                    value4 = (inter.cy + inter.yr) * 24.0 - inter.hei * 0.5;
                    if (Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) < inter.hei * 1.5) {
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
        var flag: Bool;
        if (this.map.id == "Tumulus") {
            var userStory: tool.StoryManager = this.game.user.story;
            var counter: Null<Int> = (userStory.counters.exists("cliffUnlocked") ? userStory.counters.get("cliffUnlocked") : 0);
            flag = counter != 1 || !this.game.user.itemMeta.hasUnlockedItem("Cultist");
        } else {
            flag = false;
        }
        if (flag) {
            var dh: tool.DecisionHelper<Platform> = new tool.DecisionHelper<Platform>((cast this.map.platforms : Array<Platform>));
            dh.score(function(element1) {
                element1;
                return Std.random(4);
            });
            dh.remove(function(element2) return element2.wid < 4);
            dh.keepOnly(function(element1) {
                var map: LevelMap = this.map;
                var n: Int = Std.int(element1.left + element1.wid * 0.5) + element1.walkY * map.wid;
                var result: Bool;
                if (n >= map.fastSpots.length) {
                    result = false;
                } else {
                    var fastSpot: SpotFlags = map.fastSpots[n];
                    var spotK: Int = 29;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { result = true; } else { result = false; }
                }
                return result;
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
        var flag: Bool;
        if (this.map.hasColl((platform.left - 1), platform.walkY)) {
            var map3: LevelMap = this.map;
            var spotK2: Int = 4;
            var n: Int = platform.left - 1 + platform.walkY * map3.wid;
            var flag2: Bool;
            if (n >= map3.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = map3.fastSpots[n];
                if (fastSpot != null && (spotK2 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK2 != 0) { flag2 = true; } else { flag2 = false; }
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            cx = platform.left;
            cy = platform.walkY;
        } else {
            var flag3: Bool;
            if (this.map.hasColl((platform.left + platform.wid), platform.walkY)) {
                var map4: LevelMap;
                map4 = this.map;
                var spotK3: Int = 4;
                var n2: Int;
                n2 = platform.left + platform.wid + platform.walkY * map4.wid;
                var flag4: Bool;
                if (n2 >= map4.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = map4.fastSpots[n2];
                    if (fastSpot2 != null && (spotK3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK3 != 0) { flag4 = true; } else { flag4 = false; }
                }
                flag3 = !flag4;
            } else {
                flag3 = false;
            }
            if (flag3) {
                cx = platform.left + platform.wid;
                cy = platform.walkY;
                dir = -1;
            } else {
                var list: Array<Int>;
                list = ([] : Array<Int>);
                for (x in platform.left + 1...(platform.left + platform.wid - 1)) {
                    list.push(x);
                }
                var dh: tool.DecisionHelper<Int>;
                dh = new tool.DecisionHelper<Int>(cast list);
                for (i in 0...dh.elementsCount) {
                    var flag5: Bool;
                    if (!dh.all[i].out) {
                        var map6: LevelMap;
                        map6 = self.map;
                        var spotK4: Int = 22;
                        var n3: Int;
                        n3 = dh.all[i].item + platform.collY * map6.wid;
                        if (n3 >= map6.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = map6.fastSpots[n3];
                            if (fastSpot3 != null && (spotK4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK4 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        dh.all[i].out = true;
                    }
                }
                for (i2 in 0...dh.elementsCount) {
                    var flag6: Bool;
                    if (!dh.all[i2].out) {
                        var map7: LevelMap;
                        map7 = self.map;
                        var spotK5: Int = 23;
                        var n4: Int;
                        n4 = dh.all[i2].item + platform.collY * map7.wid;
                        if (n4 >= map7.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = map7.fastSpots[n4];
                            if (fastSpot4 != null && (spotK5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK5 != 0) { flag6 = true; } else { flag6 = false; }
                        }
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
                        dh.all[i2].out = true;
                    }
                }
                for (i3 in 0...dh.elementsCount) {
                    if (!dh.all[i3].out) {
                        var scored: Int = dh.all[i3].item;
                        dh.all[i3].score += Std.random(4);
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
        var n: Int = (this.map.seed : Int) % 3;
        switch (n) {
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
            var isNaN: Bool = Math.isNaN(offsetS);
            if (!isNaN) {
                offsetS = Std.parseFloat(m.customId);
            } else {
                var trim: String;
                trim = StringTools.trim(m.customId.toLowerCase());
                ang = switch (trim) {
                    case "down": 1.5707963267948966;
                    case "left": 3.141592653589793;
                    case "right": 0.0;
                    case "up": -1.5707963267948966;
                    default: 1.5707963267948966;
                }
            }
        }
        var offsetS2: Null<Float> = offsetS;
        if (offsetS2 == null) {
            offsetS2 = 0.0;
        }
        (new en.ltrap.TimedShooter(this, cx, cy, ang, offsetS2)).init();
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
                    ang = room.flags.toInt() & 4 != 0 ? 0.0 : Math.PI;
                case "right":
                    ang = room.flags.toInt() & 4 != 0 ? Math.PI : 0.0;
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
        var list: Array<String> = ([] : Array<String>);
        for (item in (cast (cast (Data.loreRoom.all)) : Array<Rows.LoreRoomRow>)) {
            list.push(item.room);
        }
        var allLoreRoomIds: Array<String> = list;
        var result: Array<Room> = ([] : Array<Room>);
        for (room in this.map.rooms) {
            if (allLoreRoomIds.indexOf(room.rTemplate, null) != -1) {
                result.push(room);
            }
        }
        return result;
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
        var rooms2: Array<Room> = ([] : Array<Room>);
        for (room in this.map.rooms) {
            if (room.rType == "Combat" || room.rType == "Corridor" || room.rType == "Teleport" || room.rType == "LadderGate" || room.rType == "TeleportGate" || room.rType == "Treasure" || room.rType == "CursedTreasure" || room.rType == "CellTreasure") {
                rooms2.push(room);
            }
        }
        var rooms: Array<Room> = rooms2;
        for (r in rooms) {
            for (pf in this.map.getRoomPlatforms(r.id, false)) {
                if (marks.exists(pf.left + pf.collY * 10000)) {
                    continue;
                }
                marks.set(pf.left + pf.collY * 10000, true);
                if (pf.wid <= 2) {
                    continue;
                }
                var map: LevelMap = this.map;
                var spotK6: Int = 26;
                var n2: Int = pf.left + pf.walkY * map.wid;
                var flag: Bool;
                if (n2 >= map.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags = map.fastSpots[n2];
                    if (fastSpot != null && (spotK6 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK6 != 0) {
                        flag = true;
                    } else {
                        flag = false;
                    }
                }
                if (flag) {
                    continue;
                }
                var xs: Array<Int> = pf.listFreeXs(null, null, function(spotCX: Int, spotCY: Int): Bool {
                    var arg0Map: LevelMap = this.map;
                    return (spotCX >= 0 && spotCX < arg0Map.wid && spotCY >= 0 && spotCY < arg0Map.hei ? arg0Map.decoGrid[spotCX + spotCY * arg0Map.wid] : 0) & 2 == 0;
                });
                var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                if (((Std.int(seed) & 1073741823) : Int) % 100 >= 60 && xs.length > 0) {
                    var n3: Int = pf.wid - pf.occupiedCount;
                    var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed2;
                    var n4: Int = ((Std.int(seed2) & 1073741823) : Int) % ((n3 < 0 ? 0 : n3) : Int) + 1;
                    var n: Int = (n4 > 8 ? 8 : n4);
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
        var ldat: Rows.LevelRow2 = null;
        var customLevelInfo: Rows.LevelRow2;
        if (this.map.id == "ModedLevel") {
            customLevelInfo = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(null);
            ldat = customLevelInfo;
        } else {
            customLevelInfo = Data.level.byId.get(this.map.id);
            ldat = customLevelInfo;
        }
        if (customLevelInfo == null) {
            ldat = Data.level.byId.get(this.map.id);
        }
        if (this.viewport == null) {
            this.viewport = new Viewport(this);
        }
        this.entitiesByClass = new haxe.ds.IntMap<Array<Entity>>();
        if (pr.Level.ENTITIES_CLIDS == null) {
            var m: Array<Dynamic> = (haxe.rtti.Meta.getType(pr.Level) : Dynamic).entitiesByClassUsed;
            var entitiesClids: Array<Int> = ([] : Array<Int>);
            for (e1 in m) {
                entitiesClids.push(cast(e1, Int));
            }
            pr.Level.ENTITIES_CLIDS = entitiesClids;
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
        var cirColEntitiesBuffer: Array<Entity> = ([] : Array<Entity>);
        if (levelCirColBufferMaxCount > 0) {
            cirColEntitiesBuffer[levelCirColBufferMaxCount - 1] = cast null;
        }
        this.cirColEntitiesBuffer = cirColEntitiesBuffer;
        Boot.tryRender();
        this.root = new h2d.Layers(null);
        FlashLight.alloc(this, 64);
                var n2: Null<Int> = null;
        var n3: Null<Int> = null;
        var n4: Null<Int> = null;
        var n5: Null<Int> = null;
            var n6: Null<Int> = 0;
            var ldatFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = ldat.flagsProps;
        this.scroller = new LightedLayers(this, (n2 != null ? ldatFlagsProps.genFlags & 1 << cast(n2, Int) != 0 : (n3 != null ? ldatFlagsProps.lootFlags & 1 << cast(n3, Int) != 0 : (n4 != null ? ldatFlagsProps.gameplayFlags & 1 << cast(n4, Int) != 0 : (n5 != null ? ldatFlagsProps.metaFlags & 1 << cast(n5, Int) != 0 : n6 == null || ldatFlagsProps.visualFlags & 1 << cast(n6, Int) != 0)))));
        var bgAlpha: Float = 255.0;
        this.scroller.backgroundColor = Std.int(bgAlpha) << 24 | 11265535;
        this.root.addChildAt(this.scroller, Const.ROOT_DP_MAIN);
        tool.OnionSkin.alloc(this, 128);
        Boot.tryRender();
        this.controller = Boot.ME.controller.createAccess("level", null);
        this.cm = new Cinematic(Std.int(super.getDefaultFrameRate()));
        var bgCtx: h2d.Object = new h2d.Object(null);
        this.scroller.addChildAt(bgCtx, Const.DP_ROOM_BACK_FX);
        var midCtx: h2d.Object = new h2d.Object(null);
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
        var ancientTemple: LevelDisp;
        switch (biome) {
            case "AncientTemple": ancientTemple = new AncientTemple(this, this.map, biome);
            case "Astrolab": ancientTemple = new Astrolab(this, this.map);
            case "Bank": ancientTemple = new Bank(this, this.map);
            case "BeholderPit": ancientTemple = new BeholderPit(this, this.map, biome);
            case "BossRushZone": ancientTemple = new BossRushZone(this, this.map);
            case "Bridge": ancientTemple = new Bridge(this, this.map);
            case "BridgeBoatDock": ancientTemple = new Docks(this, this.map);
            case "Castle": ancientTemple = new Castle(this, this.map, biome);
            case "CastleAlchemy": ancientTemple = new CastleAlchemy(this, this.map, biome);
            case "CastleTorture": ancientTemple = new CastleTorture(this, this.map, biome);
            case "CastleVegan": ancientTemple = new CastleVegan(this, this.map, biome);
            case "Cavern": ancientTemple = new Cavern(this, this.map, biome);
            case "Cemetery", "CemeteryInt": ancientTemple = new Cemetery(this, this.map, biome);
            case "Cliff": ancientTemple = new Cliff(this, this.map, biome, "Cliff_outside");
            case "ClockTower": ancientTemple = new ClockTower(this, this.map, biome);
            case "Crypt": ancientTemple = new Crypt(this, this.map);
            case "DeathArena": ancientTemple = new DeathArena(this, this.map);
            case "Distillery": ancientTemple = new Distillery(this, this.map);
            case "DookuArena": ancientTemple = new DookuArena(this, this.map, biome, "DookuBeastArena");
            case "DookuCastle": ancientTemple = new DookuCastle(this, this.map);
            case "GardenerStage": ancientTemple = new GardenerStage(this, this.map, biome, "Gardener_outside");
            case "Giant": ancientTemple = new Cavern(this, this.map, biome);
            case "Greenhouse": ancientTemple = new Greenhouse(this, this.map, biome, "Greenhouse_underground");
            case "LighthouseBottom": ancientTemple = new Lighthouse(this, this.map, biome, "LighthouseTop");
            case "LighthouseTop": ancientTemple = new Lighthouse(this, this.map, biome, "LighthouseTop");
            case "Observatory": ancientTemple = new Observatory(this, this.map);
            case "Ossuary": ancientTemple = new Ossuary(this, this.map);
            case "PhotoRoom": ancientTemple = new PhotoRoom(this, this.map, null);
            case "PrisonCorrupt": ancientTemple = new Prison(this, this.map, biome);
            case "PrisonCourtyard": ancientTemple = new PrisonCourtyard(this, this.map, biome);
            case "PrisonCourtyard2": ancientTemple = new PrisonCourtyard(this, this.map, biome);
            case "PrisonDepths": ancientTemple = new Prison(this, this.map, biome);
            case "PrisonHub": ancientTemple = new Prison(this, this.map, biome);
            case "PrisonRoof": ancientTemple = new PrisonRoof(this, this.map);
            case "PrisonRoofCorrupt": ancientTemple = new PrisonRoof(this, this.map);
            case "PrisonStart": ancientTemple = new Prison(this, this.map, biome);
            case "PurpleGarden": ancientTemple = new PurpleGarden(this, this.map);
            case "QueenArena": ancientTemple = new QueenArena(this, this.map, biome);
            case "RichterCastle": ancientTemple = new RichterCastle(this, this.map);
            case "SecretRooms": ancientTemple = new SecretRooms(this, this.map);
            case "Sewer": ancientTemple = new Sewer(this, this.map);
            case "SewerOld": ancientTemple = new Sewer(this, this.map, true);
            case "Shipwreck", "Shipwreck_underground": ancientTemple = new Shipwreck(this, this.map, biome, "Shipwreck_underground");
            case "SkinningBiome": ancientTemple = new Prison(this, this.map, biome);
            case "StiltVillage", "StiltVillageInt": ancientTemple = new StiltVillage(this, this.map);
            case "Swamp": ancientTemple = new Swamp(this, this.map);
            case "SwampHeart": ancientTemple = new SwampHeart(this, this.map);
            case "Template": ancientTemple = new Template(this, this.map);
            case "Throne": ancientTemple = new Throne(this, this.map);
            case "TopClockTower": ancientTemple = new TopClockTower(this, this.map, biome);
            case "Tumulus", "TumulusInt": ancientTemple = new Tumulus(this, this.map, biome);
            default: throw "no disp specified for this biome " + biome;
        }
        this.lDisp = ancientTemple;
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
        var n7: Null<Int> = 1;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
        var flag: Bool;
        var n8: Null<Int> = null;
        var n9: Null<Int> = null;
        var n10: Null<Int> = null;
        var n11: Null<Int> = null;
        if (n8 != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(n8, Int) != 0;
        } else if (n9 != null) {
            flag = infosFlagsProps.lootFlags & 1 << cast(n9, Int) != 0;
        } else if (n10 != null) {
            flag = infosFlagsProps.gameplayFlags & 1 << cast(n10, Int) != 0;
        } else if (n11 != null) {
            flag = infosFlagsProps.metaFlags & 1 << cast(n11, Int) != 0;
        } else {
            flag = n7 == null || infosFlagsProps.visualFlags & 1 << cast(n7, Int) != 0;
        }
        if (!flag) {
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
                    var value: Float;
                    var n: Int;
                    var i: Int;
                    var cx: Int;
                    var j: Int;
                    var value2: Float;
                    switch (m1CustomId) {
                        case "bats": value = m1.width / 10.0;
                        if (value > 0.0) {
                            var n12: Int;
                            n12 = Std.int(value + 0.5);
                            n = (n12 < value ? n12 + 1 : n12);
                        } else {
                            if (value < 0.0) {
                                var n13: Int;
                                n13 = Std.int(value - 0.5);
                                n = (n13 < value ? n13 + 1 : n13);
                            } else {
                                n = 0;
                            }
                        }
                        i = 0;
                        while (i < n) {
                            i++;
                            var n14: Int;
                            n14 = (m1.width : Int) - 2 - 1;
                            var seed: Float;
                            seed = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = seed;
                            cx = r.x + m1.cx + 2 + ((Std.int(seed) & 1073741823) : Int) % ((n14 - 2 + 1) : Int);
                            j = 0;
                            var seed2: Float;
                            seed2 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = seed2;
                            var n15: Int;
                            n15 = 3 + ((Std.int(seed2) & 1073741823) : Int) % 5;
                            while (j < n15) {
                                j++;
                                var flag2: Null<Bool>;
                                flag2 = true;
                                if (flag2 == null) {
                                    flag2 = false;
                                }
                                var seed3: Float;
                                seed3 = (rseed.seed * 16807.0) % 2147483647.0;
                                rseed.seed = seed3;
                                var n16: Int;
                                n16 = ((Std.int(seed3) & 1073741823) : Int) % 3;
                                var n17: Int;
                                if (cast(flag2, Bool)) {
                                    var seed4: Float;
                                    seed4 = (rseed.seed * 16807.0) % 2147483647.0;
                                    rseed.seed = seed4;
                                    n17 = ((Std.int(seed4) & 1073741823) : Int) % 2 * 2 - 1;
                                } else {
                                    n17 = 1;
                                }
                                new Bat(this, cx + n16 * n17, r.y + m1.cy + 1);
                            }
                        }
                        case "crow": value2 = m1.width / 10.0;
                        if (value2 > 0.0) {
                            var n18: Int;
                            n18 = Std.int(value2 + 0.5);
                            n = (n18 < value2 ? n18 + 1 : n18);
                        } else {
                            if (value2 < 0.0) {
                                var n19: Int;
                                n19 = Std.int(value2 - 0.5);
                                n = (n19 < value2 ? n19 + 1 : n19);
                            } else {
                                n = 0;
                            }
                        }
                        i = 0;
                        while (i < n) {
                            i++;
                            var n20: Int;
                            n20 = (m1.width : Int) - 2 - 1;
                            var seed5: Float;
                            seed5 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = seed5;
                            cx = r.x + m1.cx + 2 + ((Std.int(seed5) & 1073741823) : Int) % ((n20 - 2 + 1) : Int);
                            j = 0;
                            var seed6: Float;
                            seed6 = (rseed.seed * 16807.0) % 2147483647.0;
                            rseed.seed = seed6;
                            var n21: Int;
                            n21 = 3 + ((Std.int(seed6) & 1073741823) : Int) % 5;
                            while (j < n21) {
                                j++;
                                var flag3: Null<Bool>;
                                flag3 = true;
                                if (flag3 == null) {
                                    flag3 = false;
                                }
                                var seed7: Float;
                                seed7 = (rseed.seed * 16807.0) % 2147483647.0;
                                rseed.seed = seed7;
                                var n22: Int;
                                n22 = ((Std.int(seed7) & 1073741823) : Int) % 3;
                                var n23: Int;
                                if (cast(flag3, Bool)) {
                                    var seed8: Float;
                                    seed8 = (rseed.seed * 16807.0) % 2147483647.0;
                                    rseed.seed = seed8;
                                    n23 = ((Std.int(seed8) & 1073741823) : Int) % 2 * 2 - 1;
                                } else {
                                    n23 = 1;
                                }
                                new Crow(this, cx + n22 * n23, r.y + m1.cy);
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
        var ldat: Rows.LevelRow2 = (cast this.map.infos);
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
            var flag: Bool;
            if (this.boss != null) {
                var boss3: en.mob.Boss;
                boss3 = this.boss;
                if (boss3._infos == null) {
                    boss3._infos = Data.mob.byId.get(boss3.type);
                }
                flag = boss3._infos.props.combatMusic != null;
            } else {
                flag = false;
            }
            if (flag) {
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
            var flag2: Bool;
            if (this.alreadyInBossCombat()) {
                var boss5: en.mob.Boss;
                boss5 = this.boss;
                if (boss5._infos == null) {
                    boss5._infos = Data.mob.byId.get(boss5.type);
                }
                flag2 = boss5._infos.props.combatMusic != null;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var me: Audio;
                me = Audio.ME;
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
                me.overrideMusic(get2, tool.MusicManager.get(boss7._infos.props.combatMusicIntro, null), null);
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
        var n: Int = Std.int(fx / 24.0);
        var n2: Int = Std.int(fy / 24.0);
        var n3: Int = Std.int(tx / 24.0);
        var n4: Int = Std.int(ty / 24.0);
        var n5: Int = n4 - n2;
        var n6: Int = n3 - n;
        var n7: Int = (n5 < 0 ? -n5 : n5);
        var flag: Bool = n7 > (n6 < 0 ? -n6 : n6);
        if (flag) {
            var n8: Int = n;
            n = n2;
            n2 = n8;
            var n9: Int = n3;
            n3 = n4;
            n4 = n9;
        }
        if (n3 < n) {
            var n10: Int = n;
            n = n3;
            n3 = n10;
            var n11: Int = n2;
            n2 = n4;
            n4 = n11;
        }
        var n12: Int = n3 - n;
        var n13: Int = n4 - n2;
        var n14: Int = (n13 < 0 ? -n13 : n13);
        var n15: Int = Math.floor(n14);
        var n16: Int = Math.floor(n12 / 2.0);
        var n17: Int = n2;
        var n18: Int = (n2 < n4 ? 1 : -1);
        if (flag) {
            for (i in n...n3 + 1) {
                level.addTickAreaAffectS(n17, i + -1, a, aDurationS, aValue);
                level.addTickAreaAffectS(n17, i, a, aDurationS, aValue);
                level.addTickAreaAffectS(n17, i + 1, a, aDurationS, aValue);
                var n19: Int;
                n19 = n16 - n15;
                n16 = n19;
                if (n19 < 0) {
                    n17 += n18;
                    n16 += n12;
                }
            }
        } else {
            for (i2 in n...n3 + 1) {
                level.addTickAreaAffectS(i2, n17 + -1, a, aDurationS, aValue);
                level.addTickAreaAffectS(i2, n17, a, aDurationS, aValue);
                level.addTickAreaAffectS(i2, n17 + 1, a, aDurationS, aValue);
                var n20: Int;
                n20 = n16 - n15;
                n16 = n20;
                if (n20 < 0) {
                    n17 += n18;
                    n16 += n12;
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
            var flag: Bool;
            if (a == 93) {
                var map2: LevelMap;
                map2 = this.map;
                var n: Int;
                n = cx + cy * map2.wid;
                if (n >= map2.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = map2.fastSpots[n];
                    var spotK7: Int = 5;
                    if (fastSpot != null && (spotK7 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK7 != 0) { flag = true; } else { flag = false; }
                }
            } else {
                flag = false;
            }
            if (flag) {
                tool.LevelAreaAffect.electricityWaterPropagation(this, cx, this.map.getGroundY(cx, cy), aDurationS, aValue);
            } else {
                var flag2: Bool;
                if (a == 92) {
                    var map3: LevelMap;
                    map3 = this.map;
                    var n2: Int;
                    n2 = cx + cy * map3.wid;
                    if (n2 >= map3.fastSpots.length) {
                        flag2 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = map3.fastSpots[n2];
                        var spotK8: Int = 5;
                        if (fastSpot2 != null && (spotK8 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK8 != 0) { flag2 = true; } else { flag2 = false; }
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    tool.LevelAreaAffect.iceWaterPropagation(this, cx, this.map.getGroundY(cx, cy), aDurationS, aValue);
                }
            }
        }
    }

    public function initFastAoeAccess(): Void {
        var n: Int = this.map.wid * this.map.hei;
        var fastAoeAccess3: Array<tool.LevelAreaAffect> = ([] : Array<tool.LevelAreaAffect>);
        if (n > 0) {
            fastAoeAccess3[n - 1] = cast null;
        }
        this.fastAoeAccess = fastAoeAccess3;
        for (e in this.areaAffects) {
            if (e.frames > 0.0 && e.cx + (e.cy : Int) * (e.level.map.wid : Int) < this.fastAoeAccess.length) {
                var fastAoeAccess: Array<tool.LevelAreaAffect>;
                fastAoeAccess = cast this.fastAoeAccess;
                var n2: Int;
                n2 = e.cx + (e.cy : Int) * (e.level.map.wid : Int);
                fastAoeAccess[n2] = e;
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
        var scroller: LightedLayers = this.scroller;
        if (scroller != null && scroller.parent != null) {
            scroller.parent.removeChild(scroller);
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
        var inlineL113: String = GetText.inlineL113(Lang.t, "On dirait que quelque chose a changé...", null);
        if (gameHero.life > 0 && !gameHero.destroyed) {
            gameHero.say(inlineL113, null, null, null);
            if (gameHero.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = gameHero.cd;
                var cd3: tool.Cooldown;
                cd3 = gameHero.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = gameHero.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                var value: Float;
                cd2._setF(226492416, frames / gameHero.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var byId: haxe.ds.StringMap<Dynamic>;
                byId = dataMob.byId;
                var inf: Rows.MobRow;
                inf = dataMob.byId.get(m.kind);
                var infGenTags: Int;
                infGenTags = inf.genTags;
                var flag: Bool;
                if (inf.genTags & 1 << 4 == 0) {
                    var map2: LevelMap;
                    map2 = this.map;
                    var n: Int;
                    n = m.cx + (m.cy : Int) * map2.wid;
                    var flag2: Bool;
                    if (n >= map2.fastSpots.length) {
                        flag2 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = map2.fastSpots[n];
                        var spotK9: Int = 11;
                        if (fastSpot != null && (spotK9 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK9 != 0) { flag2 = true; } else { flag2 = false; }
                    }
                    flag = !flag2;
                } else {
                    flag = false;
                }
                if (flag) {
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
            var dir: Int = (cast(m.dir, Int) >= 0 ? 1 : -1);
            if (e.onDirChange != null && e.dir != dir) {
                e.onDirChange(dir);
            }
            @:bypassAccessor e.dir = dir;
        }
        if (m.elite) {
            e.setElite(m.disableEliteSkill);
        }
        if (m.boss) {
            this.boss = (cast e : en.mob.Boss);
            e.lockAiS(99999.0);
            e.disableBar();
            var flag: Bool;
            if (Std.is(this.boss, en.mob.boss.Collector)) {
                var userStory: tool.StoryManager;
                userStory = this.game.user.story;
                var counter: Null<Int> = (userStory.counters.exists("collectorMet") ? userStory.counters.get("collectorMet") : 0);
                flag = counter == 1;
            } else {
                flag = false;
            }
            if (flag) {
                var boss: en.mob.Boss;
                boss = this.boss;
                if (boss.onDirChange != null && boss.dir != -1) {
                    boss.onDirChange(-1);
                }
                @:bypassAccessor boss.dir = -1;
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
        var flag: Bool;
        if (pr.Game.ME != null) {
            var me: pr.Game = pr.Game.ME;
            flag = me.bonusQuarterScrollLevels != null && cast((cast me.bonusQuarterScrollLevels : haxe.Constraints.IMap<String,Null<Bool>>).get(this.map.infos.id), Bool);
        } else {
            flag = false;
        }
        if (flag) {
            quarterUpsBC3++;
        }
        for (r in this.map.rooms) {
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                switch ((kind : RoomLoot)) {
                    case GoldNugget(enumParam413, enumParam412, v):
                        (new en.inter.GoldNugget(this, enumParam413, enumParam412, v)).init();
                    case FreeItem(cx1,cy,i,onAltar):
                        var str:String;                    var iKind: tool.InventItemKind = i.kind;
                        switch (iKind) {
                            case Weapon(var91):
                                str = var91;
                            case Active(var92):
                                str = var92;
                            case Talisman(var93):
                                str = var93;
                            case BagItem(var94):
                                str = var94;
                            case __D_Passive:
                                str = null;
                            case Consumable(var96):
                                str = var96;
                            case PreciousLoot(var97):
                                str = var97;
                            case Meta(var98):
                                str = var98;
                            case Perk(var99):
                                str = var99;
                            case Skin(var100):
                                str = var100;
                            case Head(var101):
                                str = var101;
                            case Aspect(var102):
                                str = var102;
                            case BossRushStatueUnlock(var103):
                                str = var103;
                        }
                        if (str == null) {
                            if (r.rType == "MultiTreasure" || r.rType == "ScoringTreasure" || (this.game.isScoring() && r.rType == "Entrance") || onAltar) {                                 (new en.inter.ItemAltar(this, cx1, cy, i)).init(); } else {                                                 (new en.inter.ItemDrop(this, cx1, cy, i, true, r.rTemplate == "PrisonArmory" || r.rTemplate == "DebugArmory" || r.rTemplate == "TrainingArmory")).init(); }
                        } else {
                            switch (str) {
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
                                        var enumParam:String;                                    var iKind2: tool.InventItemKind = i.kind;
                                        switch (iKind2) {
                                            case Weapon(enumParam425):
                                                enumParam = enumParam425;
                                            case Active(enumParam426):
                                                enumParam = enumParam426;
                                            case Talisman(enumParam427):
                                                enumParam = enumParam427;
                                            case BagItem(enumParam428):
                                                enumParam = enumParam428;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam429):
                                                enumParam = enumParam429;
                                            case PreciousLoot(enumParam430):
                                                enumParam = enumParam430;
                                            case Meta(enumParam431):
                                                enumParam = enumParam431;
                                            case Perk(enumParam432):
                                                enumParam = enumParam432;
                                            case Skin(enumParam433):
                                                enumParam = enumParam433;
                                            case Head(enumParam434):
                                                enumParam = enumParam434;
                                            case Aspect(enumParam435):
                                                enumParam = enumParam435;
                                            case BossRushStatueUnlock(enumParam436):
                                                enumParam = enumParam436;
                                        }
                                        switch(enumParam) { case null: {} default:
                                            switch (enumParam) {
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
                                    var n2: Int = 0;
                                    var inlineL41: Array<en.inter.HiddenTrigger> = pr.Level.inlineL41(this.entitiesByClass, 60264);
                                    while (true) {
                                        if (n2 >= inlineL41.length) {
                                            break;
                                        }
                                        var ht: en.inter.HiddenTrigger = inlineL41[n2];
                                        n2++;
                                        if (enumParam418 * 24 >= ht.r.x && enumParam418 * 24 <= ht.r.x + ht.r.w && enumParam417 * 24 >= ht.r.y && enumParam417 * 24 <= ht.r.y + ht.r.h) {
                                            ht.used = true;
                                        }
                                    }
                                }
                                if (this.map.getRoomAt(enumParam418,enumParam417).hasMarkerAt("FixedBlueprint",enumParam418,enumParam417)) {
                                    var marker: Marker = null;
                                    var n3: Int = 0;
                                    var markers: Array<Marker> = cast this.map.getRoomAt(enumParam418, enumParam417).markers;
                                    while (true) {
                                        if (n3 >= markers.length) {
                                            break;
                                        }
                                        var m: Marker = markers[n3];
                                        n3++;
                                        var mcx = m.cx+this.map.getRoomAt(enumParam418,enumParam417).x;var mcy = m.cy+this.map.getRoomAt(enumParam418,enumParam417).y;if (m.kind == "FixedBlueprint" && mcx == enumParam418 && mcy == enumParam417 && m.itemId == k) {
                                            marker = m;
                                            break;
                                        }
                                    }
                                    if (marker != null && marker.customId != null && StringTools.startsWith(marker.customId,"unlockKeyDoors-")) {
                                        var unlockId: String = marker.customId.substring("unlockKeyDoors-".length, null);
                                        this.game.user.story.counters.set(marker.customId,1);
                                        var lockedDoors: Array<en.inter.door.LockedDoor> = ([] : Array<en.inter.door.LockedDoor>);
                                        var n4: Int = 0;
                                        var inlineL41_2: Array<en.inter.door.LockedDoor> = pr.Level.inlineL41(this.entitiesByClass, 13827);
                                        while (true) {
                                            if (n4 >= inlineL41_2.length) {
                                                break;
                                            }
                                            var inlineL41_3: en.inter.door.LockedDoor = inlineL41_2[n4];
                                            n4++;
                                            if (inlineL41_3.unlockId == unlockId) {
                                                lockedDoors.push(inlineL41_3);
                                            }
                                        }
                                        var doors: Array<en.inter.door.LockedDoor> = lockedDoors;
                                        var n5: Int = 0;
                                        while (true) {
                                            if (n5 >= doors.length) {
                                                break;
                                            }
                                            door = doors[n5];
                                            n5++;
                                            door.open(-1, null, null);
                                        }
                                    }}}}
                    case Chest(items, trapped):
                        var n6: Int = 0;
                        var inlineL41_4: Array<en.inter.TreasureChest> = pr.Level.inlineL41(this.entitiesByClass, 5789);
                        while (true) {
                            if (n6 >= inlineL41_4.length) {
                                break;
                            }
                            var e: en.inter.TreasureChest = inlineL41_4[n6];
                            n6++;
                            var n7: Int;
                            if (e._level == null) {
                                n7 = -1;
                            } else {
                                var levelMap: LevelMap;
                                if (e._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = e._level.map;
                                }
                                var eCx: Int = e.cx;
                                var eCy: Int = e.cy;
                                var cellToRoom: Int;
                                if (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei) {
                                    cellToRoom = levelMap.cellToRoom[eCx + eCy * levelMap.wid];
                                } else {
                                    cellToRoom = -1;
                                }
                                n7 = cellToRoom;
                            }
                            if (n7 == r.id) {
                                var n8: Int = 0;
                                while (true) {
                                    if (n8 >= items.length) {
                                        break;
                                    }
                                    var i = items[n8];
                                    n8++;
                                    e.addContent(i);
                                }
                                if (trapped) {
                                    e.isTrapped = true;
                                    var i1: Int = 0;
                                    var n9: Int = Std.int(cast 5);
                                    while (i1 < n9) {
                                        i1++;
                                        e.addMobContent("Zombie");
                                    }
                                    var i2 = 0;
                                    var n10: Int = Std.int(cast 12);
                                    while (i2 < n10) {
                                        i2++;
                                        e.addMobContent("S_Fly");
                                    }
                                }
                                break;
                            }
                        }
                        var n11: Int = 0;
                        var inlineL41_5: Array<en.inter.CursedChest> = pr.Level.inlineL41(this.entitiesByClass, 9101);
                        while (true) {
                            if (n11 >= inlineL41_5.length) {
                                break;
                            }
                            var e1: en.inter.CursedChest = inlineL41_5[n11];
                            n11++;
                            var n12: Int;
                            if (e1._level == null) {
                                n12 = -1;
                            } else {
                                var levelMap2: LevelMap;
                                if (e1._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = e1._level.map;
                                }
                                var e1Cx: Int = e1.cx;
                                var e1Cy: Int = e1.cy;
                                var cellToRoom2: Int;
                                if (e1Cx >= 0 && e1Cx < levelMap2.wid && e1Cy >= 0 && e1Cy < levelMap2.hei) {
                                    cellToRoom2 = levelMap2.cellToRoom[e1Cx + e1Cy * levelMap2.wid];
                                } else {
                                    cellToRoom2 = -1;
                                }
                                n12 = cellToRoom2;
                            }
                            if (n12 == r.id && !e1.isFullOfContent()) {
                                var n13: Int = 0;
                                while (true) {
                                    if (n13 >= items.length) {
                                        break;
                                    }
                                    var item: tool.InventItem = items[n13];
                                    n13++;
                                    e1.addContent(item);
                                }
                                break;
                            }
                        }
                        var n14: Int = 0;
                        var inlineL41_6: Array<en.inter.TwitchChest> = pr.Level.inlineL41(this.entitiesByClass, 34542);
                        while (true) {
                            if (n14 >= inlineL41_6.length) {
                                break;
                            }
                            var e2: en.inter.TwitchChest = inlineL41_6[n14];
                            n14++;
                            var n15: Int;
                            if (e2._level == null) {
                                n15 = -1;
                            } else {
                                var levelMap3: LevelMap;
                                if (e2._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = e2._level.map;
                                }
                                var e2Cx: Int = e2.cx;
                                var e2Cy: Int = e2.cy;
                                var cellToRoom3: Int;
                                if (e2Cx >= 0 && e2Cx < levelMap3.wid && e2Cy >= 0 && e2Cy < levelMap3.hei) {
                                    cellToRoom3 = levelMap3.cellToRoom[e2Cx + e2Cy * levelMap3.wid];
                                } else {
                                    cellToRoom3 = -1;
                                }
                                n15 = cellToRoom3;
                            }
                            if (n15 == r.id) {
                                var n16: Int = 0;
                                while (true) {
                                    if (n16 >= items.length) {
                                        break;
                                    }
                                    var i = items[n16];
                                    n16++;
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
                        var n17: Int = 0;
                        var inlineL41_7: Array<en.inter.CellShrine> = pr.Level.inlineL41(this.entitiesByClass, 27191);
                        while (true) {
                            if (n17 >= inlineL41_7.length) {
                                break;
                            }
                            var e3: en.inter.CellShrine = inlineL41_7[n17];
                            n17++;
                            var n18: Int;
                            if (e3._level == null) {
                                n18 = -1;
                            } else {
                                var levelMap4: LevelMap;
                                if (e3._level == null) {
                                    levelMap4 = null;
                                } else {
                                    levelMap4 = e3._level.map;
                                }
                                var e3Cx: Int = e3.cx;
                                var e3Cy: Int = e3.cy;
                                var cellToRoom4: Int;
                                if (e3Cx >= 0 && e3Cx < levelMap4.wid && e3Cy >= 0 && e3Cy < levelMap4.hei) {
                                    cellToRoom4 = levelMap4.cellToRoom[e3Cx + e3Cy * levelMap4.wid];
                                } else {
                                    cellToRoom4 = -1;
                                }
                                n18 = cellToRoom4;
                            }
                            if (n18 == r.id) {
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
            var me: Main = Main.ME;
            var debugOptions: { @:optional var autoLoad: Null<Bool>; @:optional var forceLoad: Null<Bool>; @:optional var forceShopType: String; @:optional var gotoTitleScreen: Null<Bool>; @:optional var hideCineBars: Null<Bool>; @:optional var isInCustomMode: Null<Bool>; @:optional var isInTwitchMode: Null<Bool>; @:optional var isLevelCursed: Null<Bool>; @:optional var level: String; @:optional var levelHistory: Array<DynElem>; @:optional var neverLoadGame: Null<Bool>; @:optional var resetUser: Null<Bool>; @:optional var seed: Null<Int>; @:optional var speedDeco: Null<Bool>; };
            debugOptions = me.options.debug;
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
                    var ishop2: Null<Int> = ishop;
                    if (ishop2 == null) {
                        ishop2 = 0;
                    }
                    var rng = new Rand(this.map.seed+cast(ishop2,Int));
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
                                var n2: Int = 0;
                                while (true) {
                                    if (n2 >= groups.length) {
                                        break;
                                    }
                                    var group: Int = groups[n2];
                                    n2++;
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
                    var merchant = new en.inter.Merchant(this,dir == 1 ? cx+1+(hasReroll || hasShopCat ? 3:0):baseX-4,m.cy+r.y+m.height-1,dir,type);
                    merchant.init();
                    if (isMimic) {
                        (new en.ShopMimicManager(this,m.cx+r.x,m.cy+r.y,this.game.hero,type)).init();
                    }
                    if (type != MerchantType.Heals) {
                        var xMin: Float = (r.x + m.cx + 1) * 24;
                        var yMin: Float = (r.y + m.cy + 1) * 24;
                        var value: Float = (m.width - 2) * 24;
                        var value2: Float = (m.height >> 1) * 24;
                        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
                        bounds.xMin = xMin;
                        bounds.yMin = yMin;
                        bounds.xMax = xMin + value;
                        bounds.yMax = yMin + value2;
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
                    var pfLeft3: Int = (rX < pfLeft ? pfLeft : rX);
                    var n: Int = pf.left + pf.wid - 1;
                    var n2: Int = r.x + r.wid;
                    var n3: Int = (n < n2 ? n : n2);
                while (pfLeft3 < n3) { var cx = pfLeft3++;
                        var flag: Bool;
                        if (!(pf.occupations != null && pf.occupations.exists(cx - pf.left) || cx - pf.left < 1 || pf.left + pf.wid - 1 - cx < 1)) {
                            var map3: LevelMap = this.map;
                            var pfCollY: Int = pf.collY;
                            var flag2: Bool;
                            if (cx >= 0 && cx < map3.wid && pfCollY >= 0 && pfCollY < map3.hei) {
                                if (map3.collisions[cx + pfCollY * map3.wid] & 8 != 0) {
                                    if (map3.hasColl(cx, pfCollY + 1)) {
                                        var rpAbove = pfCollY - 1;
                                        flag2 = cx >= 0 && cx < map3.wid && rpAbove >= 0 && rpAbove < map3.hei && map3.collisions[cx + rpAbove * map3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                            flag = !flag2;
                    } else { flag = false; }
                        var flag3: Bool;
                        if (flag) {
                            var map4: LevelMap = this.map;
                                var spotK10: Int = 25;
                            var n4: Int = cx + pf.walkY * map4.wid;
                            var flag4: Bool;
                            if (n4 >= map4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpot: SpotFlags = map4.fastSpots[n4];
                                if (fastSpot != null && (spotK10 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK10 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                            flag3 = !flag4;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            pts.push({ cx: cx, cy: pf.walkY, pf: pf });
                        }
                    }
                }
                var pts2: Array<{ var cx: Int; var cy: Int; var pf: Platform; }>;
                pts2 = pts;
                var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper(pts2);
                for (i in 0...dh.elementsCount) {
                    if (!dh.all[i].out) {
                        if ((cast dh.all[i].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 1) {
                            dh.all[i].out = true;
                        }
                    }
                }
                for (i2 in 0...dh.elementsCount) {
                    var flag5: Bool;
                    if (!dh.all[i2].out) {
                        var item2: { var cx: Int; var cy: Int; var pf: Platform; };
                        item2 = dh.all[i2].item;
                        flag5 = item2.pf.hasRoomType("Trap_1") || item2.pf.hasRoomType("Trap_2") || item2.pf.hasRoomType("Trap_3");
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        dh.all[i2].out = true;
                    }
                }
                for (i3 in 0...dh.elementsCount) {
                    if (!dh.all[i3].out) {
                        var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i3];
                        all.score += ((cast dh.all[i3].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.occupiedCount == 0 ? 5.0 : 0.0);
                    }
                }
                for (i4 in 0...dh.elementsCount) {
                    if (!dh.all[i4].out) {
                        var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i4];
                        all2.score += ((cast dh.all[i4].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 2 ? -10.0 : 0.0);
                    }
                }
                for (i5 in 0...dh.elementsCount) {
                    if (!dh.all[i5].out) {
                        var all3: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i5];
                        all3.score += ((cast dh.all[i5].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid == 3 ? 10.0 : 0.0);
                    }
                }
                for (i6 in 0...dh.elementsCount) {
                    if (!dh.all[i6].out) {
                        var all4: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i6];
                        all4.score += ((cast dh.all[i6].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 4 ? 2.0 : 0.0);
                    }
                }
                for (i7 in 0...dh.elementsCount) {
                    if (!dh.all[i7].out) {
                        var all5: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i7];
                        all5.score += ((cast dh.all[i7].item : { var cx: Int; var cy: Int; var pf: Platform; }).pf.wid <= 6 ? 1.0 : 0.0);
                    }
                }
                for (i8 in 0...dh.elementsCount) {
                    if (!dh.all[i8].out) {
                        var all6: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i8];
                        var rpItem: { var cx: Int; var cy: Int; var pf: Platform; } = dh.all[i8].item;
                        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = seed;
                        all6.score += ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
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
                    var pfLeft4: Int = (rX2 < pfLeft2 ? pfLeft2 : rX2);
                    var n5: Int = pf.left + pf.wid - 1;
                    var n6: Int = r.x + r.wid;
                    var n7: Int = (n5 < n6 ? n5 : n6);
                while (pfLeft4 < n7) { var cx = pfLeft4++;
                        var flag6: Bool;
                        if (!(pf.occupations != null && pf.occupations.exists(cx - pf.left) || cx - pf.left < 2 || pf.left + pf.wid - 1 - cx < 2)) {
                            var map5: LevelMap = this.map;
                                var spotK11: Int = 25;
                            var n8: Int = cx + pf.walkY * map5.wid;
                            var flag7: Bool;
                            if (n8 >= map5.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags = map5.fastSpots[n8];
                                if (fastSpot2 != null && (spotK11 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK11 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                            flag6 = !flag7;
                    } else { flag6 = false; }
                        if (flag6) {
                            pts.push({ cx: cx, cy: pf.walkY, pf: pf });
                        }
                    }
                }
                dh = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                for (i9 in 0...dh.elementsCount) {
                    var flag8: Bool;
                    if (!dh.all[i9].out) {
                        var item3: { var cx: Int; var cy: Int; var pf: Platform; };
                        item3 = dh.all[i9].item;
                        var cx2: Float = item3.cx;
                        var cy2: Float = item3.cy;
                        flag8 = (cx2 - lcx) * (cx2 - lcx) + (cy2 - lcy) * (cy2 - lcy) <= 25.0;
                    } else {
                        flag8 = false;
                    }
                    if (flag8) {
                        dh.all[i9].out = true;
                    }
                }
                for (i10 in 0...dh.elementsCount) {
                    var flag9: Bool;
                    if (!dh.all[i10].out) {
                        var item4: { var cx: Int; var cy: Int; var pf: Platform; };
                        item4 = dh.all[i10].item;
                        var map6: LevelMap = rpOwner.map;
                            var spotK12: Int = 0;
                        var n9: Int = item4.cx + item4.cy * map6.wid;
                        var flag10: Bool;
                        if (n9 >= map6.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags = map6.fastSpots[n9];
                            if (fastSpot3 != null && (spotK12 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK12 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                        if (!flag10) {
                            var map2: LevelMap = rpOwner.map;
                                var spotK13: Int = 1;
                            var n10: Int = item4.cx + item4.cy * map2.wid;
                            if (n10 >= map2.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpot4: SpotFlags = map2.fastSpots[n10];
                                var flag11: Bool;
                                if (fastSpot4 != null && (spotK13 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK13 != 0) { flag11 = true; } else { flag11 = false; }
                                flag9 = flag11;
                            }
                        } else {
                            flag9 = true;
                        }
                    } else {
                        flag9 = false;
                    }
                    if (flag9) {
                        dh.all[i10].out = true;
                    }
                }
                for (i11 in 0...dh.elementsCount) {
                    if (!dh.all[i11].out) {
                        var item5: { var cx: Int; var cy: Int; var pf: Platform; };
                        item5 = dh.all[i11].item;
                        var cx3: Float = item5.cx;
                        var cy3: Float = item5.cy;
                        var all7: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i11];
                        all7.score += -Math.sqrt((cx3 - lcx) * (cx3 - lcx) + (cy3 - lcy) * (cy3 - lcy));
                    }
                }
                for (i12 in 0...dh.elementsCount) {
                    if (!dh.all[i12].out) {
                        var all8: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i12];
                        var rpItem: { var cx: Int; var cy: Int; var pf: Platform; } = dh.all[i12].item;
                        var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = seed2;
                        all8.score += ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 3.0;
                    }
                }
                for (i13 in 0...dh.elementsCount) {
                    if (!dh.all[i13].out) {
                        var item6: { var cx: Int; var cy: Int; var pf: Platform; };
                        item6 = dh.all[i13].item;
                        var pf2: Platform = item6.pf;
                        var cx4: Int = item6.cx;
                        var height: Null<Int> = (cx4 - pf2.left < 0 || cx4 - pf2.left >= pf2.heights.length ? null : pf2.heights[cx4 - pf2.left]);
                        var value: Float;
                        if (cast(height, Int) <= 3) {
                            value = -10.0;
                        } else {
                            var pf3: Platform = item6.pf;
                            var cx5: Int = item6.cx;
                            var height2: Null<Int> = (cx5 - pf3.left < 0 || cx5 - pf3.left >= pf3.heights.length ? null : pf3.heights[cx5 - pf3.left]);
                            value = (cast(height2, Int) <= 4 ? -3.0 : 0.0);
                        }
                        var all9: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i13];
                        all9.score += value;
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
        var scaleX: Float = Main.ME.pixelScale * this.viewport.zoom;
        scroller2.scaleX = scaleX;
        scroller2.scaleY = scaleX;
        var scroller3: LightedLayers = this.scroller;
        scroller3.x = -(this.viewport.realX - this.viewport.wid * 0.5) * this.scroller.scaleX;
        var scroller4: LightedLayers = this.scroller;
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
        var value: Float = all.length * 0.3;
        var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var maxDist: Int = (n < 4 ? 4 : (n > 10 ? 10 : n));
        var cxs: Array<Int> = ([] : Array<Int>);
                var initCxs: (Void -> Void) = () -> {
        var levelMap: LevelMap;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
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
                    var adx: Int = x1 - x0;
                    var steep: Bool = (ady0 < 0 ? -ady0 : ady0) > (adx < 0 ? -adx : adx);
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

            var value2: Float;
            switch (l) {
                case MoneyGold(_):
                    value2 = 0.02;
                case MoneyGem(_):
                    value2 = 0.02;
                case GenericCell:
                    value2 = 0.03;
                case Blueprint(_):
                    value2 = 0.2;
                case InvItem(_):
                    value2 = 0.2;
                case Ammo(_, _):
                    value2 = 0.03;
                default:
                    value2 = 0.1;
            }
            t = cast(t, Float) + value2;
        }
    }

    public function freezeEntities(duration: Float = 0.0, affectedTypes: Array<Dynamic>, ignoredTypes: Array<Dynamic>, freezeAnim: Bool = false): Void {
        if (duration == 0.0) {
            duration = 99999.0;
        }
        var affected: Array<Dynamic> = affectedTypes;
        var ignored: Array<Dynamic> = ignoredTypes;
        var animate: Bool = freezeAnim;
        var entitys: Array<Entity> = ([] : Array<Entity>);
        var entities: Array<Entity>;
        var isAffected = function(entity: Entity, var1: Array<Dynamic>): Bool {
        for (item in var1) {
            if (Std.downcast(entity, item) != null) {
                return true;
            }
        }
        return false;
    };
        var applyFreeze = function(entity: Bool, var1: Float, var2: Bool, var3: Array<Entity>): Void {
        for (item2 in var3) {
            if (entity) {
                if (var2 && item2.spr != null) {
                    item2.spr.get_anim().suspendForF(60.0 * var1);
                }
                item2.isFreeze = true;
            } else {
                if (var2 && item2.spr != null) {
                    item2.spr.get_anim().suspendForF(0.0);
                }
                item2.isFreeze = false;
            }
        }
    };
        if (affected != null) {
            entities = ([] : Array<Entity>);
            for (entity2 in this.entities) {
                if (isAffected(entity2, cast affected)) {
                    entities.push(entity2);
                }
            }
            entitys = entities;
        } else {
            if (ignored != null) {
                entities = ([] : Array<Entity>);
                for (entity3 in this.entities) {
                    if (!isAffected(entity3, cast ignored)) {
                        entities.push(entity3);
                    }
                }
                entitys = entities;
            } else {
                entities = cast this.entities;
                entitys = entities;
            }
        }
        applyFreeze(true, duration, animate, entities);
        if (duration > 0.0 && duration < 99999.0) {
            var cd2: Cooldown = this.cd;
            var n: Int = 612368384 | (this.freezeIdCooldown & 4194303);
            var value: Float = duration * this.cd.baseFps;
            var cb: (Void -> Void) = function(): Void {
        applyFreeze(false, 0.0, animate, entities);
        };
            var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var getCdObject: CdInst = cd2._getCdObject(n);
            if (getCdObject != null && frames < getCdObject.frames && false) {
            } else {
                if (frames <= 0.0) {
                    if (getCdObject != null) {
                        cd2.cdList.remove(getCdObject);
                        getCdObject.frames = 0.0;
                        getCdObject.cb = null;
                        cd2.fastCheck.remove(getCdObject.k);
                    }
                } else {
                    cd2.fastCheck.set(n, true);
                    if (getCdObject != null) {
                        getCdObject.frames = frames;
                    } else {
                        cd2.cdList.push(new CdInst(n, frames));
                    }
                }
                if (cb != null) {
                    if (frames <= 0.0) {
                        applyFreeze(false, 0.0, animate, entitys);
                    } else {
                        var getCdObject2: CdInst;
                        getCdObject2 = cd2._getCdObject(n);
                        if (getCdObject2 == null) {
                            throw 'cannot bind onComplete($n): cooldown $n isn\'t running';
                        }
                        getCdObject2.cb = cb;
                    }
                }
            }
            this.freezeIdCooldown++;
        }
    }

    public function updatedDelayedLoots(): Void {
        var enumParam: String;
        var str: String;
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
                            enumParam = var19;
                            str = var19;
                        case Active(var51):
                            enumParam = var51;
                            str = var51;
                        case Talisman(var52):
                            enumParam = var52;
                            str = var52;
                        case BagItem(var53):
                            enumParam = var53;
                            str = var53;
                        case __D_Passive:
                            str = null;
                        case Consumable(var55):
                            enumParam = var55;
                            str = var55;
                        case PreciousLoot(var56):
                            enumParam = var56;
                            str = var56;
                        case Meta(var57):
                            enumParam = var57;
                            str = var57;
                        case Perk(var58):
                            enumParam = var58;
                            str = var58;
                        case Skin(var59):
                            enumParam = var59;
                            str = var59;
                        case Head(var60):
                            enumParam = var60;
                            str = var60;
                        case Aspect(var61):
                            enumParam = var61;
                            str = var61;
                        case BossRushStatueUnlock(var62):
                            enumParam = var62;
                            str = var62;
                    }
                    if (str == null) {
                        itemDrop = new en.inter.ItemDrop(this, l.cx, l.cy, i, true, false);
                        itemDrop.init();
                        e = itemDrop;
                    } else {
                        switch (str) {
                            case "BossRune1", "BossRune2", "BossRune3", "BossRune4", "BossRune5":
                                if (this.game.hero.inventory.hasAspect()) {
                                    return;
                                }
                                lCx = l.cx;
                                lCy = l.cy;
                                iKind2 = i.kind;
                                switch (iKind2) {
                                    case Weapon(enumParam161):
                                        enumParam = enumParam161;
                                    case Active(enumParam162):
                                        enumParam = enumParam162;
                                    case Talisman(enumParam163):
                                        enumParam = enumParam163;
                                    case BagItem(enumParam164):
                                        enumParam = enumParam164;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam165):
                                        enumParam = enumParam165;
                                    case PreciousLoot(enumParam166):
                                        enumParam = enumParam166;
                                    case Meta(enumParam167):
                                        enumParam = enumParam167;
                                    case Perk(enumParam168):
                                        enumParam = enumParam168;
                                    case Skin(enumParam169):
                                        enumParam = enumParam169;
                                    case Head(enumParam170):
                                        enumParam = enumParam170;
                                    case Aspect(enumParam171):
                                        enumParam = enumParam171;
                                    case BossRushStatueUnlock(enumParam172):
                                        enumParam = enumParam172;
                                }
                                bossCell = new en.loot.BossCell(this, lCx, lCy, enumParam);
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
                (new en.loot.PreciousItem(this, l.cx, l.cy, tool.InventItem.fromItem((cast Data.affix.byId.get("CellGold") : Rows.AffixRow).props.item, this.map.lootLevel))).init();
            }
        }
    }

    public override function update(): Void {
        super.update();
        this.cm.update(this.tmod);
        this.reparsePlatforms();
        this.updatedDelayedLoots();
        this.listCurrentQuadElements = ([] : Array<Entity>);
        var qTree: tool.quadTree.QuadTree = this.qTree;
        var value: Float = this.viewport.x / 24.0;
        var value2: Float = this.viewport.wid / 24.0;
        var n: Int;
        if (value2 > 0.0) {
            var n2: Int = Std.int(value2 + 0.5);
            n = (n2 < value2 ? n2 + 1 : n2);
        } else {
            if (value2 < 0.0) {
                var n3: Int = Std.int(value2 - 0.5);
                n = (n3 < value2 ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var n4: Int = Std.int(value - n / 2.0);
        var value3: Float = this.viewport.y / 24.0;
        var value4: Float = this.viewport.hei / 24.0;
        var n5: Int;
        if (value4 > 0.0) {
            var n6: Int = Std.int(value4 + 0.5);
            n5 = (n6 < value4 ? n6 + 1 : n6);
        } else {
            if (value4 < 0.0) {
                var n7: Int = Std.int(value4 - 0.5);
                n5 = (n7 < value4 ? n7 + 1 : n7);
            } else {
                n5 = 0;
            }
        }
        var n8: Int = Std.int(value3 - n5 / 2.0);
        var value5: Float = this.viewport.wid / 24.0;
        var n9: Int;
        if (value5 > 0.0) {
            var n10: Int = Std.int(value5 + 0.5);
            n9 = (n10 < value5 ? n10 + 1 : n10);
        } else {
            if (value5 < 0.0) {
                var n11: Int = Std.int(value5 - 0.5);
                n9 = (n11 < value5 ? n11 + 1 : n11);
            } else {
                n9 = 0;
            }
        }
        var value6: Float = this.viewport.hei / 24.0;
        var n12: Int;
        var n13: Int;
        if (value6 > 0.0) {
            var n14: Int = Std.int(value6 + 0.5);
            n13=(n14 < value6 ? n14 + 1 : n14);
        } else {
            if (value6 < 0.0) {
                var n15: Int = Std.int(value6 - 0.5);
                n13=(n15 < value6 ? n15 + 1 : n15);
            } else {
                n13 = 0;
            }
        }
        qTree.query(new tool.quadTree.QtRectangle(n4, n8, n9, n13), cast this.listCurrentQuadElements);
        {    var n16: Int = 0;
            var critters2: Array<Critter> = cast this.critters;
            while (n16 < critters2.length) {
                var e = critters2[n16];
                n16++;
                if (e.active) {
                    e.preUpdate();
                }
            }}
        {    var n17: Int = 0;
            var qTreeEntities: Array<Entity> = cast this.qTreeEntities;
            while (n17 < qTreeEntities.length) {
                var e11 = qTreeEntities[n17];
                n17++;
                e11.updateCulling();
            }}
        {    var n18: Int = 0;
            var listCurrentQuadElements2: Array<Entity> = cast this.listCurrentQuadElements;
            while (n18 < listCurrentQuadElements2.length) {
                var element = listCurrentQuadElements2[n18];
                n18++;
                if (!element.destroyed) {
                    element.preUpdate();
                }
            }}
        {    var n19: Int = 0;
            var entities2: Array<Entity> = cast this.entities;
            while (n19 < entities2.length) {
                var e11 = entities2[n19];
                n19++;
                if (!e11.destroyed) {
                    e11.preUpdate();
                }
            }}
        {    var n20: Int = 0;
            var loreManagers2: Array<LoreManager> = cast this.loreManagers;
            while (n20 < loreManagers2.length) {
                var e2 = loreManagers2[n20];
                n20++;
                e2.preUpdate(this.tmod);
            }}
        this.accu += this.tmod;
        while (this.accu >= 2.0) {
            this.resolveCircularCollisions();
            {        var n21: Int = 0;
                var entities3: Array<Entity> = cast this.entities;
                while (n21 < entities3.length) {
                    var e11 = entities3[n21];
                    n21++;
                    if (!e11.destroyed && e11.canUpdate()) {
                        e11.fixedUpdate();
                    }
                }}
            {        var n22: Int = 0;
                var listCurrentQuadElements3: Array<Entity> = cast this.listCurrentQuadElements;
                while (n22 < listCurrentQuadElements3.length) {
                    var element = listCurrentQuadElements3[n22];
                    n22++;
                    if (!element.destroyed) {
                        element.fixedUpdate();
                    }
                }}
            {        var n23: Int = 0;
                var inlineL41: Dynamic = pr.Level.inlineL41(this.entitiesByClass, 63654);
                var inlineL41_2: Array<en.inter.Elevator> = inlineL41;
                while (n23 < inlineL41_2.length) {
                    var e1: en.inter.Elevator = inlineL41_2[n23];
                    n23++;
                    if (!e1.destroyed && e1.canUpdate()) {
                        e1.afterFixedUpdate();
                    }
                }}
            {        var n24: Int = 0;
                var critters3: Array<Critter> = cast this.critters;
                while (n24 < critters3.length) {
                    var e = critters3[n24];
                    n24++;
                    if (e.active) {
                        e.fixedUpdate();
                    } else {
                        e.inactiveFixedUpdate();
                    }
                }}
            {        var n25: Int = 0;
                var splatters: Array<Splatter> = cast this.splatters;
                while (n25 < splatters.length) {
                    var e3: Splatter = splatters[n25];
                    n25++;
                    e3.fixedUpdate();
                }}
            {        var n26: Int = 0;
                var loreManagers3: Array<LoreManager> = cast this.loreManagers;
                while (n26 < loreManagers3.length) {
                    var e2 = loreManagers3[n26];
                    n26++;
                    e2.fixedUpdate();
                }}
            this.accu -= 2.0;
        }
        {    var n28: Int = 0;
            var areaAffects: Array<tool.LevelAreaAffect> = cast this.areaAffects;
            var n29: Int;
            while (n28 < areaAffects.length) {
                var e4: tool.LevelAreaAffect = areaAffects[n28];
                n28++;
                var tmod: Float = this.tmod;
                if (e4.frames > 0.0) {
                    var n27: Int;
                    var n30: Int;
                    var n31: Int;
                    switch (e4.a) {
                        case 88:
                            var levelCd: Cooldown = e4.level.cd;
                            var n32: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value7: Float = 0.09 * e4.level.cd.baseFps;
                            var exists2: Bool = levelCd.fastCheck.exists(n32);
                            var flag: Bool;
                            if (exists2) {
                                flag = true;
                            } else {
                                levelCd._setCd(n32, value7, false, null);
                                flag = false;
                            }
                            if (!flag) {
                                var levelMap2: LevelMap = e4.level.map;
                                var bit=5; var index=e4.cx+e4.cy*levelMap2.wid; var flag2:Bool; if(index>=levelMap2.fastSpots.length){flag2=false;}else{ var spot=levelMap2.fastSpots[index]; if(spot!=null){if(((bit>31?spot.high:spot.low)&(1<<bit))==0) flag2=false;else flag2=true;
                                    } else {
                                        flag2 = false;
                                    }
                                }
                                var levelFx: Fx = e4.level.fx;
                                levelFx.aoeFire((e4.cx+0.5)*24.0,((e4.cy+1)*24:Float)-(flag2?16.799999999999997:0.0),e4.prevAffect==94);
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
                            var n33: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value8: Float = 0.09 * e4.level.cd.baseFps;
                            var exists4: Bool = levelCd5.fastCheck.exists(n33);
                            var flag3: Bool;
                            if (exists4) {
                                flag3 = true;
                            } else {
                                levelCd5._setCd(n33, value8, false, null);
                                flag3 = false;
                            }
                            if (!flag3) {
                                var value9: Float = e4.frames / 60.0;
                                var levelAreaAffect:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx-1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var levelAreaAffect2:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx+1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var levelAreaAffect3:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy-1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var levelAreaAffect4:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy+1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};
                                var levelFx2: Fx = e4.level.fx;
                                levelFx2.aoePoisonOptimized((e4.cx + 0.5) * 24.0, (e4.cy + 0.5) * 24.0, (value9 < 0.3 ? 0.3 : (value9 > 1.0 ? 1.0 : value9)), (levelAreaAffect != null && levelAreaAffect.a == 90 ? 1 : 0) + (levelAreaAffect2 != null && levelAreaAffect2.a == 90 ? 1 : 0) + (levelAreaAffect3 != null && levelAreaAffect3.a == 90 ? 1 : 0) + (levelAreaAffect4 != null && levelAreaAffect4.a == 90 ? 1 : 0));
                            }
                        case 92:
                            var levelCd7: Cooldown = e4.level.cd;
                            var n34: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value10: Float = 0.09 * e4.level.cd.baseFps;
                            var exists5: Bool = levelCd7.fastCheck.exists(n34);
                            var flag4: Bool;
                            if (exists5) {
                                flag4 = true;
                            } else {
                                levelCd7._setCd(n34, value10, false, null);
                                flag4 = false;
                            }
                            if (!flag4) {
                                var levelFx3: Fx = e4.level.fx;
                                levelFx3.aoeIce((e4.cx+0.5)*24.0,(e4.cy+0.5)*24.0);
                            }
                        case 93:
                            var levelCd9: Cooldown = e4.level.cd;
                            var n35: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value11: Float = 0.09 * e4.level.cd.baseFps;
                            var exists6: Bool = levelCd9.fastCheck.exists(n35);
                            var flag5: Bool;
                            if (exists6) {
                                flag5 = true;
                            } else {
                                levelCd9._setCd(n35, value11, false, null);
                                flag5 = false;
                            }
                            if (!flag5) {
                                var levelFx4: Fx = e4.level.fx;
                                levelFx4.aoeElectricity((e4.cx+0.5)*24.0,(e4.cy+0.5)*24.0);
                                if(e4.prevAffect==137) {
                                    var levelFx5: Fx = e4.level.fx;
                                    levelFx5.aoeOil((e4.cx+0.5)*24.0,(e4.cy+1)*24,52977,24045);
                                }
                            }
                        case 94:
                            var levelCd11: Cooldown = e4.level.cd;
                            var n36: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value12: Float = 0.09 * e4.level.cd.baseFps;
                            var exists7: Bool = levelCd11.fastCheck.exists(n36);
                            var flag6: Bool;
                            if (exists7) {
                                flag6 = true;
                            } else {
                                levelCd11._setCd(n36, value12, false, null);
                                flag6 = false;
                            }
                            if (!flag6) {
                                var levelMap4:LevelMap=e4.level.map;var bit2=5;var index2=e4.cx+e4.cy*levelMap4.wid;var flag7:Bool;if(index2>=levelMap4.fastSpots.length){flag7=false;}else{var spot2=levelMap4.fastSpots[index2];if(spot2!=null){if(((bit2>31?spot2.high:spot2.low)&(1<<bit2))==0) flag7=false;else flag7=true;}else flag7=false;}
                                var levelFx6: Fx = e4.level.fx;
                                levelFx6.aoeOil((e4.cx+0.5)*24.0,((e4.cy+1)*24:Float)-(flag7?19.200000000000003:0.0));
                            }
                        case 119:
                            var levelCd13: Cooldown = e4.level.cd;
                            var n37: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value13: Float = 0.4 * e4.level.cd.baseFps;
                            var exists8: Bool = levelCd13.fastCheck.exists(n37);
                            var flag8: Bool;
                            if (exists8) {
                                flag8 = true;
                            } else {
                                levelCd13._setCd(n37, value13, false, null);
                                flag8 = false;
                            }
                            if (!flag8) {
                                var value14: Float = e4.frames / 60.0;
                                var levelAreaAffect5:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx-1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var levelAreaAffect6:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx+1; var ay=e4.cy;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var levelAreaAffect7:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy-1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};var levelAreaAffect8:tool.LevelAreaAffect={var levelA=e4.level;var ax=e4.cx; var ay=e4.cy+1;var mapA=levelA.map; ax>=0 && ax<mapA.wid && ay>=0 && ay<mapA.hei ? levelA.fastAoeAccess[ax+ay*levelA.map.wid] : null;};
                                var levelFx7: Fx = e4.level.fx;
                                levelFx7.aoeBleedOptimized((e4.cx + 0.5) * 24.0, (e4.cy + 0.5) * 24.0, (value14 < 0.4 ? 0.4 : (value14 > 1.2 ? 1.2 : value14)), (levelAreaAffect5 != null && levelAreaAffect5.a == 90 ? 1 : 0) + (levelAreaAffect6 != null && levelAreaAffect6.a == 90 ? 1 : 0) + (levelAreaAffect7 != null && levelAreaAffect7.a == 90 ? 1 : 0) + (levelAreaAffect8 != null && levelAreaAffect8.a == 90 ? 1 : 0));
                            }
                        case 137:
                            var levelCd15: Cooldown = e4.level.cd;
                            var n38: Int = 754974720 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                            var value15: Float = 0.09 * e4.level.cd.baseFps;
                            var exists9: Bool = levelCd15.fastCheck.exists(n38);
                            var flag9: Bool;
                            if (exists9) {
                                flag9 = true;
                            } else {
                                levelCd15._setCd(n38, value15, false, null);
                                flag9 = false;
                            }
                            if (!flag9) {
                                var levelFx8: Fx = e4.level.fx;
                                levelFx8.aoeOil((e4.cx+0.5)*24.0,(e4.cy+1)*24,52977,24045);
                            }
                    }
                    var flag10: Bool;
                    if(e4.a==88){
                        var levelCd17: Cooldown = e4.level.cd;
                        var n39: Int = 0 | ((e4.cx+e4.cy*e4.level.map.wid)&4194303);
                        var value16: Float = 0.15 * e4.level.cd.baseFps;
                        var exists10: Bool = levelCd17.fastCheck.exists(n39);
                        var flag11: Bool;
                        if (exists10) {
                            flag11 = true;
                        } else {
                            levelCd17._setCd(n39, value16, false, null);
                            flag11 = false;
                        }
                        flag10 = !flag11;
                    } else {
                        flag10 = false;
                    }
                    if (flag10) {
                        e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+-2,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+-2,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+-1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+-1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+1,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx-1,e4.cy+2,e4.a,e4.aDurationS,e4.aValue); e4.level.addTickAreaAffectS(e4.cx+1,e4.cy+2,e4.a,e4.aDurationS,e4.aValue);
                    }
                    e4.frames -= tmod;
                    if (e4.frames <= 0.0 && e4.cx + e4.cy * e4.level.map.wid < e4.level.fastAoeAccess.length) {
                        e4.level.fastAoeAccess[e4.cx+e4.cy*e4.level.map.wid]=null;
                    }
                }
            }}
        {    var n40: Int = 0;
            var loreManagers4: Array<LoreManager> = cast this.loreManagers;
            while (n40 < loreManagers4.length) {
                var e2 = loreManagers4[n40];
                n40++;
                var e2Viewport: Viewport = e2.get_viewport();
                var left:Float = e2.r.x*24; var top:Float=e2.r.y*24;var pad:Int=100;  var visible:Bool;  if(e2Viewport.x+(e2Viewport.wid>>1)+pad<left || e2Viewport.x-(e2Viewport.wid>>1)-pad>left+e2.r.wid*24) visible=false;else if(e2Viewport.y+(e2Viewport.hei>>1)+pad<top || e2Viewport.y-(e2Viewport.hei>>1)-pad>top+e2.r.hei*24)visible=false;else visible=true;  e2.set_visible(visible);
                if (e2.visible) {
                    e2.postUpdate(this.tmod);
                }
            }}
        this.powersLocked = true;
        {    var n41: Int = 0;
            var powers: Array<Power> = cast this.powers;
            while (n41 < powers.length) {
                var p: Power = powers[n41];
                n41++;
                if (!p.destroyed) {
                    p.preUpdate();
                }
                if (!p.destroyed) {
                    p.update();
                }
            }}
        this.powersLocked = false;
        {    var n42: Int = 0;
            var flashLights: Array<FlashLight> = cast this.flashLights;
            while (n42 < flashLights.length) {
                var e5: FlashLight = flashLights[n42];
                n42++;
                e5.update();
            }}
        this.newViewportRect.xMin = 0;
        this.newViewportRect.yMin = 0;
        this.newViewportRect.xMax = 99999;
        this.newViewportRect.yMax = 99999;
        {    var n43: Int = 0;
            var localViewportLimits: Array<tool.CRect> = cast this.localViewportLimits;
            while (n43 < localViewportLimits.length) {
                var limit: tool.CRect = localViewportLimits[n43];
                n43++;
                var viewport10: Viewport = this.viewport;
                var viewportTop: Float = viewport10.realY - viewport10.hei * 0.5;
                var bottomP=(limit.cy+limit.hei-1)*24;
                var viewport2: Viewport = this.viewport;
                var realY2: Float = viewport2.realY;
                var hei:Float=viewport2.hei;
                var viewportBottom: Float = realY2 + hei * 0.5;
                var topP:Int=limit.cy*24;
                var viewport3: Viewport = this.viewport;
                var value17: Float = viewport3.realY - viewport3.hei * 0.5;
                var topIsInside: Bool;
                if ((limit.cy + limit.hei - 1) * 24 >= value17) {
                    var viewport4: Viewport = this.viewport;
                    topIsInside = viewport4.realY - viewport4.hei * 0.5 >= limit.cy * 24;
                } else {
                    topIsInside = false;
                }
                var viewport11: Viewport = this.viewport;
                var value18: Float = viewport11.realY + viewport11.hei * 0.5;
                var botIsInside: Bool;
                if ((limit.cy + limit.hei - 1) * 24 >= value18) {
                    var viewport5: Viewport = this.viewport;
                    botIsInside = viewport5.realY + viewport5.hei * 0.5 >= limit.cy * 24;
                } else {
                    botIsInside = false;
                }
                var limitCy5: Float = limit.cy;
                var n44: Int = Std.int(limitCy5 + limit.hei * 0.5);
                var n45: Int = n44 * 24;
                var viewport12: Viewport = this.viewport;
                var topBotEncapsulated: Bool;
                if (n45 >= viewport12.realY - viewport12.hei * 0.5) {
                    var limitCy7: Float = limit.cy;
                    var n46: Int = Std.int(limitCy7 + limit.hei * 0.5);
                    var bound1227:Int = n46*24;            var viewport6: Viewport = this.viewport;
                    topBotEncapsulated = bound1227 <= viewport6.realY + viewport6.hei * 0.5;
                } else {
                    topBotEncapsulated = false;
                }
                if (topIsInside || botIsInside || topBotEncapsulated) {
                    var viewport13: Viewport = this.viewport;
                    var value19: Float = viewport13.oldRealX - viewport13.wid * 0.5;
                    if (value19 >= (limit.cx + limit.wid - 1) * 24) {
                        var viewport7: Viewport = this.viewport;
                        var value20: Float = viewport7.realX - viewport7.wid * 0.5;
                        if ((limit.cx + limit.wid - 1) * 24 + 24 >= value20 && this.newViewportRect.xMin < limit.cx + limit.wid - 1) {
                            var newViewportRect2: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            newViewportRect2 = this.newViewportRect;
                            newViewportRect2.xMin = limit.cx + limit.wid - 1;
                        }
                    } else {
                        var viewport14: Viewport = this.viewport;
                        var value21: Float = viewport14.oldRealX + viewport14.wid * 0.5;
                        if (limit.cx * 24 >= value21) {var vp=this.viewport;if(vp.realX + vp.wid * 0.5 >= limit.cx * 24 - 24 && this.newViewportRect.xMax > limit.cx) {
                                this.newViewportRect.xMax = limit.cx;
                            }}
                    }
                }
                var viewport15: Viewport = this.viewport;
                var value22: Float = viewport15.realX + viewport15.wid * 0.5;
                var rightIsInside: Bool;
                if (value22 >= limit.cx * 24) {
                    var viewport16: Viewport = this.viewport;
                    rightIsInside = viewport16.realX + viewport16.wid * 0.5 <= (limit.cx + limit.wid - 1) * 24;
                } else {
                    rightIsInside = false;
                }
                var viewport17: Viewport = this.viewport;
                var value23: Float = viewport17.realX - viewport17.wid * 0.5;
                var leftIsInside: Bool;
                if (value23 >= limit.cx * 24) {
                    var viewport18: Viewport = this.viewport;
                    leftIsInside = viewport18.realX - viewport18.wid * 0.5 <= (limit.cx + limit.wid - 1) * 24;
                } else {
                    leftIsInside = false;
                }
                var limitCx5: Float = limit.cx;
                var n47: Int = Std.int(limitCx5 + limit.wid * 0.5);
                var n48: Int = n47 * 24;
                var viewport19: Viewport = this.viewport;
                var sidesEncapsulated: Bool;
                if (n48 >= viewport19.realX - viewport19.wid * 0.5) {
                    var limitCx7: Float = limit.cx;
                    var n49: Int = Std.int(limitCx7 + limit.wid * 0.5);
                    var bound1279:Int = n49*24;            var viewport8: Viewport = this.viewport;
                    sidesEncapsulated = bound1279 <= viewport8.realX + viewport8.wid * 0.5;
                } else {
                    sidesEncapsulated = false;
                }
                if(rightIsInside || leftIsInside || sidesEncapsulated){
                    var viewport20: Viewport = this.viewport;
                    var value24: Float = viewport20.oldRealY - viewport20.hei * 0.5;
                    if (value24 >= (limit.cy + limit.hei - 1) * 24) {
                        var viewport9: Viewport = this.viewport;
                        var value25: Float = viewport9.realY - viewport9.hei * 0.5;
                        if ((limit.cy + limit.hei - 1) * 24 + 24 >= value25 && this.newViewportRect.yMin < limit.cy + limit.hei - 1) {
                            var newViewportRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            newViewportRect3 = this.newViewportRect;
                            newViewportRect3.yMin = limit.cy + limit.hei - 1;
                        }
                    } else {
                        var viewport21: Viewport = this.viewport;
                        var value26: Float = viewport21.oldRealY + viewport21.hei * 0.5;
                        if (limit.cy * 24 >= value26) {var vp=this.viewport;if(vp.realY + vp.hei * 0.5 >= limit.cy * 24 - 24 && this.newViewportRect.yMax > limit.cy) {
                                this.newViewportRect.yMax = limit.cy;
                            }}
                    }
                }}}
        this.map.dynamicViewportRect = this.newViewportRect;
        if (Main.ME.options.debug != null) {
            var input1307=this.controller;        if (!input1307.isInputLocked() && input1307.parent.gc != null && input1307.parent.gc.isPressed(12)) {
                var viewportDebug: Bool = this.viewportDebug;
                this.viewportDebug = !viewportDebug;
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
                var n50: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller3.getCameraSticks(null);
                var offsetX1:Float;{var back:Int=30;var forward:Int=32;var deadZone:Null<Float>=controller3.rightDeadZone; if(controller3.isInputLocked()) {var f:Float=0.0;offsetX1=f;} else if(controller3.parent.isHeld(back)){var f:Float=-1.0*n50;offsetX1=f;}else if(controller3.parent.isHeld(forward)) {var f:Float=1.0*n50;offsetX1=f;}else if(controller3.parent.gc==null){var f:Float=0.0;offsetX1=f;}else {var total:Float=0.0;for(stick in cameraSticks)total+=controller3.parent.gc.stickValue(stick,deadZone);{var f:Float=total*n50;offsetX1=f;}}}
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var n51: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller2.getCameraSticks(true);
                var offsetY1:Float;{var back:Int=31;var forward:Int=29;var deadZone:Null<Float>=controller2.rightDeadZone; if(controller2.isInputLocked()) {var f:Float=0.0;offsetY1=f;} else if(controller2.parent.isHeld(back)){var f:Float=-1.0*n51;offsetY1=f;}else if(controller2.parent.isHeld(forward)) {var f:Float=1.0*n51;offsetY1=f;}else if(controller2.parent.gc==null){var f:Float=0.0;offsetY1=f;}else {var total:Float=0.0;for(stick in cameraSticks2)total+=controller2.parent.gc.stickValue(stick,deadZone);{var f:Float=total*n51;offsetY1=f;}}}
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
        var scaleX: Float = Main.ME.pixelScale * this.viewport.zoom;
        scroller2.scaleX = scaleX;
        scroller2.scaleY = scaleX;
        var scroller3: LightedLayers = this.scroller;
        scroller3.x = -(this.viewport.realX - this.viewport.wid * 0.5) * this.scroller.scaleX;
        var scroller4: LightedLayers = this.scroller;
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
            mask2.scaleX = this.viewport.wid + 10;
            var mask3: h2d.Bitmap = this.mask;
            mask3.scaleY = this.viewport.hei + 10;
            var mask4: h2d.Bitmap = this.mask;
            mask4.x = this.viewport.x - this.mask.scaleX * 0.5;
            var mask5: h2d.Bitmap = this.mask;
            mask5.y = this.viewport.y - this.mask.scaleY * 0.5;
        }
        if (this.bgDarkener.visible) {
            var bgDarkener2: h2d.Bitmap = this.bgDarkener;
            bgDarkener2.scaleX = this.viewport.wid + 10;
            var bgDarkener3: h2d.Bitmap = this.bgDarkener;
            bgDarkener3.scaleY = this.viewport.hei + 10;
            var bgDarkener4: h2d.Bitmap = this.bgDarkener;
            bgDarkener4.x = this.viewport.x - this.bgDarkener.scaleX * 0.5;
            var bgDarkener5: h2d.Bitmap = this.bgDarkener;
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
                var hasCollision2: Bool = (entityA.colLayer & cast(CollisionLayersData.collisionLayers.get(entityB.colLayer), Int)) != 0;
                if (!hasCollision2) {
                    continue;
                }
                var currentCollisionData: { var combinedRadius: Float; var combinedSquareDistance: Float; var distX: Float; var distY: Float; var hasCollision: Bool; };
                currentCollisionData = this.currentCollisionData;
                var distX2: Float = 0.0;
                var distY2: Float = 0.0;
                var combinedSquareDistance2: Float = 3.0;
                var combinedRadius2: Float = 1.0;
                if (entityA.useRectHitbox && (entityB.cx + entityB.xr) * 24.0 >= (entityA.cx + entityA.xr) * 24.0 - entityA.radius && (entityA.cx + entityA.xr) * 24.0 + entityA.radius >= (entityB.cx + entityB.xr) * 24.0 && (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 >= (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 - entityA.hei * 0.5 && (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 < (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 + entityA.hei * 0.5 || entityB.useRectHitbox && (entityA.cx + entityA.xr) * 24.0 >= (entityB.cx + entityB.xr) * 24.0 - entityB.radius && (entityB.cx + entityB.xr) * 24.0 + entityB.radius >= (entityA.cx + entityA.xr) * 24.0 && (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 >= (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 - entityB.hei * 0.5 && (entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5 < (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 + entityB.hei * 0.5) {
                    combinedSquareDistance2 = 0.0;
                } else {
                    distX2 = (entityB.cx + entityB.xr) * 24.0 - (entityA.cx + entityA.xr) * 24.0;
                    distY2 = (entityB.cy + entityB.yr) * 24.0 - entityB.hei * 0.5 - ((entityA.cy + entityA.yr) * 24.0 - entityA.hei * 0.5);
                    combinedSquareDistance2 = distX2 * distX2 + distY2 * distY2;
                    combinedRadius2 = entityA.radius + entityB.radius;
                }
                hasCollision2 = combinedSquareDistance2 <= combinedRadius2 * combinedRadius2;
                if (currentCollisionData != null) {
                    currentCollisionData.hasCollision = hasCollision2;
                    currentCollisionData.combinedSquareDistance = combinedSquareDistance2;
                    currentCollisionData.combinedRadius = combinedRadius2;
                    currentCollisionData.distX = distX2;
                    currentCollisionData.distY = distY2;
                }
                if (hasCollision2) {
                    entityA.onTouch(entityB);
                    entityB.onTouch(entityA);
                    if (entityA.canApplyRepelling() && entityB.canApplyRepelling() && entityA.canHaveRepellingWith(entityB)) {
                        var currentCollisionDataCombinedSquareDistance: Float = this.currentCollisionData.combinedSquareDistance;
                        var currentCollisionDataCombinedRadius: Float = this.currentCollisionData.combinedRadius;
                        var value: Float = Math.atan2(this.currentCollisionData.distY, this.currentCollisionData.distX);
                        var value2: Float = entityA.circularRepel * (currentCollisionDataCombinedRadius - Math.sqrt(currentCollisionDataCombinedSquareDistance)) * 0.041666666666666664;
                        var value3: Float = Math.cos(value) * value2;
                        var value4: Float = entityA.get_weight() * entityA.getAdjustedWeightFactor(entityB) / (entityB.get_weight() * entityB.getAdjustedWeightFactor(entityA));
                        if (value4 <= 0.2) {
                            value4 = 0.0;
                        }
                        if (value4 >= 0.8) {
                            value4 = 1.0;
                        }
                        entityB.dx += value3 * value4;
                        var entityBCd: tool.Cooldown = entityB.cd;
                        var n: Int = 1709178880 | (entityA.__uid & 2097151);
                        var frames: Float = Math.ffloor(0.1 * entityB.cd.baseFps * 1000.0) / 1000.0;
                        var get2: tool.Cooldown.ToolCdInst = entityBCd.fastCheck.get(n);
                        if (get2 != null && frames < get2.frames && false) {
                            continue;
                        }
                        if (frames <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                entityBCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                entityBCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(n, frames);
                                entityBCd.fastCheck.set(n, cdInst);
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
            var counter: Null<Int>;
            var markers: Array<Marker>;
            var n: Int;
            var rMarkers: Array<Marker>;
            var e: en.deco.HLDAltar;
            var n2: Null<Int>;
            var n3: Null<Int>;
            var dmgTier: Int;
            var lifeTier: Int;
            var yr: Null<Float>;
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
                        counter = userStory.counters.get("collectorMet");
                    } else {
                        counter = 0;
                    }
                    if (counter != 1) {
                        var c: en.inter.npc.Collector;
                        c = new en.inter.npc.Collector(this, r);
                        c.init();
                        if (c.onDirChange != null && c.dir != 1) {
                            c.onDirChange(1);
                        }
                        @:bypassAccessor c.dir = 1;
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
                    markers = ([] : Array<Marker>);
                    n = 0;
                    rMarkers = cast r.markers;
                    while (true) {
                        if (n >= rMarkers.length) {
                            break;
                        }
                        var rMarker: Marker;
                        rMarker = rMarkers[n];
                        n++;
                        if (rMarker.kind == "Flasks") {
                            markers.push(rMarker);
                        }
                    }
                    (new en.inter.FlaskGoggles(this, cx, cy, markers)).init();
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
                    n2 = 1;
                    if (n2 == null) {
                        n2 = 0;
                    }
                    (new en.mob.boss.gardener.Mushroom(this, cx, cy, null, n2)).init();
                case "mushroomSideRight":
                    n3 = -1;
                    if (n3 == null) {
                        n3 = 0;
                    }
                    (new en.mob.boss.gardener.Mushroom(this, cx, cy, null, n3)).init();
                case "AmazonFatalFalls", "behindDoor", "dashMode", "noChase", "noChaseBelow", "slowScroll", "unlockSanic", "verticalGate":
                case "nunchuckShrooms":
                    dmgTier = this.map.mobDmgTier;
                    lifeTier = this.map.mobLifeTier;
                    (new en.mob.NunchuckPitcher(this, cx - 1, cy, dmgTier, lifeTier)).init();
                    (new en.mob.ThrowableMushroom.NunchuckThrowableMushroom(this, cx + 1, cy, dmgTier, lifeTier)).init();
                case "pileOfGold":
                    (new en.inter.PileOfGold(this, cx, cy)).init();
                case "prisonFountain":
                    yr = m.yr;
                    if (yr == null) {
                        yr = 0.5;
                    }
                    (new en.deco.PrisonFountain(this, cx, cy, m.dir, m.xr, yr)).init();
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
        var toLowerCase: String = m.customId.toLowerCase();
        var flag: Bool;
        switch (toLowerCase) {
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
                var n: Null<Int> = 6;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.map.infos.flagsProps;
                if (null != null) {
                    flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.lootFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (flag) {
                    var n2: Int;
                    n2 = cy - this.map.toCeilY(cx, cy, true);
                    var toCeilY2: Int;
                    toCeilY2 = this.map.toCeilY(cx, cy, true);
                    var hiddenTrigger: en.inter.HiddenTrigger;
                    hiddenTrigger = new en.inter.HiddenTrigger(this, cx, n2, 5, toCeilY2);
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
                    var counter: Null<Int> = (userStory.counters.exists("sawForge") ? userStory.counters.get("sawForge") : 0);
                    if (counter == 1) {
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
            destLevel = (cast Data.level.byId.get("Bridge") : Rows.LevelRow2).id;
            color = cast((cast Data.level.byId.get("Bridge") : Rows.LevelRow2).props.doorColor, Int);
            bossKind = (cast Data.mob.byId.get("Behemoth") : Rows.MobRow).id;
            bossName = (cast Data.mob.byId.get("Behemoth") : Rows.MobRow).name;
            doorName = "exitDoorBridge";
        } else {
            switch (mCustomId) {
                case "behemoth":
                    destLevel = (cast Data.level.byId.get("Bridge") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("Bridge") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Behemoth") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Behemoth") : Rows.MobRow).name;
                    doorName = "exitDoorBridge";
                case "beholder":
                    destLevel = (cast Data.level.byId.get("BeholderPit") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("BeholderPit") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Beholder") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Beholder") : Rows.MobRow).name;
                    doorName = "exitDoorBeholderPit";
                case "collector":
                    destLevel = (cast Data.level.byId.get("Observatory") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("Observatory") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Collector") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Collector") : Rows.MobRow).name;
                    doorName = "exitDoorAstrolab";
                case "death":
                    destLevel = (cast Data.level.byId.get("DeathArena") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("DeathArena") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Death") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Death") : Rows.MobRow).name;
                    doorName = "exitDoorDeathArena";
                case "dooku":
                    destLevel = (cast Data.level.byId.get("DookuArena") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("DookuArena") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Dooku") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Dooku") : Rows.MobRow).name;
                    doorName = "exitDoorDookuCastle";
                case "dookuBeast":
                    destLevel = (cast Data.level.byId.get("DookuArena") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("DookuArena") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("DookuBeast") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("DookuBeast") : Rows.MobRow).name;
                    doorName = "exitDoorDookuCastle";
                case "gardener":
                    destLevel = (cast Data.level.byId.get("GardenerStage") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("GardenerStage") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("GardenerBoss") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("GardenerBoss") : Rows.MobRow).name;
                    doorName = "exitDoorCliff";
                case "giant":
                    destLevel = (cast Data.level.byId.get("Giant") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("Giant") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Giant") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Giant") : Rows.MobRow).name;
                    doorName = "exitDoorCavern";
                case "kingsHand":
                    destLevel = (cast Data.level.byId.get("Throne") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("Throne") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("KingsHand") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("KingsHand") : Rows.MobRow).name;
                    doorName = "exitDoorThrone";
                case "mamaTick":
                    destLevel = (cast Data.level.byId.get("SwampHeart") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("SwampHeart") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("MamaTick") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("MamaTick") : Rows.MobRow).name;
                    doorName = "exitDoorSwamp";
                case "queen":
                    destLevel = (cast Data.level.byId.get("QueenArena") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("QueenArena") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Queen") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Queen") : Rows.MobRow).name;
                    doorName = "exitDoorLighthouse";
                case "servants":
                    destLevel = (cast Data.level.byId.get("Lighthouse") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("Lighthouse") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("AmazonSurvival") : Rows.MobRow).id;
                    bossName = GetText.inlineL113(Lang.t, "U28_SERVANTS", null);
                    customBossName = true;
                    doorName = "exitDoorLighthouse";
                case "timeKeeper":
                    destLevel = (cast Data.level.byId.get("TopClockTower") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("TopClockTower") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("TimeKeeper") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("TimeKeeper") : Rows.MobRow).name;
                    doorName = "exitDoorTopClockTower";
                default:
                    destLevel = (cast Data.level.byId.get("Bridge") : Rows.LevelRow2).id;
                    color = cast((cast Data.level.byId.get("Bridge") : Rows.LevelRow2).props.doorColor, Int);
                    bossKind = (cast Data.mob.byId.get("Behemoth") : Rows.MobRow).id;
                    bossName = (cast Data.mob.byId.get("Behemoth") : Rows.MobRow).name;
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
                var natural2: Null<Bool>;
                var natural3: Null<Bool>;
                var natural4: Null<Bool>;
                var natural5: Null<Bool>;
                var variant2: String;
                var inGround: Bool;
                var natural6: Null<Bool>;
                var inGround2: Null<Bool>;
                var triggeredSpike: en.ltrap.TriggeredSpikes;
                switch (mKind) {
                    case "AutoRetractableSpikes":
                        natural2 = natural;
                        if (natural2 == null) {
                            natural2 = false;
                        }
                        (new en.ltrap.AutoRetractableSpikes(this, cx + i, cy + j, ang, spikeDirection, natural2, variant, tIn, tOut)).init();
                    case "RetractableSpikes":
                        natural3 = natural;
                        if (natural3 == null) {
                            natural3 = false;
                        }
                        (new en.ltrap.RetractableSpikes(this, cx + i, cy + j, ang, spikeDirection, natural3, variant, tIn, tOut)).init();
                    case "RetractableSpikesChallenge":
                        natural4 = natural;
                        if (natural4 == null) {
                            natural4 = false;
                        }
                        (new en.ltrap.RetractableSpikesChallenge(this, cx + i, cy + j, ang, spikeDirection, natural4, variant, tIn, tOut)).init();
                    case "Spikes":
                        natural5 = natural;
                        variant2 = variant;
                        if (variant == null) {
                            variant2 = "";
                        }
                        if (natural5 == null) {
                            natural5 = false;
                        }
                        (new en.ltrap.Spikes(this, cx + i, cy + j, ang, spikeDirection, natural5, false, variant2)).init();
                    case "TriggeredSpikes":
                        inGround = false;
                        customId = m.customId;
                        if (customId != null) {
                            var startsWith: Bool = StringTools.startsWith(customId, "out");
                            if (!startsWith) {
                                inGround = true;
                            } else {
                                customId = customId.substr(3, null);
                            }
                        }
                        natural6 = natural;
                        inGround2 = inGround;
                        if (inGround2 == null) {
                            inGround2 = true;
                        }
                        if (natural6 == null) {
                            natural6 = false;
                        }
                        triggeredSpike = new en.ltrap.TriggeredSpikes(this, cx + i, cy + j, ang, spikeDirection, natural6, inGround2, variant);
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
                    var load: hxd.res.Any = hxd.Res.load(m.customId);
                    var sound: hxd.res.Sound = load.toSound();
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
                        var roomAt: Room;
                        if (d._level == null) {
                            roomAt = null;
                        } else {
                            roomAt = ((d._level == null ? null : d._level.map)).getRoomAt(d.cx, d.cy);
                        }
                        d.openAndUnlock(roomAt.parent.rGroup==71 && (d._level==null?null:(d._level==null?null:d._level.map).getRoomAt(d.cx,d.cy)).parent.rType=="Combat"?1:-1);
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
                        var flag: Null<Bool> = radius < 0.0;
                        if (flag == null) {
                            flag = false;
                        }
                        (new en.inter.DarknessRemover(this, ((r.x + m.cx) + (m.width >> 1)), (r.y + m.cy) + (m.height >> 1), ((radius < 0.0 ? -radius : radius):Float), flag)).init();}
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
                    var n: Int = (r.x + m.cx) + (m.width >> 1);
                    var n2: Int = (r.y + m.cy) + m.height-1;
                    var value = m.width * 0.5;
                    var n3: Int;
                    if (value > 0.0) {
                        var n4: Int = Std.int(value + 0.5);
                        n3 = (n4 < value ? n4 + 1 : n4);
                    } else {
                        if (value < 0.0) {
                            var n5: Int = Std.int(value - 0.5);
                            n3 = (n5 < value ? n5 + 1 : n5);
                        } else {
                            n3 = 0;
                        }
                    }
                    map6.addPlatformOccupation(n, n2, n3);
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
                    var value = m.width * 0.5;
                    var n6: Int;
                    if (value > 0.0) {
                        var n7: Int = Std.int(value + 0.5);
                        n6 = (n7 < value ? n7 + 1 : n7);
                    } else {
                        if (value < 0.0) {
                            var n8: Int = Std.int(value - 0.5);
                            n6 = (n8 < value ? n8 + 1 : n8);
                        } else {
                            n6 = 0;
                        }
                    }
                    map9.addPlatformOccupation(e3Cx, e3Cy, n6);
                case "HiddenTrigger":
                    var e3 = new en.inter.HiddenTrigger(this, cx, cy, (m.width), m.height);
                    e3.init();
                    var map10: LevelMap = this.map;
                    var e3Cx2: Int = e3.cx;
                    var e3Cy2: Int = e3.cy;
                    var value = m.width * 0.5;
                    var n9: Int;
                    if (value > 0.0) {
                        var n10: Int = Std.int(value + 0.5);
                        n9 = (n10 < value ? n10 + 1 : n10);
                    } else {
                        if (value < 0.0) {
                            var n11: Int = Std.int(value - 0.5);
                            n9 = (n11 < value ? n11 + 1 : n11);
                        } else {
                            n9 = 0;
                        }
                    }
                    map10.addPlatformOccupation(e3Cx2, e3Cy2, n9);
                case "Invisible":
                    for (i in 0...(m.width)) {
                        for (j in 0...(m.height)) {
                            var map11: LevelMap = this.map;
                            var colData: Int = map11.collisions[cx + i + (cy + j) * map11.wid];
                            colData = colData | 32;
                            var map3: LevelMap = this.map;
                            var collisions: Array<Int> = cast map3.collisions;
                            collisions[cx + i + (cy + j) * map3.wid] = colData;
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
                    var n12: Int = (r.x + m.cx) + (m.width >> 1);
                    var n13: Int = (r.y + m.cy) + m.height-1;
                    var value2 = m.width * 0.5;
                    var n14: Int;
                    if (value2 > 0.0) {
                        var n15: Int = Std.int(value2 + 0.5);
                        n14 = (n15 < value2 ? n15 + 1 : n15);
                    } else {
                        if (value2 < 0.0) {
                            var n16: Int = Std.int(value2 - 0.5);
                            n14 = (n16 < value2 ? n16 + 1 : n16);
                        } else {
                            n14 = 0;
                        }
                    }
                    map12.addPlatformOccupation(n12, n13, n14);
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
                    var value3 = r.flags.toInt() & 4 != 0;
                    var groundY: Int = this.map.getGroundY(cx + -(2 * dir), cy + 1);
                    var n17: Null<Int> = Std.int((groundY - cy:Float));
                    if (n17 == null) {
                        n17 = 4;
                    }
                    var trap: en.ltrap.Pulley = new en.ltrap.Pulley(this, cx, cy, value3, dir, n17);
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
                    var customId2: Int;
                    if (m.customId != null) {
                        customId2 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = seed;
                        customId2 = ((Std.int(seed) & 1073741823) : Int) % 4;
                    }
                    var rotatingAxes: en.ltrap.RotatingAxes = new en.ltrap.RotatingAxes(this, cx, cy, customId2, (4));
                    rotatingAxes.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "RotatingBall":
                    var customId3: Int;
                    if (m.customId != null) {
                        customId3 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = seed2;
                        customId3 = ((Std.int(seed2) & 1073741823) : Int) % 4;
                    }
                    var rotatingBall: en.ltrap.RotatingBall = new en.ltrap.RotatingBall(this, cx, cy, customId3, (3.5));
                    rotatingBall.init();
                    this.map.addPlatformOccupation(cx, cy, 2);
                case "RotatingBallChallenge":
                    var customId4: Int;
                    if (m.customId != null) {
                        customId4 = cast(Std.parseInt(m.customId), Int);
                    } else {
                        var seed3: Float = (rseed.seed * 16807.0) % 2147483647.0;
                        rseed.seed = seed3;
                        customId4 = ((Std.int(seed3) & 1073741823) : Int) % 4;
                    }
                    var offset:Null<Float>=m.offset==null?3.5:Std.parseFloat(m.offset);var playSpeed:Null<Float>=m.playSpeed==null?(cast 1:Float):Std.parseFloat(m.playSpeed);
                    if (playSpeed == null) {
                        playSpeed = cast 1;
                    }
                    if (offset == null) {
                        offset = 3.5;
                    }
                    var rotatingBallChallenge: en.ltrap.RotatingBallChallenge = new en.ltrap.RotatingBallChallenge(this, cx, cy, customId4, offset, playSpeed, (m.dir), (m.playMode != "OutOfChallenge"));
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
                                var pi: Float;
                                if (r.flags.toInt() & 4 != 0) {
                                    pi = 0.0;
                                } else {
                                    pi = Math.PI;
                                }
                                ang = pi;
                            case "right":
                                var pi2: Float;
                                if (r.flags.toInt() & 4 != 0) {
                                    pi2 = Math.PI;
                                } else {
                                    pi2 = 0.0;
                                }
                                ang = pi2;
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
                    var triggerTrap: en.ltrap.TriggerTrap = new en.ltrap.TriggerTrap(this, cx, cy, r.flags.toInt() & 4 != 0, dir, (4));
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
                        var flag2: Bool;
                        if (i == 0) {
                            var map25: LevelMap = this.map;
                            var flag3: Bool;
                            var edge=cx - 1;                        if (edge >= 0 && edge < map25.wid && cy >= 0 && cy < map25.hei) {
                                flag3 = map25.collisions[edge + cy * map25.wid] & 1 != 0;
                            } else {
                                flag3 = true;
                            }
                            flag2 = !flag3;
                        } else {
                            flag2 = false;
                        }
                        var flag4: Bool;
                        if (i == (m.width : Int) - 1) {
                            var map26: LevelMap = this.map;
                            var flag5: Bool;
                            var edge=cx + i + 1;                        if (edge >= 0 && edge < map26.wid && cy >= 0 && cy < map26.hei) {
                                flag5 = map26.collisions[edge + cy * map26.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            flag4 = !flag5;
                        } else {
                            flag4 = false;
                        }
                        var shouldBeOpened2: Null<Bool> = shouldBeOpened;
                        if (shouldBeOpened2 == null) {
                            shouldBeOpened2 = false;
                        }
                        var triggeredPF: en.ltrap.TriggeredPF = new en.ltrap.TriggeredPF(this, cx + i, cy, flag2, flag4, shouldBeOpened2);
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
                        var flag6: Bool;
                        if (i == 0) {
                            var map27: LevelMap = this.map;
                            var flag7: Bool;
                            var edge=cx - 1;                        if (edge >= 0 && edge < map27.wid && cy >= 0 && cy < map27.hei) {
                                flag7 = map27.collisions[edge + cy * map27.wid] & 1 != 0;
                            } else {
                                flag7 = true;
                            }
                            flag6 = !flag7;
                        } else {
                            flag6 = false;
                        }
                        var flag8: Bool;
                        if (i == (m.width : Int) - 1) {
                            var map28: LevelMap = this.map;
                            var flag9: Bool;
                            var edge=cx + i + 1;                        if (edge >= 0 && edge < map28.wid && cy >= 0 && cy < map28.hei) {
                                flag9 = map28.collisions[edge + cy * map28.wid] & 1 != 0;
                            } else {
                                flag9 = true;
                            }
                            flag8 = !flag9;
                        } else {
                            flag8 = false;
                        }
                        var unstablePF: en.ltrap.UnstablePF = new en.ltrap.UnstablePF(this, cx + i, cy, flag6, flag8);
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
                var n: Int = 0;
                var markersOfType: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n >= markersOfType.length) {
                        break;
                    }
                    var m = markersOfType[n];
                    n++;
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
                var n2: Int = 0;
                var markersOfType2: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n2 >= markersOfType2.length) {
                        break;
                    }
                    var m = markersOfType2[n2];
                    n2++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.ChallengeZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType)).init();
                }
            case Timed(_):
                var n3: Int = 0;
                var markersOfType3: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n3 >= markersOfType3.length) {
                        break;
                    }
                    var m = markersOfType3[n3];
                    n3++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.ChallengeZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType)).init();
                }
            case Conditional:
                var n4: Int = 0;
                var markersOfType4: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n4 >= markersOfType4.length) {
                        break;
                    }
                    var m = markersOfType4[n4];
                    n4++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    var willOpen: Bool = r.rTemplate == "PrisonFlaskRoom" && this.game.user.itemMeta.canUseSkinRoom();
                    (new en.inter.zdoor.ConditionalZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], willOpen)).init();
                }
            case TumulusAntichamber:
                var n5: Int = 0;
                var markersOfType5: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n5 >= markersOfType5.length) {
                        break;
                    }
                    var m = markersOfType5[n5];
                    n5++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    var axeStatueNb: Int = 0;
                    var n6: Int = 0;
                    var markersOfType6: Array<Marker> = r.getMarkersOfType("ForcedMob");
                    while (true) {
                        if (n6 >= markersOfType6.length) {
                            break;
                        }
                        var m = markersOfType6[n6];
                        n6++;
                        if (m.mobId == "AxeStatue") {
                            axeStatueNb++;
                        }
                    }
                    (new en.inter.zdoor.TumulusAntichamberZDoor(this, pt.cx, pt.cy, l.map, l.id, this != this.game.subLevels[0], r.genData.zDoorType, axeStatueNb)).init();
                }
            case CliffEnigma:
                var runes: Array<en.inter.zdoor.CliffRuneCombo> = [en.inter.zdoor.CliffRuneCombo.AB, en.inter.zdoor.CliffRuneCombo.BC, en.inter.zdoor.CliffRuneCombo.AC];
                var n7: Int = 0;
                var markersOfType7: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n7 >= markersOfType7.length) {
                        break;
                    }
                    var m = markersOfType7[n7];
                    n7++;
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
                var n8: Int = 0;
                var markersOfType8: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n8 >= markersOfType8.length) {
                        break;
                    }
                    var m = markersOfType8[n8];
                    n8++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.TrainingArenaZDoor(this, pt.cx, pt.cy, l.map, l.id)).init();
                }
            case PurpleTeleport:
                var n9: Int = 0;
                var markersOfType9: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n9 >= markersOfType9.length) {
                        break;
                    }
                    var m = markersOfType9[n9];
                    n9++;
                    var l = r.zLinks[0];
                    var pt = r.getMarkerCenter(m);
                    (new en.inter.zdoor.PurpleTeleportZDoor(this, pt.cx, pt.cy, l.map, l.id)).init();
                }
            case BossRushTeleport:
                var n10: Int = 0;
                var markersOfType10: Array<Marker> = r.getMarkersOfType("ZDoor");
                while (true) {
                    if (n10 >= markersOfType10.length) {
                        break;
                    }
                    var m = markersOfType10[n10];
                    n10++;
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
                                var flag: Null<Bool> = mapId == "Greenhouse";
                                if (flag == null) {
                                    flag = false;
                                }
                                var bgDoor: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, flag);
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
                                                    var cdTime:Float=0.0;        var frames: Float = Math.ffloor(cdTime * 1000.0) / 1000.0;
                                                    var get2: tool.Cooldown.ToolCdInst = dookuManagerCd.fastCheck.get(799014912);
                                                    if (!(get2 != null && frames < get2.frames && false)) {
                                                        if (frames <= 0.0 && get2 != null) {
                                                            if (get2 != null) {
                                                                dookuManagerCd.cdList.remove(get2);
                                                                get2.frames = 0.0;
                                                                dookuManagerCd.fastCheck.remove(get2.k);
                                                            }
                                                        } else {
                                                            if (get2 != null) {
                                                                get2.frames = frames;
                                                            } else {
                                                                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(799014912, frames);
                                                                dookuManagerCd.fastCheck.set(799014912, cdInst);
                                                                dookuManagerCd.cdList.push(cdInst);
                                                            }
                                                        }
                                                    }}
                                            }, 1.0);
                                        }else{                                        if (cineTrans != null) {                                            cineTrans.entranceWalk(this.lastHeroCX, r.x + m.cx, null);                                        }}
                                    case "fall":
                                        this.delayer.addF(null, function() {
                                            var diveAttackData: Rows.HeroSkillsRow = this.getDiveAttackData();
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
                                        var flag2: Null<Bool> = false;
                                        if (flag2 == null) {
                                            flag2 = false;
                                        }
                                        var lighthouseExitDoor2: en.inter.exit.LighthouseExitDoor = new en.inter.exit.LighthouseExitDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, flag2);
                                        lighthouseExitDoor2.init();
                                        e = lighthouseExitDoor2;
                                        e.close(1200,400);
                                    case "nothing":
                                        if (cineTrans != null) {
                                            cineTrans.entranceWalk(wx, this.lastHeroCX, null);
                                        }
                                    case "richterMode":
                                        var mapId3: String = this.map.id;
                                        var flag3: Null<Bool> = mapId3 == "Greenhouse";
                                        if (flag3 == null) {
                                            flag3 = false;
                                        }
                                        var bgDoor3: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, flag3);
                                        bgDoor3.init();
                                        e = bgDoor3;
                                        e.close(1200,400);
                                        this.delayer.addF(null, function():Void {new EnterRichterCastle(this.game.hero);}, 0.1);
                                    case "rockDoor":
                                        var flag4: Null<Bool> = false;
                                        var flag5: Null<Bool> = false;
                                        if (flag5 == null) {
                                            flag5 = true;
                                        }
                                        if (flag4 == null) {
                                            flag4 = false;
                                        }
                                        var rockDoor2: en.inter.exit.RockDoor = new en.inter.exit.RockDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, flag4, flag5);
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
                                        var flag6: Null<Bool> = mapId2 == "Greenhouse";
                                        if (flag6 == null) {
                                            flag6 = false;
                                        }
                                        var bgDoor2: en.inter.exit.BgDoor = new en.inter.exit.BgDoor(this, this.lastHeroCX, this.lastHeroCY, null, null, null, flag6);
                                        bgDoor2.init();
                                        e = bgDoor2;
                                        e.close(1200,400);
                                }
                            }
                            if (e != null) {
                                var dir2: Int = (m.dir >= 0 ? 1 : -1);
                                if (e.onDirChange != null && e.dir != dir2) {
                                    e.onDirChange(dir2);
                                }
                                @:bypassAccessor e.dir = dir2;
                            }
                        }
                    }
                }
                var map2: LevelMap = this.map;
                var gen:Null<Int>=null;var loot:Null<Int>=null;var gameplay:Null<Int>=3;var meta:Null<Int>=null;var visual:Null<Int>=null;
                var fp=map2.infos.flagsProps;
                if (((if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true) || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && map2.infos.group != 3 && map2.infos.group != 1) && this.map.id != "Crypt") {
                    var flag7: Null<Bool> = true;
                    if (flag7 == null) {
                        flag7 = false;
                    }
                    (new en.inter.DarknessRemover(this, this.lastHeroCX + 3, this.lastHeroCY, cast 5, flag7)).init();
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
                                    var fisherBarqueExit: en.inter.exit.FisherBarqueExit = new en.inter.exit.FisherBarqueExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    fisherBarqueExit.init();
                                    e = fisherBarqueExit;
                                case "jumpDoor":
                                    var jumpDoor3: en.inter.exit.JumpDoor = new en.inter.exit.JumpDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el);
                                    jumpDoor3.init();
                                    e = jumpDoor3;
                                case "lighthouseExitDoor":
                                    var flag8: Null<Bool> = true;
                                    if (flag8 == null) {
                                        flag8 = false;
                                    }
                                    var lighthouseExitDoor3: en.inter.exit.LighthouseExitDoor = new en.inter.exit.LighthouseExitDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, flag8);
                                    lighthouseExitDoor3.init();
                                    e = lighthouseExitDoor3;
                                case "richterCastleExit":
                                    var richterCastleExit: en.inter.exit.RichterCastleExit = new en.inter.exit.RichterCastleExit(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, false);
                                    richterCastleExit.init();
                                    e = richterCastleExit;
                                case "rockDoor":
                                    var flag9: Null<Bool> = true;
                                    if (flag9 == null) {
                                        flag9 = false;
                                    }
                                    var rockDoor3: en.inter.exit.RockDoor = new en.inter.exit.RockDoor(this, r.x + m.cx + (m.width >> 1), r.y + m.cy + m.height - 1, el, r.exitName, r.exitColor, flag9, true);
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
                                var dir3: Int = (m.dir >= 0 ? 1 : -1);
                                if (e.onDirChange != null && e.dir != dir3) {
                                    e.onDirChange(dir3);
                                }
                                @:bypassAccessor e.dir = dir3;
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
                    var flag10: Null<Bool> = true;
                    if (flag10 == null) {
                        flag10 = false;
                    }
                    (new en.inter.DarknessRemover(this, r.x + m.cx - 13, r.y + m.cy, cast 20, flag10)).init();
                    var flag11: Null<Bool> = true;
                    if (flag11 == null) {
                        flag11 = false;
                    }
                    (new en.inter.DarknessRemover(this, r.x + m.cx + 13, r.y + m.cy, cast 20, flag11)).init();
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
                var value=if(gen!=null)fp.genFlags & 1 << cast(gen,Int)!=0 else if(loot!=null)fp.lootFlags & 1 << cast(loot,Int)!=0 else if(gameplay!=null)fp.gameplayFlags & 1 << cast(gameplay,Int)!=0 else if(meta!=null)fp.metaFlags & 1 << cast(meta,Int)!=0 else if(visual!=null)fp.visualFlags & 1 << cast(visual,Int)!=0 else true;
                if (!value) {
                    markers = [rseed.arrayPick((cast markers : Array<Dynamic>))];
                }
                for(m in markers){var x=r.x+m.cx+(m.width>>1);var y=r.y+m.cy+m.height-1;
                    var teleport: en.inter.Teleport = new en.inter.Teleport(this, x, y);
                    teleport.init();
                    this.map.addPlatformOccupation(x, y, 3);
                }
            case "TimedDoor": case "TimedTreasure": case "Trap_1","Trap_2","Trap_3","Trap_Chall":        case "Treasure":
                var p2 = r.getMarker("SpecialEquipment", null);
                var n: Int = r.x + p2.cx + (p2.width >> 1);
                var n2: Int = r.y + p2.cy + p2.height - 1;
                if (this.game.data._twitchMode && this.game.data.twitchChest && !p2.ignoreTwitch) {
                    (new en.inter.TwitchChest(this, n, n2)).init();
                } else {
                    (new en.inter.TreasureChest(this, n, n2, null)).init();
                }
                this.map.addPlatformOccupation(n, n2, 3);
                if (this.isSecret) {
                    var dir = r.getEnter().cx > p2.cx+(p2.width>>1)?-1:1;
                    var portal: en.inter.Portal = new en.inter.Portal(this, n + 10 * dir, n2, this.from.map, true);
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
                    var game: pr.Game = this.game;
                    var n3: Null<Int> = 0;
                    if (n3 == null) {
                        n3 = 16711680;
                    }
                    if (ui.Console.ME.flags.exists("noVignette")) {
                        var outlineColor2: h3d.Vector = game.outlineColor;
                        var value2: Null<Float> = cast 0;
                        if (value2 == null) {
                            value2 = 1.0;
                        }
                        var n4: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 0;
                        outlineColor2.x = (n4 >> 16 & 255) / 255.0;
                        outlineColor2.y = (n4 >> 8 & 255) / 255.0;
                        outlineColor2.z = (n4 & 255) / 255.0;
                        outlineColor2.w = (n4 >>> 24) / 255.0;
                    } else {
                        var outlineColor3: h3d.Vector = game.outlineColor;
                        var value3: Null<Float> = 0.85;
                        if (value3 == null) {
                            value3 = 1.0;
                        }
                        var n5: Int = Std.int(cast(value3, Float) * 255.0) << 24 | cast(n3, Int);
                        outlineColor3.x = (n5 >> 16 & 255) / 255.0;
                        outlineColor3.y = (n5 >> 8 & 255) / 255.0;
                        outlineColor3.z = (n5 & 255) / 255.0;
                        outlineColor3.w = (n5 >>> 24) / 255.0;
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
        var list: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }> = ([] : Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>);
        for (item in (cast pr.Level.inlineL41(this.entitiesByClass, 5471) : Array<en.ltrap.Lava>)) {
            list.push({ e: item, rect: new tool.CRect(item.cx, item.cy, item.cwid, item.chei) });
        }
        var lavaRects: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }> = list;
        en.ltrap.Lava.adjustLavaBounds(this.map, lavaRects);
        for (l in lavaRects) {
            l.e.finalizeBounds(l.rect.cx, l.rect.cy, l.rect.wid, l.rect.hei);
        }
    }

    public function attachFreeDarknessRemovers(r: Room, rseed: Rand): Void {
        var map: LevelMap = this.map;
        var n2: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = map.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n2 != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (!flag && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || map.infos.group == 3 || map.infos.group == 1) || r.rType != "Combat" && r.rType != "Trap_1" && r.rType != "Trap_2" && r.rType != "Trap_3") {
            return;
        }
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var pt: tool.CPoint;
        for (pf in this.map.getRoomPlatforms(r.id, true)) {
            var n3: Int = pf.wid - pf.occupiedCount;
            if ((n3 < 0 ? 0 : n3) >= 2 && pf.wid >= 3) {
                for (pt in pf.getFreePoints()) {
                    pts.push(pt);
                }
            }
        }
        var n: Int;
        if (r.rType == "Combat") {
            var value: Float = Math.sqrt(r.wid * r.hei) / 13.0;
            if (value >= 0.0) {
                n = Std.int(value);
            } else {
                var value2: Int = Std.int(value);
                n = (value == value2 ? value2 : value2 - 1);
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
                var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            });
            for (e in placeds) {
                dh.remove(function(element2) {
                    var value3: Float = e.cx + e.xr;
                    var value4: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var value5: Float = element2.cx + 0.5;
                    var value6: Float = element2.cy + 0.5;
                    return Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6)) <= 14.0;
                });
                dh.score(function(element3) {
                    var value7: Float = e.cx + e.xr;
                    var value8: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var value9: Float = element3.cx + 0.5;
                    var value10: Float = element3.cy + 0.5;
                    return -Math.sqrt((value7 - value9) * (value7 - value9) + (value8 - value10) * (value8 - value10));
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

    @:extern public static inline function inlineL41(v0: haxe.ds.IntMap<Dynamic>, v1: Int): Dynamic {
        return v0.get(v1);
    }
}
