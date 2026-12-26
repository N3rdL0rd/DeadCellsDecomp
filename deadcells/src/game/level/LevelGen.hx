// This file has been completely decompiled.
package level;

import level.LevelMap;
import level.LinkConstraint;
import level.MobsGen.MobGenInfos;
import level.Room;
import level.RoomNode;
import level.ZDoorContentClue;
import level.gen.MapBuilder;
import level.gen.MapGenerator;
import level.gen.mapbuilder.BankMapBuilder;
import level.gen.mapbuilder.CliffMapBuilder;
import level.gen.mapbuilder.ClockTowerMapBuilder;
import level.gen.mapbuilder.DookuCastleMapBuilder;
import level.gen.mapbuilder.GreenhouseMapBuilder;
import level.gen.mapbuilder.LighthouseMapBuilder;
import level.gen.mapbuilder.RichterCastleMapBuilder;
import level.gen.mapbuilder.ShipwreckMapBuilder;
import level.gen.mapbuilder.StiltVillageMapBuilder;
import level.gen.mapbuilder.TumulusMapBuilder;
import level.gen.mapgenerator.CliffMapGenerator;
import level.gen.mapgenerator.DookuCastleMapGenerator;
import level.gen.mapgenerator.TumulusMapGenerator;
import libs.Rand;

enum __ClosureCtx_17779 {
    Ctx(arg0: Int, arg1: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, arg2: Array<Dynamic>);
}

class LevelGen {
    public static var GENMAP_TRY: Int = 5;

    public var ltick: (Void -> Void);
    public var countTryWithDifferentSeed: Int;

    public function new(loadingTick: (Void -> Void)) {
        this.countTryWithDifferentSeed = 0;
        this.ltick = (loadingTick == null ? function(): Void {} : loadingTick);
        this.ltick();
        if (Data.room == null) {
            var newData = cdb.Parser.parseJson(tool.mod.CDBManager.instance.getAlteredCDB(), false);
            this.ltick();
            Data.room = new cdb.Types.IndexId(newData, "room");
            this.ltick();
        }
    }

    public function generate(user: User, seed: Int, ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, resetCount: Bool = true): Array<LevelMap> {
        tool.log.LogUtils.logInformation('Generate level ${ldat.id} with level seed $seed', cast { fileName: "src/level/LevelGen.hx", lineNumber: 163, className: "level.LevelGen", methodName: "generate" });
        var rnd: Rand = new Rand(seed);
        this.ltick();
        if (resetCount) {
            this.countTryWithDifferentSeed = 0;
        }
        var root: RoomNode = this.generateGraph(user, ldat, rnd);
        var alts: Array<{ var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }> = ([] : Array<{ var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }>);
        var roomErrors: haxe.ds.StringMap<Int> = new haxe.ds.StringMap<Int>();
        for (i in 0...LevelGen.GENMAP_TRY) {
            var m: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; };
            m = this.generateMaps(ldat, RoomNode.copyRec(root), rnd);
            if (m.valid) {
                alts.push(m);
            } else {
                for (map in m.maps) {
                    var stack: Array<RoomNode> = [map.root];
                    while (stack.length > 0) {
                        var room: RoomNode;
                        room = stack.shift();
                        if (room.errors > 0) {
                            if (!roomErrors.exists(room.uid)) {
                                roomErrors.set(room.uid, 0);
                            }
                            roomErrors.set(room.uid, cast(roomErrors.get(room.uid), Int) + room.errors);
                        }
                        for (child in room.children) {
                            stack.push(child);
                        }
                    }
                }
            }
            this.ltick();
        }
        if (alts.length == 0 && this.countTryWithDifferentSeed < 2) {
            this.countTryWithDifferentSeed++;
            tool.log.LogUtils.logError('LevelGen seed error: id=${ldat.id} seed=$seed', cast { fileName: "src/level/LevelGen.hx", lineNumber: 193, className: "level.LevelGen", methodName: "generate" });
            var oldSeed: Int = pr.Game.ME.data.gameSeed;
            var random2: Int = Std.random(999999);
            seed = random2;
            tool.log.LogUtils.logInformation("New seed : " + random2, cast { fileName: "src/level/LevelGen.hx", lineNumber: 197, className: "level.LevelGen", methodName: "generate" });
            pr.Game.ME.data.gameSeed = seed;
            return this.generate(user, seed, ldat, false);
        }
        if (alts.length == 0 && this.countTryWithDifferentSeed >= 2) {
            throw new SeedErrorException('LevelGen: id=${ldat.id} seed=$seed over 2 seed retry, e=Seed error', root, roomErrors);
        }
        alts.sort((a, b) -> b.score - a.score);
        var best: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; } = alts[0];
        return this.buildData(user, ldat, seed, best, rnd);
    }

    public function generateGraph(user: User, ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand): RoomNode {
        var r: RoomNode;
        var rChildren: Array<RoomNode>;
        var var38: ((Dynamic, Dynamic) -> Int);
        var struct: level.LevelStruct = level.LevelStruct.get(user, ldat, rng);
        var structBuildMainRooms: RoomNode = struct.buildMainRooms();
        struct.buildSecondaryRooms();
        var var9: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var17 in struct.all) {
            if (var17.rType == "Combat" && var17.forcedTemplate == null) {
                var9.push(var17);
            }
        }
        struct.buildTriggeredDoors(var9);
        struct.buildEliteRooms();
        struct.buildTimedDoors();
        struct.buildZChallengeDoors();
        struct.addTeleports();
        struct.finalize();
        if (Main.ME != null && Main.ME.options.disableLoreRooms || pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.fixedSeed != -1) {
            struct.buildEssentialLoreRooms();
        } else {
            if (struct.user.story.levelRequiresLoreRoom(struct.lInfos)) {
                struct.buildLoreRooms();
            }
        }
        struct.applyDifficulty();
        var root: RoomNode = structBuildMainRooms;
        var all: Array<RoomNode> = ([] : Array<RoomNode>);
        var stack: Array<RoomNode> = [root];
        while (stack.length > 0) {
            var n: RoomNode = stack.shift();
            for (c in n.children) {
                stack.push(c);
            }
            all.push(n);
        }
        stack = [root];
        var i: Int = 0;
        while (stack.length > 0) {
            r = stack.shift();
            var var77: Int = i;
            i++;
            r.id = var77;
            for (c in r.children) {
                stack.push(c);
            }
        }
        root.set_spawnDistance(0);
        var allLength: Int = all.length;
        for (i in 0...allLength) {
            all[i].id = i;
        }
        for (r in all) {
            var children: Array<RoomNode> = (cast r.children : Array<RoomNode>);
            var compare: ((RoomNode, RoomNode) -> Int) = function(a: RoomNode, b: RoomNode): Int {
                var aParentLC: LinkConstraint = a.parentLinkConstraint;
                var aFields: Dynamic = haxe.rtti.Meta.getFields(LinkConstraint);
                var aEnumName: String = Type.enumConstructor(aParentLC);
                var aField: Dynamic = Reflect.field(aFields, aEnumName);
                var aPossibilities: Array<Dynamic> = (cast aField.possibilities : Array<Dynamic>);
                var aIdx: Int = (cast aPossibilities[0] : Int);
                var bParentLC: LinkConstraint = b.parentLinkConstraint;
                var bFields: Dynamic = haxe.rtti.Meta.getFields(LinkConstraint);
                var bEnumName: String = Type.enumConstructor(bParentLC);
                var bField: Dynamic = Reflect.field(bFields, bEnumName);
                var bPossibilities: Array<Dynamic> = (cast bField.possibilities : Array<Dynamic>);
                var bIdx: Int = (cast bPossibilities[0] : Int);
                return aIdx - bIdx;
            };
            children.sort(compare);
        }
        return root;
    }

    public function generateMaps(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, root: RoomNode, rnd: Rand): { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; } {
        var res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; } = { valid: false, score: 0, stack: [root], maps: ([] : Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>), tplRepeat: 0 };
        while (res.stack.length > 0) {
            this.generateMap(ldat, res.stack.shift(), rnd, res);
        }
        res.valid = true;
        res.score = 0;
        for (r in res.maps) {
            res.valid = res.valid && r.valid;
            var resScore: Int;
            resScore = res.score;
            var rScore: Int;
            rScore = r.score;
            res.score = resScore + rScore;
            var resTplRepeat: Int;
            resTplRepeat = res.tplRepeat;
            var rTplRepeat: Int;
            rTplRepeat = r.tplRepeat;
            res.tplRepeat = resTplRepeat + rTplRepeat;
        }
        return res;
    }

    public function generateMap(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }): Void {
        var ldatId: String = ldat.id;
        var mapGenerator: MapGenerator = switch (ldatId) {
            case "Cliff": new CliffMapGenerator(ldat, root, rnd, res, this.ltick);
            case "DookuCastle", "DookuCastleHard": new DookuCastleMapGenerator(ldat, root, rnd, res, this.ltick);
            case "Tumulus": new TumulusMapGenerator(ldat, root, rnd, res, this.ltick);
            default: new MapGenerator(ldat, root, rnd, res, this.ltick);
        }
        mapGenerator.generate();
    }

    public function buildData(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genDat: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, rnd: Rand): Array<LevelMap> {
        var var6: Array<LevelMap> = ([] : Array<LevelMap>);
        for (m in genDat.maps) {
            var6.push(this.buildLevelMap(user, infos, seed, m, rnd));
        }
        var maps: Array<LevelMap> = var6;
        if (genDat.valid) {
            var findMap: ((RoomNode) -> LevelMap) = function(rn: RoomNode): LevelMap {
                var var9: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; };
                var mapsLength2: Int = genDat.maps.length;
                for (i in 0...mapsLength2) {
                    var9 = genDat.maps[i];
                    for (p in var9.placed) {
                        if (p.uid == rn.uid) {
                            return var6[i];
                        }
                    }
                }
                throw 'assert on seed $seed : map of Room#${rn.uid} not found';
            };
            var mapsLength: Int = genDat.maps.length;
            for (i in 0...mapsLength) {
                var mapn: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; };
                mapn = genDat.maps[i];
                var mapd: LevelMap;
                mapd = maps[i];
                for (rn in mapn.placed) {
                    var rnId: Int;
                    rnId = rn.id;
                    var rd: Room;
                    rd = mapd.rooms[rn.id];
                    var var56: Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }>;
                    var56 = ([] : Array<{ var contentClue: ZDoorContentClue; var doorId: String; var id: Int; var map: LevelMap; }>);
                    for (zl in (cast rn.zLinks : Array<{ var contentClue: ZDoorContentClue; var dest: RoomNode; var doorId: String; var id: Int; }>)) {
                        var56.push({ id: zl.id, map: findMap(zl.dest), doorId: zl.doorId, contentClue: zl.contentClue });
                    }
                    rd.zLinks = var56;
                }
            }
        }
        return maps;
    }

    public function genMobs(u: User, maps: Array<LevelMap>, extraMobs: Array<MobGenInfos>, bonusTotalMobCount: Int = 0): Void {
        level.MobsGen.LAST_LOG = ([] : Array<{ var c: Int; var icon: h2d.Tile; var str: String; }>);
        (new level.MobsGen(u, new Rand(maps[0].seed), maps, false, this.ltick, bonusTotalMobCount)).generate(extraMobs);
        if (maps[0].hasMobStatue()) {
            (new level.MobsGen(u, new Rand(maps[0].seed + 1), maps, true, this.ltick)).generate(extraMobs);
        }
    }

    public function buildLevelMap(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand): LevelMap {
        var infosId: String = infos.id;
        var mapBuilder: MapBuilder = switch (infosId) {
            case "Bank": new BankMapBuilder(user, infos, seed, genMapData, rnd);
            case "Cliff": new CliffMapBuilder(user, infos, seed, genMapData, rnd);
            case "ClockTower": new ClockTowerMapBuilder(user, infos, seed, genMapData, rnd);
            case "DookuCastle", "DookuCastleHard": new DookuCastleMapBuilder(user, infos, seed, genMapData, rnd);
            case "Greenhouse": new GreenhouseMapBuilder(user, infos, seed, genMapData, rnd);
            case "Lighthouse": new LighthouseMapBuilder(user, infos, seed, genMapData, rnd);
            case "RichterCastle": new RichterCastleMapBuilder(user, infos, seed, genMapData, rnd);
            case "Shipwreck": new ShipwreckMapBuilder(user, infos, seed, genMapData, rnd);
            case "StiltVillage": new StiltVillageMapBuilder(user, infos, seed, genMapData, rnd);
            case "Tumulus": new TumulusMapBuilder(user, infos, seed, genMapData, rnd);
            default: new MapBuilder(user, infos, seed, genMapData, rnd);
        }
        var map: LevelMap = mapBuilder.buildMap();
        map.init();
        map = mapBuilder.afterLevelMapInitProcess(map);
        return map;
    }

    public static function __anon_31740(): Void {
    }

}

class SeedErrorException {
    public var text: String;
    public var roomErrors: haxe.ds.StringMap<Int>;
    public var root: RoomNode;

    public function new(text: String, root: RoomNode, roomErrors: haxe.ds.StringMap<Int>) {
        this.text = text;
        this.root = root;
        this.roomErrors = roomErrors;
    }

    public function toString(): String {
        var ret: String = this.text + "\n\nRoom errors:\n";
        var room: { function hasNext(): Bool; function next(): String; } = this.roomErrors.keys();
        while (room.hasNext()) {
            var room11: String = room.next();
            var var7: String = room11 + " => ";
            var get2: Null<Int>;
            get2 = this.roomErrors.get(room11);
            var var24: String = (get2 == null ? null : Std.string(get2));
            ret = ret + var7 + var24 + "\n";
        }
        ret = ret + "\nStructure:\n";
        var zStack: Array<RoomNode> = [this.root];
        while (zStack.length > 0) {
            var stack: Array<RoomNode> = [zStack.shift()];
            var var48: String = ret + "digraph " + stack[0].uid + "Root {\n";
            ret = var48;
            while (stack.length > 0) {
                var room1: RoomNode = stack.shift();
                var roomDesc: String = Std.string(room1) + "";
                if (room1.parentLinkConstraint != LinkConstraint.All) {
                    roomDesc = roomDesc + "\n" + Std.string(room1.parentLinkConstraint);
                }
                if (cast(this.roomErrors.get(room1.uid), Int) > 0) {
                    var get3: Null<Int> = this.roomErrors.get(room1.uid);
                    var var70: String = (get3 == null ? null : Std.string(get3));
                    roomDesc = roomDesc + "\nErrors: " + var70;
                }
                var var81: String = ret + "\t" + room1.uid + "[label=\"" + roomDesc + "\"";
                ret = var81;
                if (cast(this.roomErrors.get(room1.uid), Int) > 0) {
                    ret = ret + ", color=red";
                }
                var var91: String = ret + "];\n";
                ret = var91;
                var child: RoomNode = null;
                for (child_it in room1.children) {
                    child = child_it;
                    stack.push(child);
                    ret = ret + "\t" + room1.uid + " -> " + child.uid + ";\n";
                }
                for (child in room1.zChildren) {
                    zStack.push(child);
                }
            }
            ret = ret + "}\n";
        }
        return ret;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
