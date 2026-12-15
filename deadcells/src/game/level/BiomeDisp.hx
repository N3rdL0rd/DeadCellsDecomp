// This file has been completely decompiled.
package level;

import level.BiomeDisp.MarkerRect as Pkg_level_BiomeDisp_MarkerRect;
import level.DecoFlag;
import level.DecoTypes.DecoTransition;
import level.DecoTypes.DecoZone;
import level.HoleGenerator;
import level.JunkMode;
import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Process;
import libs.Rand;
import libs.RandDeck;
import libs.RandMap;
import libs.heaps.SizedTileDecks.SizedTileDeck;
import libs.heaps.SizedTileDecks.SizedTileDecks;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Color;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.tilemap.Compare;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.Vertex;
import light.LightedLayers;
import light.PointLight;
import shader.GlowKey;
import shader.NormalMap;
import steam.Api;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_8229;
import Viewport;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_9109;
import libs.Cooldown.__ClosureCtx_17604;
import libs.Cooldown.__ClosureCtx_17670;
import libs.Cooldown.__ClosureCtx_17676;
import libs.Cooldown.__ClosureCtx_17678;
import libs.Cooldown.__ClosureCtx_17685;
import libs.Cooldown.__ClosureCtx_17690;
import libs.heaps.Emitter;
class MarkerRect {
    public var cy: Int;
    public var xmin: Int;
    public var xmax: Int;
    public var ymin: Int;
    public var ymax: Int;

    public function new() {
    }
}

class BiomeDisp extends LevelDisp {
    public static var NOISE_FREQS: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
    public static var NOISE_WEIGHTS: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];

    public var holeGen: HoleGenerator;
    public var holeCpt: Int;
    public var bgScrolls: Array<{ @:optional var bmp: h2d.Bitmap; var hei: Int; @:optional var moveX: Null<Float>; var speedX: Float; var speedY: Float; var wid: Int; var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>;
    public var objPoints: haxe.ds.StringMap<Array<Dynamic>>;
    public var lightPoints: Array<tool.CPoint>;
    public var lanterns: Array<{ var a: HSpriteBE; var b: HSpriteBE; var t: Float; }>;
    public var lightFX: Array<HSpriteBE>;
    public var outsideJunkDeck: RandDeck;
    public var floorJunkDeck: RandDeck;
    public var floorWallJunkDeck: RandDeck;
    public var wallJunkDeck: RandDeck;
    public var floorStampDecks: Array<SizedTileDeck>;
    public var floorStampDecksL: Array<SizedTileDeck>;
    public var floorStampDecksR: Array<SizedTileDeck>;
    public var floorStampDecksLR: Array<SizedTileDeck>;
    public var waterPools: Array<Array<Dynamic>>;
    public var voronoi: h2d.col.Voronoi;
    public var tmpBounds: h2d.col.Bounds;
    public var bossFlags: Array<{ var h: Float; var rays: Array<Dynamic>; var x: Float; var y: Float; }>;
    public var fxTorch: String;
    public var fxBrasero: String;
    public var fxCauldron: String;
    public var fxTorchEmitterColor: Int;
    public var useTorchEmitter: Bool;
    public var junkMode: JunkMode;
    public var posFlasks: Array<tool.FPoint>;
    public var floorStampOffset: Int;
    public var bigFrontCornerMinHei: Int;
    public var floorJunkTileGroup: StaticGeometryGroup;
    public var dirtTileBoundaries: Array<hxd.clipper.Rect>;
    public var flipPlantsVertically: Bool;
    public var waterLayer: Int;
    public var wallHorizontalTrHeightPool: Array<Int>;
    public var wallVerticalTrWidthPool: Array<Int>;
    public var torchConfLightId: String;
    public var junkDecoFlags: Null<Int>;

    public function new(p: pr.Level, m: LevelMap, parallax_: Array<Dynamic>) {
        this.junkDecoFlags = null;
        this.wallVerticalTrWidthPool = [3, 1];
        this.wallHorizontalTrHeightPool = [5, 3, 1];
        this.waterLayer = Const.DP_ROOM_FRONT;
        this.flipPlantsVertically = true;
        this.bigFrontCornerMinHei = 6;
        this.floorStampOffset = 2;
        this.lightFX = ([] : Array<HSpriteBE>);
        this.lanterns = ([] : Array<{ var a: HSpriteBE; var b: HSpriteBE; var t: Float; }>);
        this.lightPoints = ([] : Array<tool.CPoint>);
        this.objPoints = new haxe.ds.StringMap<Array<Dynamic>>();
        this.bgScrolls = ([] : Array<{ @:optional var bmp: h2d.Bitmap; var hei: Int; @:optional var moveX: Null<Float>; var speedX: Float; var speedY: Float; var wid: Int; var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }>);
        super(p, m, cast parallax_);
        this.junkMode = JunkMode.SameInsideOutside;
        this.torchConfLightId = "Torch";
        this.fillDecks();
        this.waterPools = new Array();
        this.holeGen = new HoleGenerator();
        this.holeCpt = 0;
        this.voronoi = new h2d.col.Voronoi(Const.VORONOI_EPSILON);
        this.tmpBounds = new h2d.col.Bounds();
        this.bossFlags = ([] : Array<{ var h: Float; var rays: Array<Dynamic>; var x: Float; var y: Float; }>);
        this.fxTorch = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.fxCauldron = "fxTorchYellow";
        this.fxTorchEmitterColor = 16731392;
        this.useTorchEmitter = true;
        this.floorJunkTileGroup = this.groupBackProps;
    }

    public function fillDecks(): Void {
        this.fillJunkDecks();
        this.fillStampDecks();
    }

    public function fillJunkDecks(): Void {
        var type: String;
        var decks: Array<Dynamic>;
        var var32: hl.Ref<Bool>;
        this.outsideJunkDeck = new RandDeck(this.rng.random);
        this.floorJunkDeck = new RandDeck(this.rng.random);
        this.floorWallJunkDeck = new RandDeck(this.rng.random);
        this.wallJunkDeck = new RandDeck(this.rng.random);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var stringMap: haxe.ds.StringMap<Array<RandDeck>> = new haxe.ds.StringMap<Array<RandDeck>>();
        stringMap.set("outsideJunk/", ([this.outsideJunkDeck] : Array<RandDeck>));
        stringMap.set("floorJunk/", ([this.floorJunkDeck, this.floorWallJunkDeck] : Array<RandDeck>));
        stringMap.set("floorWallJunk/", ([this.floorWallJunkDeck] : Array<RandDeck>));
        stringMap.set("wallJunkOnce/", ([this.wallJunkDeck] : Array<RandDeck>));
        stringMap.set("wallJunk/", ([this.wallJunkDeck] : Array<RandDeck>));
        var types: haxe.ds.StringMap<Array<RandDeck>> = stringMap;
        var group: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (true) {
            var var18: Bool = group.hasNext();
            if (!var18) {
                break;
            }
            var group1: String = group.next();
            var frames: Array<FrameData> = cast (groups.get(group1) : LibGroup).frames;
            var addToJunkDeck: ((Array<Dynamic>, String, ?Null<Bool>) -> Bool) = (__anon_31577).bind(__ClosureCtx_17604.Ctx(group1, frames, this), _, _, _);
            var mapKeyValueIterator: { function hasNext(): Bool; function next(): { var key: String; var value: Array<Dynamic>; }; } = new haxe.iterators.MapKeyValueIterator<Dynamic, Dynamic>(types);
            do {
                var18 = mapKeyValueIterator.hasNext();
                if (!var18) {
                    break;
                }
                var next2: { var key: String; var value: Array<Dynamic>; } = mapKeyValueIterator.next();
                type = next2.key;
                decks = next2.value;
                var18 = type.indexOf("Once", null) >= 0;
                var32 = new hl.Ref(var18);
            } while (!addToJunkDeck(decks, type, var18));
        }
        this.outsideJunkDeck.shuffle();
        this.floorJunkDeck.shuffle();
        this.floorWallJunkDeck.shuffle();
        this.wallJunkDeck.shuffle();
    }

    public function fillStampDecks(): Void {
        this.floorStampDecks = SizedTileDecks.fromGroup(this.level.slib, "floorStamp", 0.0, 0.0, this.rng.random);
        this.floorStampDecksL = SizedTileDecks.fromGroup(this.level.slib, "floorStampLeft", 0.0, 0.0, this.rng.random);
        this.floorStampDecksR = SizedTileDecks.fromGroup(this.level.slib, "floorStampRight", 0.0, 0.0, this.rng.random);
        this.floorStampDecksLR = SizedTileDecks.fromGroup(this.level.slib, "floorStampLeftRight", 0.0, 0.0, this.rng.random);
    }

    public override function initDecoEntities(): Void {
        var cx: Int;
        var cy: Int;
        var mKind: String;
        var rRType: String;
        for (r in this.lmap.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                cx = m.cx + r.x;
                cy = m.cy + r.y;
                mKind = m.kind;
                switch (mKind) {
                    case "FireDeco":
                        this.addFireDeco(m, cx, cy, m.xr, m.yr, null, null, null, r.flags.value & 4 != 0, m.dir, 0.5, false);
                    case "GodRayDeco":
                        this.addGodRayDeco(m, cx, cy, m.xr, m.yr, null, null, null, r.flags.value & 4 != 0, m.dir, 0.5, false);
                    case "LoreDeco":
                        this.addLoreDeco(m, cx, cy, m.xr, m.yr, null, null, null, r.flags.value & 4 != 0, m.dir, 0.5, false);
                    default:
                        continue;
                }
            }
            rRType = r.rType;
            switch (rRType) {
                case "FlaskRoom":
                    this.initFlasks(r);
                case "Special":
                    if (r.rTemplate == "SkinningRoom") {
                        this.initFlasks(r);
                    }
                    if (r.rTemplate != "BossRushEntrance") {
                        continue;
                    }
                    this.initBossParts(r, null);
                default:
                    continue;
            }
        }
    }

    public function flaskPosValid(x: Float, y: Float): Bool {
        var flaskX: Float;
        var dist: Float = 28.799999999999997;
        for (flask in this.posFlasks) {
            flaskX = flask.x;
            if ((flaskX - x) * (flaskX - x) + (flask.y - y) * (flask.y - y) < dist * dist) {
                return false;
            }
        }
        return true;
    }

    public function getNewPosFlask(rseed: Rand, sr: Room, fms: Array<Marker>): tool.FPoint {
        var x: Float = 0.0;
        var y: Float = 0.0;
        var numTry: Int = 100;
        while (true) {
            var m: Marker = rseed.arrayPick((cast fms : Array<Dynamic>));
            var mWidth: Int = m.width;
            var mWidth2: Float = m.width;
            var var26: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var26;
            var mCx: Int = m.cx;
            x = (sr.x + m.cx + ((Std.int(var26) & 1073741823) : Int) % 10007 / 10007.0 * mWidth2) * 24.0;
            var mHeight: Int = m.height;
            var mHeight2: Float = m.height;
            var var46: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var46;
            var mCy: Int = m.cy;
            y = (sr.y + m.cy + (2.0 + ((Std.int(var46) & 1073741823) : Int) % 10007 / 10007.0 * (mHeight2 - 2.0))) * 24.0;
            numTry--;
            if (numTry >= 0 && !this.flaskPosValid(x, y)) {
                continue;
            }
            break;
        }
        if (numTry < 0) {
            return null;
        }
        return new tool.FPoint(x, y);
    }

    public function canPlaceLoreDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float>, pivotY: Null<Float>, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool>, dir: Null<Int>, ratio: Float = 0.5, reload: Bool = false): Bool {
        if (pivotX == null) {
            0.0;
        }
        if (pivotY == null) {
            0.0;
        }
        if (_templateFlip == null) {
            false;
        }
        if (dir == null) {
            1;
        }
        return true;
    }

    public function addLoreDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = false): Void {
        if (!this.canPlaceLoreDeco(m, casePosX, casePosY, pivotX, pivotY, setFlags, abortFlags, onBounds, _templateFlip, dir, ratio, reload)) {
            return;
        }
        var customDeco: en.LoreDeco = new en.LoreDeco(this.level.lDisp, m, casePosX, casePosY, cast(pivotX, Float), cast(pivotY, Float), setFlags, abortFlags, onBounds, _templateFlip, dir, ratio, reload);
        this.customDecos.push(customDeco);
    }

    public function addFireDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = false): Void {
        var customDeco: en.FireDeco = new en.FireDeco(this.level.lDisp, m, casePosX, casePosY, cast(pivotX, Float), cast(pivotY, Float), setFlags, abortFlags, onBounds, _templateFlip, dir, ratio, reload);
        this.customDecos.push(customDeco);
    }

    public function addGodRayDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = false): Void {
        var customDeco: en.GodRay = new en.GodRay(this.level.lDisp, m, casePosX, casePosY, cast(pivotX, Float), cast(pivotY, Float), setFlags, abortFlags, onBounds, _templateFlip, dir, ratio, reload);
        this.customDecos.push(customDeco);
    }

    public function initFlasks(sr: Room): Void {
        var fromItem2: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: Dynamic = null;
        var var77: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var var82: Bool;
        var var83: Int;
        var var84: Int;
        var var130: Array<String>;
        var itemsNeeded: Array<String>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var dlc3: String;
        var enumFromCdbId2: tool.DLCId;
        var var174: Bool;
        var var175: Int;
        var var176: Int;
        var kind4: tool.InventItemKind;
        var p: tool.FPoint;
        var m: tool.ItemMetaManager.ItemProgress = cast null;
        var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = null;
        var var319: Float = 0.0;
        var var333: Float = 0.0;
        var var348: Float = 0.0;
        var rseed: Rand = new Rand(this.level.map.seed);
        rseed.initSeed(this.level.game.user.userId, null);
        var var12: String = "SkinningRoom";
        var onlySkin: Bool = sr.rTemplate == "SkinningRoom";
        if (onlySkin) {
            var var14: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
            for (var24 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
                fromItem2 = tool.InventItem.fromItem(var24.id, null);
                if (fromItem2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = fromItem2.kind;
                    switch (kind2) {
                        case Weapon(enumParam372):
                            var12 = enumParam372;
                        case Active(enumParam373):
                            var12 = enumParam373;
                        case Talisman(enumParam374):
                            var12 = enumParam374;
                        case BagItem(enumParam375):
                            var12 = enumParam375;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam376):
                            var12 = enumParam376;
                        case PreciousLoot(enumParam377):
                            var12 = enumParam377;
                        case Meta(enumParam378):
                            var12 = enumParam378;
                        case Perk(enumParam379):
                            var12 = enumParam379;
                        case Skin(enumParam380):
                            var12 = enumParam380;
                        case Head(enumParam381):
                            var12 = enumParam381;
                        case Aspect(enumParam382):
                            var12 = enumParam382;
                        case BossRushStatueUnlock(enumParam383):
                            var12 = enumParam383;
                    }
                    var25 = dataItem.byId.get(var12);
                    fromItem2._itemData = var25;
                }
                var77 = fromItem2._itemData;
                if (fromItem2._itemData.group == 13 && !fromItem2.hasTag("NotRealItem")) {
                    dlc2 = var24.dlc;
                    var12 = dlc2;
                    if (dlc2 != null) {
                        var12 = dlc2;
                        enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                        var82 = tool.DLC.installMaskCacheDirty;
                        if (var82) {
                            var83 = 0;
                            var84 = 1;
                            for (var38 in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(var38))) {
                                    var83 = var83 | var84;
                                }
                                var84 = var84 << 1;
                            }
                            tool.DLC.installMask = var83;
                            var82 = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                var82 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                var82 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                var82 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                var82 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                var82 = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        var82 = true;
                    }
                } else {
                    var82 = false;
                }
                if (var82) {
                    var14.push(var24);
                }
            }
            var130 = ([] : Array<String>);
            for (var135 in var14) {
                var130.push(var135.id);
            }
            itemsNeeded = var130;
        } else {
            var var142: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
            for (var148 in Cdb.getAllItemsInGame(true)) {
                if (var148._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = var148.kind;
                    switch (kind3) {
                        case Weapon(enumParam384):
                            var12 = enumParam384;
                        case Active(enumParam385):
                            var12 = enumParam385;
                        case Talisman(enumParam386):
                            var12 = enumParam386;
                        case BagItem(enumParam387):
                            var12 = enumParam387;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam388):
                            var12 = enumParam388;
                        case PreciousLoot(enumParam389):
                            var12 = enumParam389;
                        case Meta(enumParam390):
                            var12 = enumParam390;
                        case Perk(enumParam391):
                            var12 = enumParam391;
                        case Skin(enumParam392):
                            var12 = enumParam392;
                        case Head(enumParam393):
                            var12 = enumParam393;
                        case Aspect(enumParam394):
                            var12 = enumParam394;
                        case BossRushStatueUnlock(enumParam395):
                            var12 = enumParam395;
                    }
                    var25 = dataItem2.byId.get(var12);
                    var148._itemData = var25;
                }
                dlc3 = var148._itemData.dlc;
                var12 = dlc3;
                if (dlc3 != null) {
                    var12 = dlc3;
                    enumFromCdbId2 = tool.DLC.getEnumFromCdbId(dlc3);
                    var174 = tool.DLC.installMaskCacheDirty;
                    if (var174) {
                        var175 = 0;
                        var176 = 1;
                        for (var182 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var182))) {
                                var175 = var175 | var176;
                            }
                            var176 = var176 << 1;
                        }
                        tool.DLC.installMask = var175;
                        var174 = false;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId2) {
                        case RiseOfTheGiant:
                            var174 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            var174 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            var174 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            var174 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            var174 = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    var174 = true;
                }
                if (var174) {
                    var142.push(var148);
                }
            }
            var130 = ([] : Array<String>);
            for (var231 in var142) {
                kind4 = var231.kind;
                switch (kind4) {
                    case Weapon(enumParam396):
                        var12 = enumParam396;
                    case Active(enumParam397):
                        var12 = enumParam397;
                    case Talisman(enumParam398):
                        var12 = enumParam398;
                    case BagItem(enumParam399):
                        var12 = enumParam399;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam400):
                        var12 = enumParam400;
                    case PreciousLoot(enumParam401):
                        var12 = enumParam401;
                    case Meta(enumParam402):
                        var12 = enumParam402;
                    case Perk(enumParam403):
                        var12 = enumParam403;
                    case Skin(enumParam404):
                        var12 = enumParam404;
                    case Head(enumParam405):
                        var12 = enumParam405;
                    case Aspect(enumParam406):
                        var12 = enumParam406;
                    case BossRushStatueUnlock(enumParam407):
                        var12 = enumParam407;
                }
                var130.push(var12);
            }
            itemsNeeded = var130;
        }
        var numFlaskNeed: Int = itemsNeeded.length;
        var var252: Array<Marker> = ([] : Array<Marker>);
        for (var41 in sr.getMarkersOfType("CustomDeco")) {
            if (var41.customId.indexOf("flaskZone", null) != -1) {
                var252.push(var41);
            }
        }
        var fzs: Array<Marker> = var252;
        if (fzs.length > 0) {
            for (fz in fzs) {
                (new en.FocusEntity(this.level, sr.x + fz.cx + (fz.width >> 1), sr.y + fz.cy + (fz.height >> 1), false)).init();
            }
        }
        var fms: Array<Marker> = sr.getMarkersOfType("Flasks");
        var numTry: Int = 100;
        var perfect: Bool = false;
        this.posFlasks = ([] : Array<tool.FPoint>);
        while (numTry >= 0) {
            if (perfect) {
                break;
            }
            this.posFlasks = ([] : Array<tool.FPoint>);
            perfect = true;
            numTry--;
            var i: Int = 0;
            while (i < numFlaskNeed) {
                i++;
                p = this.getNewPosFlask(rseed, sr, fms);
                if (p == null) {
                    perfect = false;
                } else {
                    this.posFlasks.push(p);
                }
            }
        }
        var idx: Int = 0;
        for (id in itemsNeeded) {
            p = this.posFlasks[idx];
            try {
                m = this.level.game.user.itemMeta.getItemProgress(id);
                var25 = Data.item.byId.get(m.itemId);
                item = var25;
                if (item == null) {
                    continue;
                }
                if (m.unlocked && (onlySkin || item.cellCost > 0)) {
                    var319 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var319;
                    (new en.deco.CellFlask(this.level, p.x, p.y, ((Std.int(var319) & 1073741823) : Int) % numFlaskNeed, tool.InventItem.fromItem(item.id, null))).init();
                } else {
                    var333 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var333;
                    (new en.deco.CellFlask(this.level, p.x, p.y, ((Std.int(var333) & 1073741823) : Int) % numFlaskNeed, null)).init();
                }
            } catch (var25:Dynamic) {
                if (!Std.is(var25, String)) {
                    throw var25;
                }
                var25;
                var348 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var348;
                (new en.deco.CellFlask(this.level, p.x, p.y, ((Std.int(var348) & 1073741823) : Int) % numFlaskNeed, null)).init();
            }
            idx++;
            if (idx >= this.posFlasks.length) {
                break;
            }
        }
    }

    public function initBossParts(sr: Room, list: Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>, forceDisplay: Bool = false): Void {
        var x: Float;
        var var99: Float;
        var fmsHeight: Float;
        var var105: Float;
        var y: Float;
        var p: tool.FPoint;
        var rseed: Rand = new Rand(this.level.map.seed);
        rseed.initSeed(this.level.game.user.userId, null);
        if (list == null) {
            var var13: Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = ([] : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>);
            for (var23 in (cast (cast (Data.mob.all)) : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>)) {
                if (var23.genTags & 1 << 2 != 0 && var23.genTags & 1 << 6 == 0 && var23.id != "AmazonTactic" && var23.id != "AmazonBrutal" && var23.id != "Collector") {
                    var13.push(var23);
                }
            }
            list = var13;
        }
        var numPartNeed: Int = list.length;
        var fzs: Array<Marker> = ([] : Array<Marker>);
        for (var28 in sr.getMarkersOfType("CustomDeco")) {
            if (var28.customId.indexOf("flaskZone", null) != -1) {
                fzs.push(var28);
            }
        }
        var fms: Marker = sr.getMarkersOfType("Flasks")[0];
        this.posFlasks = ([] : Array<tool.FPoint>);
        for (i in 0...numPartNeed) {
            x = (sr.x + fms.cx + fms.width * (i / numPartNeed)) * 24.0;
            var99 = fms.height * 0.65;
            fmsHeight = fms.height;
            var105 = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var105;
            y = (sr.y + fms.cy + (var99 + ((Std.int(var105) & 1073741823) : Int) % 10007 / 10007.0 * (fmsHeight - var99))) * 24.0;
            this.posFlasks.push(new tool.FPoint(x, y));
        }
        var idx: Int = 0;
        for (b in list) {
            p = this.posFlasks[idx];
            (new en.deco.BossPart(this.level, p.x, p.y, b.id, forceDisplay)).init();
            idx++;
            if (idx >= this.posFlasks.length) {
                break;
            }
        }
    }

    public function getStampWallThreshold(): Float {
        return 0.34;
    }

    public override function renderBackWalls(): Void {
        var lmapWid: Int;
        var lmap2: LevelMap;
        var df: Int;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    df = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    df = 0;
                }
                if (df & 24 == 8) {
                    super.addTile(this.groupBackWalls, "backWall", cx, cy, null, null, null, null, null, null, null, null, null, null);
                }
            }
        }
        this.renderLadders();
        this.renderWallStamps();
    }

    public function renderWallStamps(): Void {
        var lmapWid: Int;
        var p: Float;
        var i: Int;
        var availableStampsSize: Int;
        var s: { var id: String; var size: Int; };
        var sId: String;
        var availableStamps: RandDeck = new RandDeck(this.rng.random);
        var levelSlib: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("stampWallSmall") && (levelSlib.groups.get("stampWallSmall") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 1, id: "stampWallSmall" });
        }
        var levelSlib2: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib2.groups.exists("stampWallMedium") && (levelSlib2.groups.get("stampWallMedium") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 2, id: "stampWallMedium" });
        }
        var levelSlib3: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib3.groups.exists("stampWallBig") && (levelSlib3.groups.get("stampWallBig") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 3, id: "stampWallBig" });
        }
        var levelSlib4: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib4.groups.exists("stampWallHuge") && (levelSlib4.groups.get("stampWallHuge") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 4, id: "stampWallHuge" });
        }
        var levelSlib5: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib5.groups.exists("stampWallGigantic") && (levelSlib5.groups.get("stampWallGigantic") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 6, id: "stampWallGigantic" });
        }
        if (availableStamps.size > 0) {
            var perlin: hxd.Perlin = new hxd.Perlin();
            var scale: Float = 0.3;
            var threshold: Float = this.getStampWallThreshold();
            var lmapHei: Int = this.lmap.hei;
            for (cy in 0...lmapHei) {
                lmapWid = this.lmap.wid;
                for (cx in 0...lmapWid) {
                    p = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 3) + 1.0) * 0.5;
                    if (p >= threshold) {
                        continue;
                    }
                    i = 0;
                    availableStampsSize = availableStamps.size;
                    while (i < availableStampsSize) {
                        i++;
                        s = availableStamps.pop();
                        sId = s.id;
                        if (this.addWallStamp(cx, cy, s.size, s.id)) {
                            break;
                        }
                    }
                }
            }
        }
    }

    public function renderLadders(): Void {
        var lmapWid: Int;
        var lmap3: LevelMap;
        var df: Int;
        var lmap2: LevelMap;
        var var53: Int;
        var var15: Bool;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                lmap3 = this.lmap;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    df = lmap3.decoGrid[cx + cy * lmap3.wid];
                } else {
                    df = 0;
                }
                if (df & 16384 != 0) {
                    lmap2 = this.lmap;
                    if (cx >= 0 && cx < lmap2.wid && cy + 1 >= 0 && cy + 1 < lmap2.hei) {
                        var53 = lmap2.decoGrid[cx + (cy + 1) * lmap2.wid];
                    } else {
                        var53 = 0;
                    }
                    var15 = var53 & 16384 == 0;
                } else {
                    var15 = false;
                }
                if (var15) {
                    super.addTile(this.groupGameplayProps, "chainDown", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                } else {
                    if (df & 16384 != 0 && df & 128 == 0) {
                        super.addTile(this.groupGameplayProps, "chain", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                    } else {
                        if (df & 32768 != 0) {
                            if (df & 24 == 8) {
                                super.addTile(this.groupGameplayProps, "chainUp", cx, cy, 0.5, cast 1, 0.5, cast 1, null, null, null, null, null, null);
                            } else {
                                super.addTile(this.groupGameplayProps, "chainAnchor", cx, cy, 0.5, cast 1, 0.5, cast 1, null, null, null, null, null, null);
                            }
                        }
                    }
                }
            }
        }
    }

    public function getPositionId(cx: Int, cy: Int, xMax: Int): Int {
        return cx + cy * xMax;
    }

    public override function renderFrontWalls(): Void {
        var lmapWid: Int;
        var var12: Int;
        var lmap8: LevelMap;
        var var97: Bool;
        var var76: LevelMap;
        var lmap9: LevelMap;
        var lmap10: LevelMap;
        var var137: Bool;
        var lmap11: LevelMap;
        var lmap2: LevelMap;
        var var158: Int;
        var var41: Bool;
        var lc: Bool;
        var lmap12: LevelMap;
        var lmap3: LevelMap;
        var var231: Int;
        var var284: Bool;
        var rc: Bool;
        var lmap13: LevelMap;
        var var296: Int;
        var isLadder: Bool;
        var lmap4: LevelMap;
        var var48: Bool;
        var lmap5: LevelMap;
        var var366: Int;
        var var49: Bool;
        var lmap14: LevelMap;
        var lmap6: LevelMap;
        var lmap15: LevelMap;
        var lmap16: LevelMap;
        var var50: Bool;
        var lmap17: LevelMap;
        var var482: Int;
        var var54: Bool;
        var t: String;
        var lmap18: LevelMap;
        var lmap7: LevelMap;
        var var56: Bool;
        var lmap19: LevelMap;
        var var555: Int;
        var var57: Bool;
        var dirtPresenceByPositionId: haxe.ds.IntMap<Bool> = new haxe.ds.IntMap<Bool>();
        var tileName: String = null;
        var i: Int = 0;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                tileName = null;
                var12 = i;
                i++;
                if (var12 % 30 == 0) {
                    Boot.tryRender();
                }
                lmap8 = this.lmap;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    if (lmap8.collisions[cx + cy * lmap8.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderUp", cx, this.lmap.getGroundY(cx, cy))) {
                        var97 = true;
                    } else {
                        var76 = this.lmap;
                        var97 = cx >= 0 && cx < var76.wid && cy >= 0 && cy < var76.hei && var76.collisions[cx + cy * var76.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                    }
                } else {
                    var76 = this.lmap;
                    var97 = cx >= 0 && cx < var76.wid && cy >= 0 && cy < var76.hei && var76.collisions[cx + cy * var76.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                }
                if (var97) {
                    super.addTile(this.groupFrontWalls, "vineTopOff", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                }
                lmap9 = this.lmap;
                if (cx < 0 || cx >= lmap9.wid || cy < 0 || cy >= lmap9.hei || lmap9.collisions[cx + cy * lmap9.wid] & 225 == 1) {
                    lmap10 = this.lmap;
                    var137 = !(cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei && lmap10.collisions[cx + cy * lmap10.wid] & 64 != 0);
                } else {
                    var137 = false;
                }
                if (var137) {
                    lmap11 = this.lmap;
                    if (cx - 1 < 0 || cx - 1 >= lmap11.wid || cy < 0 || cy >= lmap11.hei || lmap11.collisions[cx - 1 + cy * lmap11.wid] & 225 == 1) {
                        lmap2 = this.lmap;
                        var158 = cx - 1;
                        if (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            if (lmap2.collisions[var158 + cy * lmap2.wid] & 8 != 0) {
                                if (var158 < 0 || var158 >= lmap2.wid || cy + 1 < 0 || cy + 1 >= lmap2.hei || lmap2.collisions[var158 + (cy + 1) * lmap2.wid] & 1 != 0) {
                                    var41 = var158 >= 0 && var158 < lmap2.wid && cy - 1 >= 0 && cy - 1 < lmap2.hei && lmap2.collisions[var158 + (cy - 1) * lmap2.wid] & 512 != 0;
                                } else {
                                    var41 = true;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                        lc = !var41;
                    } else {
                        lc = false;
                    }
                    lmap12 = this.lmap;
                    if (cx + 1 < 0 || cx + 1 >= lmap12.wid || cy < 0 || cy >= lmap12.hei || lmap12.collisions[cx + 1 + cy * lmap12.wid] & 225 == 1) {
                        lmap3 = this.lmap;
                        var231 = cx + 1;
                        if (cx + 1 >= 0 && cx + 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            if (lmap3.collisions[var231 + cy * lmap3.wid] & 8 != 0) {
                                if (var231 < 0 || var231 >= lmap3.wid || cy + 1 < 0 || cy + 1 >= lmap3.hei || lmap3.collisions[var231 + (cy + 1) * lmap3.wid] & 1 != 0) {
                                    var284 = var231 >= 0 && var231 < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei && lmap3.collisions[var231 + (cy - 1) * lmap3.wid] & 512 != 0;
                                } else {
                                    var284 = true;
                                }
                            } else {
                                var284 = false;
                            }
                        } else {
                            var284 = false;
                        }
                        rc = !var284;
                    } else {
                        rc = false;
                    }
                    lmap13 = this.lmap;
                    if (cx >= 0 && cx < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                        var296 = lmap13.decoGrid[cx + cy * lmap13.wid];
                    } else {
                        var296 = 0;
                    }
                    isLadder = var296 & 16384 != 0;
                    lmap4 = this.lmap;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        if (lmap4.collisions[cx + cy * lmap4.wid] & 8 != 0) {
                            if (cx < 0 || cx >= lmap4.wid || cy + 1 < 0 || cy + 1 >= lmap4.hei || lmap4.collisions[cx + (cy + 1) * lmap4.wid] & 1 != 0) {
                                var48 = cx >= 0 && cx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei && lmap4.collisions[cx + (cy - 1) * lmap4.wid] & 512 != 0;
                            } else {
                                var48 = true;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                    if (!var48 && !isLadder) {
                        tileName = "dirt";
                        if (!lc || !rc) {
                            tileName = "stoneWall";
                        }
                        if (this.useStonePlatform) {
                            lmap5 = this.lmap;
                            if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                                var366 = lmap5.decoGrid[cx + cy * lmap5.wid];
                            } else {
                                var366 = 0;
                            }
                            var49 = var366 & 1048576 != 0;
                        } else {
                            var49 = false;
                        }
                        if (var49) {
                            lmap14 = this.lmap;
                            if (!(cx - 1 < 0 || cx - 1 >= lmap14.wid || cy < 0 || cy >= lmap14.hei || lmap14.collisions[cx - 1 + cy * lmap14.wid] & 225 == 1)) {
                                tileName = "stonePlatformRight";
                            } else {
                                lmap6 = this.lmap;
                                tileName = (!(cx + 1 < 0 || cx + 1 >= lmap6.wid || cy < 0 || cy >= lmap6.hei || lmap6.collisions[cx + 1 + cy * lmap6.wid] & 225 == 1) ? "stonePlatformLeft" : "stonePlatform");
                            }
                        }
                        if (tileName == "dirt") {
                            dirtPresenceByPositionId.set(this.getPositionId(cx, cy, this.lmap.wid), true);
                        } else {
                            super.addTile(this.groupFrontWalls, tileName, cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                        }
                        lmap15 = this.lmap;
                        if (cx < 0 || cx >= lmap15.wid || cy - 1 < 0 || cy - 1 >= lmap15.hei || lmap15.collisions[cx + (cy - 1) * lmap15.wid] & 225 == 1) {
                            lmap16 = this.lmap;
                            var50 = cx >= 0 && cx < lmap16.wid && cy - 1 >= 0 && cy - 1 < lmap16.hei && lmap16.collisions[cx + (cy - 1) * lmap16.wid] & 64 != 0;
                        } else {
                            var50 = true;
                        }
                        if (var50) {
                            lmap17 = this.lmap;
                            if (cx >= 0 && cx < lmap17.wid && cy >= 0 && cy < lmap17.hei) {
                                var482 = lmap17.decoGrid[cx + cy * lmap17.wid];
                            } else {
                                var482 = 0;
                            }
                            var54 = var482 & 16777216 == 0;
                        } else {
                            var54 = false;
                        }
                        if (var54) {
                            t = "ground";
                            if (!lc) {
                                t = t + "_left";
                            } else {
                                if (!rc) {
                                    t = t + "_right";
                                }
                            }
                            super.addTile(this.groupFrontWalls, t, cx, cy - 1, null, null, null, null, null, null, null, null, null, null);
                        }
                        lmap18 = this.lmap;
                        if (cx < 0 || cx >= lmap18.wid || cy + 1 < 0 || cy + 1 >= lmap18.hei || lmap18.collisions[cx + (cy + 1) * lmap18.wid] & 225 == 1) {
                            lmap7 = this.lmap;
                            var56 = cx >= 0 && cx < lmap7.wid && cy + 1 >= 0 && cy + 1 < lmap7.hei && lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 64 != 0;
                        } else {
                            var56 = true;
                        }
                        if (var56) {
                            if (this.useStonePlatform) {
                                lmap19 = this.lmap;
                                if (cx >= 0 && cx < lmap19.wid && cy >= 0 && cy < lmap19.hei) {
                                    var555 = lmap19.decoGrid[cx + cy * lmap19.wid];
                                } else {
                                    var555 = 0;
                                }
                                var57 = var555 & 1048576 == 0;
                            } else {
                                var57 = true;
                            }
                        } else {
                            var57 = false;
                        }
                        if (var57) {
                            super.addTile(this.groupFrontWalls, "ceiling", cx, cy + 1, null, null, null, null, null, null, null, null, null, null);
                        }
                    } else {
                        this.renderOneWay(cx, cy, lc, rc, isLadder);
                    }
                }
            }
        }
        this.renderDirt(dirtPresenceByPositionId);
    }

    public function renderDirt(dirtPresenceByPositionId: haxe.ds.IntMap<Bool>): Void {
        this.computeDirtTileBoundaries(dirtPresenceByPositionId);
        this.createDirtTileFromBoundaries();
    }

    public function computeDirtTileBoundaries(dirtPresenceByPositionId: haxe.ds.IntMap<Bool>): Void {
        var lmapWid: Int;
        var var18: hxd.clipper.Rect;
        var var30: Int;
        var left2: Int;
        var pendingTileBoundaries: Array<hxd.clipper.Rect> = ([] : Array<hxd.clipper.Rect>);
        var currentTileBoundary: hxd.clipper.Rect = null;
        var hasDirt: Bool = false;
        this.dirtTileBoundaries = ([] : Array<hxd.clipper.Rect>);
        var getCurrentTileData: ((Int, Int) -> hxd.clipper.Rect) = function(cx: Int, cy: Int): hxd.clipper.Rect {
        var pendingTileBoundariesLength: Int = pendingTileBoundaries.length;
        for (i in 0...pendingTileBoundariesLength) {
            if (cx >= pendingTileBoundaries[i].left && pendingTileBoundaries[i].right >= cx) {
                return pendingTileBoundaries[i];
            }
            if (cx - 1 >= pendingTileBoundaries[i].left && pendingTileBoundaries[i].right >= cx - 1 && cy == pendingTileBoundaries[i].top) {
                return pendingTileBoundaries[i];
            }
        }
        return null;
    };
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var18 = getCurrentTileData(cx, cy);
                currentTileBoundary = var18;
                hasDirt = dirtPresenceByPositionId.get(this.getPositionId(cx, cy, this.lmap.wid)) != null;
                if (hasDirt) {
                    if (var18 == null) {
                        pendingTileBoundaries.push(new hxd.clipper.Rect(cx, cy, cx, cy));
                    } else {
                        if (var18.right < cx) {
                            var18.right = cx;
                        }
                        if (var18.bottom < cy && cx == var18.right) {
                            var18.bottom = cy;
                        }
                    }
                } else {
                    if (var18 != null && var18.top != cy) {
                        var18.bottom = cy;
                        pendingTileBoundaries.remove(var18);
                        var30 = var18.right;
                        var30 = var18.right + 1;
                        var18.right = var30;
                        this.dirtTileBoundaries.push(var18);
                        left2 = var18.left;
                        if (left2 < cx && var18.right >= cx) {
                            pendingTileBoundaries.push(new hxd.clipper.Rect(currentTileBoundary.left, cy, cx - 1, cy));
                        }
                    }
                }
            }
        }
        for (tileBoundary in pendingTileBoundaries) {
            tileBoundary.bottom = this.lmap.hei;
            tileBoundary.right += 1;
            this.dirtTileBoundaries.push(tileBoundary);
        }
    }

    public function createDirtTileFromBoundaries(): Void {
        var dirtTile: h2d.Tile;
        var tilePosX: Int;
        var tilePosY: Int;
        var tileWidth: Int;
        var tileHeight: Int;
        for (tileBoundary in this.dirtTileBoundaries) {
            dirtTile = this.groupFrontWalls.getTile("dirt", 0, cast 0, 0.0, null);
            tilePosX = (tileBoundary.left : Int) * 24;
            tilePosY = (tileBoundary.top : Int) * 24;
            tileWidth = ((tileBoundary.right : Int) - (tileBoundary.left : Int)) * 24;
            tileHeight = ((tileBoundary.bottom : Int) - (tileBoundary.top : Int)) * 24;
            dirtTile.scaleToSize(tileWidth, tileHeight);
            this.groupFrontWalls.add(tilePosX, tilePosY, dirtTile);
        }
    }

    public function renderOneWay(cx: Int, cy: Int, leftCorner: Bool, rightCorner: Bool, isLadder: Bool): Void {
        var var11: Bool;
        var var18: Bool;
        var var113: Bool;
        var var171: Bool;
        var var21: Bool;
        var var245: Int;
        var lmap3: LevelMap;
        var var36: Bool;
        var lmap8: LevelMap;
        var var272: Int;
        var var37: Bool;
        var var326: Bool;
        var lmap9: LevelMap;
        var var330: Int;
        var var349: Bool;
        var lmap10: LevelMap;
        var var352: Int;
        var var354: Int;
        var var39: Bool;
        var var407: Bool;
        var lmap11: LevelMap;
        var var411: Int;
        var var465: Bool;
        var lmap12: LevelMap;
        var var468: Int;
        var var42: Bool;
        var lmap14: LevelMap;
        if (!isLadder && leftCorner) {
            var lmap2: LevelMap = this.lmap;
            var var8: Int = cx - 1;
            var11 = var8 < 0 || var8 >= lmap2.wid || cy + 1 < 0 || cy + 1 >= lmap2.hei || lmap2.collisions[var8 + (cy + 1) * lmap2.wid] & 225 == 1;
        } else {
            var11 = false;
        }
        if (var11) {
            var lmap4: LevelMap = this.lmap;
            var var59: Int = cx - 1;
            var var61: Int = cy + 1;
            if (var59 >= 0 && var59 < lmap4.wid && cy + 1 >= 0 && cy + 1 < lmap4.hei) {
                if (lmap4.collisions[var59 + var61 * lmap4.wid] & 8 != 0) {
                    if (var59 < 0 || var59 >= lmap4.wid || var61 + 1 < 0 || var61 + 1 >= lmap4.hei || lmap4.collisions[var59 + (var61 + 1) * lmap4.wid] & 1 != 0) {
                        var18 = var59 >= 0 && var59 < lmap4.wid && var61 - 1 >= 0 && var61 - 1 < lmap4.hei && lmap4.collisions[var59 + (var61 - 1) * lmap4.wid] & 512 != 0;
                    } else {
                        var18 = true;
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            var113 = !var18;
        } else {
            var113 = false;
        }
        if (var113) {
            var lmap5: LevelMap = this.lmap;
            var var117: Int = cx + 1;
            if (cx + 1 >= 0 && cx + 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                if (lmap5.collisions[var117 + cy * lmap5.wid] & 8 != 0) {
                    if (var117 < 0 || var117 >= lmap5.wid || cy + 1 < 0 || cy + 1 >= lmap5.hei || lmap5.collisions[var117 + (cy + 1) * lmap5.wid] & 1 != 0) {
                        var171 = var117 >= 0 && var117 < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei && lmap5.collisions[var117 + (cy - 1) * lmap5.wid] & 512 != 0;
                    } else {
                        var171 = true;
                    }
                } else {
                    var171 = false;
                }
            } else {
                var171 = false;
            }
        } else {
            var171 = false;
        }
        if (var171) {
            var lmap6: LevelMap = this.lmap;
            var var174: Int = cx + 2;
            if (cx + 2 >= 0 && cx + 2 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                if (lmap6.collisions[var174 + cy * lmap6.wid] & 8 != 0) {
                    if (var174 < 0 || var174 >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[var174 + (cy + 1) * lmap6.wid] & 1 != 0) {
                        var21 = var174 >= 0 && var174 < lmap6.wid && cy - 1 >= 0 && cy - 1 < lmap6.hei && lmap6.collisions[var174 + (cy - 1) * lmap6.wid] & 512 != 0;
                    } else {
                        var21 = true;
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            super.addTile(this.groupGameplayProps, "woodenCornerLeft", cx, cy, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
        } else {
            var lmap7: LevelMap = this.lmap;
            if (cx + 1 >= 0 && cx + 1 < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                var245 = lmap7.decoGrid[cx + 1 + cy * lmap7.wid];
            } else {
                var245 = 0;
            }
            if (var245 & 16384 == 0) {
                lmap3 = this.lmap;
                var36 = cx + 2 < 0 || cx + 2 >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx + 2 + cy * lmap3.wid] & 225 == 1;
            } else {
                var36 = false;
            }
            if (var36) {
                lmap8 = this.lmap;
                var272 = cx + 2;
                if (cx + 2 >= 0 && cx + 2 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    if (lmap8.collisions[var272 + cy * lmap8.wid] & 8 != 0) {
                        if (var272 < 0 || var272 >= lmap8.wid || cy + 1 < 0 || cy + 1 >= lmap8.hei || lmap8.collisions[var272 + (cy + 1) * lmap8.wid] & 1 != 0) {
                            var37 = var272 >= 0 && var272 < lmap8.wid && cy - 1 >= 0 && cy - 1 < lmap8.hei && lmap8.collisions[var272 + (cy - 1) * lmap8.wid] & 512 != 0;
                        } else {
                            var37 = true;
                        }
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = false;
                }
                var326 = !var37;
            } else {
                var326 = false;
            }
            if (var326) {
                lmap9 = this.lmap;
                var330 = cx + 2;
                var349 = var330 < 0 || var330 >= lmap9.wid || cy + 1 < 0 || cy + 1 >= lmap9.hei || lmap9.collisions[var330 + (cy + 1) * lmap9.wid] & 225 == 1;
            } else {
                var349 = false;
            }
            if (var349) {
                lmap10 = this.lmap;
                var352 = cx + 2;
                var354 = cy + 1;
                if (var352 >= 0 && var352 < lmap10.wid && cy + 1 >= 0 && cy + 1 < lmap10.hei) {
                    if (lmap10.collisions[var352 + var354 * lmap10.wid] & 8 != 0) {
                        if (var352 < 0 || var352 >= lmap10.wid || var354 + 1 < 0 || var354 + 1 >= lmap10.hei || lmap10.collisions[var352 + (var354 + 1) * lmap10.wid] & 1 != 0) {
                            var39 = var352 >= 0 && var352 < lmap10.wid && var354 - 1 >= 0 && var354 - 1 < lmap10.hei && lmap10.collisions[var352 + (var354 - 1) * lmap10.wid] & 512 != 0;
                        } else {
                            var39 = true;
                        }
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = false;
                }
                var407 = !var39;
            } else {
                var407 = false;
            }
            if (var407) {
                lmap11 = this.lmap;
                var411 = cx + 1;
                if (cx + 1 >= 0 && cx + 1 < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                    if (lmap11.collisions[var411 + cy * lmap11.wid] & 8 != 0) {
                        if (var411 < 0 || var411 >= lmap11.wid || cy + 1 < 0 || cy + 1 >= lmap11.hei || lmap11.collisions[var411 + (cy + 1) * lmap11.wid] & 1 != 0) {
                            var465 = var411 >= 0 && var411 < lmap11.wid && cy - 1 >= 0 && cy - 1 < lmap11.hei && lmap11.collisions[var411 + (cy - 1) * lmap11.wid] & 512 != 0;
                        } else {
                            var465 = true;
                        }
                    } else {
                        var465 = false;
                    }
                } else {
                    var465 = false;
                }
            } else {
                var465 = false;
            }
            if (var465) {
                lmap12 = this.lmap;
                var468 = cx - 1;
                if (cx - 1 >= 0 && cx - 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                    if (lmap12.collisions[var468 + cy * lmap12.wid] & 8 != 0) {
                        if (var468 < 0 || var468 >= lmap12.wid || cy + 1 < 0 || cy + 1 >= lmap12.hei || lmap12.collisions[var468 + (cy + 1) * lmap12.wid] & 1 != 0) {
                            var42 = var468 >= 0 && var468 < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei && lmap12.collisions[var468 + (cy - 1) * lmap12.wid] & 512 != 0;
                        } else {
                            var42 = true;
                        }
                    } else {
                        var42 = false;
                    }
                } else {
                    var42 = false;
                }
            } else {
                var42 = false;
            }
            if (var42) {
                super.addTile(this.groupGameplayProps, "woodenCornerRight", cx + 1, cy, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
            }
        }
        var t: String = "woodenPlatform";
        if (isLadder) {
            t = "ladderPlatform";
        } else {
            var lmap13: LevelMap = this.lmap;
            if (!(cx - 1 < 0 || cx - 1 >= lmap13.wid || cy < 0 || cy >= lmap13.hei || lmap13.collisions[cx - 1 + cy * lmap13.wid] & 225 == 1)) {
                t = t + "_left";
            } else {
                lmap14 = this.lmap;
                if (!(cx + 1 < 0 || cx + 1 >= lmap14.wid || cy < 0 || cy >= lmap14.hei || lmap14.collisions[cx + 1 + cy * lmap14.wid] & 225 == 1)) {
                    t = t + "_right";
                }
            }
        }
        super.addTile(this.groupGameplayProps, t, cx, cy, 0.5, 1.0, 0.5, 1.0, null, null, null, null, null, null);
    }

    public function getHighlightColor(): String {
        return "Highlight";
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        var var25: Float;
        if (wid >= 3 && hei >= 3) {
            if (stonePF) {
                switch (type) {
                    case TopLeft:
                        super.addTile(this.groupFrontWalls, "stoneCornerLeft", cx, cy - 1, null, null, null, null, null, null, null, null, null, null);
                    case TopRight:
                        super.addTile(this.groupFrontWalls, "stoneCornerRight", cx, cy - 1, 1.0, cast 0, 1.0, null, null, null, null, null, null, null);
                    default:
                }
                return;
            }
            var suffix: String = "";
            var xr: Float = 0.0;
            var dx: Int = 0;
            switch (type) {
                case TopLeft:
                    suffix = "Left";
                    var25 = 0.0;
                    xr = 0.0;
                    dx = 0;
                case TopRight:
                    suffix = "Right";
                    var25 = 1.0;
                    xr = 1.0;
                    dx = 0;
                default:
                    return;
            }
            if (wid >= 6 && hei >= this.bigFrontCornerMinHei) {
                super.addTile(this.groupFrontWalls, "blackBeam_top" + suffix, cx - dx, cy - 1, var25, cast 0, xr, null, null, null, null, null, null, null);
            } else {
                super.addTile(this.groupFrontWalls, "littleBlackBeam_top" + suffix, cx - dx, cy, var25, cast 0, xr, null, null, null, null, null, null, null);
            }
            var l: PointLight = super.addDecoLight((cx + 0.5 * dx) * 24.0, (cy + 0.5) * 24.0, this.getHighlightColor());
            l.visibilityGroup = 0;
            return;
        }
    }

    public override function renderFloorStamps(): Void {
        var lmap2: LevelMap;
        var var14: DecoFlag;
        var var38: Int;
        var var42: Int;
        var markerWidth: Int;
        var var45: Int;
        var decoGrid2: Array<Int>;
        var var48: Int;
        for (room in this.lmap.rooms) {
            for (marker in room.getMarkersOfType("BreakableWall")) {
                lmap2 = this.lmap;
                var14 = DecoFlag.NoFrontDeco;
                var38 = room.x + marker.cx;
                var42 = room.y + marker.cy + marker.height;
                markerWidth = marker.width;
                for (var18 in 0...1) {
                    for (var21 in 0...markerWidth) {
                        var45 = var38 + var21 + (var42 + var18) * lmap2.wid;
                        decoGrid2 = lmap2.decoGrid;
                        var48 = 1 << Type.enumIndex(var14);
                        decoGrid2[var45] = decoGrid2[var45] | var48;
                    }
                }
            }
        }
        this.addCeilingStamps("stampCeiling", null, null);
        this.addFloorStamps("floorStamp", null, null);
    }

    public override function renderSlopes(): Void {
        var lmapHei: Int;
        var lmap4: LevelMap;
        var lmap2: LevelMap;
        var isFlipped: Bool;
        var flipMode: TileFlipMode;
        var tileName: String;
        var tileUnderName: String;
        var lmap3: LevelMap;
        var var80: Int;
        var var22: LevelMap;
        var var98: Int;
        var isTop: Bool;
        var lmap5: LevelMap;
        var var119: Int;
        var var26: LevelMap;
        var var139: Int;
        var var28: Bool;
        var isBot: Bool;
        var tile: h2d.Tile;
        var var181: Int;
        var pixelX: Float;
        var pixelY: Float;
        var var203: Int;
        var lmapWid: Int = this.lmap.wid;
        for (cx in 0...lmapWid) {
            lmapHei = this.lmap.hei;
            for (cy in 0...lmapHei) {
                if (this.lmap.hasMarker("InvisibleSlopes", cx, cy)) {
                    continue;
                }
                lmap4 = this.lmap;
                if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei && lmap4.collisions[cx + cy * lmap4.wid] & 512 != 0) {
                    lmap2 = this.lmap;
                    isFlipped = lmap2.collisions[cx + cy * lmap2.wid] & 1024 != 0;
                    if (isFlipped) {
                        flipMode = TileFlipMode.FlipX;
                    } else {
                        flipMode = TileFlipMode.None;
                    }
                    tileName = "stairs";
                    tileUnderName = "stairsCorner";
                    lmap3 = this.lmap;
                    var80 = cx + 1;
                    if (var80 >= 0 && var80 < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei) {
                        if (lmap3.collisions[var80 + (cy - 1) * lmap3.wid] & 512 == 0) {
                            var22 = this.lmap;
                            var98 = cx - 1;
                            isTop = !(var98 >= 0 && var98 < var22.wid && cy - 1 >= 0 && cy - 1 < var22.hei && var22.collisions[var98 + (cy - 1) * var22.wid] & 512 != 0);
                        } else {
                            isTop = false;
                        }
                    } else {
                        var22 = this.lmap;
                        var98 = cx - 1;
                        isTop = !(var98 >= 0 && var98 < var22.wid && cy - 1 >= 0 && cy - 1 < var22.hei && var22.collisions[var98 + (cy - 1) * var22.wid] & 512 != 0);
                    }
                    lmap5 = this.lmap;
                    var119 = cx + 1;
                    if (var119 >= 0 && var119 < lmap5.wid && cy + 1 >= 0 && cy + 1 < lmap5.hei) {
                        if (lmap5.collisions[var119 + (cy + 1) * lmap5.wid] & 512 == 0) {
                            var26 = this.lmap;
                            var139 = cx - 1;
                            var28 = var139 >= 0 && var139 < var26.wid && cy + 1 >= 0 && cy + 1 < var26.hei && var26.collisions[var139 + (cy + 1) * var26.wid] & 512 != 0;
                            var28 = !var28;
                            isBot = var28;
                        } else {
                            isBot = false;
                        }
                    } else {
                        var26 = this.lmap;
                        var139 = cx - 1;
                        var28 = var139 >= 0 && var139 < var26.wid && cy + 1 >= 0 && cy + 1 < var26.hei && var26.collisions[var139 + (cy + 1) * var26.wid] & 512 != 0;
                        var28 = !var28;
                        isBot = var28;
                    }
                    if (isTop && isBot && this.groupFrontWallProps.exists("stairsTrTopBot", 0)) {
                        tileName = "stairsTrTopBot";
                    } else {
                        if (isTop && this.groupFrontWallProps.exists("stairsTrTop", 0)) {
                            tileName = "stairsTrTop";
                        } else {
                            if (isBot && this.groupFrontWallProps.exists("stairsTrBot", 0)) {
                                tileName = "stairsTrBot";
                            }
                        }
                    }
                    if (isBot && this.groupFrontWallProps.exists("stairsCornerTrBot", 0)) {
                        tileUnderName = "stairsCornerTrBot";
                    }
                    tile = this.groupFrontWallProps.getTileRandom(tileName, 0.0, this.rng.random, flipMode, Main.ME != null && Main.ME.options.noBlood == false);
                    if (isFlipped) {
                        var181 = tile.width - 24;
                    } else {
                        var181 = 0;
                    }
                    pixelX = cx * 24 - var181;
                    pixelY = cy * 24;
                    super.addPixelTile(this.groupFrontWallProps, tile, pixelX, pixelY, 268435456, null, null, null, null, null);
                    tile = this.groupFrontWallProps.getTileRandom(tileUnderName, 0.0, this.rng.random, flipMode, Main.ME != null && Main.ME.options.noBlood == false);
                    if (isFlipped) {
                        var203 = tile.width - 24;
                    } else {
                        var203 = 0;
                    }
                    pixelX = cx * 24 - var203;
                    pixelY = (cy + 1) * 24;
                    super.addPixelTile(this.groupFrontWallProps, tile, pixelX, pixelY, null, null, null, null, null, null);
                }
            }
        }
    }

    public override function renderFakeBlackWalls(): Void {
        var var79: Int;
        var var84: Int;
        var lmap3: LevelMap;
        var lmap2: LevelMap;
        var var113: Bool;
        var lmap4: LevelMap;
        var var28: Bool;
        var var166: Bool;
        var levelSlib: SpriteLib;
        var var171: String;
        var var37: LibGroup;
        var var173: String;
        var sprName: String;
        var levelSlib2: SpriteLib;
        var var178: String;
        var var179: LibGroup;
        var groupFrontWalls2: StaticGeometryGroup;
        var var187: Int;
        var var193: Int;
        var rng2: Rand;
        var seed3: Float;
        var var198: Float;
        var var208: Float;
        var rng3: Rand;
        var seed2: Float;
        var var211: Float;
        var var221: Float;
        var var49: h2d.Tile;
        var objectFromTile: h2d.TileGroup;
        var var252: Int;
        var var260: Int;
        var lmap5: LevelMap;
        var lmap6: LevelMap;
        var var297: Bool;
        var lmap7: LevelMap;
        var var352: Bool;
        var var354: Bool;
        var levelSlib3: SpriteLib;
        var var360: String;
        var var361: LibGroup;
        var groupFrontWalls3: StaticGeometryGroup;
        var var372: Int;
        var var378: Int;
        var rng4: Rand;
        var seed4: Float;
        var var384: Float;
        var var394: Float;
        var rng5: Rand;
        var seed5: Float;
        var var400: Float;
        var var410: Float;
        var var419: h2d.Tile;
        var objectFromTile2: h2d.TileGroup;
        super.renderFakeBlackWalls();
        for (r in this.level.map.rooms) {
            var m: Marker = null;
            for (m_it in r.getMarkersOfType("FakeBlackWall")) {
                m = m_it;
                var79 = r.x + m.cx + m.width;
                for (cx in r.x + m.cx...var79) {
                    var84 = r.y + m.cy + m.height;
                    for (cy in r.y + m.cy...var84) {
                        lmap3 = this.lmap;
                        if (cx < 0 || cx >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx + cy * lmap3.wid] & 225 == 1) {
                            lmap2 = this.lmap;
                            var113 = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                        } else {
                            var113 = false;
                        }
                        if (var113) {
                            lmap4 = this.lmap;
                            if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                                if (lmap4.collisions[cx + cy * lmap4.wid] & 8 != 0) {
                                    if (cx < 0 || cx >= lmap4.wid || cy + 1 < 0 || cy + 1 >= lmap4.hei || lmap4.collisions[cx + (cy + 1) * lmap4.wid] & 1 != 0) {
                                        var28 = cx >= 0 && cx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei && lmap4.collisions[cx + (cy - 1) * lmap4.wid] & 512 != 0;
                                    } else {
                                        var28 = true;
                                    }
                                } else {
                                    var28 = false;
                                }
                            } else {
                                var28 = false;
                            }
                            var166 = !var28;
                        } else {
                            var166 = false;
                        }
                        if (var166) {
                            continue;
                        }
                        if (Main.ME.options.altFakeBlackWalls) {
                            levelSlib = this.level.slib;
                            var171 = "override_" + "fakeBlackWall_light";
                            if (var171 == null) {
                                var37 = levelSlib.currentGroup;
                            } else {
                                var37 = levelSlib.groups.get(var171);
                            }
                            if (var37 != null) {
                                var173 = "override_" + "fakeBlackWall_light";
                            } else {
                                var173 = "fakeBlackWall_light";
                            }
                            sprName = var173;
                        } else {
                            levelSlib2 = this.level.slib;
                            var178 = "override_" + "fakeBlackWall";
                            if (var178 == null) {
                                var179 = levelSlib2.currentGroup;
                            } else {
                                var179 = levelSlib2.groups.get(var178);
                            }
                            if (var179 != null) {
                                var173 = "override_" + "fakeBlackWall";
                            } else {
                                var173 = "fakeBlackWall";
                            }
                            sprName = var173;
                        }
                        groupFrontWalls2 = this.groupFrontWalls;
                        var187 = Std.int((cx + 0.5) * 24.0);
                        var193 = Std.int((cy + 0.5) * 24.0);
                        rng2 = this.rng;
                        seed3 = rng2.seed;
                        var198 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var198;
                        var208 = ((Std.int(var198) & 1073741823) : Int) % 2 * 2 - 1;
                        rng3 = this.rng;
                        seed2 = rng3.seed;
                        var211 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var211;
                        var221 = ((Std.int(var211) & 1073741823) : Int) % 2 * 2 - 1;
                        if (StringTools.startsWith(sprName, "override_")) {
                            var49 = this.level.slib.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null);
                        } else {
                            var49 = Assets.common.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null);
                        }
                        if (var49 == null) {
                            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                        } else {
                            objectFromTile = groupFrontWalls2.getObjectFromTile(var49);
                            if (objectFromTile != null) {
                                objectFromTile.content.addTransform(var187, var193, var208, var221, 0.0, objectFromTile.curColor, var49);
                            }
                        }
                    }
                }
            }
            for (m in r.getMarkersOfType("SecretBlackWall")) {
                var252 = r.x + m.cx + m.width;
                for (cx in r.x + m.cx...var252) {
                    var260 = r.y + m.cy + m.height;
                    for (cy in r.y + m.cy...var260) {
                        lmap5 = this.lmap;
                        if (cx < 0 || cx >= lmap5.wid || cy < 0 || cy >= lmap5.hei || lmap5.collisions[cx + cy * lmap5.wid] & 225 == 1) {
                            lmap6 = this.lmap;
                            var297 = !(cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei && lmap6.collisions[cx + cy * lmap6.wid] & 64 != 0);
                        } else {
                            var297 = false;
                        }
                        if (var297) {
                            lmap7 = this.lmap;
                            if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                                if (lmap7.collisions[cx + cy * lmap7.wid] & 8 != 0) {
                                    if (cx < 0 || cx >= lmap7.wid || cy + 1 < 0 || cy + 1 >= lmap7.hei || lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 1 != 0) {
                                        var352 = cx >= 0 && cx < lmap7.wid && cy - 1 >= 0 && cy - 1 < lmap7.hei && lmap7.collisions[cx + (cy - 1) * lmap7.wid] & 512 != 0;
                                    } else {
                                        var352 = true;
                                    }
                                } else {
                                    var352 = false;
                                }
                            } else {
                                var352 = false;
                            }
                            var354 = !var352;
                        } else {
                            var354 = false;
                        }
                        if (var354) {
                            continue;
                        }
                        levelSlib3 = this.level.slib;
                        var360 = "override_" + "secretBlackWall";
                        if (var360 == null) {
                            var361 = levelSlib3.currentGroup;
                        } else {
                            var361 = levelSlib3.groups.get(var360);
                        }
                        if (var361 != null) {
                            sprName = "override_" + "secretBlackWall";
                        } else {
                            sprName = "secretBlackWall";
                        }
                        groupFrontWalls3 = this.groupFrontWalls;
                        var372 = Std.int((cx + 0.5) * 24.0);
                        var378 = Std.int((cy + 0.5) * 24.0);
                        rng4 = this.rng;
                        seed4 = rng4.seed;
                        var384 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var384;
                        var394 = ((Std.int(var384) & 1073741823) : Int) % 2 * 2 - 1;
                        rng5 = this.rng;
                        seed5 = rng5.seed;
                        var400 = (rng5.seed * 16807.0) % 2147483647.0;
                        rng5.seed = var400;
                        var410 = ((Std.int(var400) & 1073741823) : Int) % 2 * 2 - 1;
                        if (StringTools.startsWith(sprName, "override_")) {
                            var419 = this.level.slib.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null);
                        } else {
                            var419 = Assets.common.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null);
                        }
                        if (var419 == null) {
                            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                        } else {
                            objectFromTile2 = groupFrontWalls3.getObjectFromTile(var419);
                            if (objectFromTile2 != null) {
                                objectFromTile2.content.addTransform(var372, var378, var394, var410, 0.0, objectFromTile2.curColor, var419);
                            }
                        }
                    }
                }
            }
        }
    }

    public function isValidForPlants(cx: Int, cy: Int): Bool {
        var var16: Int;
        var var10: Bool;
        var lmap2: LevelMap = this.lmap;
        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
            var16 = lmap2.decoGrid[cx + cy * lmap2.wid];
        } else {
            var16 = 0;
        }
        if (var16 & 268452032 == 64) {
            var lmap3: LevelMap = this.lmap;
            var10 = cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei && lmap3.collisions[cx + cy * lmap3.wid] & 64 != 0;
        } else {
            return false;
        }
        return !var10;
    }

    public override function renderFrontVegetation(): Void {
        var lmapWid: Int;
        var p: Float;
        var rng2: Rand;
        var var93: Float;
        var lmap5: LevelMap;
        var var117: Bool;
        var rng3: Rand;
        var var122: Float;
        var s: Float;
        var lmap6: LevelMap;
        var var146: Int;
        var var46: Bool;
        var rng10: Rand;
        var var158: Float;
        var var169: Float;
        var rng4: Rand;
        var var47: Null<Bool>;
        var var176: Float;
        var var185: Float;
        var var190: Float;
        var var200: Int;
        var rng5: Rand;
        var var206: Float;
        var rng11: Rand;
        var var224: Float;
        var lmap7: LevelMap;
        var var254: Bool;
        var lmap8: LevelMap;
        var var60: Bool;
        var lmap9: LevelMap;
        var var61: Bool;
        var lmap10: LevelMap;
        var var62: Bool;
        var rng12: Rand;
        var var317: Float;
        var rng13: Rand;
        var var336: Float;
        var var347: Float;
        var rng14: Rand;
        var var350: Null<Bool>;
        var var357: Float;
        var var367: Float;
        var var372: Float;
        var var382: Int;
        var rng6: Rand;
        var var388: Float;
        var rng15: Rand;
        var var410: Float;
        var lmap11: LevelMap;
        var var439: Bool;
        var lmap12: LevelMap;
        var var66: Bool;
        var var498: Bool;
        var i: Int;
        var rng16: Rand;
        var var506: Float;
        var var513: Int;
        var rng17: Rand;
        var var519: Float;
        var rng18: Rand;
        var seed2: Float;
        var var538: Float;
        var var549: Float;
        var rng7: Rand;
        var var555: Float;
        var var567: Float;
        var rng19: Rand;
        var seed3: Float;
        var var573: Float;
        var var586: Float;
        var rng8: Rand;
        var var588: Null<Bool>;
        var seed4: Float;
        var var595: Float;
        var var603: Float;
        var var610: Float;
        var var619: Int;
        var rng20: Rand;
        var var629: Float;
        var lmap13: LevelMap;
        var var659: Bool;
        var lmap14: LevelMap;
        var var73: Bool;
        var var718: Bool;
        var rng21: Rand;
        var var726: Float;
        var var733: Int;
        var rng22: Rand;
        var var739: Float;
        var rng23: Rand;
        var seed5: Float;
        var var758: Float;
        var var769: Float;
        var rng24: Rand;
        var var776: Float;
        var var788: Float;
        var rng25: Rand;
        var seed6: Float;
        var var794: Float;
        var var806: Float;
        var rng9: Rand;
        var var808: Null<Bool>;
        var seed7: Float;
        var var815: Float;
        var var823: Float;
        var var831: Float;
        var var841: Int;
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.2;
        var threshold: Float = 1.0 - this.lmap.biome.vegetation;
        if (threshold >= 1.0) {
            return;
        }
        var hasOnewaySpecificFoliage: Bool = this.level.slib.groups.get("onewayFoliage") != null;
        var addElem: ((String, Int, Int, Float, Float, Null<Float>, Null<Float>) -> Void) = (k, k1, cx, cy, sx, sy, xr) -> {
        var var23: Bool;
        var lmap3: LevelMap;
        var var135: Bool;
        var layer: StaticGeometryGroup = this.groupFrontWallProps;
        if (k == "groundFoliage" && hasOnewaySpecificFoliage) {
            var lmap2: LevelMap = this.lmap;
            if (k1 >= 0 && k1 < lmap2.wid && cx >= 0 && cx < lmap2.hei) {
                if (k1 >= 0 && k1 < lmap2.wid && cx >= 0 && cx < lmap2.hei) {
                    if (lmap2.collisions[k1 + cx * lmap2.wid] & 8 != 0) {
                        if (k1 < 0 || k1 >= lmap2.wid || cx + 1 < 0 || cx + 1 >= lmap2.hei || lmap2.collisions[k1 + (cx + 1) * lmap2.wid] & 1 != 0) {
                            var23 = k1 >= 0 && k1 < lmap2.wid && cx - 1 >= 0 && cx - 1 < lmap2.hei && lmap2.collisions[k1 + (cx - 1) * lmap2.wid] & 512 != 0;
                        } else {
                            var23 = true;
                        }
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = false;
        }
        if (var23) {
            var lmap4: LevelMap = this.lmap;
            if (k1 - 1 < 0 || k1 - 1 >= lmap4.wid || cx < 0 || cx >= lmap4.hei || lmap4.collisions[k1 - 1 + cx * lmap4.wid] & 225 == 1) {
                lmap3 = this.lmap;
                var135 = !(k1 + 1 < 0 || k1 + 1 >= lmap3.wid || cx < 0 || cx >= lmap3.hei || lmap3.collisions[k1 + 1 + cx * lmap3.wid] & 225 == 1);
            } else {
                var135 = true;
            }
            if (var135) {
                return;
            }
            k = "onewayFoliage";
            layer = this.groupMainProps;
        }
        var t: h2d.Tile = this.level.slib.getTileRandom(k, 0.5, 0.5, this.rng.random, null);
        var var144: Int = Std.int((k1 + cast(sy, Float) + 0.5) * 24.0);
        var var152: Int = Std.int((cx + cast(xr, Float) + 0.5) * 24.0);
        if (t == null) {
            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
        } else {
            var objectFromTile: h2d.TileGroup = layer.getObjectFromTile(t);
            if (objectFromTile != null) {
                objectFromTile.content.addTransform(var144, var152, cy, sx, 0.0, objectFromTile.curColor, t);
            }
        }
        return;
    };
        var randScale: Bool = this.lmap.biome.vegetationRandScale;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                p = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5;
                if (!(p < threshold) && this.isValidForPlants(cx, cy)) {
                    rng2 = this.rng;
                    var93 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var93;
                    if (((Std.int(var93) & 1073741823) : Int) % 10007 / 10007.0 < 0.85) {
                        lmap5 = this.lmap;
                        var117 = !(cx < 0 || cx >= lmap5.wid || cy - 1 < 0 || cy - 1 >= lmap5.hei || lmap5.collisions[cx + (cy - 1) * lmap5.wid] & 1 != 0);
                    } else {
                        var117 = false;
                    }
                    if (var117) {
                        if (randScale) {
                            rng3 = this.rng;
                            var122 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = var122;
                            s = 0.75 + ((Std.int(var122) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
                        } else {
                            s = 1.0;
                        }
                        if (this.lmap.biome.id == "Astrolab") {
                            lmap6 = this.lmap;
                            if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                                var146 = lmap6.decoGrid[cx + cy * lmap6.wid];
                            } else {
                                var146 = 0;
                            }
                            var46 = var146 & 16777216 == 0;
                        } else {
                            var46 = true;
                        }
                        if (var46) {
                            rng10 = this.rng;
                            var158 = (rng10.seed * 16807.0) % 2147483647.0;
                            rng10.seed = var158;
                            var169 = s * (((Std.int(var158) & 1073741823) : Int) % 2 * 2 - 1);
                            rng4 = this.rng;
                            var47 = true;
                            if (var47 == null) {
                                var47 = false;
                            }
                            var176 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = var176;
                            var185 = ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0 * 0.2;
                            if (cast(var47, Bool)) {
                                var190 = (rng4.seed * 16807.0) % 2147483647.0;
                                rng4.seed = var190;
                                var200 = ((Std.int(var190) & 1073741823) : Int) % 2 * 2 - 1;
                            } else {
                                var200 = 1;
                            }
                            rng5 = this.rng;
                            var206 = (rng5.seed * 16807.0) % 2147483647.0;
                            rng5.seed = var206;
                            addElem("groundFoliage", cx, cy, var169, s, var185 * var200, -(0.6 + ((Std.int(var206) & 1073741823) : Int) % 10007 / 10007.0 * 0.09999999999999998));
                        }
                    }
                    rng11 = this.rng;
                    var224 = (rng11.seed * 16807.0) % 2147483647.0;
                    rng11.seed = var224;
                    if (((Std.int(var224) & 1073741823) : Int) % 10007 / 10007.0 < 0.65) {
                        lmap7 = this.lmap;
                        var254 = !(cx < 0 || cx >= lmap7.wid || cy + 1 < 0 || cy + 1 >= lmap7.hei || lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 1 != 0);
                    } else {
                        var254 = false;
                    }
                    if (var254) {
                        lmap8 = this.lmap;
                        var60 = cx < 0 || cx >= lmap8.wid || cy - 1 < 0 || cy - 1 >= lmap8.hei || lmap8.collisions[cx + (cy - 1) * lmap8.wid] & 225 == 1;
                    } else {
                        var60 = false;
                    }
                    if (var60) {
                        lmap9 = this.lmap;
                        var61 = cx - 1 < 0 || cx - 1 >= lmap9.wid || cy < 0 || cy >= lmap9.hei || lmap9.collisions[cx - 1 + cy * lmap9.wid] & 225 == 1;
                    } else {
                        var61 = false;
                    }
                    if (var61) {
                        lmap10 = this.lmap;
                        var62 = cx + 1 < 0 || cx + 1 >= lmap10.wid || cy < 0 || cy >= lmap10.hei || lmap10.collisions[cx + 1 + cy * lmap10.wid] & 225 == 1;
                    } else {
                        var62 = false;
                    }
                    if (var62) {
                        if (randScale) {
                            rng12 = this.rng;
                            var317 = (rng12.seed * 16807.0) % 2147483647.0;
                            rng12.seed = var317;
                            s = 0.75 + ((Std.int(var317) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
                        } else {
                            s = 1.0;
                        }
                        rng13 = this.rng;
                        var336 = (rng13.seed * 16807.0) % 2147483647.0;
                        rng13.seed = var336;
                        var347 = s * (((Std.int(var336) & 1073741823) : Int) % 2 * 2 - 1);
                        rng14 = this.rng;
                        var350 = true;
                        if (var350 == null) {
                            var350 = false;
                        }
                        var357 = (rng14.seed * 16807.0) % 2147483647.0;
                        rng14.seed = var357;
                        var367 = ((Std.int(var357) & 1073741823) : Int) % 10007 / 10007.0 * 0.2;
                        if (cast(var350, Bool)) {
                            var372 = (rng14.seed * 16807.0) % 2147483647.0;
                            rng14.seed = var372;
                            var382 = ((Std.int(var372) & 1073741823) : Int) % 2 * 2 - 1;
                        } else {
                            var382 = 1;
                        }
                        rng6 = this.rng;
                        var388 = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = var388;
                        addElem("roofMoss", cx, cy, var347, s, var367 * var382, 0.55 + ((Std.int(var388) & 1073741823) : Int) % 10007 / 10007.0 * 0.1499999999999999);
                    }
                    rng15 = this.rng;
                    var410 = (rng15.seed * 16807.0) % 2147483647.0;
                    rng15.seed = var410;
                    if (((Std.int(var410) & 1073741823) : Int) % 10007 / 10007.0 < 0.85) {
                        lmap11 = this.lmap;
                        var439 = !(cx - 1 < 0 || cx - 1 >= lmap11.wid || cy < 0 || cy >= lmap11.hei || lmap11.collisions[cx - 1 + cy * lmap11.wid] & 1 != 0);
                    } else {
                        var439 = false;
                    }
                    if (var439) {
                        if (hasOnewaySpecificFoliage) {
                            lmap12 = this.lmap;
                            if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                                if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                                    if (lmap12.collisions[cx + cy * lmap12.wid] & 8 != 0) {
                                        if (cx < 0 || cx >= lmap12.wid || cy + 1 < 0 || cy + 1 >= lmap12.hei || lmap12.collisions[cx + (cy + 1) * lmap12.wid] & 1 != 0) {
                                            var66 = cx >= 0 && cx < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei && lmap12.collisions[cx + (cy - 1) * lmap12.wid] & 512 != 0;
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = false;
                            }
                            var498 = !var66;
                        } else {
                            var498 = true;
                        }
                    } else {
                        var498 = false;
                    }
                    if (var498) {
                        i = 0;
                        rng16 = this.rng;
                        var506 = (rng16.seed * 16807.0) % 2147483647.0;
                        rng16.seed = var506;
                        var513 = 2 + ((Std.int(var506) & 1073741823) : Int) % 2;
                        while (i < var513) {
                            i++;
                            if (randScale) {
                                rng17 = this.rng;
                                var519 = (rng17.seed * 16807.0) % 2147483647.0;
                                rng17.seed = var519;
                                s = 0.5 + ((Std.int(var519) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
                            } else {
                                s = 1.0;
                            }
                            rng18 = this.rng;
                            seed2 = rng18.seed;
                            var538 = (rng18.seed * 16807.0) % 2147483647.0;
                            rng18.seed = var538;
                            var549 = s * (((Std.int(var538) & 1073741823) : Int) % 2 * 2 - 1);
                            if (this.flipPlantsVertically) {
                                rng7 = this.rng;
                                var555 = (rng7.seed * 16807.0) % 2147483647.0;
                                rng7.seed = var555;
                                var567 = s * (((Std.int(var555) & 1073741823) : Int) % 2 * 2 - 1);
                            } else {
                                var567 = s;
                            }
                            rng19 = this.rng;
                            seed3 = rng19.seed;
                            var573 = (rng19.seed * 16807.0) % 2147483647.0;
                            rng19.seed = var573;
                            var586 = -(0.1 + ((Std.int(var573) & 1073741823) : Int) % 10007 / 10007.0 * 0.4);
                            rng8 = this.rng;
                            var588 = true;
                            if (var588 == null) {
                                var588 = false;
                            }
                            seed4 = rng8.seed;
                            var595 = (rng8.seed * 16807.0) % 2147483647.0;
                            rng8.seed = var595;
                            var603 = ((Std.int(var595) & 1073741823) : Int) % 10007 / 10007.0;
                            if (cast(var588, Bool)) {
                                var610 = (rng8.seed * 16807.0) % 2147483647.0;
                                rng8.seed = var610;
                                var619 = ((Std.int(var610) & 1073741823) : Int) % 2 * 2 - 1;
                            } else {
                                var619 = 1;
                            }
                            addElem("leaf", cx, cy, var549, var567, var586, var603 * 0.4 * var619);
                        }
                    }
                    rng20 = this.rng;
                    var629 = (rng20.seed * 16807.0) % 2147483647.0;
                    rng20.seed = var629;
                    if (((Std.int(var629) & 1073741823) : Int) % 10007 / 10007.0 < 0.85) {
                        lmap13 = this.lmap;
                        var659 = !(cx + 1 < 0 || cx + 1 >= lmap13.wid || cy < 0 || cy >= lmap13.hei || lmap13.collisions[cx + 1 + cy * lmap13.wid] & 1 != 0);
                    } else {
                        var659 = false;
                    }
                    if (var659) {
                        if (hasOnewaySpecificFoliage) {
                            lmap14 = this.lmap;
                            if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                                if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                                    if (lmap14.collisions[cx + cy * lmap14.wid] & 8 != 0) {
                                        if (cx < 0 || cx >= lmap14.wid || cy + 1 < 0 || cy + 1 >= lmap14.hei || lmap14.collisions[cx + (cy + 1) * lmap14.wid] & 1 != 0) {
                                            var73 = cx >= 0 && cx < lmap14.wid && cy - 1 >= 0 && cy - 1 < lmap14.hei && lmap14.collisions[cx + (cy - 1) * lmap14.wid] & 512 != 0;
                                        } else {
                                            var73 = true;
                                        }
                                    } else {
                                        var73 = false;
                                    }
                                } else {
                                    var73 = false;
                                }
                            } else {
                                var73 = false;
                            }
                            var718 = !var73;
                        } else {
                            var718 = true;
                        }
                    } else {
                        var718 = false;
                    }
                    if (var718) {
                        i = 0;
                        rng21 = this.rng;
                        var726 = (rng21.seed * 16807.0) % 2147483647.0;
                        rng21.seed = var726;
                        var733 = 2 + ((Std.int(var726) & 1073741823) : Int) % 2;
                        while (i < var733) {
                            i++;
                            if (randScale) {
                                rng22 = this.rng;
                                var739 = (rng22.seed * 16807.0) % 2147483647.0;
                                rng22.seed = var739;
                                s = 0.5 + ((Std.int(var739) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
                            } else {
                                s = 1.0;
                            }
                            rng23 = this.rng;
                            seed5 = rng23.seed;
                            var758 = (rng23.seed * 16807.0) % 2147483647.0;
                            rng23.seed = var758;
                            var769 = s * (((Std.int(var758) & 1073741823) : Int) % 2 * 2 - 1);
                            if (this.flipPlantsVertically) {
                                rng24 = this.rng;
                                var776 = (rng24.seed * 16807.0) % 2147483647.0;
                                rng24.seed = var776;
                                var788 = s * (((Std.int(var776) & 1073741823) : Int) % 2 * 2 - 1);
                            } else {
                                var788 = s;
                            }
                            rng25 = this.rng;
                            seed6 = rng25.seed;
                            var794 = (rng25.seed * 16807.0) % 2147483647.0;
                            rng25.seed = var794;
                            var806 = 0.1 + ((Std.int(var794) & 1073741823) : Int) % 10007 / 10007.0 * 0.4;
                            rng9 = this.rng;
                            var808 = true;
                            if (var808 == null) {
                                var808 = false;
                            }
                            seed7 = rng9.seed;
                            var815 = (rng9.seed * 16807.0) % 2147483647.0;
                            rng9.seed = var815;
                            var823 = ((Std.int(var815) & 1073741823) : Int) % 10007 / 10007.0;
                            if (cast(var808, Bool)) {
                                var831 = (rng9.seed * 16807.0) % 2147483647.0;
                                rng9.seed = var831;
                                var841 = ((Std.int(var831) & 1073741823) : Int) % 2 * 2 - 1;
                            } else {
                                var841 = 1;
                            }
                            addElem("leaf", cx, cy, var769, var788, var806, var823 * 0.4 * var841);
                        }
                    }
                }
            }
        }
    }

    public override function renderGroundSmoke(): Void {
        var start: Int;
        var xmin: Int;
        var var18: Int;
        var lmapWid: Int;
        var cx: Int;
        var xmax: Int;
        var lmap3: LevelMap;
        var var46: Int;
        var lmap2: LevelMap;
        var var61: Int;
        var var27: Bool;
        var lmap4: LevelMap;
        var var78: Int;
        var var28: Bool;
        var isValid: Bool;
        var width: Int;
        var tgSmoke2: h2d.TileGroup;
        var tile: h2d.Tile = Assets.common.getTile("smokeS", 0, 0.0, 1.0, null);
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            start = -1;
            xmin = start;
            var18 = 0;
            lmapWid = this.lmap.wid;
            while (var18 < lmapWid) {
                cx = var18;
                xmax = cx;
                xmax = cx;
                var18++;
                lmap3 = this.lmap;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    var46 = lmap3.decoGrid[cx + cy * lmap3.wid];
                } else {
                    var46 = 0;
                }
                if (var46 & 512 != 0) {
                    lmap2 = this.lmap;
                    if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var61 = lmap2.decoGrid[cx + cy * lmap2.wid];
                    } else {
                        var61 = 0;
                    }
                    var27 = var61 & 131072 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    lmap4 = this.lmap;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        var78 = lmap4.decoGrid[cx + cy * lmap4.wid];
                    } else {
                        var78 = 0;
                    }
                    var28 = var78 & 134217728 == 0;
                } else {
                    var28 = false;
                }
                isValid = var28 && cx < this.lmap.wid - 1;
                if (start < 0 && isValid) {
                    start = cx;
                } else {
                    if (start >= 0 && !isValid) {
                        width = cx - start;
                        if (width < 4) {
                            start = -1;
                        } else {
                            tgSmoke2 = this.tgSmoke;
                            tgSmoke2.content.addTransform(start * 24, (cy + 1) * 24, width * 24 / tile.width, 1.0, 0.0, tgSmoke2.curColor, tile);
                            start = -1;
                        }
                    }
                }
            }
        }
    }

    public function getOverWaterLight(): String {
        return "Water";
    }

    public override function renderWaterPools(): Void {
        var e1001B: h2d.Bitmap;
        var dh: Float;
        var x: Int;
        var y: Float;
        var bArray: Array<{ var b: h2d.Bitmap; var dx: Float; }>;
        var n: Int;
        var b: h2d.Bitmap;
        var bTile2: h2d.Tile;
        var var121: Float;
        var var123: Int;
        var var126: Int;
        var var130: Int;
        var var139: Float;
        var var142: Int;
        var var145: Int;
        var var149: Int;
        var bColor: h3d.Vector;
        var lmapBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
        var water2: Int;
        var var162: Int;
        var var201: Null<Int>;
        var bitmap: h2d.Bitmap;
        var mWidth: Int;
        var rng2: Rand;
        var var55: Null<Bool>;
        var seed2: Float;
        var var228: Float;
        var var236: Float;
        var var244: Float;
        var var254: Int;
        var rng3: Rand;
        var seed3: Float;
        var var260: Float;
        var levelFx2: Fx;
        var e: Emitter;
        var emitters2: Array<Emitter>;
        var var67: Null<Float>;
        var var71: Null<Float>;
        var t: Array<Int>;
        var levelFx3: Fx;
        var e1: Emitter;
        var emitters3: Array<Emitter>;
        var var79: Null<Float>;
        var var80: Null<Float>;
        for (p in this.waterPools) {
            for (e1001 in (cast p : Array<{ var b: h2d.Bitmap; var dx: Float; }>)) {
                e1001B = e1001.b;
                if (e1001B != null && e1001B.parent != null) {
                    e1001B.parent.removeChild(e1001B);
                }
            }
        }
        this.waterPools = [];
        var padding: Int = 5;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var waterTile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/waterSurface.png", hxd.res.Image) : hxd.res.Image).toTile();
        for (room in this.lmap.rooms) {
            for (m in room.getMarkersOfType("Water")) {
                dh = m.yr * 24.0;
                x = (room.x + m.cx) * 24;
                y = (room.y + m.cy) * 24 + dh;
                bArray = ([] : Array<{ var b: h2d.Bitmap; var dx: Float; }>);
                n = 4;
                for (i in 0...n) {
                    b = new h2d.Bitmap(waterTile.clone(), null);
                    this.level.scroller.addChildAt(b, this.waterLayer);
                    b.posChanged = true;
                    b.x = x;
                    b.posChanged = true;
                    b.y = y;
                    bTile2 = b.tile;
                    var121 = m.width * 24 + padding * 2;
                    if (var121 > 0.0) {
                        var123 = Std.int(var121 + 0.5);
                        var126 = (var123 < var121 ? var123 + 1 : var123);
                    } else {
                        if (var121 < 0.0) {
                            var130 = Std.int(var121 - 0.5);
                            var126 = (var130 < var121 ? var130 + 1 : var130);
                        } else {
                            var126 = 0;
                        }
                    }
                    var139 = m.height * 24 + padding;
                    if (var139 > 0.0) {
                        var142 = Std.int(var139 + 0.5);
                        var145 = (var142 < var139 ? var142 + 1 : var142);
                    } else {
                        if (var139 < 0.0) {
                            var149 = Std.int(var139 - 0.5);
                            var145 = (var149 < var139 ? var149 + 1 : var149);
                        } else {
                            var145 = 0;
                        }
                    }
                    bTile2.setSize(var126, var145);
                    b.set_tileWrap(true);
                    bColor = b.color;
                    lmapBiome = this.lmap.biome;
                    water2 = lmapBiome.water;
                    var162 = Std.int(255.0) << 24 | lmapBiome.water;
                    bColor.x = (var162 >> 16 & 255) / 255.0;
                    bColor.y = (var162 >> 8 & 255) / 255.0;
                    bColor.z = (var162 & 255) / 255.0;
                    bColor.w = (var162 >>> 24) / 255.0;
                    b.alpha = 0.6;
                    bArray.push({ b: b, dx: i * 24 });
                }
                this.waterPools.push(bArray);
                if (this.lmap.biome.waterLight == null) {
                    var201 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
                } else {
                    var201 = this.lmap.biome.waterLight;
                }
                bitmap = new h2d.Bitmap(h2d.Tile.fromColor(cast(var201, Int), null, null, null, null), null);
                this.level.scroller.addChildAt(bitmap, this.waterLayer);
                bitmap.posChanged = true;
                bitmap.x = x;
                bitmap.posChanged = true;
                bitmap.y = y;
                bitmap.alpha = 0.1;
                bitmap.posChanged = true;
                bitmap.scaleX = m.width * 24;
                mWidth = m.width;
                for (i in 0...mWidth) {
                    rng2 = this.rng;
                    var55 = true;
                    if (var55 == null) {
                        var55 = false;
                    }
                    seed2 = rng2.seed;
                    var228 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var228;
                    var236 = ((Std.int(var228) & 1073741823) : Int) % 10007 / 10007.0;
                    if (cast(var55, Bool)) {
                        var244 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var244;
                        var254 = ((Std.int(var244) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var254 = 1;
                    }
                    rng3 = this.rng;
                    seed3 = rng3.seed;
                    var260 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var260;
                    super.addDecoLight(x + var236 * 10.0 * var254 + (i + 0.5) * 24.0, y - ((Std.int(var260) & 1073741823) : Int) % 10007 / 10007.0 * 2.0 * 24.0, this.getOverWaterLight());
                }
                levelFx2 = this.level.fx;
                e = new Emitter("waterTexture", 60);
                if (null != null) {
                    e.x = cast(null, Float);
                }
                if (null != null) {
                    e.y = cast(null, Float);
                }
                if (null != null) {
                    e.tickS = cast(null, Float);
                }
                e.padding = 100;
                emitters2 = cast levelFx2.emitters;
                levelFx2.emitters.push(e);
                e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx2.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                var67 = (m.width * 24 : Float);
                var71 = m.height * 24 - dh;
                e.x = x;
                e.y = y;
                if (var67 != null) {
                    e.wid = cast(var67, Float);
                }
                if (var71 != null) {
                    e.hei = cast(var71, Float);
                }
                if (var71 == null && var67 != null) {
                    e.hei = cast(var67, Float);
                }
                e.tickS = 0.03;
                e.onActivate = () -> {
        bitmap.set_visible(true);
        var var3: Int = 0;
        while (true) {
            var length2: Int = bArray.length;
            if (var3 >= length2) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[var3];
            var3++;
            e.b.set_visible(true);
        }
        return;
    };
                e.onDeactivate = () -> {
        bitmap.set_visible(false);
        var var3: Int = 0;
        while (true) {
            var length2: Int = bArray.length;
            if (var3 >= length2) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[var3];
            var3++;
            e.b.set_visible(false);
        }
        return;
    };
                t = [0];
                e.onUpdate = () -> {
        var i: Int = 0;
        var var3: Int = 0;
        while (true) {
            var length2: Int = bArray.length;
            if (var3 >= length2) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[var3];
            var3++;
            var bTile: h2d.Tile = e.b.tile;
            var var23: Float = e.dx + i * 30;
            var var33: Float = Math.cos(t[0] * 0.02 + i);
            var var37: Int = Std.int(var23 + var33 * 4.0);
            var var50: Float = Math.cos(i * 1.5 + t[0] * 0.06);
            bTile.setPosition(var37, Std.int(4.0 + var50 * 4.0));
            e.dx -= 0.15;
            i++;
        }
        var var58: Array<Int> = t;
        var58[0]++;
        return;
    };
                levelFx3 = this.level.fx;
                e1 = new Emitter("waterPool", 60);
                if (null != null) {
                    e1.x = cast(null, Float);
                }
                if (null != null) {
                    e1.y = cast(null, Float);
                }
                if (null != null) {
                    e1.tickS = cast(null, Float);
                }
                e1.padding = 100;
                emitters3 = cast levelFx3.emitters;
                levelFx3.emitters.push(e1);
                e1.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx3.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding2: Int = e1.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e1.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e1.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                var79 = (m.width * 24 : Float);
                var80 = m.height * 24 - dh;
                e1.x = x;
                e1.y = y;
                if (var79 != null) {
                    e1.wid = cast(var79, Float);
                }
                if (var80 != null) {
                    e1.hei = cast(var80, Float);
                }
                if (var80 == null && var79 != null) {
                    e1.hei = cast(var79, Float);
                }
                e1.tickS = 0.5;
                e1.onUpdate = () -> {
        var var15: Int;
        var var98: Int;
        this.level.fx.waterPoolDisp(e1.x + rnd(6.0, e1.wid - 6.0), e1.y + rnd(3.0, e1.hei - 6.0));
        this.level.fx.waterPoolDisp(e1.x + rnd(6.0, e1.wid - 6.0), e1.y + rnd(3.0, e1.hei - 6.0));
        this.level.fx.waterDirt(e1.x + rnd(2.0, e1.wid - 2.0), e1.y + rnd(3.0, e1.hei), e1.y + 3.0);
        var i: Int = 0;
        var var90: Float = 0.3 * e1.wid / 24.0;
        if (var90 > 0.0) {
            var var14: Int = Std.int(var90 + 0.5);
            var15 = (var14 < var90 ? var14 + 1 : var14);
        } else {
            if (var90 < 0.0) {
                var98 = Std.int(var90 - 0.5);
                var15 = (var98 < var90 ? var98 + 1 : var98);
            } else {
                var15 = 0;
            }
        }
        while (i < var15) {
            i++;
            var var103: BiomeDisp = this;
            var level2: pr.Level = var103.level;
            var levelFx: Fx = var103.level.fx;
            var x2: Float = e1.x;
            var var108: ((Float, Float, ?Null<Bool>) -> Float) = rnd;
            var var110: Emitter = e1;
            var wid2: Float = var110.wid;
            var var115: Float = var108(14.0, var110.wid - 14.0);
            var bTile2: Float = x2 + var115;
            var y2: Float = e1.y;
            var var119: ((Float, Float, ?Null<Bool>) -> Float) = rnd;
            var var18: Bool = true;
            var var122: hl.Ref<Bool> = new hl.Ref(var18);
            levelFx.waterPoolSurface(bTile2, y2 + var119(0.0, 1.0, var18));
        }
        return;
    };
            }
        }
    }

    public function getForcedWallTrWidth(): Int {
        return -1;
    }

    public function listWallTransitions(): Array<DecoTransition> {
        var innerSel: Selector = new Selector(8, 262152, Compare.Equal, null, null);
        var outerSel: Selector = new Selector(0, 72, Compare.Equal, null, null);
        var borderSel: Selector = new Selector(0, 2112, Compare.NotEqual, null, null);
        var upInnerSel: Selector = new Selector(8, 262280, Compare.Equal, null, null);
        var upOuterSel: Selector = new Selector(0, 72, Compare.Equal, null, null);
        return this.lmap.listWallTransitions(innerSel, outerSel, borderSel, upInnerSel, upOuterSel);
    }

    public function getSlicingForWallTransition(trSize: Int, tname: String, pool: Array<Int>): Array<Int> {
        var size: Int;
        var poolAvailability: Array<Null<Bool>> = [];
        var size: Int = 0;
        for (size_it in pool) {
            size = size_it;
            poolAvailability.push(this.groupBackWalls.exists('$tname$size', 0, !(Main.ME != null && Main.ME.options.noBlood == false)));
        }
        var prevSize: Int = trSize;
        var slicing: Array<Int> = ([] : Array<Int>);
        while (trSize > 0) {
            var poolLength: Int = pool.length;
            for (i in 0...poolLength) {
                if (!poolAvailability[i]) {
                    continue;
                }
                size = pool[i];
                if (trSize >= size) {
                    trSize -= size;
                    slicing.push(size);
                    break;
                }
            }
            if (prevSize == trSize) {
                return ([] : Array<Int>);
            }
        }
        return slicing;
    }

    public function renderHorizontalWallTransition(t: DecoTransition, left: Bool): Void {
        var wid: Int;
        var tx: Int;
        var var110: String;
        var var38: Int;
        var lmap2: LevelMap;
        var wid2: Int;
        var var40: Int;
        var decoGrid2: Array<Int>;
        var tname: String = "wallTr";
        var forcedWidth: Int = this.getForcedWallTrWidth();
        if (forcedWidth > 0) {
            wid = forcedWidth;
        } else {
            wid = t.xmax - t.xmin;
        }
        var hei: Int = t.ymax - t.ymin;
        var heights: Array<Int> = ([] : Array<Int>);
        if (wid >= 3) {
            heights = this.getSlicingForWallTransition(hei, '${tname}Big${(left ? "Left" : "")}', this.wallHorizontalTrHeightPool);
            if (heights.length > 0) {
                tname = tname + "Big";
                wid = 3;
            }
        }
        if (heights.length == 0 && wid >= 2) {
            heights = this.getSlicingForWallTransition(hei, '${tname}Medium${(left ? "Left" : "")}', this.wallHorizontalTrHeightPool);
            if (heights.length > 0) {
                tname = tname + "Medium";
                wid = 2;
            }
        }
        if (heights.length == 0) {
            heights = this.getSlicingForWallTransition(hei, '${tname}Small${(left ? "Left" : "")}', this.wallHorizontalTrHeightPool);
            if (heights.length > 0) {
                tname = tname + "Small";
                wid = 1;
            }
        }
        if (heights.length == 0) {
            tool.log.LogUtils.logDebug("Could not slice wall transition " + Std.string(t) + " with current height pool", cast { fileName: "src/level/BiomeDisp.hx", lineNumber: 1025, className: "level.BiomeDisp", methodName: "renderHorizontalWallTransition" });
            return;
        }
        Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
        var cx: Int = t.xmin;
        var cy: Int = t.ymin;
        var ty: Int = cy;
        if (left) {
            tname = tname + "Left";
            cx = t.xmax - wid;
            tx = cx;
        } else {
            tx = cx - 1;
        }
        while (heights.length > 0) {
            var h: Null<Int> = heights.pop();
            var groupBackWalls2: StaticGeometryGroup = this.groupBackWalls;
            var var109: String = "" + tname;
            if (h == null) {
                var110 = null;
            } else {
                var110 = Std.string(h);
            }
            super.addTile(groupBackWalls2, var109 + var110, tx, ty, null, null, null, null, null, null, null, null, null, null);
            ty += cast(h, Int);
        }
        var var116: Int = cy + hei;
        for (ty in cy...var116) {
            var38 = cx + wid;
            for (tx in cx...var38) {
                lmap2 = this.lmap;
                wid2 = lmap2.wid;
                var40 = tx + ty * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                decoGrid2[var40] = decoGrid2[var40] | 16;
            }
        }
    }

    public function renderVerticalWallTransition(t: DecoTransition, down: Bool): Void {
        var ty: Int;
        var var19: String;
        var var31: Int;
        var lmap2: LevelMap;
        var wid2: Int;
        var var33: Int;
        var decoGrid2: Array<Int>;
        var tname: String = "wallTrVert" + (down ? "Down" : "");
        var wid: Int = t.xmax - t.xmin;
        var hei: Int = 1;
        var cx: Int = t.xmin;
        var cy: Int = t.ymin;
        var tx: Int = cx;
        if (down) {
            ty = cy - 1;
        } else {
            cy = t.ymax - hei;
            ty = cy;
        }
        var widths: Array<Int> = this.getSlicingForWallTransition(wid, tname, this.wallVerticalTrWidthPool);
        while (widths.length > 0) {
            var w: Null<Int> = widths.pop();
            var groupBackWalls2: StaticGeometryGroup = this.groupBackWalls;
            var var44: String = "" + tname;
            if (w == null) {
                var19 = null;
            } else {
                var19 = Std.string(w);
            }
            super.addTile(groupBackWalls2, var44 + var19, tx, ty, null, null, null, null, null, null, null, null, null, null);
            tx += cast(w, Int);
        }
        var var50: Int = cy + hei;
        for (ty in cy...var50) {
            var31 = cx + wid;
            for (tx in cx...var31) {
                lmap2 = this.lmap;
                wid2 = lmap2.wid;
                var33 = tx + ty * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                decoGrid2[var33] = decoGrid2[var33] | 16;
            }
        }
    }

    public override function renderWallTransitions(): Void {
        var var4: Int;
        var transitions: Array<DecoTransition> = cast this.listWallTransitions();
        for (t in transitions) {
            var4 = Type.enumIndex(t.dir);
            switch (var4) {
                case 0:
                    this.renderVerticalWallTransition(t, false);
                case 1:
                    this.renderVerticalWallTransition(t, true);
                case 2:
                    this.renderHorizontalWallTransition(t, true);
                case 3:
                    this.renderHorizontalWallTransition(t, false);
            }
        }
    }

    public override function addCliffLights(): Void {
        var lmapHei: Int;
        var lmap2: LevelMap;
        var var27: Int;
        var l: PointLight;
        var lmapWid: Int = this.lmap.wid;
        for (cx in 0...lmapWid) {
            lmapHei = this.lmap.hei;
            for (cy in 0...lmapHei) {
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    var27 = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    var27 = 0;
                }
                if (var27 & 1024 != 0) {
                    l = super.addDecoLight(cx * 24, (cy + 1.5) * 24.0, this.getHighlightColor());
                    l.visibilityGroup = 0;
                }
            }
        }
    }

    public function addFloorStamps(name: String, scale: Null<Float>, ratio: Null<Float>): Void {
        var rng2: Rand;
        var var68: Float;
        var rmap: RandMap;
        var th: Float;
        var start: Int;
        var var89: Int;
        var v: Float;
        var var96: Int;
        var var114: Int;
        var rects: Array<Rectangle>;
        var var46: ((Dynamic, Dynamic) -> Int);
        var rectsLength: Int;
        if (scale == null) {
            0.11;
        }
        if (ratio == null) {
            ratio = this.lmap.biome.floorStamps;
        }
        var excl: Int = (this.useStonePlatform ? 269484224 : 268435648);
        var colSelector: Selector = new Selector(64, excl, Compare.Equal, null, null);
        var ncolSelector: Selector = new Selector(0, 1073742144, Compare.Equal, null, null);
        var segs: Array<Segment> = this.lmap.parser.getTransitionSegments(0, colSelector, ncolSelector);
        if (cast(ratio, Float) < 1.0) {
            var newSegs: Array<Segment> = new Array();
            for (s in segs) {
                if (s.b.x - s.a.x == 1) {
                    rng2 = this.rng;
                    var68 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var68;
                    if (cast(ratio, Float) >= ((Std.int(var68) & 1073741823) : Int) % 10007 / 10007.0) {
                        newSegs.push(s);
                    }
                } else {
                    rmap = new RandMap(s.b.x - s.a.x, BiomeDisp.NOISE_FREQS, BiomeDisp.NOISE_WEIGHTS, this.rng.rand);
                    th = rmap.getDensityThreshold(cast(ratio, Float));
                    start = -1;
                    var89 = s.b.x - s.a.x;
                    for (i in 0...var89) {
                        v = rmap.data[i];
                        if (start < 0 && v >= th) {
                            start = i;
                        }
                        if (start >= 0 && v < th) {
                            var96 = s.a.x + i;
                            newSegs.push(new Segment(new Vertex(s.a.x + start, s.a.y, 0), new Vertex(var96, s.a.y, 0)));
                        }
                        if (v < th) {
                            start = -1;
                        }
                    }
                    if (start >= 0) {
                        var114 = s.a.x + (s.b.x - s.a.x);
                        newSegs.push(new Segment(new Vertex(s.a.x + start, s.a.y, 0), new Vertex(var114, s.a.y, 0)));
                    }
                }
            }
            segs = newSegs;
        }
        for (s in segs) {
            rects = this.lmap.parser.scanRectangles(s, 2, colSelector, null);
            if (((a, b) -> a.x - b.x) == null) {
                var46 = null;
            } else {
                var46 = (a, b) -> a.x - b.x;
            }
            rects.sort(var46);
            rectsLength = rects.length;
            for (i in 0...rectsLength) {
                this._addFloorStamps(rects[i], i == 0, i == rects.length - 1);
            }
        }
    }

    public function _addFloorStamps(r: Rectangle, first: Bool, last: Bool): Void {
        var deck: SizedTileDeck;
        var bestHei: Int;
        var floorStampDecksLR2: Array<SizedTileDeck>;
        var length2: Int;
        var d: SizedTileDeck;
        var phwid: Int;
        var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
        var setFlags: Int = 16777216;
        var pwid: Int = r.wid * 24;
        var phei: Int = r.hei * 24 + this.floorStampOffset;
        var px: Int = r.x * 24;
        var py: Int = r.y * 24 - this.floorStampOffset;
        if (first && last) {
            if (this.floorStampDecksLR.length > 0) {
                deck = null;
                bestHei = 0;
                floorStampDecksLR2 = cast this.floorStampDecksLR;
                length2 = floorStampDecksLR2.length;
                for (var15 in 0...length2) {
                    d = floorStampDecksLR2[var15];
                    if (d.wid == pwid && phei >= d.hei && d.hei >= bestHei) {
                        deck = d;
                        bestHei = d.hei;
                    }
                }
                if (deck != null) {
                    super.addPixelTile(this.groupFrontWallProps, deck.pop(), px, py, setFlags, null, null, null, null, null);
                    return;
                }
            }
            if (r.wid >= 2) {
                phwid = Std.int(r.wid * 0.5 * 24.0);
                if (this.floorStampDecksL.length > 0) {
                    t = (this.floorStampDecksL : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupFrontWallProps, t.tile, px, py, setFlags, null, null, null, null, null);
                        pwid -= t.wid;
                        px += t.wid;
                    }
                }
                if (this.floorStampDecksR.length > 0) {
                    t = (this.floorStampDecksR : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupFrontWallProps, t.tile, px + pwid - t.wid, py, setFlags, null, null, null, null, null);
                        pwid -= t.wid;
                    }
                }
            }
        } else {
            if (first && this.floorStampDecksL.length > 0) {
                t = (this.floorStampDecksL : SizedTileDecks).getBestFit(pwid, phei);
                if (t != null) {
                    super.addPixelTile(this.groupFrontWallProps, t.tile, px, py, setFlags, null, null, null, null, null);
                    pwid -= t.wid;
                    px += t.wid;
                }
            }
            if (last && this.floorStampDecksR.length > 0) {
                t = (this.floorStampDecksR : SizedTileDecks).getBestFit(pwid, phei);
                if (t != null) {
                    super.addPixelTile(this.groupFrontWallProps, t.tile, px + pwid - t.wid, py, setFlags, null, null, null, null, null);
                    pwid -= t.wid;
                }
            }
        }
        while (pwid > 0) {
            t = (this.floorStampDecks : SizedTileDecks).getBestFit(pwid, phei);
            if (t == null) {
                break;
            }
            var var137: Float = px;
            super.addPixelTile(this.groupFrontWallProps, t.tile, var137, py, setFlags, null, null, null, null, null);
            pwid -= t.wid;
            px += t.wid;
        }
    }

    public function addCeilingStamps(name: String, scale: Null<Float> = 0.15, ratio: Null<Float>): Void {
        var cx: Int;
        var w: Int;
        var lmap3: LevelMap;
        var var64: Int;
        var lmap2: LevelMap;
        var var68: Int;
        var var78: Int;
        var var32: Bool;
        var lmap4: LevelMap;
        var wid2: Int;
        var var91: Int;
        var decoGrid2: Array<Int>;
        var t: h2d.Tile;
        var tw: Int;
        var rng2: Rand;
        var var139: Float;
        var creq: Int = 4194304;
        var cexcl: Int = 256;
        var req: Int = 64;
        var excl: Int = 303054976;
        if (ratio == null) {
            ratio = 0.5;
        }
        var perlin: hxd.Perlin = new hxd.Perlin();
        var threshold: Float = 1.0 - cast(ratio, Float);
        if (threshold >= 1.0) {
            return;
        }
        var usePerlin: Bool = threshold > 0.0;
        var mask: Int = req | excl;
        var cmask: Int = creq | cexcl;
        var var55: Int = this.lmap.hei - 1;
        for (cy in 0...var55) {
            cx = 0;
            while (cx < this.lmap.wid) {
                w = 0;
                while (true) {
                    lmap3 = this.lmap;
                    if (cx + w >= 0 && cx + w < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        var64 = lmap3.decoGrid[cx + w + cy * lmap3.wid];
                    } else {
                        var64 = 0;
                    }
                    if (var64 & mask == req) {
                        lmap2 = this.lmap;
                        var68 = cx + w;
                        if (var68 >= 0 && var68 < lmap2.wid && cy + 1 >= 0 && cy + 1 < lmap2.hei) {
                            var78 = lmap2.decoGrid[var68 + (cy + 1) * lmap2.wid];
                        } else {
                            var78 = 0;
                        }
                        var32 = var78 & cmask == creq;
                    } else {
                        var32 = false;
                    }
                    if (var32 && (!usePerlin || (perlin.perlin(this.level.map.seed, (cx + w) * cast(scale, Float), cy * cast(scale, Float), 4) + 1.0) * 0.5 >= threshold)) {
                        lmap4 = this.lmap;
                        wid2 = lmap4.wid;
                        var91 = cx + w + cy * lmap4.wid;
                        decoGrid2 = lmap4.decoGrid;
                        decoGrid2[var91] = decoGrid2[var91] | 33554432;
                        w++;
                        if (cx + w < this.lmap.wid && w < 5) {
                            continue;
                        }
                        break;
                    }
                    break;
                }
                if (w == 0) {
                    cx++;
                } else {
                    while (w >= 2) {
                        if (w >= 5) {
                            t = this.level.slib.getTileRandom(name + "Big", 0.0, 0.0, this.rng.random, null);
                            tw = 5;
                        } else {
                            if (w >= 3) {
                                t = this.level.slib.getTileRandom(name + "Medium", 0.0, 0.0, this.rng.random, null);
                                tw = 3;
                            } else {
                                t = this.level.slib.getTileRandom(name + "Small", 0.0, 0.0, this.rng.random, null);
                                tw = 2;
                            }
                        }
                        rng2 = this.rng;
                        var139 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var139;
                        if (((Std.int(var139) & 1073741823) : Int) % 2 == 0) {
                            t.flipX();
                            t.dx = -Std.int(0.0 * t.width);
                            t.dy = -Std.int(0.0 * t.height);
                        }
                        this.addCeilingStampTile(cx, cy, t);
                        cx += tw;
                        w -= tw;
                    }
                }
            }
        }
    }

    public function addCeilingStampTile(cx: Int, cy: Int, t: h2d.Tile): Void {
        this.groupFrontWallProps.add(cx * 24, cy * 24, t);
    }

    public function getOverStructureRects(marker: String, yOffset: Int): Array<Pkg_level_BiomeDisp_MarkerRect> {
        var var13: FrameData;
        var r: Room;
        var cy: Int;
        var xmin: Int;
        var xmax: Int;
        var ymin: Int;
        var ymax: Int;
        var cx: Int;
        var lmap3: LevelMap;
        var var69: Int;
        var lmap2: LevelMap;
        var var84: Int;
        var var39: Bool;
        var startX: Int;
        var lmap4: LevelMap;
        var var101: Int;
        var lmap5: LevelMap;
        var var118: Int;
        var var125: Bool;
        var rect: Pkg_level_BiomeDisp_MarkerRect;
        var valid: Bool;
        var rectXmax: Int;
        var cRoom: Room;
        var rectYmax: Int;
        var get2: LibGroup = this.level.slib.groups.get("roofLeft");
        if (get2 == null) {
            var13 = null;
        } else {
            var13 = get2.frames[0];
        }
        var thei: Int = Std.int(var13.realHei / 24.0);
        var rects: Array<Pkg_level_BiomeDisp_MarkerRect> = ([] : Array<Pkg_level_BiomeDisp_MarkerRect>);
        var r: Room = null;
        for (r_it in this.level.map.rooms) {
            r = r_it;
            for (m in r.getMarkersOfType(marker)) {
                cy = r.y + m.cy + yOffset;
                xmin = r.x + m.cx;
                xmax = r.x + m.cx + m.width;
                ymin = cy - (thei - 1);
                ymax = cy + 1;
                cx = xmin;
                while (cx < xmax) {
                    while (true) {
                        lmap3 = this.lmap;
                        if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            var69 = lmap3.decoGrid[cx + cy * lmap3.wid];
                        } else {
                            var69 = 0;
                        }
                        if (var69 & 64 == 0) {
                            lmap2 = this.lmap;
                            if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                                var84 = lmap2.decoGrid[cx + cy * lmap2.wid];
                            } else {
                                var84 = 0;
                            }
                            var39 = var84 & 8 == 0;
                        } else {
                            var39 = false;
                        }
                        if (var39 || cx >= xmax) {
                            break;
                        }
                        cx++;
                    }
                    startX = cx;
                    cx++;
                    while (true) {
                        lmap4 = this.lmap;
                        if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                            var101 = lmap4.decoGrid[cx + cy * lmap4.wid];
                        } else {
                            var101 = 0;
                        }
                        if (var101 & 64 == 0) {
                            lmap5 = this.lmap;
                            if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                                var118 = lmap5.decoGrid[cx + cy * lmap5.wid];
                            } else {
                                var118 = 0;
                            }
                            var125 = var118 & 8 == 0;
                        } else {
                            var125 = false;
                        }
                        if (!var125 || cx >= xmax) {
                            break;
                        }
                        cx++;
                    }
                    if (startX < xmax) {
                        rect = new Pkg_level_BiomeDisp_MarkerRect();
                        rect.cy = cy;
                        rect.xmin = startX;
                        rect.xmax = cx;
                        rect.ymin = ymin;
                        rect.ymax = ymax;
                        rects.push(rect);
                    }
                }
            }
        }
        var checkedRects: Array<Pkg_level_BiomeDisp_MarkerRect> = ([] : Array<Pkg_level_BiomeDisp_MarkerRect>);
        for (rect in rects) {
            valid = true;
            rectXmax = rect.xmax;
            for (cx in rect.xmin...rectXmax) {
                cRoom = this.lmap.getRoomAt(cx, rect.ymax - 1);
                rectYmax = rect.ymax;
                for (cy in rect.ymin...rectYmax) {
                    r = this.lmap.getRoomAt(cx, cy);
                    if (r != null && r != cRoom) {
                        valid = false;
                        break;
                    }
                }
                if (!valid) {
                    break;
                }
            }
            if (valid) {
                checkedRects.push(rect);
            }
        }
        return checkedRects;
    }

    public function mergeOverStructureRects(rects: Array<Pkg_level_BiomeDisp_MarkerRect>): Array<Pkg_level_BiomeDisp_MarkerRect> {
        var var5: ((Dynamic, Dynamic) -> Int);
        var next: Pkg_level_BiomeDisp_MarkerRect;
        if (__anon_31593 == null) {
            var5 = null;
        } else {
            var5 = __anon_31593;
        }
        rects.sort(var5);
        var i: Int = 0;
        var mergedRects: Array<Pkg_level_BiomeDisp_MarkerRect> = ([] : Array<Pkg_level_BiomeDisp_MarkerRect>);
        while (i < rects.length) {
            var var14: Int = i;
            i++;
            var r: Pkg_level_BiomeDisp_MarkerRect = rects[var14];
            mergedRects.push(r);
            while (i < rects.length) {
                next = rects[i];
                if (next.cy != r.cy || next.xmin < r.xmin || r.xmax < next.xmin) {
                    break;
                }
                if (r.xmax < next.xmax) {
                    r.xmax = next.xmax;
                }
                i++;
            }
        }
        return mergedRects;
    }

    public function renderOverStructure(rects: Array<Pkg_level_BiomeDisp_MarkerRect>): Void {
        var var12: FrameData;
        var cy: Int;
        var xmin: Int;
        var xmax: Int;
        var ymin: Int;
        var ymax: Int;
        var wid: Int;
        var visibleYMin: Int;
        var hasLeftWall: Bool;
        var lmap2: LevelMap;
        var hasRightWall: Bool;
        var lmap3: LevelMap;
        var var38: Bool;
        var cx: Int;
        var straightWid: Int;
        var get3: LibGroup;
        var var236: FrameData;
        var bigWid: Int;
        var get4: LibGroup;
        var var250: FrameData;
        var smallWid: Int;
        var get2: LibGroup = this.level.slib.groups.get("roofLeft");
        if (get2 == null) {
            var12 = null;
        } else {
            var12 = get2.frames[0];
        }
        var thei: Int = Math.ceil(var12.hei / 24.0);
        for (r in rects) {
            cy = r.cy;
            xmin = r.xmin;
            xmax = r.xmax;
            ymin = r.ymin;
            ymax = r.ymax;
            wid = r.xmax - r.xmin;
            visibleYMin = ymax - thei;
            hasLeftWall = true;
            for (ty in visibleYMin...ymax) {
                lmap2 = this.lmap;
                if (!(xmin - 1 < 0 || xmin - 1 >= lmap2.wid || ty < 0 || ty >= lmap2.hei || lmap2.collisions[xmin - 1 + ty * lmap2.wid] & 1 != 0)) {
                    hasLeftWall = false;
                    break;
                }
            }
            hasRightWall = true;
            for (ty in visibleYMin...ymax) {
                lmap3 = this.lmap;
                if (xmax >= 0 && xmax < lmap3.wid && ty >= 0 && ty < lmap3.hei) {
                    var38 = lmap3.collisions[xmax + ty * lmap3.wid] & 1 != 0;
                } else {
                    var38 = true;
                }
                if (!var38) {
                    hasRightWall = false;
                    break;
                }
            }
            if (hasLeftWall) {
                super.addTile(this.groupBackWalls, "roofSmall", xmin - 1, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
            } else {
                super.addTile(this.groupBackWalls, "roofLeft", xmin + 1, cy, 1.0, 1.0, 1.0, 1.0, 536870912, null, null, null, null, null);
                wid -= 2;
                xmin += 2;
            }
            if (hasRightWall) {
                super.addTile(this.groupBackWalls, "roofSmall", xmax, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
            } else {
                super.addTile(this.groupBackWalls, "roofRight", xmax - 2, cy, 0.0, 1.0, 0.0, 1.0, 536870912, null, null, null, null, null);
                wid -= 2;
            }
            cx = xmin;
            straightWid = wid;
            while (wid > 0) {
                if (wid >= 3) {
                    super.addTile(this.groupBackWalls, "roofBig", cx, cy, 0.0, 1.0, 0.0, 1.0, 536870912, null, null, null, null, null);
                    wid -= 3;
                    cx += 3;
                } else {
                    if (wid >= 2) {
                        super.addTile(this.groupBackWalls, "roofMedium", cx, cy, 0.0, 1.0, 0.0, 1.0, 536870912, null, null, null, null, null);
                        wid -= 2;
                        cx += 2;
                    } else {
                        super.addTile(this.groupBackWalls, "roofSmall", cx, cy, 0.0, 1.0, 0.0, 1.0, 536870912, null, null, null, null, null);
                        wid--;
                        cx++;
                    }
                }
            }
            if (this.lmap.biome.id == "Astrolab") {
                get3 = this.level.slib.groups.get("domeRoof");
                if (get3 == null) {
                    var236 = null;
                } else {
                    var236 = get3.frames[0];
                }
                bigWid = Math.ceil(var236.wid / 24.0);
                get4 = this.level.slib.groups.get("domeRoofSmall");
                if (get4 == null) {
                    var250 = null;
                } else {
                    var250 = get4.frames[0];
                }
                smallWid = Math.ceil(var250.wid / 24.0);
                cx = xmin + (straightWid >> 1);
                if (straightWid >= bigWid) {
                    super.addTile(this.groupBackWalls, "domeRoof", cx, cy, 0.5, 1.0, 0.5, 1.0, null, 72, null, null, null, null);
                } else {
                    if (straightWid >= smallWid) {
                        super.addTile(this.groupBackWalls, "domeRoofSmall", cx, cy, 0.5, 1.0, 0.5, 1.0, null, 72, null, null, null, null);
                    }
                }
            }
        }
    }

    public override function renderRoofs(): Void {
        var var31: Bool;
        super.renderRoofs();
        var levelSlib: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("roofLeft") && (levelSlib.groups.get("roofLeft") : LibGroup).frames.length > 0) {
            var levelSlib2: SpriteLib = this.level.slib;
            var31 = !(0 >= 0 && levelSlib2.groups.exists("roofRight") && (levelSlib2.groups.get("roofRight") : LibGroup).frames.length > 0);
        } else {
            var31 = true;
        }
        if (var31) {
            return;
        }
        var rects: Array<Pkg_level_BiomeDisp_MarkerRect> = this.getOverStructureRects("OverStructure", 0);
        rects = cast rects.concat(this.getOverStructureRects("OverStructure2", -1));
        rects = this.mergeOverStructureRects(rects);
        this.renderOverStructure(rects);
    }

    public override function renderStructures(): Void {
        var rng2: Rand;
        var var76: Int;
        var seed2: Float;
        var var78: Float;
        var cx: Int;
        var cy: Int;
        var hei: Int;
        var lmap3: LevelMap;
        var var91: Int;
        var var103: Bool;
        var lmap2: LevelMap;
        var var105: Int;
        var var35: Bool;
        var lmap4: LevelMap;
        var var123: Int;
        var var38: Bool;
        var lmap5: LevelMap;
        var var143: Int;
        var var39: Bool;
        var var40: Null<Int>;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var47: Bool;
        var var215: Bool;
        var remainingHei: Int;
        var levelSlib2: SpriteLib;
        var t: h2d.Tile;
        var tHeight: Int;
        var var55: Float;
        var th: Int;
        var tHeight2: Int;
        var var58: Float;
        super.renderStructures();
        var levelSlib: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("woodenBeam") && (levelSlib.groups.get("woodenBeam") : LibGroup).frames.length > 0) {
            for (r in this.level.map.rooms) {
                for (m in r.getMarkersOfType("UnderStructure")) {
                    rng2 = this.rng;
                    var76 = m.width - 4;
                    seed2 = rng2.seed;
                    var78 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var78;
                    cx = r.x + m.cx + ((Std.int(var78) & 1073741823) : Int) % ((var76 + 1) : Int);
                    cy = r.y + m.cy - 1;
                    hei = 1;
                    while (true) {
                        lmap3 = this.lmap;
                        var91 = cy + hei;
                        if (cx >= 0 && cx < lmap3.wid && cy + hei >= 0 && cy + hei < lmap3.hei) {
                            var103 = lmap3.collisions[cx + var91 * lmap3.wid] & 1 != 0;
                        } else {
                            var103 = true;
                        }
                        if (var103) {
                            lmap2 = this.lmap;
                            var105 = cx + 1;
                            var35 = var105 < 0 || var105 >= lmap2.wid || cy + hei < 0 || cy + hei >= lmap2.hei || lmap2.collisions[var105 + (cy + hei) * lmap2.wid] & 1 != 0;
                        } else {
                            var35 = false;
                        }
                        if (var35) {
                            lmap4 = this.lmap;
                            var123 = cx + 2;
                            var38 = var123 < 0 || var123 >= lmap4.wid || cy + hei < 0 || cy + hei >= lmap4.hei || lmap4.collisions[var123 + (cy + hei) * lmap4.wid] & 1 != 0;
                        } else {
                            var38 = false;
                        }
                        if (var38) {
                            lmap5 = this.lmap;
                            var143 = cx + 3;
                            var39 = var143 < 0 || var143 >= lmap5.wid || cy + hei < 0 || cy + hei >= lmap5.hei || lmap5.collisions[var143 + (cy + hei) * lmap5.wid] & 1 != 0;
                        } else {
                            var39 = false;
                        }
                        if (!var39) {
                            var40 = 0;
                            infosFlagsProps = this.lmap.infos.flagsProps;
                            if (var40 != null) {
                                var47 = infosFlagsProps.genFlags & 1 << cast(var40, Int) != 0;
                            } else {
                                if (null != null) {
                                    var47 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        var47 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        if (null != null) {
                                            var47 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                        } else {
                                            var47 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                        }
                                    }
                                }
                            }
                            var215 = !var47 || !this.lmap.hasMarker("BgWall", cx, cy + hei) || !this.lmap.hasMarker("BgWall", cx + 1, cy + hei) || !this.lmap.hasMarker("BgWall", cx + 2, cy + hei) || !this.lmap.hasMarker("BgWall", cx + 3, cy + hei);
                        } else {
                            var215 = false;
                        }
                        if (!var215) {
                            break;
                        }
                        hei++;
                    }
                    remainingHei = hei;
                    levelSlib2 = this.level.slib;
                    if (0 >= 0 && levelSlib2.groups.exists("woodenBeamTop") && (levelSlib2.groups.get("woodenBeamTop") : LibGroup).frames.length > 0) {
                        t = this.level.slib.getTileRandom("woodenBeamTop", 0.0, 0.0, this.rng.random, null);
                        tHeight = t.height;
                        var55 = t.height;
                        var55 /= 24.0;
                        th = Std.int(var55);
                        if (hei >= th) {
                            this.groupBackWalls.add(cx * 24, cy * 24, t);
                            cy += th;
                            remainingHei = hei - th;
                        }
                    }
                    while (remainingHei > 0) {
                        t = this.level.slib.getTileRandom("woodenBeam", 0.0, 0.0, this.rng.random, null);
                        tHeight2 = t.height;
                        var58 = t.height;
                        var58 /= 24.0;
                        th = Std.int(var58);
                        if (remainingHei < th) {
                            break;
                        }
                        this.groupBackWalls.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                    while (remainingHei > 0) {
                        t = this.level.slib.getTileRandom("woodenBeamBot", 0.0, 0.0, this.rng.random, null);
                        th = Std.int(t.height / 24.0);
                        if (remainingHei < th) {
                            break;
                        }
                        this.groupBackWalls.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                }
            }
        }
    }

    public function addLightFX(group: String): HSpriteBE {
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var light_: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, group, 0);
        var light_Pivot: SpritePivot = light_.pivot;
        light_Pivot.centerFactorX = 0.0;
        light_Pivot.centerFactorY = 0.0;
        light_Pivot.usingFactor = true;
        light_Pivot.isUndefined = false;
        light_.updateTile();
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.play(group, 99999, null);
        this.lightFX.push(light_);
        return light_;
    }

    public function addTorch(px: Float, py: Float, back: h2d.Tile, checkWallUsed: Bool = true): Void {
        var var96: Int;
        var var113: Int;
        var var131: Int;
        var var212: Int;
        var decoGrid2: Array<Int>;
        var var216: Int;
        var lmap2: LevelMap = this.lmap;
        var var8: Int = Std.int(px / 24.0);
        var var89: Int = Std.int(py / 24.0) - 1;
        if (var8 >= 0 && var8 < lmap2.wid && var89 >= 0 && var89 < lmap2.hei) {
            var96 = lmap2.decoGrid[var8 + var89 * lmap2.wid];
        } else {
            var96 = 0;
        }
        if (var96 & 262144 != 0 && checkWallUsed) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var var102: Int = Std.int(px / 24.0);
        var var105: Int = Std.int(py / 24.0) - 1;
        if (var102 >= 0 && var102 < lmap3.wid && var105 >= 0 && var105 < lmap3.hei) {
            var113 = lmap3.decoGrid[var102 + var105 * lmap3.wid];
        } else {
            var113 = 0;
        }
        if (var113 & 64 != 0) {
            return;
        }
        var lmap4: LevelMap = this.lmap;
        var var120: Int = Std.int(px / 24.0);
        var var123: Int = Std.int(py / 24.0) - 1;
        if (var120 >= 0 && var120 < lmap4.wid && var123 >= 0 && var123 < lmap4.hei) {
            var131 = lmap4.decoGrid[var120 + var123 * lmap4.wid];
        } else {
            var131 = 0;
        }
        if (var131 & 16384 != 0) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        if (back != null) {
            super.addPixelTile(this.groupBackWallProps, back, px1, py1, 262144, null, null, null, null, null);
        }
        var t: h2d.Tile = Assets.common.getTile("torch", 0, 0.5, 0.0, null);
        super.addPixelTile(this.groupBackWallProps, t, px1, py1, 262144, null, null, null, null, null);
        this.lightPoints.push(new tool.CPoint(px1, py1));
        var light_: HSpriteBE = this.addLightFX(this.fxTorch);
        var light_Pivot: SpritePivot = light_.pivot;
        light_Pivot.centerFactorX = 0.5;
        light_Pivot.centerFactorY = 0.5;
        light_Pivot.usingFactor = true;
        light_Pivot.isUndefined = false;
        light_.updateTile();
        light_.x = px1;
        light_.y = py1;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        var var158: AnimManager = light_._animManager;
        if (!var158.destroyed && var158.stack.length > 0) {
            var158.stack[var158.stack.length - 1].speed = 0.5;
        }
        light_.a = 0.5;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.unsync();
        super.addDecoLight(px1, py1, this.torchConfLightId);
        if (this.useTorchEmitter) {
            var fx: Fx = this.level.fx;
            var e: Emitter = new Emitter("torch", 60);
            if (null != null) {
                e.x = cast(null, Float);
            }
            if (null != null) {
                e.y = cast(null, Float);
            }
            if (null != null) {
                e.tickS = cast(null, Float);
            }
            e.padding = 100;
            fx.emitters.push(e);
            e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            e.x = px1;
            e.y = py1 - 2;
            if (null != null) {
                e.wid = cast(null, Float);
            }
            if (null != null) {
                e.hei = cast(null, Float);
            }
            if (null == null && null != null) {
                e.hei = cast(null, Float);
            }
            e.padding = 50;
            e.tickS = 0.3;
            e.onUpdate = (__anon_31596).bind(__ClosureCtx_8229.Ctx(fx.torchFlame, e.x, e.y, this.fxTorchEmitterColor));
        }
        var lmap5: LevelMap = this.lmap;
        var var70: DecoFlag = DecoFlag.WallUsed;
        var var206: Int = Std.int(px1 / 24);
        var var209: Int = Std.int(py1 / 24) - 1;
        for (var73 in 0...2) {
            for (var76 in 0...1) {
                var212 = var206 + var76 + (var209 + var73) * lmap5.wid;
                decoGrid2 = lmap5.decoGrid;
                var216 = 1 << Type.enumIndex(var70);
                decoGrid2[var212] = decoGrid2[var212] | var216;
            }
        }
        this.level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/torch_loop1.wav", hxd.res.Sound) : hxd.res.Sound), px1, py1, 0.1);
    }

    public function addLantern(px: Float, py: Float, fxOnly: Bool = false): Void {
        var var11: Int;
        var var12: Bool;
        var var149: Int;
        var decoGrid2: Array<Int>;
        var var153: Int;
        if (!fxOnly) {
            var lmap2: LevelMap = this.lmap;
            var var7: Int = Std.int(px / 24.0);
            var var69: Int = Std.int(py / 24.0) - 1;
            if (var7 >= 0 && var7 < lmap2.wid && var69 >= 0 && var69 < lmap2.hei) {
                var11 = lmap2.decoGrid[var7 + var69 * lmap2.wid];
            } else {
                var11 = 0;
            }
            var11 = var11 & 262144;
            var12 = var11 != 0;
        } else {
            var12 = false;
        }
        if (var12) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        if (!fxOnly) {
            var t: h2d.Tile = Assets.common.getTile("lantern", 0, 0.5, 0.5, null);
            super.addPixelTile(this.groupBackWallProps, t, px1, py1, 262144, null, null, null, null, null);
        }
        this.lightPoints.push(new tool.CPoint(px1, py1));
        var assetsFx2: SpriteLib = Assets.fx;
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        var var73: Null<Int> = 0;
        var var38: Null<Float> = 0.5;
        var var39: Null<Float> = 0.5;
        if (var39 == null) {
            var39 = 0.0;
        }
        if (var38 == null) {
            var38 = 0.0;
        }
        if (var73 == null) {
            var73 = 0;
        }
        if (sbAddProps2.tile.isDisposed() && assetsFx2.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var fxA: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx2, "lanternFxA", var73);
        var fxAPivot: SpritePivot = fxA.pivot;
        fxAPivot.centerFactorX = cast(var38, Float);
        fxAPivot.centerFactorY = cast(var39, Float);
        fxAPivot.usingFactor = true;
        fxAPivot.isUndefined = false;
        fxA.updateTile();
        fxA.x = px1;
        fxA.y = py1;
        fxA.a = 0.5;
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps3: HSpriteBatch = this.sbAddProps;
        var var95: Null<Int> = 0;
        var var97: Null<Float> = 0.5;
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var97 == null) {
            var97 = 0.0;
        }
        if (var95 == null) {
            var95 = 0;
        }
        if (sbAddProps3.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps3.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps3, assetsFx, "lanternFxB", var95);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var97, Float);
        pivot2.centerFactorY = cast(var48, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        hSpriteBE.x = px1;
        hSpriteBE.y = py1;
        hSpriteBE.a = 0.5;
        var rng2: Rand = this.rng;
        var var127: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var127;
        this.lanterns.push(cast { a: fxA, b: hSpriteBE, t: 0.003 + ((Std.int(var127) & 1073741823) : Int) % 10007 / 10007.0 * 0.007 });
        if (this.lmap.decoGrid != null) {
            var lmap3: LevelMap = this.lmap;
            var var56: DecoFlag = DecoFlag.WallUsed;
            var var143: Int = Std.int(px1 / 24);
            var var146: Int = Std.int(py1 / 24) - 1;
            for (var59 in 0...2) {
                for (var62 in 0...1) {
                    var149 = var143 + var62 + (var146 + var59) * lmap3.wid;
                    decoGrid2 = lmap3.decoGrid;
                    var153 = 1 << Type.enumIndex(var56);
                    decoGrid2[var149] = decoGrid2[var149] | var153;
                }
            }
        }
        super.addDecoLight(px1, py1, "Lantern");
    }

    public function addBrasero(px: Int, py: Int): Void {
        var t: h2d.Tile = Assets.common.getTile("brasero", 0, 0.5, 1.0, null);
        this.groupMainPropsTop.add(px, py, t);
        var light_: HSpriteBE = this.addLightFX(this.fxBrasero);
        var light_Pivot: SpritePivot = light_.pivot;
        light_Pivot.centerFactorX = 0.5;
        light_Pivot.centerFactorY = 0.5;
        light_Pivot.usingFactor = true;
        light_Pivot.isUndefined = false;
        light_.updateTile();
        light_.x = px;
        light_.y = py - t.height;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        var var57: AnimManager = light_._animManager;
        if (!var57.destroyed && var57.stack.length > 0) {
            var57.stack[var57.stack.length - 1].speed = 0.5;
        }
        light_.a = 0.5;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.unsync();
        super.addDecoLight(px, py - t.height, "Brasero");
        var fx: Fx = this.level.fx;
        var e: Emitter = new Emitter("brasero", 60);
        if (null != null) {
            e.x = cast(null, Float);
        }
        if (null != null) {
            e.y = cast(null, Float);
        }
        if (null != null) {
            e.tickS = cast(null, Float);
        }
        e.padding = 100;
        fx.emitters.push(e);
        e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        e.x = px;
        e.y = py - 42.0;
        if (null != null) {
            e.wid = cast(null, Float);
        }
        if (null != null) {
            e.hei = cast(null, Float);
        }
        if (null == null && null != null) {
            e.hei = cast(null, Float);
        }
        e.padding = 50;
        e.tickS = 0.3;
        e.onUpdate = (__anon_31598).bind(__ClosureCtx_9109.Ctx(fx.torchFlame, e.x, e.y));
        this.lightPoints.push(new tool.CPoint(px, py));
    }

    public function addCauldronBrasero(px: Int, py: Int, lighted: Bool = true, tileName: String = "fireCauldron"): Void {
        var t: h2d.Tile = Assets.common.getTile(tileName, 0, 0.5, 1.0, null);
        this.groupMainPropsTop.add(px, py, t);
        if (lighted) {
            var light_: HSpriteBE = this.addLightFX(this.fxCauldron);
            var light_Pivot: SpritePivot = light_.pivot;
            light_Pivot.centerFactorX = 0.5;
            light_Pivot.centerFactorY = 0.5;
            light_Pivot.usingFactor = true;
            light_Pivot.isUndefined = false;
            light_.updateTile();
            light_.x = px;
            light_.y = py - t.height;
            if (light_._animManager == null) {
                light_._animManager = new AnimManager(light_);
                if (light_.batch != null) {
                    light_.batch.hasUpdate = true;
                }
                if (light_.onAnimManAlloc != null) {
                    light_.onAnimManAlloc(light_._animManager);
                }
            }
            var var61: AnimManager = light_._animManager;
            if (!var61.destroyed && var61.stack.length > 0) {
                var61.stack[var61.stack.length - 1].speed = 0.5;
            }
            light_.a = 1.0;
            if (light_._animManager == null) {
                light_._animManager = new AnimManager(light_);
                if (light_.batch != null) {
                    light_.batch.hasUpdate = true;
                }
                if (light_.onAnimManAlloc != null) {
                    light_.onAnimManAlloc(light_._animManager);
                }
            }
            light_._animManager.unsync();
            super.addDecoLight(px, light_.y - 5.0, "Cauldron");
            var fx: Fx = this.level.fx;
            var e: Emitter = new Emitter("cauldron", 60);
            if (null != null) {
                e.x = cast(null, Float);
            }
            if (null != null) {
                e.y = cast(null, Float);
            }
            if (null != null) {
                e.tickS = cast(null, Float);
            }
            e.padding = 100;
            fx.emitters.push(e);
            e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            e.x = px;
            e.y = py - 62.400000000000006;
            if (null != null) {
                e.wid = cast(null, Float);
            }
            if (null != null) {
                e.hei = cast(null, Float);
            }
            if (null == null && null != null) {
                e.hei = cast(null, Float);
            }
            e.padding = 50;
            e.tickS = 0.3;
            e.onUpdate = (__anon_31600).bind(__ClosureCtx_9109.Ctx(fx.torchFlame, e.x, e.y));
            this.lightPoints.push(new tool.CPoint(px, py));
        }
    }

    public function addCandle(px: Int, py: Int): Void {
        var variants: Array<String> = ["A", "B"];
        var rng2: Rand = this.rng;
        var variantsLength: Int = variants.length;
        var var44: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var44;
        var variant: String = variants[((Std.int(var44) & 1073741823) : Int) % variantsLength];
        var t: h2d.Tile = Assets.common.getTile("candle" + variant, 0, 0.5, 1.0, null);
        this.groupMainPropsTop.add(px, py, t);
        var fx: HSpriteBE = this.addLightFX("fxCandle" + variant);
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = 0.5;
        fxPivot.centerFactorY = 1.0;
        fxPivot.usingFactor = true;
        fxPivot.isUndefined = false;
        fx.updateTile();
        fx.x = px;
        fx.y = py;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var var59: AnimManager = fx._animManager;
        if (!var59.destroyed && var59.stack.length > 0) {
            var59.stack[var59.stack.length - 1].speed = 0.25;
        }
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        fx._animManager.unsync();
        super.addDecoLight(px, py - t.height, "Candle");
    }

    public function isHole(r: Room, cx: Int, cy: Int, holeGrid: Array<Dynamic>): Bool {
        var tx: Int = cx - r.x;
        var ty: Int = cy - r.y;
        if (tx < 0 || tx >= r.wid || ty < 0 || ty >= r.hei) {
            return false;
        }
        return holeGrid[tx + ty * r.wid];
    }

    public function createHoleGrid(r: Room, rGrid: Array<Dynamic>): Array<Dynamic> {
        return rGrid;
    }

    public function createHoles(r: Room, stamps: Bool, forceHoles: Bool = false, addBackground: Bool = true): Void {
        var rWid: Int;
        var lmap3: LevelMap;
        var var53: Int;
        var var54: Int;
        var var60: Int;
        var lmap2: LevelMap;
        var var67: Int;
        var var69: Int;
        var var77: Int;
        var var33: Bool;
        var var86: Int;
        var var100: Int;
        var lmap4: LevelMap;
        var wid2: Int;
        var var105: Int;
        var decoGrid2: Array<Int>;
        if (!forceHoles && r.rType != "Combat" && (this.level.map.id != "TopClockTower" || r.rType != "Boss")) {
            return;
        }
        var var43: Int = r.wid * r.hei;
        var var16: Array<Null<Bool>> = [];
        if (var43 > 0) {
            var16[var43 - 1] = cast(null, Bool);
        }
        var rgrid: Array<Null<Bool>> = var16;
        var rHei: Int = r.hei;
        for (y in 0...rHei) {
            rWid = r.wid;
            for (x in 0...rWid) {
                lmap3 = this.lmap;
                var53 = r.x + x;
                var54 = r.y + y;
                if (var53 >= 0 && var53 < lmap3.wid && var54 >= 0 && var54 < lmap3.hei) {
                    var60 = lmap3.decoGrid[var53 + var54 * lmap3.wid];
                } else {
                    var60 = 0;
                }
                if (var60 & 2 == 0) {
                    lmap2 = this.lmap;
                    var67 = r.x + x;
                    var69 = r.y + y;
                    if (var67 >= 0 && var67 < lmap2.wid && var69 >= 0 && var69 < lmap2.hei) {
                        var77 = lmap2.decoGrid[var67 + var69 * lmap2.wid];
                    } else {
                        var77 = 0;
                    }
                    var33 = var77 & 32 == 0;
                } else {
                    var33 = false;
                }
                var86 = x + y * r.wid;
                rgrid[var86] = var33;
            }
        }
        var holeGrid: Array<Dynamic> = this.createHoleGrid(r, rgrid);
        var b: Bool = false;
        for (p in rgrid) {
            if (p) {
                b = true;
            }
        }
        if (!b) {
            return;
        }
        var xmin: Int = 99999;
        var xmax: Int = 0;
        var ymin: Int = 99999;
        var ymax: Int = 0;
        var var96: Int = r.y + r.hei;
        for (cy in r.y...var96) {
            var100 = r.x + r.wid;
            for (cx in r.x...var100) {
                if (!this.isHole(r, cx, cy, holeGrid)) {
                    continue;
                }
                lmap4 = this.lmap;
                wid2 = lmap4.wid;
                var105 = cx + cy * lmap4.wid;
                decoGrid2 = lmap4.decoGrid;
                decoGrid2[var105] = decoGrid2[var105] | 16;
                if (cx < xmin) {
                    xmin = cx;
                } else {
                    if (xmax < cx + 1) {
                        xmax = cx + 1;
                    }
                }
                if (cy < ymin) {
                    ymin = cy;
                } else {
                    if (ymax < cy + 1) {
                        ymax = cy + 1;
                    }
                }
            }
        }
        if (addBackground) {
            this.addHoleBackground(r, xmin, xmax, ymin, ymax);
        }
        if (stamps) {
            this.drawHoleStamps(r, holeGrid);
        }
    }

    public function drawHoleStamps(r: Room, hg: Array<Dynamic>): Void {
        var var66: Int;
        var sample: Int;
        var t: h2d.Tile;
        var a: Float;
        var var29: Float;
        var var34: Float;
        var var40: Float;
        var var42: Float;
        var var48: Float;
        var groupBackWallProps2: StaticGeometryGroup;
        var objectFromTile: h2d.TileGroup;
        var var63: Int = r.y + r.hei + 1;
        for (cy in r.y...var63) {
            var66 = r.x + r.wid + 1;
            for (cx in r.x...var66) {
                sample = 0;
                sample = sample | (this.isHole(r, cx - 1, cy - 1, cast hg) ? 1 : 0);
                sample = sample | (this.isHole(r, cx, cy - 1, cast hg) ? 1 : 0) << 1;
                sample = sample | (this.isHole(r, cx - 1, cy, cast hg) ? 1 : 0) << 2;
                sample = sample | (this.isHole(r, cx, cy, cast hg) ? 1 : 0) << 3;
                t = null;
                a = 0.0;
                switch (sample) {
                    case 1:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        var29 = Math.PI;
                        var29 = -Math.PI;
                        var29 *= 0.5;
                        a = var29;
                    case 2:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 3:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        var34 = Math.PI;
                        var34 = -Math.PI;
                        var34 *= 0.5;
                        a = var34;
                    case 4:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 5:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 7:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        var40 = Math.PI;
                        var40 = -Math.PI;
                        var40 *= 0.5;
                        a = var40;
                    case 8:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        var42 = Math.PI;
                        var42 = Math.PI * 0.5;
                        a = var42;
                    case 10:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 11:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = 0.0;
                    case 12:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        var48 = Math.PI;
                        var48 = Math.PI * 0.5;
                        a = var48;
                    case 13:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI;
                    case 14:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI * 0.5;
                    default:
                        continue;
                }
                groupBackWallProps2 = this.groupBackWallProps;
                if (t == null) {
                    tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                } else {
                    objectFromTile = groupBackWallProps2.getObjectFromTile(t);
                    if (objectFromTile != null) {
                        objectFromTile.content.addTransform(cx * 24, cy * 24, 1.0, 1.0, a, objectFromTile.curColor, t);
                    }
                }
            }
        }
    }

    public function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
    }

    public function addBgScroller(xmin: Int, xmax: Int, ymin: Int, ymax: Int, t: h2d.Tile, speedX: Float, speedY: Null<Float>, repeat: Bool = true, moveX: Null<Float>, blendMode: h2d.BlendMode): h2d.Bitmap {
        var var42: Float;
        if (blendMode == null) {
            blendMode = h2d.BlendMode.None;
        }
        var bmp: h2d.Bitmap = new h2d.Bitmap(t, null);
        var wid: Int = t.width;
        var hei: Int = t.height;
        if (repeat) {
            bmp.set_tileWrap(true);
            t.innerTex.set_wrap(h3d.mat.Wrap.Repeat);
        }
        bmp.posChanged = true;
        bmp.x = xmin * 24;
        bmp.posChanged = true;
        bmp.y = ymin * 24;
        bmp.blendMode = blendMode;
        t.setSize((xmax - xmin) * 24, (ymax - ymin) * 24);
        var bgScrolls2: Array<{ @:optional var bmp: h2d.Bitmap; var hei: Int; @:optional var moveX: Null<Float>; var speedX: Float; var speedY: Float; var wid: Int; var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; }> = cast this.bgScrolls;
        var var26: { @:optional var bmp: h2d.Bitmap; var hei: Int; @:optional var moveX: Null<Float>; var speedX: Float; var speedY: Float; var wid: Int; var xmax: Int; var xmin: Int; var ymax: Int; var ymin: Int; } = cast {};
        var26.xmin = xmin;
        var26.xmax = xmax;
        var26.ymin = ymin;
        var26.ymax = ymax;
        var26.bmp = bmp;
        var26.wid = wid;
        var26.hei = hei;
        var26.speedX = speedX;
        if (speedY != null) {
            var42 = cast(speedY, Float);
        } else {
            var42 = speedX;
        }
        var26.speedY = var42;
        var26.moveX = moveX;
        bgScrolls2.push(var26);
        this.level.scroller.addChildAt(bmp, Const.DP_BACKGROUND);
        return bmp;
    }

    public function addObject(n: String, cx: Int, cy: Int): Void {
        var a: Array<tool.CPoint> = cast this.objPoints.get(n);
        if (a == null) {
            a = ([] : Array<tool.CPoint>);
            this.objPoints.set(n, a);
        }
        a.push(new tool.CPoint(cx, cy));
    }

    public function addEliteFront(px: Int, py: Int): Void {
        super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("eliteRoomFront", 0, 0.5, 1.0, null), px, py, 524288, null, null, null, null, null);
        super.addDecoLight(px - 108.0, py - 12, "CandleCollector");
        super.addDecoLight(px + 96.0, py - 12, "CandleCollector");
        var fx: HSpriteBE = this.addLightFX("fxCandleEliteRight");
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = 0.5;
        fxPivot.centerFactorY = 1.0;
        fxPivot.usingFactor = true;
        fxPivot.isUndefined = false;
        fx.updateTile();
        fx.x = px;
        fx.y = py;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var var68: AnimManager = fx._animManager;
        if (!var68.destroyed && var68.stack.length > 0) {
            var68.stack[var68.stack.length - 1].speed = 0.25;
        }
        fx.a = 0.5;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        fx._animManager.unsync();
        fx = this.addLightFX("fxCandleEliteLeft");
        var fxPivot2: SpritePivot = fx.pivot;
        fxPivot2.centerFactorX = 0.5;
        fxPivot2.centerFactorY = 1.0;
        fxPivot2.usingFactor = true;
        fxPivot2.isUndefined = false;
        fx.updateTile();
        fx.x = px;
        fx.y = py;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var var107: AnimManager = fx._animManager;
        if (!var107.destroyed && var107.stack.length > 0) {
            var107.stack[var107.stack.length - 1].speed = 0.25;
        }
        fx.a = 0.5;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        fx._animManager.unsync();
    }

    public function addCollectorDeco(r: Room): Void {
        var px: Int;
        var py: Int;
        var x: Float;
        var y: Float;
        var var31: Bool;
        var var26: Null<Int>;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var tileName: String;
        var assetsCommon: SpriteLib;
        var var159: LibGroup;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var hspr: HSprite;
        var anim: AnimManager;
        var play2: AnimManager;
        var loop2: AnimManager;
        var var32: Int;
        var hsprPivot: SpritePivot;
        var setFlags: Int;
        var xmin: Int;
        var xmax: Int;
        var ymin: Int;
        var ymax: Int;
        var lmap2: LevelMap;
        var decoGrid2: Array<Int>;
        var wid3: Int;
        var var65: Int;
        var wid4: Int;
        var hsprFrameData: FrameData;
        var var47: Float;
        var var74: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var77: h2d.col.IPoint;
        var hsprRawTile: h2d.Tile;
        var hsprRawTile2: h2d.Tile;
        var hsprRawTile3: h2d.Tile;
        var tile: h2d.Tile;
        var var89: Bool;
        var var305: Null<Int>;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var var357: AnimManager;
        var var382: AnimManager;
        var fxPivot2: SpritePivot;
        var var402: AnimManager;
        var levelFx: Fx;
        var e: Emitter;
        var levelFx2: Fx;
        var e1: Emitter;
        var levelFx3: Fx;
        var e2: Emitter;
        var levelFx4: Fx;
        var e3: Emitter;
        var ms: Array<Marker> = r.getMarkersOfType("SpecialEquipment");
        for (m in ms) {
            px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
            py = Std.int((r.y + m.cy + m.height) * 24);
            x = 0.0;
            y = 0.0;
            if (this.lmap.infos.dlc != "Purple" && pr.Game.ME.user.br_numActivated() == 5) {
                var31 = true;
            } else {
                var26 = 6;
                infosFlagsProps = this.lmap.infos.flagsProps;
                if (null != null) {
                    var31 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var26 != null) {
                        var31 = infosFlagsProps.lootFlags & 1 << cast(var26, Int) != 0;
                    } else {
                        if (null != null) {
                            var31 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var31 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var31 = infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var31 = true;
                                }
                            }
                        }
                    }
                }
            }
            tileName = (var31 ? "collectorBackEmpty" : "collectorBack");
            assetsCommon = Assets.common;
            if (tileName == null || 0 < 0 || !assetsCommon.groups.exists(tileName) || (assetsCommon.groups.get(tileName) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + tileName;
            }
            if (tileName == null) {
                var159 = assetsCommon.currentGroup;
            } else {
                var159 = assetsCommon.groups.get(tileName);
            }
            if (var159.frames.length > 1) {
                hSprite = new HSprite(Assets.common, tileName, 0, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                hspr = hSprite;
                anim = hspr.get_anim();
                play2 = anim.play(tileName, null, null);
                loop2 = play2.loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    var32 = loop2.stack.length;
                    var32 = loop2.stack.length - 1;
                    loop2.stack[var32].speed = 0.05;
                }
                hsprPivot = hspr.pivot;
                hsprPivot.centerFactorX = 0.5;
                hsprPivot.centerFactorY = 1.0;
                hsprPivot.usingFactor = true;
                hsprPivot.isUndefined = false;
                hspr.posChanged = true;
                hspr.x = px;
                hspr.posChanged = true;
                hspr.y = py;
                this.level.scroller.addChildAt(hspr, Const.DP_ROOM_BACK_DECO);
                setFlags = 786432;
                xmin = r.x + m.cx;
                xmax = r.x + m.cx + m.width;
                ymin = r.y + m.cy;
                ymax = r.y + m.cy + m.height;
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        lmap2 = this.lmap;
                        decoGrid2 = lmap2.decoGrid;
                        wid3 = lmap2.wid;
                        var65 = cx + cy * lmap2.wid;
                        wid4 = lmap2.wid;
                        decoGrid2[var65] = lmap2.decoGrid[cx + cy * lmap2.wid] | setFlags;
                    }
                }
                if (!hspr.destroyed && hspr.lib != null && hspr.groupName != null && hspr.frameData != null) {
                    hsprFrameData = hspr.frameData;
                    hspr.rawTile.setPosition(hsprFrameData.x, hsprFrameData.y);
                    hspr.rawTile.setSize(hsprFrameData.wid, hsprFrameData.hei);
                    var47 = hsprFrameData.realX;
                    var74 = hsprFrameData.realY;
                    realWid2 = hsprFrameData.realWid;
                    realHei2 = hsprFrameData.realHei;
                    var77 = new h2d.col.IPoint();
                    if (!hspr.pivot.isUndefined && !hspr.pivot.usingFactor) {
                        var77.x = -Std.int(hspr.pivot.coordX + var47);
                        var77.y = -Std.int(hspr.pivot.coordY + var74);
                    } else {
                        if (!hspr.pivot.isUndefined && hspr.pivot.usingFactor) {
                            var77.x = -Std.int(realWid2 * hspr.pivot.centerFactorX + var47);
                            var77.y = -Std.int(realHei2 * hspr.pivot.centerFactorY + var74);
                        }
                    }
                } else {
                    var47 = hspr.rawTile.width;
                    var74 = hspr.rawTile.height;
                    var77 = new h2d.col.IPoint();
                    if (!hspr.pivot.isUndefined && !hspr.pivot.usingFactor) {
                        var77.x = -Std.int(hspr.pivot.coordX);
                        var77.y = -Std.int(hspr.pivot.coordY);
                    } else {
                        if (!hspr.pivot.isUndefined && hspr.pivot.usingFactor) {
                            var77.x = -Std.int(var47 * hspr.pivot.centerFactorX);
                            var77.y = -Std.int(var74 * hspr.pivot.centerFactorY);
                        }
                    }
                }
                hsprRawTile = hspr.rawTile;
                hspr.rawTile.dx = var77.x;
                hsprRawTile2 = hspr.rawTile;
                hspr.rawTile.dy = var77.y;
                var47 = px;
                hsprRawTile3 = hspr.rawTile;
                var74 = hspr.rawTile.width;
                var74 *= 0.5;
                var47 -= var74;
                x = var47;
                var47 = py;
                y = var47;
            } else {
                tile = Assets.common.getTile(tileName, 0, 0.5, 1.0, null);
                super.addPixelTile(this.groupBackWallProps, tile, px, py, 786432, null, null, null, null, null);
                x = px - tile.width * 0.5;
                y = py;
            }
            if (this.lmap.infos.dlc != "Purple" && pr.Game.ME.user.br_numActivated() == 5) {
                var89 = true;
            } else {
                var305 = 6;
                infosFlagsProps2 = this.lmap.infos.flagsProps;
                if (null != null) {
                    var89 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var305 != null) {
                        var89 = infosFlagsProps2.lootFlags & 1 << cast(var305, Int) != 0;
                    } else {
                        if (null != null) {
                            var89 = infosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var89 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var89 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
            }
            if (!var89) {
                fx = this.addLightFX("fxCandleCollectorLeft");
                fxPivot = fx.pivot;
                fxPivot.centerFactorX = 0.0;
                fxPivot.centerFactorY = 1.0;
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
                fx.updateTile();
                fx.x = x;
                fx.y = py + 6;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var357 = fx._animManager;
                if (!var357.destroyed && var357.stack.length > 0) {
                    var357.stack[var357.stack.length - 1].speed = 0.5;
                }
                fx.a = 0.7;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var382 = fx._animManager;
                fx._animManager.unsync();
                fx = this.addLightFX("fxCandleCollectorRight");
                fxPivot2 = fx.pivot;
                fxPivot2.centerFactorX = 0.0;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = x;
                fx.y = py + 6;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var402 = fx._animManager;
                if (!var402.destroyed && var402.stack.length > 0) {
                    var402.stack[var402.stack.length - 1].speed = 0.5;
                }
                fx.a = 0.7;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.unsync();
                super.addDecoLight(px - 120.0, py - 24, "CandleCollector");
                super.addDecoLight(px + 102.0, py - 24, "CandleCollector");
                levelFx = this.level.fx;
                e = new Emitter("collectorBg", 60);
                if (null != null) {
                    e.x = cast(null, Float);
                }
                if (null != null) {
                    e.y = cast(null, Float);
                }
                if (null != null) {
                    e.tickS = cast(null, Float);
                }
                e.padding = 100;
                levelFx.emitters.push(e);
                e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e.x = x + 76.80000000000001;
                e.y = y - 96.0;
                if (null != null) {
                    e.wid = cast(null, Float);
                }
                if (null != null) {
                    e.hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    e.hei = cast(null, Float);
                }
                e.tickS = 0.03;
                e.onUpdate = () -> {
        this.level.fx.collectorBubbles(e.x, e.y, 32.0, 15226780, null, null);
        this.level.fx.collectorSmoke(e.x, e.y, 32.0, 15226780, null);
        return;
    };
                levelFx2 = this.level.fx;
                e1 = new Emitter("collectorBg", 60);
                if (null != null) {
                    e1.x = cast(null, Float);
                }
                if (null != null) {
                    e1.y = cast(null, Float);
                }
                if (null != null) {
                    e1.tickS = cast(null, Float);
                }
                e1.padding = 100;
                levelFx2.emitters.push(e1);
                e1.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding2: Int = e1.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e1.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e1.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e1.x = x + 230.0;
                e1.y = y - 144.0;
                if (null != null) {
                    e1.wid = cast(null, Float);
                }
                if (null != null) {
                    e1.hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    e1.hei = cast(null, Float);
                }
                e1.tickS = 0.03;
                e1.onUpdate = () -> {
        this.level.fx.collectorBubbles(e1.x, e1.y, 64.0, 8428515, 2.34, cast 20);
        this.level.fx.collectorSmoke(e1.x, e1.y, 64.0, 8428515, 2);
        return;
    };
                levelFx3 = this.level.fx;
                e2 = new Emitter("collectorBg", 60);
                if (null != null) {
                    e2.x = cast(null, Float);
                }
                if (null != null) {
                    e2.y = cast(null, Float);
                }
                if (null != null) {
                    e2.tickS = cast(null, Float);
                }
                e2.padding = 100;
                levelFx3.emitters.push(e2);
                e2.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx3.viewport;
        var x2: Float = e2.x;
        var y2: Float = e2.y;
        var padding2: Int = e2.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e2.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e2.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e2.x = x + 330.0;
                e2.y = y - 48.0;
                if (null != null) {
                    e2.wid = cast(null, Float);
                }
                if (null != null) {
                    e2.hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    e2.hei = cast(null, Float);
                }
                e2.tickS = 0.03;
                e2.onUpdate = () -> {
        this.level.fx.collectorBubbles(e2.x, e2.y, 32.0, 14595681, 1.5, cast 7);
        this.level.fx.collectorSmoke(e2.x, e2.y, 32.0, 14595681, null);
        return;
    };
                levelFx4 = this.level.fx;
                e3 = new Emitter("collectorBg", 60);
                if (null != null) {
                    e3.x = cast(null, Float);
                }
                if (null != null) {
                    e3.y = cast(null, Float);
                }
                if (null != null) {
                    e3.tickS = cast(null, Float);
                }
                e3.padding = 100;
                levelFx4.emitters.push(e3);
                e3.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx4.viewport;
        var x2: Float = e3.x;
        var y2: Float = e3.y;
        var padding2: Int = e3.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e3.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e3.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e3.x = x + 435.0;
                e3.y = y - 84.0;
                if (null != null) {
                    e3.wid = cast(null, Float);
                }
                if (null != null) {
                    e3.hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    e3.hei = cast(null, Float);
                }
                e3.tickS = 0.03;
                e3.onUpdate = () -> {
        this.level.fx.collectorBubbles(e3.x, e3.y, 32.0, 4502908, cast 3, cast 8);
        this.level.fx.collectorSmoke(e3.x, e3.y + 8.0, 32.0, 4502908, null);
        return;
    };
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        var m: Marker;
        var px: Int;
        var py: Int;
        var lightColor: Int;
        var lightPart: Int;
        var depth: Float;
        var tile: h2d.Tile;
        var cells: Array<{ var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; }>;
        var junks: Array<{ var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; }>;
        var minX: Int;
        var maxX: Int;
        var i: Int;
        var assetsCommon: SpriteLib;
        var var70: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: Dynamic;
        var var320: LibGroup;
        var frames2: Array<FrameData>;
        var var62: Int;
        var var322: Null<Int>;
        var junk: HSprite;
        var junkPivot: SpritePivot;
        var junkPivot2: SpritePivot;
        var var78: h2d.BlendMode;
        var junkLib: SpriteLib;
        var normalMapFromSprite: h3d.mat.Texture;
        var normalMap: NormalMap;
        var addShader2: hxsl.Shader;
        var var63: Int;
        var var82: Int;
        var var57: Float;
        var var83: Float;
        var random2: Float;
        var var339: Float;
        var var340: Float;
        var level2: pr.Level;
        var levelScroller: LightedLayers;
        var var90: { var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; };
        var var58: Int;
        var assetsCommon2: SpriteLib;
        var var356: String;
        var var367: LibGroup;
        var groups3: haxe.ds.StringMap<LibGroup>;
        var var370: ((Int) -> Int);
        var frames3: Array<FrameData>;
        var var372: Null<Int>;
        var junk1: HSprite;
        var junk1Pivot: SpritePivot;
        var junk1Pivot2: SpritePivot;
        var var383: h2d.BlendMode;
        var junk1Lib: SpriteLib;
        var normalMapFromSprite2: h3d.mat.Texture;
        var normalMap2: NormalMap;
        var addShader3: hxsl.Shader;
        var var92: Int;
        var var94: Int;
        var var396: Float;
        var random3: Float;
        var var402: Float;
        var var403: Float;
        var level3: pr.Level;
        var levelScroller2: LightedLayers;
        var var410: { var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; };
        var var416: Null<Int>;
        var var95: Null<Float>;
        var var96: Null<Float>;
        var hammerBot: HSprite;
        var hammerBotPivot: SpritePivot;
        var var438: Float;
        var var446: Null<Int>;
        var var447: Null<Float>;
        var var99: Null<Float>;
        var hammerTop: HSprite;
        var hammerTopPivot: SpritePivot;
        var var466: Float;
        var var59: Int;
        var var474: Null<Float>;
        var var104: Null<Float>;
        var light2: HSprite;
        var light2Pivot: SpritePivot;
        var hammerTopFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var111: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var542: Float;
        var hammerTopFrameData2: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var555: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var var604: Float;
        var isAscending: Array<Dynamic>;
        var stopBot: Array<Dynamic>;
        var ceil: Int;
        var hei: Int;
        var offsetY: Int;
        var lightHammer: PointLight;
        var speedDt: Float;
        var speedUpDt: Float;
        var var120: hl.Bytes;
        var speedUp: Array<Float>;
        var var620: hl.Bytes;
        var speedDown: Array<Float>;
        var sfxAscendingDone: Array<Dynamic>;
        var cp: Process;
        var var628: Null<Float>;
        var var629: Null<Float>;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var sprLight: HSprite;
        var lightHoven1: PointLight;
        var lightHoven2: PointLight;
        var var658: Null<Int>;
        var var659: Null<Float>;
        var var660: Null<Float>;
        var bellow: HSprite;
        var bellowPivot: SpritePivot;
        var bellowFrameData: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var694: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight3: Float;
        var var118: Int;
        var var749: Null<Int>;
        var var750: Null<Float>;
        var var751: Null<Float>;
        var topBellow: HSprite;
        var topBellowPivot: SpritePivot;
        var isAscending1: Array<Dynamic>;
        var speedUp1: Array<Float>;
        var speedDown1: Array<Float>;
        var sfxInDone: Array<Dynamic>;
        var sfxOutDone: Array<Dynamic>;
        var var799: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var var800: Null<Float>;
        var var801: Null<Float>;
        var foundry: HSprite;
        var foundryPivot: SpritePivot;
        var hSprite2: HSprite;
        var pivot3: SpritePivot;
        var cellsContainer: HSprite;
        var var854: Null<Int>;
        var var855: Null<Float>;
        var var856: Null<Float>;
        var assetsGameElements: SpriteLib;
        var cell1: HSprite;
        var cell1Pivot: SpritePivot;
        var random4: Float;
        var random5: Float;
        var random6: Int;
        var cell1FrameData: FrameData;
        var y2: Int;
        var hei2: Int;
        var realX5: Int;
        var realX6: Float;
        var realY5: Int;
        var realY6: Float;
        var realWid5: Int;
        var realWid6: Float;
        var realHei5: Int;
        var realHei6: Float;
        var var904: h2d.col.IPoint;
        var cell1Pivot2: SpritePivot;
        var cell1Pivot3: SpritePivot;
        var cell1Pivot4: SpritePivot;
        var cell1Pivot5: SpritePivot;
        var cell1RawTile: h2d.Tile;
        var rawTileWidth4: Float;
        var cell1RawTile2: h2d.Tile;
        var rawTileHeight4: Float;
        var cell1Pivot6: SpritePivot;
        var cell1Pivot7: SpritePivot;
        var cell1Pivot8: SpritePivot;
        var cell1Pivot9: SpritePivot;
        var cell1RawTile3: h2d.Tile;
        var x2: Int;
        var cell1RawTile4: h2d.Tile;
        var y3: Int;
        var cell1RawTile5: h2d.Tile;
        var rawTileWidth5: Float;
        var cell1ScaleX: Float;
        var level4: pr.Level;
        var cell1Y: Float;
        var random7: Float;
        var var989: Float;
        var random8: Float;
        var var994: Float;
        var cellOffY: Float;
        var cellsLength: Int;
        var hs2: HSprite;
        var cellsContainerX: Float;
        var var1006: Float;
        var hs3: HSprite;
        var cellsContainerY: Float;
        var var1016: Float;
        var cellsLength2: Int;
        var var1024: Float;
        var random9: Float;
        var random10: Int;
        var var1039: { var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; };
        var var142: { var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; };
        var hs4: HSprite;
        var l: PointLight;
        var var1131: LibGroup;
        var sprName: String;
        var t: h2d.Tile;
        var lmap2: LevelMap;
        var mCy: Int;
        var var1163: Int;
        var decoGrid2: Array<Int>;
        var wid3: Int;
        var var1166: Int;
        var wid4: Int;
        var mHeight2: Int;
        var var1209: Int;
        var mWidth2: Int;
        var mCx4: Int;
        var var1217: Int;
        var mCy3: Int;
        var var1222: Int;
        var tileDx: Int;
        var xmin: Int;
        var tileDy: Int;
        var ymin: Int;
        var tileDx2: Int;
        var var1234: Int;
        var tileWidth: Int;
        var var1239: Float;
        var xmax: Int;
        var tileDy2: Int;
        var var1241: Int;
        var tileHeight: Int;
        var var1246: Float;
        var ymax: Int;
        var var1248: Int;
        var lmap3: LevelMap;
        var wid2: Int;
        var var153: Int;
        var decoGrid3: Array<Int>;
        var groupMainProps2: StaticGeometryGroup;
        var var1262: Int;
        var var1263: Int;
        var var1264: Float;
        var objectFromTile: h2d.TileGroup;
        super.decorateRoom(r);
        if (r.rType != "Treasure" && r.rType != "CursedTreasure" && r.rType != "SubLevelTreasure" && r.rType != "MultiTreasure" && r.rType != "BankEntrance") {
            if (r.rType == "EliteJail") {
                m = r.getMarker("EliteShrine", null);
                px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                py = Std.int((r.y + m.cy + m.height) * 24);
                this.addTorch(px - 168, py - 96, null);
                this.addTorch(px + 168, py - 96, null);
                super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("eliteRoomBack", 0, 0.5, 1.0, null), px, py, 262144, null, null, null, null, null);
                this.addEliteFront(px, py);
                super.addDecoLight(px, py - 144, "AmbientLight");
            } else {
                if (r.rType == "Collector") {
                    this.addCollectorDeco(r);
                } else {
                    if (r.rType != "MetaLadderKey" && r.rType != "MetaTeleportKey") {
                        if (r.rType == "Healing") {
                            m = r.getMarker("SpecialEquipment", null);
                            px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                            py = Std.int((r.y + m.cy + m.height) * 24);
                            super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("HealFlaskBack", 0, 0.5, 1.0, null), px, py, 262144, null, null, null, null, null);
                        } else {
                            if (r.rType == "Blacksmith") {
                                lightColor = 16746560;
                                lightPart = 15349282;
                                depth = 0.35;
                                m = r.getMarker("SpecialEquipment", null);
                                px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                                py = Std.int((r.y + m.cy + m.height) * 24);
                                tile = Assets.common.getTile("foundryBack", 0, 0.5, 1.0, null);
                                super.addPixelTile(this.groupBackProps, tile, px, py, 786432, null, null, null, null, null);
                                cells = ([] : Array<{ var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; }>);
                                junks = ([] : Array<{ var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; }>);
                                minX = Std.int((r.x + m.cx + 3) * 24);
                                maxX = Std.int((r.x + m.cx + 5) * 24);
                                for (i in 0...3) {
                                    assetsCommon = Assets.common;
                                    if (0 < 0 || !assetsCommon.groups.exists("foundryJunk") || (assetsCommon.groups.get("foundryJunk") : LibGroup).frames.length <= 0) {
                                        throw "Unknown group " + "foundryJunk";
                                    }
                                    var70 = (null == null ? Std.random : null);
                                    groups2 = assetsCommon.groups;
                                    get2 = assetsCommon.groups.get("foundryJunk");
                                    var320 = get2;
                                    frames2 = cast var320.frames;
                                    var62 = var320.frames.length;
                                    var62 = var70(var320.frames.length);
                                    var322 = var62;
                                    if (var322 == null) {
                                        var322 = 0;
                                    }
                                    junk = new HSprite(assetsCommon, "foundryJunk", var322, null);
                                    if (null != null) {
                                        null.addChild(junk);
                                    }
                                    junkPivot = junk.pivot;
                                    junkPivot.centerFactorX = 0.0;
                                    junkPivot.centerFactorY = 0.0;
                                    junkPivot.usingFactor = true;
                                    junkPivot.isUndefined = false;
                                    if (null != null) {
                                        junk.smooth = null;
                                    }
                                    junkPivot2 = junk.pivot;
                                    junkPivot2.centerFactorX = 0.5;
                                    junkPivot2.centerFactorY = 1.0;
                                    junkPivot2.usingFactor = true;
                                    junkPivot2.isUndefined = false;
                                    var78 = h2d.BlendMode.None;
                                    junk.blendMode = var78;
                                    junkLib = junk.lib;
                                    normalMapFromSprite = junk.lib.getNormalMapFromSprite(junk);
                                    normalMap = new NormalMap(normalMapFromSprite);
                                    addShader2 = junk.addShader(normalMap);
                                    (cast addShader2 : NormalMap);
                                    this.applyLayerConf(junk, "MainBackProps");
                                    var63 = r.x;
                                    var82 = m.cx;
                                    var63 += var82;
                                    var63 += 3;
                                    var63 += i;
                                    var63 *= 24;
                                    var57 = var63;
                                    var63 = Std.int(var57);
                                    var83 = var63;
                                    random2 = Math.random();
                                    var63 = Std.random(2);
                                    var63 *= 2;
                                    var63 -= 1;
                                    var339 = var83 + random2 * 10.0 * var63;
                                    var63 = r.y;
                                    var82 = m.cy;
                                    var63 += var82;
                                    var82 = m.height;
                                    var63 += var82;
                                    var63 *= 24;
                                    var340 = var63;
                                    var63 = Std.int(var340);
                                    var63 -= 40;
                                    junk.posChanged = true;
                                    junk.x = var339;
                                    junk.posChanged = true;
                                    junk.y = var63;
                                    level2 = this.level;
                                    levelScroller = this.level.scroller;
                                    var63 = Const.DP_ROOM_BACK_DECO;
                                    var63 = Const.DP_ROOM_BACK_DECO + 1;
                                    levelScroller.addChildAt(junk, var63);
                                    var57 = junk.y;
                                    var63 = Std.random(2);
                                    var63 *= 2;
                                    var63 -= 1;
                                    var90 = cast {};
                                    var90.hs = junk;
                                    var90.speedY = cast 0;
                                    var90.baseY = var57;
                                    var90.dy = cast 0;
                                    var90.dx = cast 0;
                                    var90.dir = var63;
                                    var90.minX = minX;
                                    var90.maxX = maxX;
                                    junks.push(var90);
                                }
                                minX = this.level.map.getLeftWall(r.x + m.cx, r.y + m.cy, null) * 24;
                                maxX = this.level.map.getRightWall(r.x + m.cx, r.y + m.cy, null) * 24;
                                var58 = m.width * 2;
                                for (i in 0...var58) {
                                    var63 = Std.random(100);
                                    if (var63 < 60) {
                                        assetsCommon2 = Assets.common;
                                        var63 = Std.random(100);
                                        var356 = (var63 < 20 ? "foundryJunk" : "foundryRock");
                                        if (var356 == null || 0 < 0 || !assetsCommon2.groups.exists(var356) || (assetsCommon2.groups.get(var356) : LibGroup).frames.length <= 0) {
                                            throw "Unknown group " + var356;
                                        }
                                        if (var356 == null) {
                                            var367 = assetsCommon2.currentGroup;
                                        } else {
                                            groups3 = assetsCommon2.groups;
                                            var367 = assetsCommon2.groups.get(var356);
                                        }
                                        var370 = (null == null ? Std.random : null);
                                        frames3 = cast var367.frames;
                                        var82 = var367.frames.length;
                                        var82 = var370(var367.frames.length);
                                        var372 = var82;
                                        if (var372 == null) {
                                            var372 = 0;
                                        }
                                        junk1 = new HSprite(assetsCommon2, var356, var372, null);
                                        if (null != null) {
                                            null.addChild(junk1);
                                        }
                                        junk1Pivot = junk1.pivot;
                                        junk1Pivot.centerFactorX = 0.0;
                                        junk1Pivot.centerFactorY = 0.0;
                                        junk1Pivot.usingFactor = true;
                                        junk1Pivot.isUndefined = false;
                                        if (null != null) {
                                            junk1.smooth = null;
                                        }
                                        junk1Pivot2 = junk1.pivot;
                                        junk1Pivot2.centerFactorX = 0.5;
                                        junk1Pivot2.centerFactorY = 1.0;
                                        junk1Pivot2.usingFactor = true;
                                        junk1Pivot2.isUndefined = false;
                                        var383 = h2d.BlendMode.None;
                                        junk1.blendMode = var383;
                                        junk1Lib = junk1.lib;
                                        normalMapFromSprite2 = junk1.lib.getNormalMapFromSprite(junk1);
                                        normalMap2 = new NormalMap(normalMapFromSprite2);
                                        addShader3 = junk1.addShader(normalMap2);
                                        (cast addShader3 : NormalMap);
                                        this.applyLayerConf(junk1, "MainBackProps");
                                        var92 = r.x;
                                        var94 = m.cx;
                                        var92 += var94;
                                        var57 = var92;
                                        var57 += i * 0.5;
                                        var57 *= 24.0;
                                        var92 = Std.int(var57);
                                        var396 = var92;
                                        random3 = Math.random();
                                        var92 = Std.random(2);
                                        var92 *= 2;
                                        var92 -= 1;
                                        var402 = var396 + random3 * 12.0 * var92;
                                        var92 = r.y;
                                        var94 = m.cy;
                                        var92 += var94;
                                        var94 = m.height;
                                        var92 += var94;
                                        var92 *= 24;
                                        var403 = var92;
                                        var92 = Std.int(var403);
                                        junk1.posChanged = true;
                                        junk1.x = var402;
                                        junk1.posChanged = true;
                                        junk1.y = var92;
                                        level3 = this.level;
                                        levelScroller2 = this.level.scroller;
                                        var92 = Const.DP_ROOM_BACK_DECO;
                                        var92 = Const.DP_ROOM_BACK_DECO + 1;
                                        levelScroller2.addChildAt(junk1, var92);
                                        var57 = junk1.y;
                                        var92 = Std.random(2);
                                        var92 *= 2;
                                        var92 -= 1;
                                        var410 = cast {};
                                        var410.hs = junk1;
                                        var410.speedY = cast 0;
                                        var410.baseY = var57;
                                        var410.dy = cast 0;
                                        var410.dx = cast 0;
                                        var410.dir = var92;
                                        var410.minX = minX;
                                        var410.maxX = maxX;
                                        junks.push(var410);
                                    }
                                }
                                var416 = 0;
                                var95 = 0.5;
                                var96 = cast 0;
                                if (var96 == null) {
                                    var96 = 0.0;
                                }
                                if (var95 == null) {
                                    var95 = 0.0;
                                }
                                if (var416 == null) {
                                    var416 = 0;
                                }
                                hammerBot = new HSprite(Assets.common, "foundryHammerBot", var416, null);
                                if (null != null) {
                                    null.addChild(hammerBot);
                                }
                                hammerBotPivot = hammerBot.pivot;
                                hammerBotPivot.centerFactorX = cast(var95, Float);
                                hammerBotPivot.centerFactorY = cast(var96, Float);
                                hammerBotPivot.usingFactor = true;
                                hammerBotPivot.isUndefined = false;
                                if (null != null) {
                                    hammerBot.smooth = null;
                                }
                                hammerBot.blendMode = h2d.BlendMode.None;
                                (cast hammerBot.addShader(new NormalMap(hammerBot.lib.getNormalMapFromSprite(hammerBot))) : NormalMap);
                                this.applyLayerConf(hammerBot, "MainBackProps");
                                var438 = Std.int((r.x + m.cx + 5) * 24);
                                var58 = Std.int((r.y + m.cy) * 24);
                                hammerBot.posChanged = true;
                                hammerBot.x = var438;
                                hammerBot.posChanged = true;
                                hammerBot.y = var58;
                                this.level.scroller.addChildAt(hammerBot, Const.DP_ROOM_BACK_DECO);
                                var446 = 0;
                                var447 = 0.5;
                                var99 = cast 0;
                                if (var99 == null) {
                                    var99 = 0.0;
                                }
                                if (var447 == null) {
                                    var447 = 0.0;
                                }
                                if (var446 == null) {
                                    var446 = 0;
                                }
                                hammerTop = new HSprite(Assets.common, "foundryHammerTop", var446, null);
                                if (null != null) {
                                    null.addChild(hammerTop);
                                }
                                hammerTopPivot = hammerTop.pivot;
                                hammerTopPivot.centerFactorX = cast(var447, Float);
                                hammerTopPivot.centerFactorY = cast(var99, Float);
                                hammerTopPivot.usingFactor = true;
                                hammerTopPivot.isUndefined = false;
                                if (null != null) {
                                    hammerTop.smooth = null;
                                }
                                hammerTop.blendMode = h2d.BlendMode.None;
                                (cast hammerTop.addShader(new NormalMap(hammerTop.lib.getNormalMapFromSprite(hammerTop))) : NormalMap);
                                this.applyLayerConf(hammerTop, "MainBackProps");
                                var466 = Std.int((r.x + m.cx + 5) * 24);
                                var59 = Std.int((r.y + m.cy) * 24);
                                hammerTop.posChanged = true;
                                hammerTop.x = var466;
                                hammerTop.posChanged = true;
                                hammerTop.y = var59;
                                this.level.scroller.addChildAt(hammerTop, Const.DP_ROOM_BACK_DECO);
                                var474 = 0.5;
                                var104 = cast 1;
                                if (var104 == null) {
                                    var104 = 0.0;
                                }
                                if (var474 == null) {
                                    var474 = 0.0;
                                }
                                light2 = new HSprite(Assets.common, "foundryLight2", 0, null);
                                if (null != null) {
                                    null.addChild(light2);
                                }
                                light2Pivot = light2.pivot;
                                light2Pivot.centerFactorX = cast(var474, Float);
                                light2Pivot.centerFactorY = cast(var104, Float);
                                light2Pivot.usingFactor = true;
                                light2Pivot.isUndefined = false;
                                if (null != null) {
                                    light2.smooth = null;
                                }
                                light2.posChanged = true;
                                light2.x = px;
                                light2.posChanged = true;
                                light2.y = py;
                                light2.alpha = 0.0;
                                light2.blendMode = h2d.BlendMode.Add;
                                this.level.scroller.addChildAt(light2, Const.DP_ROOM_BACK_FX);
                                var57 = hammerTop.y;
                                if (!hammerTop.destroyed && hammerTop.lib != null && hammerTop.groupName != null && hammerTop.frameData != null) {
                                    hammerTopFrameData = hammerTop.frameData;
                                    hammerTop.rawTile.setPosition(hammerTopFrameData.x, hammerTopFrameData.y);
                                    hammerTop.rawTile.setSize(hammerTopFrameData.wid, hammerTopFrameData.hei);
                                    realX2 = hammerTopFrameData.realX;
                                    realY2 = hammerTopFrameData.realY;
                                    realWid2 = hammerTopFrameData.realWid;
                                    realHei2 = hammerTopFrameData.realHei;
                                    var111 = new h2d.col.IPoint();
                                    if (!hammerTop.pivot.isUndefined && !hammerTop.pivot.usingFactor) {
                                        var111.x = -Std.int(hammerTop.pivot.coordX + realX2);
                                        var111.y = -Std.int(hammerTop.pivot.coordY + realY2);
                                    } else {
                                        if (!hammerTop.pivot.isUndefined && hammerTop.pivot.usingFactor) {
                                            var111.x = -Std.int(realWid2 * hammerTop.pivot.centerFactorX + realX2);
                                            var111.y = -Std.int(realHei2 * hammerTop.pivot.centerFactorY + realY2);
                                        }
                                    }
                                } else {
                                    rawTileWidth = hammerTop.rawTile.width;
                                    rawTileHeight = hammerTop.rawTile.height;
                                    var111 = new h2d.col.IPoint();
                                    if (!hammerTop.pivot.isUndefined && !hammerTop.pivot.usingFactor) {
                                        var111.x = -Std.int(hammerTop.pivot.coordX);
                                        var111.y = -Std.int(hammerTop.pivot.coordY);
                                    } else {
                                        if (!hammerTop.pivot.isUndefined && hammerTop.pivot.usingFactor) {
                                            var111.x = -Std.int(rawTileWidth * hammerTop.pivot.centerFactorX);
                                            var111.y = -Std.int(rawTileHeight * hammerTop.pivot.centerFactorY);
                                        }
                                    }
                                }
                                hammerTop.rawTile.dx = var111.x;
                                hammerTop.rawTile.dy = var111.y;
                                var542 = var57 - (hammerTop.rawTile.height >> 1);
                                hammerTop.posChanged = true;
                                hammerTop.y = var542;
                                var57 = hammerTop.y;
                                if (!hammerTop.destroyed && hammerTop.lib != null && hammerTop.groupName != null && hammerTop.frameData != null) {
                                    hammerTopFrameData2 = hammerTop.frameData;
                                    hammerTop.rawTile.setPosition(hammerTopFrameData2.x, hammerTopFrameData2.y);
                                    hammerTop.rawTile.setSize(hammerTopFrameData2.wid, hammerTopFrameData2.hei);
                                    realX3 = hammerTopFrameData2.realX;
                                    realY3 = hammerTopFrameData2.realY;
                                    realWid3 = hammerTopFrameData2.realWid;
                                    realHei3 = hammerTopFrameData2.realHei;
                                    var555 = new h2d.col.IPoint();
                                    if (!hammerTop.pivot.isUndefined && !hammerTop.pivot.usingFactor) {
                                        var555.x = -Std.int(hammerTop.pivot.coordX + realX3);
                                        var555.y = -Std.int(hammerTop.pivot.coordY + realY3);
                                    } else {
                                        if (!hammerTop.pivot.isUndefined && hammerTop.pivot.usingFactor) {
                                            var555.x = -Std.int(realWid3 * hammerTop.pivot.centerFactorX + realX3);
                                            var555.y = -Std.int(realHei3 * hammerTop.pivot.centerFactorY + realY3);
                                        }
                                    }
                                } else {
                                    rawTileWidth2 = hammerTop.rawTile.width;
                                    rawTileHeight2 = hammerTop.rawTile.height;
                                    var555 = new h2d.col.IPoint();
                                    if (!hammerTop.pivot.isUndefined && !hammerTop.pivot.usingFactor) {
                                        var555.x = -Std.int(hammerTop.pivot.coordX);
                                        var555.y = -Std.int(hammerTop.pivot.coordY);
                                    } else {
                                        if (!hammerTop.pivot.isUndefined && hammerTop.pivot.usingFactor) {
                                            var555.x = -Std.int(rawTileWidth2 * hammerTop.pivot.centerFactorX);
                                            var555.y = -Std.int(rawTileHeight2 * hammerTop.pivot.centerFactorY);
                                        }
                                    }
                                }
                                hammerTop.rawTile.dx = var555.x;
                                hammerTop.rawTile.dy = var555.y;
                                var604 = var57 + hammerTop.rawTile.height;
                                hammerBot.posChanged = true;
                                hammerBot.y = var604;
                                isAscending = [false];
                                stopBot = [false];
                                ceil = Std.int((r.y + m.cy) * 24);
                                hei = 137;
                                offsetY = 15;
                                lightHammer = super.addLight(hammerTop.x, ceil + hei, lightColor, 6.0, 0.0, null, null);
                                speedDt = 0.5;
                                speedUpDt = 0.05;
                                var120 = new hl.Bytes(8);
                                var120.setF64(0 << 3, 3.0);
                                speedUp = cast hl.types.ArrayBase.allocF64(var120, 1);
                                var620 = new hl.Bytes(8);
                                var620.setF64(0 << 3, 7.0);
                                speedDown = cast hl.types.ArrayBase.allocF64(var620, 1);
                                sfxAscendingDone = [false];
                                if (this.level.game.user.br_getDifficulty() > 0) {
                                    cp = super.createChildProcess((__anon_31609).bind(__ClosureCtx_17670.Ctx(lightPart, px, py, cells, junks, hammerBot, hammerTop, light2, isAscending, stopBot, ceil, hei, offsetY, lightHammer, speedDt, speedUpDt, speedUp, speedDown, sfxAscendingDone, this), _), null, null);
                                }
                                var628 = 0.5;
                                var629 = cast 1;
                                if (var629 == null) {
                                    var629 = 0.0;
                                }
                                if (var628 == null) {
                                    var628 = 0.0;
                                }
                                hSprite = new HSprite(Assets.common, "foundryLight1", 0, null);
                                if (null != null) {
                                    null.addChild(hSprite);
                                }
                                pivot2 = hSprite.pivot;
                                pivot2.centerFactorX = cast(var628, Float);
                                pivot2.centerFactorY = cast(var629, Float);
                                pivot2.usingFactor = true;
                                pivot2.isUndefined = false;
                                if (null != null) {
                                    hSprite.smooth = null;
                                }
                                sprLight = hSprite;
                                sprLight.alpha = 0.5;
                                sprLight.posChanged = true;
                                sprLight.x = px;
                                sprLight.posChanged = true;
                                sprLight.y = py;
                                sprLight.blendMode = h2d.BlendMode.Add;
                                lightHoven1 = super.addLight(px - 24, py - 96, lightColor, 6.0, 0.0, null, null);
                                lightHoven2 = super.addLight(px + 12.0, py - 36.0, lightColor, 6.0, 0.0, null, null);
                                var658 = 0;
                                var659 = 0.5;
                                var660 = cast 1;
                                if (var660 == null) {
                                    var660 = 0.0;
                                }
                                if (var659 == null) {
                                    var659 = 0.0;
                                }
                                if (var658 == null) {
                                    var658 = 0;
                                }
                                bellow = new HSprite(Assets.common, "foundryBellows", var658, null);
                                if (null != null) {
                                    null.addChild(bellow);
                                }
                                bellowPivot = bellow.pivot;
                                bellowPivot.centerFactorX = cast(var659, Float);
                                bellowPivot.centerFactorY = cast(var660, Float);
                                bellowPivot.usingFactor = true;
                                bellowPivot.isUndefined = false;
                                if (null != null) {
                                    bellow.smooth = null;
                                }
                                bellow.blendMode = h2d.BlendMode.None;
                                (cast bellow.addShader(new NormalMap(bellow.lib.getNormalMapFromSprite(bellow))) : NormalMap);
                                this.applyLayerConf(bellow, "MainBackProps");
                                var94 = Std.int((r.x + m.cx) * 24) + 5;
                                if (!bellow.destroyed && bellow.lib != null && bellow.groupName != null && bellow.frameData != null) {
                                    bellowFrameData = bellow.frameData;
                                    bellow.rawTile.setPosition(bellowFrameData.x, bellowFrameData.y);
                                    bellow.rawTile.setSize(bellowFrameData.wid, bellowFrameData.hei);
                                    realX4 = bellowFrameData.realX;
                                    realY4 = bellowFrameData.realY;
                                    realWid4 = bellowFrameData.realWid;
                                    realHei4 = bellowFrameData.realHei;
                                    var694 = new h2d.col.IPoint();
                                    if (!bellow.pivot.isUndefined && !bellow.pivot.usingFactor) {
                                        var694.x = -Std.int(bellow.pivot.coordX + realX4);
                                        var694.y = -Std.int(bellow.pivot.coordY + realY4);
                                    } else {
                                        if (!bellow.pivot.isUndefined && bellow.pivot.usingFactor) {
                                            var694.x = -Std.int(realWid4 * bellow.pivot.centerFactorX + realX4);
                                            var694.y = -Std.int(realHei4 * bellow.pivot.centerFactorY + realY4);
                                        }
                                    }
                                } else {
                                    rawTileWidth3 = bellow.rawTile.width;
                                    rawTileHeight3 = bellow.rawTile.height;
                                    var694 = new h2d.col.IPoint();
                                    if (!bellow.pivot.isUndefined && !bellow.pivot.usingFactor) {
                                        var694.x = -Std.int(bellow.pivot.coordX);
                                        var694.y = -Std.int(bellow.pivot.coordY);
                                    } else {
                                        if (!bellow.pivot.isUndefined && bellow.pivot.usingFactor) {
                                            var694.x = -Std.int(rawTileWidth3 * bellow.pivot.centerFactorX);
                                            var694.y = -Std.int(rawTileHeight3 * bellow.pivot.centerFactorY);
                                        }
                                    }
                                }
                                bellow.rawTile.dx = var694.x;
                                bellow.rawTile.dy = var694.y;
                                var118 = bellow.rawTile.width >> 1;
                                bellow.posChanged = true;
                                bellow.x = var94 + var118;
                                bellow.posChanged = true;
                                bellow.y = py - 96 + 3;
                                this.level.scroller.addChildAt(bellow, Const.DP_ROOM_BACK_DECO);
                                var749 = 0;
                                var750 = 0.5;
                                var751 = cast 1;
                                if (var751 == null) {
                                    var751 = 0.0;
                                }
                                if (var750 == null) {
                                    var750 = 0.0;
                                }
                                if (var749 == null) {
                                    var749 = 0;
                                }
                                topBellow = new HSprite(Assets.common, "foundryBellowsTop", var749, null);
                                if (null != null) {
                                    null.addChild(topBellow);
                                }
                                topBellowPivot = topBellow.pivot;
                                topBellowPivot.centerFactorX = cast(var750, Float);
                                topBellowPivot.centerFactorY = cast(var751, Float);
                                topBellowPivot.usingFactor = true;
                                topBellowPivot.isUndefined = false;
                                if (null != null) {
                                    topBellow.smooth = null;
                                }
                                topBellow.blendMode = h2d.BlendMode.None;
                                (cast topBellow.addShader(new NormalMap(topBellow.lib.getNormalMapFromSprite(topBellow))) : NormalMap);
                                this.applyLayerConf(topBellow, "MainBackProps");
                                this.level.scroller.addChildAt(topBellow, Const.DP_ROOM_BACK_DECO);
                                if (this.level.game.user.br_getDifficulty() > 0) {
                                    isAscending1 = [false];
                                    speedUp1 = [0.03];
                                    speedUpDt = 0.0005;
                                    speedDown1 = [0.008];
                                    speedDt = 0.001;
                                    sfxInDone = [false];
                                    sfxOutDone = [false];
                                    cp = super.createChildProcess((__anon_31614).bind(__ClosureCtx_17676.Ctx(lightPart, px, py, this, hSprite, lightHoven1, lightHoven2, bellow, topBellow, isAscending1, speedUp1, speedDown1, speedDt, sfxInDone, sfxOutDone), _), null, null);
                                }
                                var799 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                                var799[0] = cast { inner: 16721408 };
                                colorsData = cast hl.types.ArrayObj.alloc(var799);
                                var800 = 0.5;
                                var801 = cast 1;
                                if (var801 == null) {
                                    var801 = 0.0;
                                }
                                if (var800 == null) {
                                    var800 = 0.0;
                                }
                                foundry = new HSprite(Assets.common, "foundry", 0, null);
                                if (null != null) {
                                    null.addChild(foundry);
                                }
                                foundryPivot = foundry.pivot;
                                foundryPivot.centerFactorX = cast(var800, Float);
                                foundryPivot.centerFactorY = cast(var801, Float);
                                foundryPivot.usingFactor = true;
                                foundryPivot.isUndefined = false;
                                if (null != null) {
                                    foundry.smooth = null;
                                }
                                foundry.blendMode = h2d.BlendMode.None;
                                foundry.posChanged = true;
                                foundry.x = px;
                                foundry.posChanged = true;
                                foundry.y = py;
                                (cast foundry.addShader(new NormalMap(foundry.lib.getNormalMapFromSprite(foundry))) : NormalMap);
                                (cast foundry.addShader(new GlowKey(colorsData)) : GlowKey);
                                this.applyLayerConf(foundry, "MainBackProps");
                                this.level.scroller.addChildAt(foundry, Const.DP_ROOM_BACK_DECO);
                                hSprite2 = new HSprite(Assets.common, "foundryCellsContainer", 0, null);
                                if (null != null) {
                                    null.addChild(hSprite2);
                                }
                                pivot3 = hSprite2.pivot;
                                pivot3.centerFactorX = 0.0;
                                pivot3.centerFactorY = 0.0;
                                pivot3.usingFactor = true;
                                pivot3.isUndefined = false;
                                if (null != null) {
                                    hSprite2.smooth = null;
                                }
                                cellsContainer = hSprite2;
                                cellsContainer.blendMode = h2d.BlendMode.None;
                                cellsContainer.posChanged = true;
                                cellsContainer.x = px - 108.0 - 4.0;
                                cellsContainer.posChanged = true;
                                cellsContainer.y = py - 204.0;
                                (cast cellsContainer.addShader(new NormalMap(cellsContainer.lib.getNormalMapFromSprite(cellsContainer))) : NormalMap);
                                this.applyLayerConf(cellsContainer, "MainBackProps");
                                i = 0;
                                while (i < 4) {
                                    i++;
                                    var854 = 0;
                                    var855 = 0.5;
                                    var856 = 0.5;
                                    if (var856 == null) {
                                        var856 = 0.0;
                                    }
                                    if (var855 == null) {
                                        var855 = 0.0;
                                    }
                                    if (var854 == null) {
                                        var854 = 0;
                                    }
                                    assetsGameElements = Assets.gameElements;
                                    cell1 = new HSprite(assetsGameElements, "cell", var854, null);
                                    if (null != null) {
                                        null.addChild(cell1);
                                    }
                                    cell1Pivot = cell1.pivot;
                                    var57 = cast(var855, Float);
                                    cell1Pivot.centerFactorX = var57;
                                    var57 = cast(var856, Float);
                                    cell1Pivot.centerFactorY = var57;
                                    cell1Pivot.usingFactor = true;
                                    cell1Pivot.isUndefined = false;
                                    if (null != null) {
                                        cell1.smooth = null;
                                    }
                                    random4 = Math.random();
                                    var57 = 0.5 + random4 * 0.25;
                                    cell1.posChanged = true;
                                    cell1.scaleX = var57;
                                    cell1.posChanged = true;
                                    cell1.scaleY = var57;
                                    var57 = cellsContainer.y;
                                    random5 = Math.random();
                                    random6 = Std.random(2);
                                    var57 += (random5 * (random6 * 2 - 1) + 2.0) * 24.0;
                                    if (!cell1.destroyed && cell1.lib != null && cell1.groupName != null && cell1.frameData != null) {
                                        cell1FrameData = cell1.frameData;
                                        y2 = cell1FrameData.y;
                                        cell1.rawTile.setPosition(cell1FrameData.x, cell1FrameData.y);
                                        hei2 = cell1FrameData.hei;
                                        cell1.rawTile.setSize(cell1FrameData.wid, cell1FrameData.hei);
                                        realX5 = cell1FrameData.realX;
                                        realX6 = cell1FrameData.realX;
                                        realY5 = cell1FrameData.realY;
                                        realY6 = cell1FrameData.realY;
                                        realWid5 = cell1FrameData.realWid;
                                        realWid6 = cell1FrameData.realWid;
                                        realHei5 = cell1FrameData.realHei;
                                        realHei6 = cell1FrameData.realHei;
                                        var904 = new h2d.col.IPoint();
                                        if (!cell1.pivot.isUndefined && !cell1.pivot.usingFactor) {
                                            cell1Pivot2 = cell1.pivot;
                                            var904.x = -Std.int(cell1.pivot.coordX + realX6);
                                            cell1Pivot3 = cell1.pivot;
                                            var904.y = -Std.int(cell1.pivot.coordY + realY6);
                                        } else {
                                            if (!cell1.pivot.isUndefined && cell1.pivot.usingFactor) {
                                                cell1Pivot4 = cell1.pivot;
                                                var904.x = -Std.int(realWid6 * cell1.pivot.centerFactorX + realX6);
                                                cell1Pivot5 = cell1.pivot;
                                                var904.y = -Std.int(realHei6 * cell1.pivot.centerFactorY + realY6);
                                            }
                                        }
                                    } else {
                                        cell1RawTile = cell1.rawTile;
                                        rawTileWidth4 = cell1.rawTile.width;
                                        cell1RawTile2 = cell1.rawTile;
                                        rawTileHeight4 = cell1.rawTile.height;
                                        var904 = new h2d.col.IPoint();
                                        if (!cell1.pivot.isUndefined && !cell1.pivot.usingFactor) {
                                            cell1Pivot6 = cell1.pivot;
                                            var904.x = -Std.int(cell1.pivot.coordX);
                                            cell1Pivot7 = cell1.pivot;
                                            var904.y = -Std.int(cell1.pivot.coordY);
                                        } else {
                                            if (!cell1.pivot.isUndefined && cell1.pivot.usingFactor) {
                                                cell1Pivot8 = cell1.pivot;
                                                var904.x = -Std.int(rawTileWidth4 * cell1.pivot.centerFactorX);
                                                cell1Pivot9 = cell1.pivot;
                                                var904.y = -Std.int(rawTileHeight4 * cell1.pivot.centerFactorY);
                                            }
                                        }
                                    }
                                    cell1RawTile3 = cell1.rawTile;
                                    x2 = var904.x;
                                    cell1RawTile3.dx = var904.x;
                                    cell1RawTile4 = cell1.rawTile;
                                    y3 = var904.y;
                                    cell1RawTile4.dy = var904.y;
                                    cell1.posChanged = true;
                                    cell1RawTile5 = cell1.rawTile;
                                    rawTileWidth5 = cell1.rawTile.width;
                                    cell1ScaleX = cell1.scaleX;
                                    cell1.y = var57 - rawTileWidth5 * cell1.scaleX * 0.5;
                                    level4 = this.level;
                                    this.level.scroller.addChildAt(cell1, Const.DP_ROOM_BACK_DECO);
                                    var57 = cell1.scaleX;
                                    cell1Y = cell1.y;
                                    random7 = Math.random();
                                    var989 = 10.0 + random7 * 10.0;
                                    random8 = Math.random();
                                    var994 = 0.25 + random8 * 0.25;
                                    cells.push({ hs: cell1, scale: var57, baseY: cell1Y, dy: cast 0, mult: cast 1, speedX: var989, rangeX: var994 });
                                }
                                cellOffY = 18.0;
                                cellsLength = cells.length;
                                for (i in 0...cellsLength) {
                                    hs2 = cells[i].hs;
                                    cellsContainerX = cellsContainer.x;
                                    var1006 = cellsContainer.x + 40.8;
                                    hs2.posChanged = true;
                                    hs2.x = var1006;
                                    hs3 = cells[i].hs;
                                    cellsContainerY = cellsContainer.y;
                                    var1016 = cellsContainer.y + 44.400000000000006 - cellOffY;
                                    cellsLength2 = cells.length;
                                    var1024 = var1016 + cellOffY * 2.0 * (i / cells.length);
                                    random9 = Math.random();
                                    random10 = Std.random(2);
                                    hs3.posChanged = true;
                                    hs3.y = var1024 + random9 * 3.0 * (random10 * 2 - 1);
                                    var1039 = cells[i];
                                    var142 = cells[i];
                                    hs4 = var142.hs;
                                    var1039.baseY = var142.hs.y;
                                }
                                l = super.addLight(cells[0].hs.x, cells[1].hs.y, 1043692, 0.0, 2.0, null, null);
                                this.applyLightConf(l, "FoundryCell");
                                cp = super.createChildProcess((__anon_31615).bind(__ClosureCtx_17678.Ctx(cells, cellsContainer), _), null, null);
                                this.level.scroller.addChildAt(cellsContainer, Const.DP_ROOM_BACK_DECO);
                                this.level.scroller.addChildAt(sprLight, Const.DP_ROOM_BACK_DECO);
                                this.level.scroller.addChildAt(super.addDecoLight((r.x + m.cx + 5) * 24, (r.y + m.cy + 8) * 24, "Foundry"), Const.DP_ROOM_MAIN_BACK);
                                this.level.scroller.addChildAt(super.addDecoLight((r.x + m.cx + 1) * 24, (r.y + m.cy + 12) * 24, "FoundryBack"), Const.DP_ROOM_MAIN_BACK);
                            }
                        }
                    } else {
                        m = r.getMarker("EliteShrine", null);
                        px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                        py = Std.int((r.y + m.cy + m.height) * 24);
                        this.addTorch(px - 144, py - 72, null);
                        this.addTorch(px + 144, py - 72, null);
                        super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("eliteLogoBack", 0, 0.5, 0.5, null), px, py - 120, 262144, null, null, null, null, null);
                        this.addEliteFront(px, py);
                        super.addDecoLight(px, py - 144, "AmbientLight");
                    }
                }
            }
        } else {
            m = r.getMarker("SpecialEquipment", null);
            px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
            py = Std.int((r.y + m.cy + m.height) * 24);
            this.addTorch(px - 168, py - 96, null);
            this.addTorch(px + 168, py - 96, null);
            super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("treasureAltar", 0, 0.5, 1.0, null), px, py, 262144, null, null, null, null, null);
            super.addDecoLight(px, py - 144, "AmbientLight");
            super.disableDecoratorAt(r.x, r.y, r.wid, r.hei);
        }
        var var1122: Int = 0;
        var markersOfType: Array<Marker> = r.getMarkersOfType("BreakableGround");
        while (var1122 < markersOfType.length) {
            m = markersOfType[var1122];
            var1122++;
            var level5: pr.Level = this.level;
            var levelSlib: SpriteLib = this.level.slib;
            var var1130: String = "override_" + "groundHole";
            if (var1130 == null) {
                var1131 = levelSlib.currentGroup;
            } else {
                var groups4: haxe.ds.StringMap<LibGroup> = levelSlib.groups;
                var1131 = levelSlib.groups.get(var1130);
            }
            if (var1131 != null) {
                sprName = "override_" + "groundHole";
            } else {
                sprName = "groundHole";
            }
            var startsWith2: Bool = StringTools.startsWith(sprName, "override_");
            if (startsWith2) {
                var level6: pr.Level = this.level;
                t = this.level.slib.getTile(sprName, 0, (null : libs.heaps.slib.TileFlipMode));
            } else {
                t = Assets.common.getTile(sprName, 0, (null : libs.heaps.slib.TileFlipMode));
            }
            var var44: Int = m.width;
            var44 = m.width * 24;
            var mHeight: Int = m.height;
            t.scaleToSize(var44, m.height * 24);
            var44 = r.x;
            var mCx: Int = m.cx;
            var44 += m.cx;
            var mCx2: Int = m.cx;
            var var1155: Int = r.x + m.cx;
            var mWidth: Int = m.width;
            var var1157: Int = var1155 + m.width;
            for (cx in var44...var1157) {
                lmap2 = this.lmap;
                mCy = m.cy;
                var1163 = r.y + m.cy - 1;
                decoGrid2 = lmap2.decoGrid;
                wid3 = lmap2.wid;
                var1166 = cx + var1163 * lmap2.wid;
                wid4 = lmap2.wid;
                decoGrid2[var1166] = lmap2.decoGrid[cx + var1163 * lmap2.wid] | 524288;
            }
            var44 = r.x;
            var mCx3: Int = m.cx;
            var44 += m.cx;
            var44 *= 24;
            var var50: Float = var44;
            var44 = r.y;
            var mCy2: Int = m.cy;
            var44 += m.cy;
            var44 *= 24;
            super.addPixelTile(this.groupMainProps, t, var50, var44, 262144, null, null, null, null, null);
        }
        for (m in r.getMarkersOfType("BreakableWall")) {
            tile = Assets.common.getTile("groundHole", 0, 0.0, 1.0, null);
            mHeight2 = m.height;
            var1209 = m.height * 24;
            mWidth2 = m.width;
            tile.scaleToSize(var1209, m.width * 24);
            mCx4 = m.cx;
            var1217 = (r.x + m.cx) * 24;
            mCy3 = m.cy;
            var1222 = (r.y + m.cy) * 24;
            tileDx = tile.dx;
            xmin = Math.floor((var1217 + tile.dx) / 24.0);
            tileDy = tile.dy;
            ymin = Math.floor((var1222 + tile.dy) / 24.0);
            tileDx2 = tile.dx;
            var1234 = var1217 + tile.dx;
            tileWidth = tile.width;
            var1239 = (var1234 + tile.width) / 24.0;
            xmax = Math.ceil(var1239);
            tileDy2 = tile.dy;
            var1241 = var1222 + tile.dy;
            tileHeight = tile.height;
            var1246 = (var1241 + tile.height) / 24.0;
            ymax = Math.ceil(var1246);
            for (cy in ymin...ymax) {
                var1248 = xmax + 1;
                for (cx in xmin - 1...var1248) {
                    lmap3 = this.lmap;
                    wid2 = lmap3.wid;
                    var153 = cx + cy * lmap3.wid;
                    decoGrid3 = lmap3.decoGrid;
                    decoGrid3[var153] = decoGrid3[var153] | 262144;
                }
            }
            groupMainProps2 = this.groupMainProps;
            var1262 = var1217;
            var1263 = var1222;
            var1264 = Math.PI;
            if (tile == null) {
                tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
            } else {
                objectFromTile = groupMainProps2.getObjectFromTile(tile);
                if (objectFromTile != null) {
                    objectFromTile.content.addTransform(var1262, var1263, 1.0, 1.0, var1264 * 0.5, objectFromTile.curColor, tile);
                }
            }
        }
        this.renderCustomDeco(r);
        this.renderCustomLights(r);
    }

    public function renderCustomLights(r: Room): Void {
        for (m in r.getMarkersOfType("Light")) {
            if (m.lightId == null) {
                continue;
            }
            super.addDecoLight((r.x + m.cx + 0.5) * 24.0, (r.y + m.cy + 0.5) * 24.0, m.lightId);
        }
    }

    public function renderCustomDeco(r: Room): Void {
        var mcx: Int;
        var mcy: Int;
        var mCustomId: String;
        var var18: Float;
        var var226: Int;
        var var30: Float;
        var var230: Int;
        var t: h2d.Tile;
        var px: Float;
        var py: Int;
        var l: PointLight;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; }>;
        var assetsFx: SpriteLib;
        var sbAddProps2: HSpriteBatch;
        var var274: Null<Float>;
        var var276: Null<Float>;
        var light_: HSpriteBE;
        var light_Pivot: SpritePivot;
        var window: HSpriteBE;
        var var396: Int;
        for (m in r.getMarkersOfType("CustomDeco")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            mCustomId = m.customId;
            switch (mCustomId) {
                case "armory":
                    super.addTile(this.groupBackProps, "armory_corps", mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                    super.addTile(this.groupFrontWallProps, "armory_dome", mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "bannerSpawn":
                    super.addTile(this.groupBackProps, "bannerBig", mcx, mcy, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
                case "PrisonwoodenBeam", "alchemyBibli", "armor", "billot", "spawnerDecoPlatform", "spawnerJunk", "spawnerPillar":
                    super.addTile(this.groupBackProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "brasero":
                    var18 = mcx;
                    var18 += m.xr;
                    var18 *= 24.0;
                    var226 = Std.int(var18);
                    var30 = mcy;
                    var30 += m.yr;
                    var30 += 1.0;
                    var30 *= 24.0;
                    this.addBrasero(var226, Std.int(var30));
                case "candle":
                    var18 = mcx;
                    var18 += m.xr;
                    var18 *= 24.0;
                    var230 = Std.int(var18);
                    var30 = mcy;
                    var30 += m.yr;
                    var30 += 1.0;
                    var30 *= 24.0;
                    this.addCandle(var230, Std.int(var30));
                case "flagMetaObject":
                    t = Assets.common.getTileRandom("flagMetaObject", 0.5, 0.0, this.rng.random, null);
                    px = (r.x + m.cx + m.width * 0.5) * 24.0;
                    py = (r.y + m.cy) * 24;
                    super.addPixelTile(this.groupBackProps, t, px, py + 72, 262144, null, null, null, null, null);
                    this.addLantern(px, py + 48);
                    l = super.addLight(px, py + 120, 16777215, 6.0, 0.8, 0.2, false);
                    l.depth = 0.5;
                    rays = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; }>);
                    assetsFx = Assets.fx;
                    sbAddProps2 = this.sbAddProps;
                    var274 = 0.5;
                    var276 = 0.0;
                    if (var276 == null) {
                        var276 = 0.0;
                    }
                    if (var274 == null) {
                        var274 = 0.0;
                    }
                    if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
                        sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
                    }
                    light_ = new HSpriteBE(sbAddProps2, assetsFx, "treasureGodRay", 0);
                    light_Pivot = light_.pivot;
                    light_Pivot.centerFactorX = cast(var274, Float);
                    light_Pivot.centerFactorY = cast(var276, Float);
                    light_Pivot.usingFactor = true;
                    light_Pivot.isUndefined = false;
                    light_.updateTile();
                    light_.a = 0.75;
                    light_.x = px;
                    light_.y = py - 36.0;
                    this.bossFlags.push(cast { x: px, y: py, h: m.height * 24, rays: rays });
                case "lantern":
                    this.addLantern(Std.int((mcx + m.xr) * 24.0), Std.int((mcy + m.yr + 1.0) * 24.0));
                case "bibliRoof", "prionSmallWindow":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "skeletonSpawn":
                    super.addTile(this.groupBackProps, "skeletonSpawn", mcx, mcy, cast 0, 0.76, cast 0, 0.76, null, null, null, null, null, null);
                case "spawnerWindow":
                    super.addTile(this.groupBackWallProps, "spawnerWindow", mcx, mcy, 0.5, 0.5, 0.5, 0.5, null, null, null, null, null, null);
                    window = super.addFX("spawnWindow", mcx, mcy, 0.31, 0.44);
                    super.addLight(window.x, window.y + 72.0, 1046779, 4.0, 0.8, 0.2, false);
                case "torch":
                    var396 = Std.int((mcx + m.xr) * 24.0);
                    this.addTorch(var396, Std.int((mcy + m.yr + 1.0) * 24.0), null);
                case "towerBottomLeft":
                    super.addTile(this.groupBackWalls, "towerBottom", mcx + 2, mcy, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
                    super.addTile(this.groupFrontWalls, "towerBottom", mcx - 10, mcy + 1, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
                case "towerBottomRight":
                    super.addTile(this.groupBackWalls, "towerBottom", mcx - 3, mcy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                    super.addTile(this.groupFrontWalls, "towerBottom", mcx + 10, mcy + 2, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                case "weaponDeco":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                default:
                    continue;
            }
        }
    }

    public function hasObjectNear(n: String, cx: Int, cy: Int, dist: Float): Bool {
        var pCx: Float;
        var pCy: Float;
        var cx2: Float;
        var cy2: Float;
        var var32: Float;
        var pCx2: Float;
        var pCy2: Float;
        var var37: Float;
        var var38: Float;
        var a: Array<tool.CPoint> = cast this.objPoints.get(n);
        if (a == null) {
            return false;
        }
        var d: Float = dist * dist;
        for (p in a) {
            if (null != null) {
                pCx = p.cx;
                pCy = p.cy;
                cx2 = null.cx;
                cy2 = null.cy;
                var32 = Math.sqrt((pCx - cx2) * (pCx - cx2) + (pCy - cy2) * (pCy - cy2));
            } else {
                pCx2 = p.cx;
                pCy2 = p.cy;
                var37 = cx;
                var38 = cy;
                var32 = Math.sqrt((pCx2 - var37) * (pCx2 - var37) + (pCy2 - var38) * (pCy2 - var38));
            }
            if (var32 < d) {
                return true;
            }
        }
        return false;
    }

    public function updateBiomeFx(): Void {
        var bigDustAlpha: Float = 0.0;
        var smallDustAlpha: Float = 0.0;
        var bigDustColor: Int = this.biomeFxColor;
        var smallDustColor: Int = this.biomeFxColor;
        if (this.lmap.biome.camEffects != null) {
            if (this.lmap.biome.camEffects.lensDustBigColor != null) {
                bigDustColor = cast(this.lmap.biome.camEffects.lensDustBigColor, Int);
            }
            if (this.lmap.biome.camEffects.lensDustBigAlpha != null) {
                bigDustAlpha = cast(this.lmap.biome.camEffects.lensDustBigAlpha, Float);
            }
            if (this.lmap.biome.camEffects.lensDustSmallColor != null) {
                smallDustColor = cast(this.lmap.biome.camEffects.lensDustSmallColor, Int);
            }
            if (this.lmap.biome.camEffects.lensDustSmallAlpha != null) {
                smallDustAlpha = cast(this.lmap.biome.camEffects.lensDustSmallAlpha, Float);
            }
            this.level.fx.biomeBase(bigDustColor, bigDustAlpha, smallDustColor, smallDustAlpha);
        }
    }

    public override function postUpdate(): Void {
        var var13: Bool;
        var var57: Float;
        var var17: CdInst;
        var var76: CdInst;
        var var89: Bool;
        var var97: Float;
        var var107: Float;
        var var115: Bool;
        var lA: HSpriteBE;
        var var150: Float;
        var var160: Float;
        var var168: Bool;
        var xmid: Float;
        var ymid: Float;
        var t: h2d.Tile;
        var dx: Float;
        var dy: Float;
        var offX: Float;
        var var262: Float;
        super.postUpdate();
        if (!ui.Console.ME.flags.exists("nofx")) {
            var cd2: Cooldown = this.cd;
            var var53: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(109051904)) {
                var13 = true;
            } else {
                var57 = Math.ffloor(var53 * 1000.0) / 1000.0;
                var17 = cd2._getCdObject(109051904);
                if (var17 == null || var57 >= var17.frames || !false) {
                    if (var57 <= 0.0) {
                        if (var17 != null) {
                            cd2.cdList.remove(var17);
                            var17.frames = 0.0;
                            var17.cb = null;
                            cd2.fastCheck.remove(var17.k);
                        }
                    } else {
                        cd2.fastCheck.set(109051904, true);
                        if (var17 != null) {
                            var17.frames = var57;
                        } else {
                            cd2.cdList.push(new CdInst(109051904, var57));
                        }
                    }
                    if (null != null) {
                        if (var57 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var76 = cd2._getCdObject(109051904);
                            if (var76 == null) {
                                throw 'cannot bind onComplete(${109051904}): cooldown ${109051904} isn\'t running';
                            }
                            var76.cb = null;
                        }
                    }
                }
                var13 = false;
            }
            var89 = !var13;
        } else {
            var89 = false;
        }
        if (var89) {
            this.updateBiomeFx();
        }
        var vp: Viewport = this.level.viewport;
        for (l in this.lanterns) {
            var97 = l.a.x - vp.x;
            if (((vp.wid >> 1) + 100 : Float) >= (var97 < 0.0 ? -var97 : var97)) {
                var107 = l.a.y - vp.y;
                var115 = (var107 < 0.0 ? -var107 : var107) <= ((vp.hei >> 1) + 100 : Float);
            } else {
                var115 = false;
            }
            if (var115) {
                l.a.visible = l.b.visible = true;
                lA = l.a;
                lA.a = 0.25 + Math.cos(this.ftime * l.t) * 0.2;
                l.b.a = 0.2 + l.a.a * 0.12 + Math.random() * 0.15;
            } else {
                l.a.visible = l.b.visible = false;
            }
        }
        for (l1 in this.lightFX) {
            var150 = l1.x - vp.x;
            if (((vp.wid >> 1) + 100 : Float) >= (var150 < 0.0 ? -var150 : var150)) {
                var160 = l1.y - vp.y;
                var168 = (var160 < 0.0 ? -var160 : var160) <= ((vp.hei >> 1) + 100 : Float);
            } else {
                var168 = false;
            }
            l1.visible = var168;
            if (l1._animManager == null) {
                l1._animManager = new AnimManager(l1);
                if (l1.batch != null) {
                    l1.batch.hasUpdate = true;
                }
                if (l1.onAnimManAlloc != null) {
                    l1.onAnimManAlloc(l1._animManager);
                }
            }
            l1._animManager.needUpdates = l1.visible;
        }
        for (e in this.bgScrolls) {
            xmid = (e.xmin + e.xmax) * 24 * 0.5;
            ymid = (e.ymin + e.ymax) * 24 * 0.5;
            t = e.bmp.tile;
            dx = (vp.x - xmid) * (1.0 - e.speedX);
            dy = (vp.y - ymid) * (1.0 - e.speedY);
            if (e.moveX != null) {
                offX = cast(e.moveX, Float) * this.ftime * e.speedX;
            } else {
                offX = 0.0;
            }
            t.setPosition(-Std.int(((e.xmax : Int) - (e.xmin : Int)) * 0.5 * 24.0) + (e.wid >> 1) - Math.round(dx) - Math.round(offX), -Std.int(((e.ymax : Int) - (e.ymin : Int)) * 0.5 * 24.0) + (e.hei >> 1) - Math.round(dy));
        }
        for (f in this.bossFlags) {
            this.level.fx.bossFlagDust(f.x, f.y, f.h, 16762368);
            for (r in (cast f.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; }>)) {
                var262 = Math.cos(r.t + this.ftime / 60.0 * r.speed);
                r.be.a = (var262 + 1.0) * 0.5 * 0.1;
            }
        }
    }

    public function canStampOn(df: Int): Bool {
        return df & 8 != 0 && df & 16 == 0 && df & 262144 == 0 && df & 8388608 == 0;
    }

    public function addWallStamp(cx: Int, cy: Int, size: Int, id: String): Bool {
        var lmap2: LevelMap;
        var var12: Int;
        var df: Int;
        var lmap3: LevelMap;
        var wid2: Int;
        var var50: Int;
        var decoGrid2: Array<Int>;
        for (i in 0...size) {
            for (j in 0...size) {
                lmap2 = this.lmap;
                var12 = cx + i;
                if (var12 >= 0 && var12 < lmap2.wid && cy + j >= 0 && cy + j < lmap2.hei) {
                    df = lmap2.decoGrid[var12 + (cy + j) * lmap2.wid];
                } else {
                    df = 0;
                }
                if (!this.canStampOn(df)) {
                    return false;
                }
            }
        }
        super.addTile(this.groupBackWalls, id, cx, cy, null, null, null, null, null, null, null, null, null, null);
        for (i in 0...size) {
            for (j in 0...size) {
                lmap3 = this.lmap;
                wid2 = lmap3.wid;
                var50 = cx + i + (cy + j) * lmap3.wid;
                decoGrid2 = lmap3.decoGrid;
                decoGrid2[var50] = decoGrid2[var50] | 8388608;
            }
        }
        return true;
    }

    public override function addJunk(z: DecoZone): Void {
        var d: Float = this.lmap.biome.floorJunkDensity;
        if (d > 0.0 && z.hasGround && z.flags & 2097152 == 0) {
            this._addFloorJunk(z, d);
        }
        d = this.lmap.biome.wallJunkDensity;
        if (d > 0.0 && z.flags & 8 != 0) {
            this._addWallJunk(z, d);
        }
    }

    public function _addFloorJunk(z: DecoZone, density: Float): Void {
        var var10: RandDeck;
        var deck: RandDeck;
        var tile: h2d.Tile;
        var rXmax: Int;
        var lmap2: LevelMap;
        var var112: Int;
        var decoGrid2: Array<Int>;
        var wid2: Int;
        var var113: Int;
        var wid3: Int;
        var inside: Bool = z.flags & 8 != 0;
        var var51: Int = Type.enumIndex(this.junkMode);
        switch (var51) {
            case 0:
                if (inside) {
                    var10 = this.floorJunkDeck;
                } else {
                    var10 = null;
                }
                deck = var10;
            case 1:
                if (inside) {
                    var10 = this.floorJunkDeck;
                } else {
                    var10 = this.outsideJunkDeck;
                }
                deck = var10;
            case 2:
                var10 = this.floorJunkDeck;
                deck = var10;
            default:
                var10 = null;
                deck = null;
        }
        if (var10 == null) {
            return;
        }
        if (var10 == this.floorJunkDeck && this.floorWallJunkDeck.size > 0 && z.gFlags & 8 != 0 && z.flags & 16 == 0 && z.flags & 262144 == 0) {
            deck = this.floorWallJunkDeck;
        }
        if (deck.size == 0) {
            return;
        }
        var remainingWid: Int = (z.xmax - z.xmin) * 24;
        var entries: Array<{ var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }; var px: Int; }> = ([] : Array<{ var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }; var px: Int; }>);
        var px: Int = z.xmin * 24;
        while (remainingWid > 0) {
            var tile2: h2d.Tile = (cast deck.peek() : { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }).tile;
            if (remainingWid < tile2.width) {
                break;
            }
            var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; } = deck.pop();
            entries.push({ px: px, entry: entry });
            remainingWid -= entry.tile.width;
            px += entry.tile.width;
        }
        Lib.shuffleArray((cast entries : Array<Dynamic>), this.rng.random);
        var nrm: Int = Math.floor((1.0 - density) * entries.length);
        var i: Int = 0;
        while (i < nrm) {
            i++;
            entries.pop();
        }
        var var92: Int = z.ymax * 24;
        var ranges: Array<{ var xmax: Int; var xmin: Int; }> = ([] : Array<{ var xmax: Int; var xmin: Int; }>);
        for (e in entries) {
            tile = super.addPixelTile(this.floorJunkTileGroup, e.entry.tile, e.px, var92, this.junkDecoFlags, 524288, null, (__anon_31616).bind(__ClosureCtx_17685.Ctx(var92, ranges, e, this), _, _, _, _, _, _, _, _), null, null);
        }
        for (r in ranges) {
            rXmax = r.xmax;
            for (cx in r.xmin...rXmax) {
                lmap2 = this.lmap;
                var112 = z.ymax - 1;
                decoGrid2 = lmap2.decoGrid;
                wid2 = lmap2.wid;
                var113 = cx + var112 * lmap2.wid;
                wid3 = lmap2.wid;
                decoGrid2[var113] = lmap2.decoGrid[cx + var112 * lmap2.wid] | 524288;
            }
        }
    }

    public function _addWallJunk(z: DecoZone, density: Float, nrelax: Int = 6): Void {
        var pop2: Dynamic;
        var e: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; } = null;
        var diag: h2d.col.Voronoi.Diagram = cast null;
        var i: Int = 0;
        var relax2: h2d.col.Voronoi.Diagram = cast null;
        var var29: Array<h2d.col.Point> = null;
        var var101: Int = 0;
        var diagCells: Array<h2d.col.Voronoi.Cell> = null;
        var c: h2d.col.Voronoi.Cell = cast null;
        var p: h2d.col.Point = cast null;
        var t: h2d.Tile = cast null;
        var deck: RandDeck = this.wallJunkDeck;
        if (deck.size == 0) {
            return;
        }
        var cwid: Int = z.xmax - z.xmin;
        var chei: Int = z.ymax - z.ymin;
        var tiles: Array<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }> = ([] : Array<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>);
        var remainingArea: Float = cwid * chei * 24 * 24 * density;
        while (remainingArea > 0.0) {
            if (deck.size <= 0) {
                break;
            }
            pop2 = deck.pop();
            e = pop2;
            var area: Int = e.tile.width * e.tile.height;
            tiles.push(e);
            remainingArea -= area;
        }
        if (tiles.length == 0) {
            return;
        }
        var bounds: h2d.col.Bounds = this.tmpBounds;
        var var69: Float = z.xmin * 24;
        var var73: Float = z.ymin * 24;
        bounds.xMin = var69;
        bounds.yMin = var73;
        bounds.xMax = var69 + cwid * 24;
        bounds.yMax = var73 + chei * 24;
        var points: Array<h2d.col.Point> = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, bounds.xMin + 6.0, bounds.yMin + 6.0, bounds.xMax - 6.0, bounds.yMax - 6.0, tiles.length);
        try {
            if (points.length > 1) {
                diag = this.voronoi.compute(points, bounds);
                if (points.length < nrelax) {
                    nrelax = points.length;
                }
                i = 0;
                while (i < nrelax) {
                    i++;
                    relax2 = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                    diag = relax2;
                    continue;
                }
                var29 = ([] : Array<h2d.col.Point>);
                var101 = 0;
                diagCells = cast diag.cells;
                while (true) {
                    if (var101 >= diagCells.length) {
                        break;
                    }
                    c = diagCells[var101];
                    var101++;
                    var29.push(tool.VoronoiExt.cellCentroid(c));
                    continue;
                }
                points = var29;
            }
            var setFlags: Int = 262144;
            var abortFlags: Int = 3063890;
            var reqFlags: Int = 8;
            var pointsLength: Int = points.length;
            for (i in 0...pointsLength) {
                p = points[i];
                e = tiles[i];
                t = super.addPixelTile(this.groupBackWallProps, e.tile, p.x, p.y, setFlags, abortFlags, reqFlags, (__anon_31618).bind(__ClosureCtx_17690.Ctx(deck, p, e, this), _, _, _, _, _, _, _, _), null, null);
                continue;
            }
        } catch (pop2:Dynamic) {
        }
    }

    public function onAddFloorJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
    }

    public function onAddWallJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_31577(group: __ClosureCtx_17604, frames: Array<Dynamic>, this_: String, decks: Bool = false): Bool {
        var var56: Array<Dynamic>;
        var length2: Int;
        var tile: h2d.Tile;
        var var63: Bool;
        var levelSlib: SpriteLib;
        var var61: String;
        var get2: LibGroup;
        if ((switch (group) { case __ClosureCtx_17604.Ctx(__param, _, _): __param; }).indexOf(this_, null) < 0) {
            return false;
        }
        if ((switch (group) { case __ClosureCtx_17604.Ctx(__param, _, _): __param; }).indexOf("_noblood", null) >= 0) {
            return false;
        }
        var isWall: Bool = this_.indexOf("wall", null) == 0;
        var rx: Float = (isWall ? 0.5 : 0.0);
        var ry: Float = (isWall ? 0.0 : 1.0);
        var length3: Int = (switch (group) { case __ClosureCtx_17604.Ctx(_, __param, _): __param; }).length;
        for (i in 0...length3) {
            var56 = (switch (group) { case __ClosureCtx_17604.Ctx(_, __param, _): __param; });
            length2 = var56.length;
            if (var56[i] == null) {
                continue;
            }
            tile = null;
            if (Main.ME != null && Main.ME.options.noBlood == false) {
                var63 = false;
            } else {
                levelSlib = (switch (group) { case __ClosureCtx_17604.Ctx(_, _, __param): __param; }).level.slib;
                var61 = (switch (group) { case __ClosureCtx_17604.Ctx(__param, _, _): __param; }) + "_noblood";
                if (var61 != null && i >= 0 && levelSlib.groups.exists(var61)) {
                    get2 = levelSlib.groups.get(var61);
                    var63 = i < get2.frames.length && get2.frames[i] != null;
                } else {
                    var63 = false;
                }
            }
            if (var63) {
                tile = (switch (group) { case __ClosureCtx_17604.Ctx(_, _, __param): __param; }).level.slib.getTile((switch (group) { case __ClosureCtx_17604.Ctx(__param, _, _): __param; }) + "_noblood", i, rx, ry, null);
            } else {
                tile = (switch (group) { case __ClosureCtx_17604.Ctx(_, _, __param): __param; }).level.slib.getTile((switch (group) { case __ClosureCtx_17604.Ctx(__param, _, _): __param; }), i, rx, ry, null);
            }
            for (deck in (cast frames : Array<RandDeck>)) {
                deck.push({ tile: tile, name: (switch (group) { case __ClosureCtx_17604.Ctx(__param, _, _): __param; }), once: decks, id: i });
            }
        }
        return true;
    }

    public static function __anon_31593(a: Pkg_level_BiomeDisp_MarkerRect, b: Pkg_level_BiomeDisp_MarkerRect): Int {
        if (a.cy == b.cy) {
            return a.xmin - b.xmin;
        }
        return a.cy - b.cy;
    }

    public static function __anon_31596(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_31598(f: __ClosureCtx_9109): Void {
        (switch (f) { case __ClosureCtx_9109.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_9109.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_9109.Ctx(_, _, __param): __param; }), 16731392);
    }

    public static function __anon_31600(f: __ClosureCtx_9109): Void {
        (switch (f) { case __ClosureCtx_9109.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_9109.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_9109.Ctx(_, _, __param): __param; }), 16731392);
    }

    public static function __anon_31609(lightPart: __ClosureCtx_17670, px: Process): Void {
        var var75: Array<Dynamic>;
        var var77: Bool;
        var var80: Array<Dynamic>;
        var var88: HSprite;
        var var95: Float;
        var y2: Float;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var33: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var149: Float;
        var var153: Float;
        var var157: SpritePivot;
        var var171: SpritePivot;
        var var199: Array<Dynamic>;
        var var204: Array<Dynamic>;
        var y3: Float;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var235: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var274: Float;
        var var278: Float;
        var var282: SpritePivot;
        var var296: SpritePivot;
        var var321: Float;
        var var327: Float;
        var var330: Array<Float>;
        var var334: Array<Dynamic>;
        var var339: Array<Dynamic>;
        var var344: Array<Float>;
        var var347: Float;
        var var348: Float;
        var var349: BiomeDisp;
        var var353: HSprite;
        var y4: Float;
        var var355: Array<Dynamic>;
        var var360: Float;
        var var367: Float;
        var y5: Float;
        var frameData4: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var395: h2d.col.IPoint;
        var pivot6: SpritePivot;
        var pivot7: SpritePivot;
        var var435: Float;
        var var439: Float;
        var var443: SpritePivot;
        var var457: SpritePivot;
        var var482: Float;
        var var484: Int;
        var frameData5: FrameData;
        var realX5: Float;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var var504: h2d.col.IPoint;
        var pivot8: SpritePivot;
        var var9: Int;
        var pivot9: SpritePivot;
        var var535: Float;
        var var538: Float;
        var var542: SpritePivot;
        var var552: SpritePivot;
        var var571: Float;
        var var572: Array<Float>;
        var var578: Array<Dynamic>;
        var frameData6: FrameData;
        var realX6: Float;
        var realY6: Float;
        var realWid6: Float;
        var realHei6: Float;
        var var609: h2d.col.IPoint;
        var pivot10: SpritePivot;
        var pivot11: SpritePivot;
        var var649: Float;
        var var653: Float;
        var var657: SpritePivot;
        var var671: SpritePivot;
        var var695: Int;
        var frameData7: FrameData;
        var realX7: Float;
        var realY7: Float;
        var realWid7: Float;
        var realHei7: Float;
        var var721: h2d.col.IPoint;
        var pivot12: SpritePivot;
        var pivot13: SpritePivot;
        var var761: Float;
        var var765: Float;
        var var769: SpritePivot;
        var var783: SpritePivot;
        var var807: Int;
        var var808: Int;
        var cd3: Cooldown;
        var cd2: Cooldown;
        var var828: Float;
        var var48: CdInst;
        var var843: CdInst;
        var var858: Bool;
        var y6: Float;
        var frameData8: FrameData;
        var realX8: Float;
        var realY8: Float;
        var realWid8: Float;
        var realHei8: Float;
        var var883: h2d.col.IPoint;
        var pivot14: SpritePivot;
        var pivot15: SpritePivot;
        var var913: Float;
        var var916: Float;
        var var920: SpritePivot;
        var var930: SpritePivot;
        var var948: Float;
        var y7: Float;
        var frameData9: FrameData;
        var realX9: Float;
        var realY9: Float;
        var realWid9: Float;
        var realHei9: Float;
        var var974: h2d.col.IPoint;
        var pivot16: SpritePivot;
        var pivot17: SpritePivot;
        var var1005: Float;
        var var1008: Float;
        var var1012: SpritePivot;
        var var1022: SpritePivot;
        var var1040: Float;
        var var1042: Float;
        var var1043: Array<Dynamic>;
        var frameData10: FrameData;
        var realX10: Float;
        var realY10: Float;
        var realWid10: Float;
        var realHei10: Float;
        var var1075: h2d.col.IPoint;
        var pivot18: SpritePivot;
        var pivot19: SpritePivot;
        var var1115: Float;
        var var1119: Float;
        var var1123: SpritePivot;
        var var1137: SpritePivot;
        var rawTileHeight: Int;
        var dur: Float;
        var pxTw: Tweenie;
        var var55: (Void -> Dynamic);
        var var56: (Void -> Float);
        var var57: ((Dynamic) -> Void);
        var var58: ((Float) -> Void);
        var _tween: Tween;
        var pxTw2: Tweenie;
        var var1175: (Void -> Dynamic);
        var var1176: (Void -> Float);
        var var1177: ((Dynamic) -> Void);
        var var1178: ((Float) -> Void);
        var levelViewport: Viewport;
        var var1191: Float;
        var var1199: Float;
        var var64: Bool;
        var var1205: Array<Dynamic>;
        var var1207: Array<Dynamic>;
        var junk: { var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; };
        var array2: hl.NativeArray<Dynamic>;
        var junkDir: Int;
        var junkDir2: Float;
        var random2: Float;
        var random3: Int;
        var random4: Float;
        var var1248: Array<Dynamic>;
        var var1250: Array<Dynamic>;
        var cell: { var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; };
        var array3: hl.NativeArray<Dynamic>;
        var levelFx: Fx;
        var x2: Float;
        var frameData11: FrameData;
        var realX11: Float;
        var realY11: Float;
        var realWid11: Float;
        var realHei11: Float;
        var var1315: h2d.col.IPoint;
        var pivot20: SpritePivot;
        var pivot21: SpritePivot;
        var var1343: Float;
        var var1346: Float;
        var var1350: SpritePivot;
        var var1360: SpritePivot;
        var var1379: Float;
        var x3: Float;
        var frameData12: FrameData;
        var realX12: Float;
        var realY12: Float;
        var realWid12: Float;
        var realHei12: Float;
        var var1402: h2d.col.IPoint;
        var pivot22: SpritePivot;
        var pivot23: SpritePivot;
        var var1431: Float;
        var var1434: Float;
        var var1438: SpritePivot;
        var var1448: SpritePivot;
        var var1467: Float;
        var var1470: Array<Float>;
        var var1475: Float;
        var var1476: Float;
        var var1477: BiomeDisp;
        var hsY: Float;
        if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).cd.fastCheck.exists(96468992)) {
            var var8: Array<Dynamic> = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; });
            if ((0 : UInt) < (var8.length : UInt) && cast(var8[0], Bool)) {
                var75 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; });
                var77 = (0 : UInt) < (var75.length : UInt) && cast(var75[0], Bool);
                if (!var77) {
                    var80 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; });
                    var80[0] = true;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/forge_piston_up.wav", hxd.res.Sound) : hxd.res.Sound), (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).x, (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y, 0.5, null, null);
                }
                var88 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
                var95 = var88.y - (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; })[0] * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).tmod;
                var88.posChanged = true;
                var88.y = var95;
                y2 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y;
                if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                    if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                frameData2 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData2.x, frameData2.y);
                                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData2.wid, frameData2.hei);
                                realX2 = frameData2.realX;
                                realY2 = frameData2.realY;
                                realWid2 = frameData2.realWid;
                                realHei2 = frameData2.realHei;
                                var33 = new h2d.col.IPoint();
                                pivot2 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                                    var33.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX2);
                                    var33.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY2);
                                } else {
                                    pivot3 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot3.isUndefined && pivot3.usingFactor) {
                                        var33.x = -Std.int(realWid2 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX2);
                                        var33.y = -Std.int(realHei2 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY2);
                                    }
                                }
                            } else {
                                var149 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var153 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var33 = new h2d.col.IPoint();
                                var157 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var157.isUndefined && !var157.usingFactor) {
                                    var33.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var33.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                } else {
                                    var171 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var171.isUndefined && var171.usingFactor) {
                                        var33.x = -Std.int(var149 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var33.y = -Std.int(var153 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    }
                                }
                            }
                        } else {
                            var149 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var153 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var33 = new h2d.col.IPoint();
                            var157 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var157.isUndefined && !var157.usingFactor) {
                                var33.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var33.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            } else {
                                var171 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var171.isUndefined && var171.usingFactor) {
                                    var33.x = -Std.int(var149 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var33.y = -Std.int(var153 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                }
                            }
                        }
                    } else {
                        var149 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var153 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var33 = new h2d.col.IPoint();
                        var157 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var157.isUndefined && !var157.usingFactor) {
                            var33.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var33.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        } else {
                            var171 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var171.isUndefined && var171.usingFactor) {
                                var33.x = -Std.int(var149 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var33.y = -Std.int(var153 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var149 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                    var153 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    var33 = new h2d.col.IPoint();
                    var157 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                    if (!var157.isUndefined && !var157.usingFactor) {
                        var33.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                        var33.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                    } else {
                        var171 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var171.isUndefined && var171.usingFactor) {
                            var33.x = -Std.int(var149 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                            var33.y = -Std.int(var153 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                        }
                    }
                }
                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var33.x;
                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var33.y;
                if (y2 + (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height < (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y) {
                    var199 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; });
                    var199[0] = false;
                }
                var204 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; });
                if (!((0 : UInt) < (var204.length : UInt) && cast(var204[0], Bool))) {
                    y3 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y;
                    if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                    frameData3 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData3.x, frameData3.y);
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData3.wid, frameData3.hei);
                                    realX3 = frameData3.realX;
                                    realY3 = frameData3.realY;
                                    realWid3 = frameData3.realWid;
                                    realHei3 = frameData3.realHei;
                                    var235 = new h2d.col.IPoint();
                                    pivot4 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot4.isUndefined && !pivot4.usingFactor) {
                                        var235.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX3);
                                        var235.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY3);
                                    } else {
                                        pivot5 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!pivot5.isUndefined && pivot5.usingFactor) {
                                            var235.x = -Std.int(realWid3 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX3);
                                            var235.y = -Std.int(realHei3 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY3);
                                        }
                                    }
                                } else {
                                    var274 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var278 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var235 = new h2d.col.IPoint();
                                    var282 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var282.isUndefined && !var282.usingFactor) {
                                        var235.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var235.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    } else {
                                        var296 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var296.isUndefined && var296.usingFactor) {
                                            var235.x = -Std.int(var274 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var235.y = -Std.int(var278 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        }
                                    }
                                }
                            } else {
                                var274 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var278 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var235 = new h2d.col.IPoint();
                                var282 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var282.isUndefined && !var282.usingFactor) {
                                    var235.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var235.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                } else {
                                    var296 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var296.isUndefined && var296.usingFactor) {
                                        var235.x = -Std.int(var274 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var235.y = -Std.int(var278 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    }
                                }
                            }
                        } else {
                            var274 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var278 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var235 = new h2d.col.IPoint();
                            var282 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var282.isUndefined && !var282.usingFactor) {
                                var235.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var235.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            } else {
                                var296 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var296.isUndefined && var296.usingFactor) {
                                    var235.x = -Std.int(var274 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var235.y = -Std.int(var278 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                }
                            }
                        }
                    } else {
                        var274 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var278 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var235 = new h2d.col.IPoint();
                        var282 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var282.isUndefined && !var282.usingFactor) {
                            var235.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var235.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        } else {
                            var296 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var296.isUndefined && var296.usingFactor) {
                                var235.x = -Std.int(var274 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var235.y = -Std.int(var278 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var235.x;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var235.y;
                    var321 = y3 + (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).posChanged = true;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y = var321;
                }
                var327 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; })[0];
                if (var327 < 0.0) {
                    var330 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _): __param; });
                    var330[0] = 0.0;
                    var334 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; });
                    var334[0] = false;
                    var339 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; });
                    var339[0] = false;
                }
                var344 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; });
                var347 = var344[0];
                var348 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _): __param; });
                var349 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; });
                var344[0] = var347 - var348 * var349.tmod;
            } else {
                var353 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
                y4 = var353.y;
                var355 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; });
                if ((0 : UInt) < (var355.length : UInt) && cast(var355[0], Bool)) {
                    var360 = 2.0;
                } else {
                    var360 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _): __param; })[0];
                }
                var367 = y4 + var360 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).tmod;
                var353.posChanged = true;
                var353.y = var367;
                y5 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y;
                if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                    if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                frameData4 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData4.x, frameData4.y);
                                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData4.wid, frameData4.hei);
                                realX4 = frameData4.realX;
                                realY4 = frameData4.realY;
                                realWid4 = frameData4.realWid;
                                realHei4 = frameData4.realHei;
                                var395 = new h2d.col.IPoint();
                                pivot6 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!pivot6.isUndefined && !pivot6.usingFactor) {
                                    var395.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX4);
                                    var395.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY4);
                                } else {
                                    pivot7 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot7.isUndefined && pivot7.usingFactor) {
                                        var395.x = -Std.int(realWid4 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX4);
                                        var395.y = -Std.int(realHei4 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY4);
                                    }
                                }
                            } else {
                                var435 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var439 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var395 = new h2d.col.IPoint();
                                var443 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var443.isUndefined && !var443.usingFactor) {
                                    var395.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var395.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                } else {
                                    var457 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var457.isUndefined && var457.usingFactor) {
                                        var395.x = -Std.int(var435 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var395.y = -Std.int(var439 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    }
                                }
                            }
                        } else {
                            var435 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var439 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var395 = new h2d.col.IPoint();
                            var443 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var443.isUndefined && !var443.usingFactor) {
                                var395.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var395.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            } else {
                                var457 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var457.isUndefined && var457.usingFactor) {
                                    var395.x = -Std.int(var435 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var395.y = -Std.int(var439 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                }
                            }
                        }
                    } else {
                        var435 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var439 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var395 = new h2d.col.IPoint();
                        var443 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var443.isUndefined && !var443.usingFactor) {
                            var395.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var395.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        } else {
                            var457 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var457.isUndefined && var457.usingFactor) {
                                var395.x = -Std.int(var435 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var395.y = -Std.int(var439 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var435 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                    var439 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    var395 = new h2d.col.IPoint();
                    var443 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                    if (!var443.isUndefined && !var443.usingFactor) {
                        var395.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                        var395.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                    } else {
                        var457 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var457.isUndefined && var457.usingFactor) {
                            var395.x = -Std.int(var435 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                            var395.y = -Std.int(var439 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                        }
                    }
                }
                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var395.x;
                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var395.y;
                var482 = y5 + (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                var484 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; }) + (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; });
                if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                    if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                frameData5 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData5.x, frameData5.y);
                                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData5.wid, frameData5.hei);
                                realX5 = frameData5.realX;
                                realY5 = frameData5.realY;
                                realWid5 = frameData5.realWid;
                                realHei5 = frameData5.realHei;
                                var504 = new h2d.col.IPoint();
                                pivot8 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!pivot8.isUndefined && !pivot8.usingFactor) {
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX5);
                                    var9 = -var9;
                                    var504.x = var9;
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY5);
                                    var9 = -var9;
                                    var504.y = var9;
                                } else {
                                    pivot9 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot9.isUndefined && pivot9.usingFactor) {
                                        var9 = Std.int(realWid5 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX5);
                                        var9 = -var9;
                                        var504.x = var9;
                                        var9 = Std.int(realHei5 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY5);
                                        var9 = -var9;
                                        var504.y = var9;
                                    }
                                }
                            } else {
                                var535 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var538 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var504 = new h2d.col.IPoint();
                                var542 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var542.isUndefined && !var542.usingFactor) {
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var9 = -var9;
                                    var504.x = var9;
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    var9 = -var9;
                                    var504.y = var9;
                                } else {
                                    var552 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var552.isUndefined && var552.usingFactor) {
                                        var9 = Std.int(var535 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var9 = -var9;
                                        var504.x = var9;
                                        var9 = Std.int(var538 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        var9 = -var9;
                                        var504.y = var9;
                                    }
                                }
                            }
                        } else {
                            var535 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var538 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var504 = new h2d.col.IPoint();
                            var542 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var542.isUndefined && !var542.usingFactor) {
                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var9 = -var9;
                                var504.x = var9;
                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                var9 = -var9;
                                var504.y = var9;
                            } else {
                                var552 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var552.isUndefined && var552.usingFactor) {
                                    var9 = Std.int(var535 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var9 = -var9;
                                    var504.x = var9;
                                    var9 = Std.int(var538 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    var9 = -var9;
                                    var504.y = var9;
                                }
                            }
                        }
                    } else {
                        var535 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var538 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var504 = new h2d.col.IPoint();
                        var542 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var542.isUndefined && !var542.usingFactor) {
                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var9 = -var9;
                            var504.x = var9;
                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            var9 = -var9;
                            var504.y = var9;
                        } else {
                            var552 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var552.isUndefined && var552.usingFactor) {
                                var9 = Std.int(var535 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var9 = -var9;
                                var504.x = var9;
                                var9 = Std.int(var538 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                var9 = -var9;
                                var504.y = var9;
                            }
                        }
                    }
                } else {
                    var535 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                    var538 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    var504 = new h2d.col.IPoint();
                    var542 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                    if (!var542.isUndefined && !var542.usingFactor) {
                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                        var9 = -var9;
                        var504.x = var9;
                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        var9 = -var9;
                        var504.y = var9;
                    } else {
                        var552 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var552.isUndefined && var552.usingFactor) {
                            var9 = Std.int(var535 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                            var9 = -var9;
                            var504.x = var9;
                            var9 = Std.int(var538 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            var9 = -var9;
                            var504.y = var9;
                        }
                    }
                }
                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var504.x;
                (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var504.y;
                var9 = var484 - (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                var9 += (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; });
                var571 = var9;
                if (var482 >= var571) {
                    var572 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; });
                    var572[0] = 3.0;
                    var578 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; });
                    var578[0] = true;
                    var9 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; });
                    var9 += (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; });
                    if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                    frameData6 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData6.x, frameData6.y);
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData6.wid, frameData6.hei);
                                    realX6 = frameData6.realX;
                                    realY6 = frameData6.realY;
                                    realWid6 = frameData6.realWid;
                                    realHei6 = frameData6.realHei;
                                    var609 = new h2d.col.IPoint();
                                    pivot10 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot10.isUndefined && !pivot10.usingFactor) {
                                        var609.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX6);
                                        var609.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY6);
                                    } else {
                                        pivot11 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!pivot11.isUndefined && pivot11.usingFactor) {
                                            var609.x = -Std.int(realWid6 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX6);
                                            var609.y = -Std.int(realHei6 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY6);
                                        }
                                    }
                                } else {
                                    var649 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var653 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var609 = new h2d.col.IPoint();
                                    var657 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var657.isUndefined && !var657.usingFactor) {
                                        var609.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var609.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    } else {
                                        var671 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var671.isUndefined && var671.usingFactor) {
                                            var609.x = -Std.int(var649 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var609.y = -Std.int(var653 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        }
                                    }
                                }
                            } else {
                                var649 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var653 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var609 = new h2d.col.IPoint();
                                var657 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var657.isUndefined && !var657.usingFactor) {
                                    var609.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var609.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                } else {
                                    var671 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var671.isUndefined && var671.usingFactor) {
                                        var609.x = -Std.int(var649 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var609.y = -Std.int(var653 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    }
                                }
                            }
                        } else {
                            var649 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var653 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var609 = new h2d.col.IPoint();
                            var657 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var657.isUndefined && !var657.usingFactor) {
                                var609.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var609.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            } else {
                                var671 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var671.isUndefined && var671.usingFactor) {
                                    var609.x = -Std.int(var649 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var609.y = -Std.int(var653 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                }
                            }
                        }
                    } else {
                        var649 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var653 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var609 = new h2d.col.IPoint();
                        var657 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var657.isUndefined && !var657.usingFactor) {
                            var609.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var609.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        } else {
                            var671 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var671.isUndefined && var671.usingFactor) {
                                var609.x = -Std.int(var649 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var609.y = -Std.int(var653 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var609.x;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var609.y;
                    var695 = var9 - (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                    frameData7 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData7.x, frameData7.y);
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData7.wid, frameData7.hei);
                                    realX7 = frameData7.realX;
                                    realY7 = frameData7.realY;
                                    realWid7 = frameData7.realWid;
                                    realHei7 = frameData7.realHei;
                                    var721 = new h2d.col.IPoint();
                                    pivot12 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot12.isUndefined && !pivot12.usingFactor) {
                                        var721.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX7);
                                        var721.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY7);
                                    } else {
                                        pivot13 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!pivot13.isUndefined && pivot13.usingFactor) {
                                            var721.x = -Std.int(realWid7 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX7);
                                            var721.y = -Std.int(realHei7 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY7);
                                        }
                                    }
                                } else {
                                    var761 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var765 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var721 = new h2d.col.IPoint();
                                    var769 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var769.isUndefined && !var769.usingFactor) {
                                        var721.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var721.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    } else {
                                        var783 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var783.isUndefined && var783.usingFactor) {
                                            var721.x = -Std.int(var761 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var721.y = -Std.int(var765 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        }
                                    }
                                }
                            } else {
                                var761 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var765 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var721 = new h2d.col.IPoint();
                                var769 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var769.isUndefined && !var769.usingFactor) {
                                    var721.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var721.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                } else {
                                    var783 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var783.isUndefined && var783.usingFactor) {
                                        var721.x = -Std.int(var761 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var721.y = -Std.int(var765 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    }
                                }
                            }
                        } else {
                            var761 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var765 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var721 = new h2d.col.IPoint();
                            var769 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var769.isUndefined && !var769.usingFactor) {
                                var721.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var721.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            } else {
                                var783 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var783.isUndefined && var783.usingFactor) {
                                    var721.x = -Std.int(var761 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var721.y = -Std.int(var765 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                }
                            }
                        }
                    } else {
                        var761 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var765 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var721 = new h2d.col.IPoint();
                        var769 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var769.isUndefined && !var769.usingFactor) {
                            var721.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var721.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        } else {
                            var783 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var783.isUndefined && var783.usingFactor) {
                                var721.x = -Std.int(var761 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var721.y = -Std.int(var765 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var721.x;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var721.y;
                    var807 = var695 - (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    var808 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; });
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).posChanged = true;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y = var807 + var808;
                    cd3 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).cd;
                    cd2 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).cd;
                    var828 = Math.ffloor((0.75 + Math.random() * 0.75) * cd2.baseFps * 1000.0) / 1000.0;
                    var48 = cd3._getCdObject(96468992);
                    if (var48 == null || var828 >= var48.frames || !false) {
                        if (var828 <= 0.0) {
                            if (var48 != null) {
                                cd3.cdList.remove(var48);
                                var48.frames = 0.0;
                                var48.cb = null;
                                cd3.fastCheck.remove(var48.k);
                            }
                        } else {
                            cd3.fastCheck.set(96468992, true);
                            if (var48 != null) {
                                var48.frames = var828;
                            } else {
                                cd3.cdList.push(new CdInst(96468992, var828));
                            }
                        }
                        if (null != null) {
                            if (var828 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var843 = cd3._getCdObject(96468992);
                                if (var843 == null) {
                                    throw 'cannot bind onComplete(${96468992}): cooldown ${96468992} isn\'t running';
                                }
                                var843.cb = null;
                            }
                        }
                    }
                }
                var858 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; })[0];
                if (!var858) {
                    y6 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y;
                    if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                    frameData8 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData8.x, frameData8.y);
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData8.wid, frameData8.hei);
                                    realX8 = frameData8.realX;
                                    realY8 = frameData8.realY;
                                    realWid8 = frameData8.realWid;
                                    realHei8 = frameData8.realHei;
                                    var883 = new h2d.col.IPoint();
                                    pivot14 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot14.isUndefined && !pivot14.usingFactor) {
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX8);
                                        var9 = -var9;
                                        var883.x = var9;
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY8);
                                        var9 = -var9;
                                        var883.y = var9;
                                    } else {
                                        pivot15 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!pivot15.isUndefined && pivot15.usingFactor) {
                                            var9 = Std.int(realWid8 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX8);
                                            var9 = -var9;
                                            var883.x = var9;
                                            var9 = Std.int(realHei8 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY8);
                                            var9 = -var9;
                                            var883.y = var9;
                                        }
                                    }
                                } else {
                                    var913 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var916 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var883 = new h2d.col.IPoint();
                                    var920 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var920.isUndefined && !var920.usingFactor) {
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var9 = -var9;
                                        var883.x = var9;
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                        var9 = -var9;
                                        var883.y = var9;
                                    } else {
                                        var930 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var930.isUndefined && var930.usingFactor) {
                                            var9 = Std.int(var913 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var9 = -var9;
                                            var883.x = var9;
                                            var9 = Std.int(var916 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                            var9 = -var9;
                                            var883.y = var9;
                                        }
                                    }
                                }
                            } else {
                                var913 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var916 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var883 = new h2d.col.IPoint();
                                var920 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var920.isUndefined && !var920.usingFactor) {
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var9 = -var9;
                                    var883.x = var9;
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    var9 = -var9;
                                    var883.y = var9;
                                } else {
                                    var930 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var930.isUndefined && var930.usingFactor) {
                                        var9 = Std.int(var913 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var9 = -var9;
                                        var883.x = var9;
                                        var9 = Std.int(var916 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        var9 = -var9;
                                        var883.y = var9;
                                    }
                                }
                            }
                        } else {
                            var913 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var916 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var883 = new h2d.col.IPoint();
                            var920 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var920.isUndefined && !var920.usingFactor) {
                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var9 = -var9;
                                var883.x = var9;
                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                var9 = -var9;
                                var883.y = var9;
                            } else {
                                var930 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var930.isUndefined && var930.usingFactor) {
                                    var9 = Std.int(var913 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var9 = -var9;
                                    var883.x = var9;
                                    var9 = Std.int(var916 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    var9 = -var9;
                                    var883.y = var9;
                                }
                            }
                        }
                    } else {
                        var913 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var916 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var883 = new h2d.col.IPoint();
                        var920 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var920.isUndefined && !var920.usingFactor) {
                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var9 = -var9;
                            var883.x = var9;
                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            var9 = -var9;
                            var883.y = var9;
                        } else {
                            var930 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var930.isUndefined && var930.usingFactor) {
                                var9 = Std.int(var913 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var9 = -var9;
                                var883.x = var9;
                                var9 = Std.int(var916 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                var9 = -var9;
                                var883.y = var9;
                            }
                        }
                    }
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var883.x;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var883.y;
                    var948 = y6 + (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).posChanged = true;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y = var948;
                    y7 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y;
                    if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                    frameData9 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData9.x, frameData9.y);
                                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData9.wid, frameData9.hei);
                                    realX9 = frameData9.realX;
                                    realY9 = frameData9.realY;
                                    realWid9 = frameData9.realWid;
                                    realHei9 = frameData9.realHei;
                                    var974 = new h2d.col.IPoint();
                                    pivot16 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!pivot16.isUndefined && !pivot16.usingFactor) {
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX9);
                                        var9 = -var9;
                                        var974.x = var9;
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY9);
                                        var9 = -var9;
                                        var974.y = var9;
                                    } else {
                                        pivot17 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!pivot17.isUndefined && pivot17.usingFactor) {
                                            var9 = Std.int(realWid9 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX9);
                                            var9 = -var9;
                                            var974.x = var9;
                                            var9 = Std.int(realHei9 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY9);
                                            var9 = -var9;
                                            var974.y = var9;
                                        }
                                    }
                                } else {
                                    var1005 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var1008 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var974 = new h2d.col.IPoint();
                                    var1012 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1012.isUndefined && !var1012.usingFactor) {
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var9 = -var9;
                                        var974.x = var9;
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                        var9 = -var9;
                                        var974.y = var9;
                                    } else {
                                        var1022 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1022.isUndefined && var1022.usingFactor) {
                                            var9 = Std.int(var1005 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var9 = -var9;
                                            var974.x = var9;
                                            var9 = Std.int(var1008 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                            var9 = -var9;
                                            var974.y = var9;
                                        }
                                    }
                                }
                            } else {
                                var1005 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var1008 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var974 = new h2d.col.IPoint();
                                var1012 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var1012.isUndefined && !var1012.usingFactor) {
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var9 = -var9;
                                    var974.x = var9;
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    var9 = -var9;
                                    var974.y = var9;
                                } else {
                                    var1022 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1022.isUndefined && var1022.usingFactor) {
                                        var9 = Std.int(var1005 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var9 = -var9;
                                        var974.x = var9;
                                        var9 = Std.int(var1008 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        var9 = -var9;
                                        var974.y = var9;
                                    }
                                }
                            }
                        } else {
                            var1005 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var1008 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var974 = new h2d.col.IPoint();
                            var1012 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var1012.isUndefined && !var1012.usingFactor) {
                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var9 = -var9;
                                var974.x = var9;
                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                var9 = -var9;
                                var974.y = var9;
                            } else {
                                var1022 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var1022.isUndefined && var1022.usingFactor) {
                                    var9 = Std.int(var1005 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var9 = -var9;
                                    var974.x = var9;
                                    var9 = Std.int(var1008 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    var9 = -var9;
                                    var974.y = var9;
                                }
                            }
                        }
                    } else {
                        var1005 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var1008 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var974 = new h2d.col.IPoint();
                        var1012 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var1012.isUndefined && !var1012.usingFactor) {
                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var9 = -var9;
                            var974.x = var9;
                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            var9 = -var9;
                            var974.y = var9;
                        } else {
                            var1022 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var1022.isUndefined && var1022.usingFactor) {
                                var9 = Std.int(var1005 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var9 = -var9;
                                var974.x = var9;
                                var9 = Std.int(var1008 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                var9 = -var9;
                                var974.y = var9;
                            }
                        }
                    }
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var974.x;
                    (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var974.y;
                    var1040 = y7 + (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    var9 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; });
                    var9 += (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; });
                    var1042 = var9;
                    if (var1040 >= var1042) {
                        var1043 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; });
                        var1043[0] = true;
                        var9 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; });
                        var9 += (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; });
                        if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                            if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                    if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                        frameData10 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                        (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData10.x, frameData10.y);
                                        (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData10.wid, frameData10.hei);
                                        realX10 = frameData10.realX;
                                        realY10 = frameData10.realY;
                                        realWid10 = frameData10.realWid;
                                        realHei10 = frameData10.realHei;
                                        var1075 = new h2d.col.IPoint();
                                        pivot18 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!pivot18.isUndefined && !pivot18.usingFactor) {
                                            var1075.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX10);
                                            var1075.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY10);
                                        } else {
                                            pivot19 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!pivot19.isUndefined && pivot19.usingFactor) {
                                                var1075.x = -Std.int(realWid10 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX10);
                                                var1075.y = -Std.int(realHei10 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY10);
                                            }
                                        }
                                    } else {
                                        var1115 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                        var1119 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                        var1075 = new h2d.col.IPoint();
                                        var1123 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1123.isUndefined && !var1123.usingFactor) {
                                            var1075.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                            var1075.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                        } else {
                                            var1137 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!var1137.isUndefined && var1137.usingFactor) {
                                                var1075.x = -Std.int(var1115 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                                var1075.y = -Std.int(var1119 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                            }
                                        }
                                    }
                                } else {
                                    var1115 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var1119 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var1075 = new h2d.col.IPoint();
                                    var1123 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1123.isUndefined && !var1123.usingFactor) {
                                        var1075.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var1075.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    } else {
                                        var1137 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1137.isUndefined && var1137.usingFactor) {
                                            var1075.x = -Std.int(var1115 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var1075.y = -Std.int(var1119 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        }
                                    }
                                }
                            } else {
                                var1115 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var1119 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var1075 = new h2d.col.IPoint();
                                var1123 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var1123.isUndefined && !var1123.usingFactor) {
                                    var1075.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var1075.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                } else {
                                    var1137 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1137.isUndefined && var1137.usingFactor) {
                                        var1075.x = -Std.int(var1115 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var1075.y = -Std.int(var1119 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    }
                                }
                            }
                        } else {
                            var1115 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var1119 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var1075 = new h2d.col.IPoint();
                            var1123 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var1123.isUndefined && !var1123.usingFactor) {
                                var1075.x = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var1075.y = -Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            } else {
                                var1137 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var1137.isUndefined && var1137.usingFactor) {
                                    var1075.x = -Std.int(var1115 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var1075.y = -Std.int(var1119 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                }
                            }
                        }
                        (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var1075.x;
                        (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var1075.y;
                        rawTileHeight = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).posChanged = true;
                        (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y = var9 - rawTileHeight;
                        dur = 1.0 + Math.random();
                        pxTw = px.tw;
                        var55 = () -> (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).alpha;
                        if (var55 == null) {
                            var56 = null;
                        } else {
                            var56 = () -> cast(var55(), Float);
                        }
                        var57 = (px) -> (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).alpha = cast(px, Float);
                        var58 = var57;
                        _tween = Tweenie.inlineL357(pxTw, var56, var58, cast 1, 0.0, dur * 1000.0);
                        pxTw2 = px.tw;
                        var1175 = () -> (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }).shader.intensity__;
                        if (var1175 == null) {
                            var1176 = null;
                        } else {
                            var1176 = () -> cast(var1175(), Float);
                        }
                        var1177 = (px) -> (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }).shader.intensity__ = cast(px, Float);
                        var1178 = var1177;
                        _tween = Tweenie.inlineL357(pxTw2, var1176, var1178, 1.5, 0.0, dur * 1000.0);
                        levelViewport = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.viewport;
                        var1191 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }) - levelViewport.x;
                        if (((levelViewport.wid >> 1) + 300 : Float) >= (var1191 < 0.0 ? -var1191 : var1191)) {
                            var1199 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }) - levelViewport.y;
                            var64 = (var1199 < 0.0 ? -var1199 : var1199) <= ((levelViewport.hei >> 1) + 300 : Float);
                        } else {
                            var64 = false;
                        }
                        if (var64) {
                            var9 = 0;
                            while (true) {
                                var1205 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
                                if (var9 >= var1205.length) {
                                    break;
                                }
                                var1207 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
                                if ((var9 : UInt) >= (var1207.length : UInt)) {
                                    junk = null;
                                } else {
                                    array2 = (@:privateAccess (cast var1207 : hl.types.ArrayObj<Dynamic>).array);
                                    junk = var1207[var9];
                                }
                                var9++;
                                if (junk.dir == -1 && junk.hs.x - junk.minX < 10.0) {
                                    junk.dir = 1;
                                } else {
                                    if (junk.dir == 1 && junk.maxX - junk.hs.x < 10.0) {
                                        junk.dir = -1;
                                    }
                                }
                                junkDir = junk.dir;
                                junkDir2 = junk.dir;
                                random2 = Math.random();
                                junk.dx = junkDir2 * random2;
                                random3 = Std.random(2);
                                junk.dir = random3 * 2 - 1;
                                random4 = Math.random();
                                junk.dy = -(1.5 + random4 * 1.5);
                                junk.speedY = 0.2 + Math.random() * 0.09999999999999998;
                            }
                            var9 = 0;
                            while (true) {
                                var1248 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
                                if (var9 >= var1248.length) {
                                    break;
                                }
                                var1250 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
                                if ((var9 : UInt) >= (var1250.length : UInt)) {
                                    cell = null;
                                } else {
                                    array3 = (@:privateAccess (cast var1250 : hl.types.ArrayObj<Dynamic>).array);
                                    cell = var1250[var9];
                                }
                                var9++;
                                cell.dy = -(1.5 + Math.random()) * cell.mult;
                            }
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.viewport.shakeS(0.0, 0.2, 1.0);
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.viewport.bumpAng(1.57, 0.66);
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/forge_piston_hit.wav", hxd.res.Sound) : hxd.res.Sound), (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).x, (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).y, 0.5, null, null);
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.fx.blacksmithDrop();
                            levelFx = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; }).level.fx;
                            x2 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).x;
                            if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                                    if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                            frameData11 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData11.x, frameData11.y);
                                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData11.wid, frameData11.hei);
                                            realX11 = frameData11.realX;
                                            realY11 = frameData11.realY;
                                            realWid11 = frameData11.realWid;
                                            realHei11 = frameData11.realHei;
                                            var1315 = new h2d.col.IPoint();
                                            pivot20 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!pivot20.isUndefined && !pivot20.usingFactor) {
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX11);
                                                var9 = -var9;
                                                var1315.x = var9;
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY11);
                                                var9 = -var9;
                                                var1315.y = var9;
                                            } else {
                                                pivot21 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                                if (!pivot21.isUndefined && pivot21.usingFactor) {
                                                    var9 = Std.int(realWid11 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX11);
                                                    var9 = -var9;
                                                    var1315.x = var9;
                                                    var9 = Std.int(realHei11 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY11);
                                                    var9 = -var9;
                                                    var1315.y = var9;
                                                }
                                            }
                                        } else {
                                            var1343 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                            var1346 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                            var1315 = new h2d.col.IPoint();
                                            var1350 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!var1350.isUndefined && !var1350.usingFactor) {
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                                var9 = -var9;
                                                var1315.x = var9;
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                                var9 = -var9;
                                                var1315.y = var9;
                                            } else {
                                                var1360 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                                if (!var1360.isUndefined && var1360.usingFactor) {
                                                    var9 = Std.int(var1343 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                                    var9 = -var9;
                                                    var1315.x = var9;
                                                    var9 = Std.int(var1346 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                                    var9 = -var9;
                                                    var1315.y = var9;
                                                }
                                            }
                                        }
                                    } else {
                                        var1343 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                        var1346 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                        var1315 = new h2d.col.IPoint();
                                        var1350 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1350.isUndefined && !var1350.usingFactor) {
                                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                            var9 = -var9;
                                            var1315.x = var9;
                                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                            var9 = -var9;
                                            var1315.y = var9;
                                        } else {
                                            var1360 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!var1360.isUndefined && var1360.usingFactor) {
                                                var9 = Std.int(var1343 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                                var9 = -var9;
                                                var1315.x = var9;
                                                var9 = Std.int(var1346 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                                var9 = -var9;
                                                var1315.y = var9;
                                            }
                                        }
                                    }
                                } else {
                                    var1343 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var1346 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var1315 = new h2d.col.IPoint();
                                    var1350 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1350.isUndefined && !var1350.usingFactor) {
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var9 = -var9;
                                        var1315.x = var9;
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                        var9 = -var9;
                                        var1315.y = var9;
                                    } else {
                                        var1360 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1360.isUndefined && var1360.usingFactor) {
                                            var9 = Std.int(var1343 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var9 = -var9;
                                            var1315.x = var9;
                                            var9 = Std.int(var1346 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                            var9 = -var9;
                                            var1315.y = var9;
                                        }
                                    }
                                }
                            } else {
                                var1343 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var1346 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var1315 = new h2d.col.IPoint();
                                var1350 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var1350.isUndefined && !var1350.usingFactor) {
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var9 = -var9;
                                    var1315.x = var9;
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    var9 = -var9;
                                    var1315.y = var9;
                                } else {
                                    var1360 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1360.isUndefined && var1360.usingFactor) {
                                        var9 = Std.int(var1343 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var9 = -var9;
                                        var1315.x = var9;
                                        var9 = Std.int(var1346 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        var9 = -var9;
                                        var1315.y = var9;
                                    }
                                }
                            }
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var1315.x;
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var1315.y;
                            var1379 = x2 - ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width >> 1);
                            x3 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).x;
                            if (!(switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).destroyed) {
                                if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).lib != null) {
                                    if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).groupName != null) {
                                        if ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData != null) {
                                            frameData12 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).frameData;
                                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData12.x, frameData12.y);
                                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData12.wid, frameData12.hei);
                                            realX12 = frameData12.realX;
                                            realY12 = frameData12.realY;
                                            realWid12 = frameData12.realWid;
                                            realHei12 = frameData12.realHei;
                                            var1402 = new h2d.col.IPoint();
                                            pivot22 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!pivot22.isUndefined && !pivot22.usingFactor) {
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX12);
                                                var9 = -var9;
                                                var1402.x = var9;
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY12);
                                                var9 = -var9;
                                                var1402.y = var9;
                                            } else {
                                                pivot23 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                                if (!pivot23.isUndefined && pivot23.usingFactor) {
                                                    var9 = Std.int(realWid12 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX12);
                                                    var9 = -var9;
                                                    var1402.x = var9;
                                                    var9 = Std.int(realHei12 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY12);
                                                    var9 = -var9;
                                                    var1402.y = var9;
                                                }
                                            }
                                        } else {
                                            var1431 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                            var1434 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                            var1402 = new h2d.col.IPoint();
                                            var1438 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!var1438.isUndefined && !var1438.usingFactor) {
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                                var9 = -var9;
                                                var1402.x = var9;
                                                var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                                var9 = -var9;
                                                var1402.y = var9;
                                            } else {
                                                var1448 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                                if (!var1448.isUndefined && var1448.usingFactor) {
                                                    var9 = Std.int(var1431 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                                    var9 = -var9;
                                                    var1402.x = var9;
                                                    var9 = Std.int(var1434 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                                    var9 = -var9;
                                                    var1402.y = var9;
                                                }
                                            }
                                        }
                                    } else {
                                        var1431 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                        var1434 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                        var1402 = new h2d.col.IPoint();
                                        var1438 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1438.isUndefined && !var1438.usingFactor) {
                                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                            var9 = -var9;
                                            var1402.x = var9;
                                            var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                            var9 = -var9;
                                            var1402.y = var9;
                                        } else {
                                            var1448 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                            if (!var1448.isUndefined && var1448.usingFactor) {
                                                var9 = Std.int(var1431 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                                var9 = -var9;
                                                var1402.x = var9;
                                                var9 = Std.int(var1434 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                                var9 = -var9;
                                                var1402.y = var9;
                                            }
                                        }
                                    }
                                } else {
                                    var1431 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                    var1434 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                    var1402 = new h2d.col.IPoint();
                                    var1438 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1438.isUndefined && !var1438.usingFactor) {
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                        var9 = -var9;
                                        var1402.x = var9;
                                        var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                        var9 = -var9;
                                        var1402.y = var9;
                                    } else {
                                        var1448 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                        if (!var1448.isUndefined && var1448.usingFactor) {
                                            var9 = Std.int(var1431 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                            var9 = -var9;
                                            var1402.x = var9;
                                            var9 = Std.int(var1434 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                            var9 = -var9;
                                            var1402.y = var9;
                                        }
                                    }
                                }
                            } else {
                                var1431 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width;
                                var1434 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.height;
                                var1402 = new h2d.col.IPoint();
                                var1438 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var1438.isUndefined && !var1438.usingFactor) {
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                    var9 = -var9;
                                    var1402.x = var9;
                                    var9 = Std.int((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                    var9 = -var9;
                                    var1402.y = var9;
                                } else {
                                    var1448 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot;
                                    if (!var1448.isUndefined && var1448.usingFactor) {
                                        var9 = Std.int(var1431 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                        var9 = -var9;
                                        var1402.x = var9;
                                        var9 = Std.int(var1434 * (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                        var9 = -var9;
                                        var1402.y = var9;
                                    }
                                }
                            }
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dx = var1402.x;
                            (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.dy = var1402.y;
                            var1467 = x3 + ((switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }).rawTile.width >> 1);
                            var9 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; });
                            var9 += (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; });
                            levelFx.forgeHammerHit(var1379, var1467, var9, (switch (lightPart) { case __ClosureCtx_17670.Ctx(__param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }));
                        }
                    }
                }
                var1470 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _): __param; });
                var1475 = var1470[0];
                var1476 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, __param, _, _, _, _, _): __param; });
                var1477 = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; });
                var1470[0] = var1475 + var1476 * var1477.tmod;
            }
        }
        var var1481: Int = 0;
        while (true) {
            var var1482: Array<Dynamic> = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
            if (var1481 >= var1482.length) {
                break;
            }
            var var1484: Array<Dynamic> = (switch (lightPart) { case __ClosureCtx_17670.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; });
            if ((var1481 : UInt) >= (var1484.length : UInt)) {
                junk = null;
            } else {
                var array4: hl.NativeArray<Dynamic> = (@:privateAccess (cast var1484 : hl.types.ArrayObj<Dynamic>).array);
                junk = var1484[var1481];
            }
            var1481++;
            var junkHs: HSprite = junk.hs;
            junkHs.posChanged = true;
            var pxTmod: Float = px.tmod;
            var var1494: Float = junkHs.x + junk.dx * px.tmod;
            junkHs.x = var1494;
            var junkDx: Float = junk.dx;
            var pxTmod2: Float = px.tmod;
            var var1498: Float = Math.pow(0.9, px.tmod);
            junk.dx = junkDx * var1498;
            var junkHs2: HSprite = junk.hs;
            junkHs2.posChanged = true;
            var pxTmod3: Float = px.tmod;
            var var1506: Float = junkHs2.y + junk.dy * px.tmod;
            junkHs2.y = var1506;
            var pxTmod4: Float = px.tmod;
            var var1511: Float = junk.dy + junk.speedY * px.tmod;
            junk.dy = var1511;
            var junkHs3: HSprite = junk.hs;
            hsY = junk.hs.y;
            if (junk.baseY < hsY) {
                junk.dx = 0.0;
                junk.dy = 0.0;
                var junkHs4: HSprite = junk.hs;
                junkHs4.posChanged = true;
                junkHs4.y = junk.baseY;
            }
        }
    }

    public static function __anon_31614(lightPart: __ClosureCtx_17676, px: Process): Void {
        var var59: Bool;
        var var62: Array<Dynamic>;
        var var70: HSprite;
        var var79: Float;
        var var83: Float;
        var var88: Array<Dynamic>;
        var var93: Array<Dynamic>;
        var var98: Array<Float>;
        var var104: Array<Float>;
        var var109: Float;
        var var111: BiomeDisp;
        var var117: Bool;
        var var120: Array<Dynamic>;
        var var142: HSprite;
        var var153: Float;
        var scaleY2: Float;
        var var158: Array<Dynamic>;
        var var163: Array<Dynamic>;
        var var172: Array<Float>;
        var cd3: Cooldown;
        var cd2: Cooldown;
        var var192: Float;
        var var31: CdInst;
        var var207: CdInst;
        var levelViewport: Viewport;
        var var223: Float;
        var var231: Float;
        var var37: Bool;
        var var252: Array<Float>;
        var var257: Float;
        var var258: Float;
        var var259: BiomeDisp;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var48: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var var7: Int;
        var pivot3: SpritePivot;
        var var319: Float;
        var var322: Float;
        var var326: SpritePivot;
        var var336: SpritePivot;
        var cdFastCheck: haxe.ds.IntMap<Dynamic> = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).cd.fastCheck;
        if (!cdFastCheck.exists(100663296)) {
            var var56: Bool = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _): __param; })[0];
            if (var56) {
                var59 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; })[0];
                if (!var59) {
                    var62 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; });
                    var62[0] = true;
                    (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/forge_bellows_in.wav", hxd.res.Sound) : hxd.res.Sound), (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).x, (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).y, 0.25, null, null);
                }
                var70 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; });
                var79 = var70.scaleY + (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _): __param; })[0] * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).tmod;
                var70.posChanged = true;
                var70.scaleY = var79;
                var83 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _): __param; })[0];
                if (var83 < 0.0) {
                    var88 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, __param, _): __param; });
                    var88[0] = false;
                    var93 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _): __param; });
                    var93[0] = false;
                    var98 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; });
                    var98[0] = 0.0;
                }
                var104 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _): __param; });
                var109 = var104[0];
                var111 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; });
                var104[0] = var109 - 0.0005 * var111.tmod;
            } else {
                var117 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; })[0];
                if (!var117) {
                    var120 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; });
                    var120[0] = true;
                    (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/forge_bellows_out.wav", hxd.res.Sound) : hxd.res.Sound), (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).x, (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).y, 0.25, null, null);
                }
                var142 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; });
                var153 = var142.scaleY - (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; })[0] * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).tmod;
                var142.posChanged = true;
                var142.scaleY = var153;
                scaleY2 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).scaleY;
                if (scaleY2 <= 0.2) {
                    var158 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, _, _, __param): __param; });
                    var158[0] = false;
                    var163 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, __param, _, _, _, _, _): __param; });
                    var163[0] = true;
                    (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).posChanged = true;
                    (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).scaleY = 0.2;
                    var172 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, __param, _, _, _, _): __param; });
                    var172[0] = 0.03;
                    cd3 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).cd;
                    cd2 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).cd;
                    var192 = Math.ffloor((0.4 + Math.random() * 0.19999999999999996) * cd2.baseFps * 1000.0) / 1000.0;
                    var31 = cd3._getCdObject(100663296);
                    if (var31 == null || var192 >= var31.frames || !false) {
                        if (var192 <= 0.0) {
                            if (var31 != null) {
                                cd3.cdList.remove(var31);
                                var31.frames = 0.0;
                                var31.cb = null;
                                cd3.fastCheck.remove(var31.k);
                            }
                        } else {
                            cd3.fastCheck.set(100663296, true);
                            if (var31 != null) {
                                var31.frames = var192;
                            } else {
                                cd3.cdList.push(new CdInst(100663296, var192));
                            }
                        }
                        if (null != null) {
                            if (var192 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var207 = cd3._getCdObject(100663296);
                                if (var207 == null) {
                                    throw 'cannot bind onComplete(${100663296}): cooldown ${100663296} isn\'t running';
                                }
                                var207.cb = null;
                            }
                        }
                    }
                }
                levelViewport = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).level.viewport;
                var223 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, __param, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }) - levelViewport.x;
                if (((levelViewport.wid >> 1) + 300 : Float) >= (var223 < 0.0 ? -var223 : var223)) {
                    var231 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, __param, _, _, _, _, _, _, _, _, _, _, _, _): __param; }) - levelViewport.y;
                    var37 = (var231 < 0.0 ? -var231 : var231) <= ((levelViewport.hei >> 1) + 300 : Float);
                } else {
                    var37 = false;
                }
                if (var37) {
                    (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).level.fx.forgeHoverPuff((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; }).x, (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; }).y, 12.0, (switch (lightPart) { case __ClosureCtx_17676.Ctx(__param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }), 1);
                    (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; }).level.fx.forgeHoverPuff((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; }).x, (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; }).y, 7.199999999999999, (switch (lightPart) { case __ClosureCtx_17676.Ctx(__param, _, _, _, _, _, _, _, _, _, _, _, _, _, _): __param; }), 2);
                }
                var252 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, __param, _, _, _): __param; });
                var257 = var252[0];
                var258 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, _, _, _, _, __param, _, _): __param; });
                var259 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, __param, _, _, _, _, _, _, _, _, _, _, _): __param; });
                var252[0] = var257 + var258 * var259.tmod;
            }
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; }).alpha = 1.2 - (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).scaleY * 0.75;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, __param, _, _, _, _, _, _, _, _, _): __param; }).shader.intensity__ = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; }).alpha;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, __param, _, _, _, _, _, _, _, _): __param; }).shader.intensity__ = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, __param, _, _, _, _, _, _, _, _, _, _): __param; }).alpha;
            var x2: Float = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).x;
            var y2: Float = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).y;
            var scaleY3: Float = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).scaleY;
            if (!(switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).destroyed) {
                if ((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).lib != null) {
                    if ((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).groupName != null) {
                        if ((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).frameData != null) {
                            frameData2 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).frameData;
                            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.setPosition(frameData2.x, frameData2.y);
                            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.setSize(frameData2.wid, frameData2.hei);
                            realX2 = frameData2.realX;
                            realY2 = frameData2.realY;
                            realWid2 = frameData2.realWid;
                            realHei2 = frameData2.realHei;
                            var48 = new h2d.col.IPoint();
                            pivot2 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                                var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordX + realX2);
                                var7 = -var7;
                                var48.x = var7;
                                var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordY + realY2);
                                var7 = -var7;
                                var48.y = var7;
                            } else {
                                pivot3 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!pivot3.isUndefined && pivot3.usingFactor) {
                                    var7 = Std.int(realWid2 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX + realX2);
                                    var7 = -var7;
                                    var48.x = var7;
                                    var7 = Std.int(realHei2 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY + realY2);
                                    var7 = -var7;
                                    var48.y = var7;
                                }
                            }
                        } else {
                            var319 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.width;
                            var322 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.height;
                            var48 = new h2d.col.IPoint();
                            var326 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var326.isUndefined && !var326.usingFactor) {
                                var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                                var7 = -var7;
                                var48.x = var7;
                                var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                                var7 = -var7;
                                var48.y = var7;
                            } else {
                                var336 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                                if (!var336.isUndefined && var336.usingFactor) {
                                    var7 = Std.int(var319 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                    var7 = -var7;
                                    var48.x = var7;
                                    var7 = Std.int(var322 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                    var7 = -var7;
                                    var48.y = var7;
                                }
                            }
                        }
                    } else {
                        var319 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.width;
                        var322 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.height;
                        var48 = new h2d.col.IPoint();
                        var326 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var326.isUndefined && !var326.usingFactor) {
                            var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                            var7 = -var7;
                            var48.x = var7;
                            var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                            var7 = -var7;
                            var48.y = var7;
                        } else {
                            var336 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                            if (!var336.isUndefined && var336.usingFactor) {
                                var7 = Std.int(var319 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                                var7 = -var7;
                                var48.x = var7;
                                var7 = Std.int(var322 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                                var7 = -var7;
                                var48.y = var7;
                            }
                        }
                    }
                } else {
                    var319 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.width;
                    var322 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.height;
                    var48 = new h2d.col.IPoint();
                    var326 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                    if (!var326.isUndefined && !var326.usingFactor) {
                        var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                        var7 = -var7;
                        var48.x = var7;
                        var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                        var7 = -var7;
                        var48.y = var7;
                    } else {
                        var336 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                        if (!var336.isUndefined && var336.usingFactor) {
                            var7 = Std.int(var319 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                            var7 = -var7;
                            var48.x = var7;
                            var7 = Std.int(var322 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                            var7 = -var7;
                            var48.y = var7;
                        }
                    }
                }
            } else {
                var319 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.width;
                var322 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.height;
                var48 = new h2d.col.IPoint();
                var326 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                if (!var326.isUndefined && !var326.usingFactor) {
                    var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordX);
                    var7 = -var7;
                    var48.x = var7;
                    var7 = Std.int((switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.coordY);
                    var7 = -var7;
                    var48.y = var7;
                } else {
                    var336 = (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot;
                    if (!var336.isUndefined && var336.usingFactor) {
                        var7 = Std.int(var319 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorX);
                        var7 = -var7;
                        var48.x = var7;
                        var7 = Std.int(var322 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).pivot.centerFactorY);
                        var7 = -var7;
                        var48.y = var7;
                    }
                }
            }
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.dx = var48.x;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.dy = var48.y;
            var var355: Float = y2 - scaleY3 * (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, __param, _, _, _, _, _, _, _): __param; }).rawTile.height;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }).posChanged = true;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }).x = x2;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }).posChanged = true;
            (switch (lightPart) { case __ClosureCtx_17676.Ctx(_, _, _, _, _, _, _, _, __param, _, _, _, _, _, _): __param; }).y = var355;
        }
    }

    public static function __anon_31615(cells: __ClosureCtx_17678, cellsContainer: Process): Void {
        var var2: Int = 0;
        while (true) {
            var length2: Int = (switch (cells) { case __ClosureCtx_17678.Ctx(__param, _): __param; }).length;
            if (var2 >= length2) {
                break;
            }
            var c: { var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; } = (switch (cells) { case __ClosureCtx_17678.Ctx(__param, _): __param; })[var2];
            var2++;
            var cHs: HSprite = c.hs;
            var cScale: Float = c.scale;
            var var20: Float = Math.sin(Std.int(cellsContainer.ftime) / c.speedX);
            var var23: Float = cScale + var20 * 0.1;
            cHs.posChanged = true;
            cHs.scaleX = var23;
            cHs.posChanged = true;
            cHs.scaleY = var23;
            var cHs2: HSprite = c.hs;
            cHs2.posChanged = true;
            var y2: Float = cHs2.y;
            var var31: Float = cHs2.y + c.dy * cellsContainer.tmod;
            cHs2.y = var31;
            c.dy += 0.3 * cellsContainer.tmod;
            var hsY: Float = c.hs.y;
            if (c.baseY < hsY) {
                c.dy = 0.0;
                var cHs3: HSprite = c.hs;
                cHs3.posChanged = true;
                cHs3.y = c.baseY;
            }
            var cHs4: HSprite = c.hs;
            var cellsContainerFtime: Float = cellsContainer.ftime;
            var x2: Float = (switch (cells) { case __ClosureCtx_17678.Ctx(_, __param): __param; }).x;
            var var51: Float = Math.cos(Std.int(cellsContainerFtime) / c.speedX);
            var var53: Float = var51 * c.rangeX;
            cHs4.posChanged = true;
            cHs4.x = x2 + (var53 + 1.7) * 24.0;
        }
    }

    public static function __anon_31616(py: __ClosureCtx_17685, ranges: Int, e: Int, this_: Int, xmin: Int, xmax: Float, ymin: Float, ymax: Float, pxmin: Float): Void {
        (switch (py) { case __ClosureCtx_17685.Ctx(_, __param, _, _): __param; }).push({ xmin: ranges, xmax: e });
        (switch (py) { case __ClosureCtx_17685.Ctx(_, _, _, __param): __param; }).onAddFloorJunk((switch (py) { case __ClosureCtx_17685.Ctx(_, _, __param, _): __param; }).entry, (switch (py) { case __ClosureCtx_17685.Ctx(_, _, __param, _): __param; }).px, (switch (py) { case __ClosureCtx_17685.Ctx(__param, _, _, _): __param; }), ranges, e, this_, xmin);
    }

    public static function __anon_31618(deck: __ClosureCtx_17690, p: Int, e: Int, this_: Int, xmin: Int, xmax: Float, ymin: Float, ymax: Float, pxmin: Float): Void {
        (switch (deck) { case __ClosureCtx_17690.Ctx(_, _, _, __param): __param; }).onAddWallJunk((switch (deck) { case __ClosureCtx_17690.Ctx(_, _, __param, _): __param; }), (switch (deck) { case __ClosureCtx_17690.Ctx(_, __param, _, _): __param; }).x, (switch (deck) { case __ClosureCtx_17690.Ctx(_, __param, _, _): __param; }).y, p, e, this_, xmin);
        if ((switch (deck) { case __ClosureCtx_17690.Ctx(_, _, __param, _): __param; }).once) {
            (switch (deck) { case __ClosureCtx_17690.Ctx(__param, _, _, _): __param; }).remove((switch (deck) { case __ClosureCtx_17690.Ctx(_, _, __param, _): __param; }));
        }
    }
}
