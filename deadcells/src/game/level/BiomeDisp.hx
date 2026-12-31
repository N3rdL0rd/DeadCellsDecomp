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
import light.PointLight;
import shader.GlowKey;
import shader.NormalMap;
import steam.Api;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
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
    public var objPoints: haxe.ds.StringMap<Array<tool.CPoint>>;
    public var lightPoints: Array<tool.CPoint>;
    public var lanterns: Array<{ var a: HSpriteBE; var b: HSpriteBE; var t: Float; }>;
    public var lightFX: Array<HSpriteBE>;
    public var outsideJunkDeck: RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>;
    public var floorJunkDeck: RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>;
    public var floorWallJunkDeck: RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>;
    public var wallJunkDeck: RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>;
    public var floorStampDecks: Array<SizedTileDeck>;
    public var floorStampDecksL: Array<SizedTileDeck>;
    public var floorStampDecksR: Array<SizedTileDeck>;
    public var floorStampDecksLR: Array<SizedTileDeck>;
    public var waterPools: Array<Array<Dynamic>>;
    public var voronoi: h2d.col.Voronoi;
    public var tmpBounds: h2d.col.Bounds;
    public var bossFlags: Array<{ var h: Float; var rays: Array<DynElem>; var x: Float; var y: Float; }>;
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

    public function new(p: pr.Level, m: LevelMap, parallax_: Array<DynElem>) {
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
        this.objPoints = new haxe.ds.StringMap<Array<tool.CPoint>>();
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
        this.bossFlags = ([] : Array<{ var h: Float; var rays: Array<DynElem>; var x: Float; var y: Float; }>);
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
        this.outsideJunkDeck = new RandDeck(this.rng.random);
        this.floorJunkDeck = new RandDeck(this.rng.random);
        this.floorWallJunkDeck = new RandDeck(this.rng.random);
        this.wallJunkDeck = new RandDeck(this.rng.random);
        var groups = this.level.slib.groups;
        var types: haxe.ds.StringMap<Array<RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>>> = [
            "outsideJunk/" => [this.outsideJunkDeck],
            "floorJunk/" => [this.floorJunkDeck, this.floorWallJunkDeck],
            "floorWallJunk/" => [this.floorWallJunkDeck],
            "wallJunkOnce/" => [this.wallJunkDeck],
            "wallJunk/" => [this.wallJunkDeck]
        ];
        for (group in groups.keys()) {
            var frames = groups.get(group).frames;
            function addToJunkDeck(decks: Array<RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>>, type: String, once: Bool = false): Bool {
                if (group.indexOf(type) < 0) {
                    return false;
                }
                if (group.indexOf("_noblood") >= 0) {
                    return false;
                }
                var isWall: Bool = type.indexOf("wall") == 0;
                var rx: Float = isWall ? 0.5 : 0.0;
                var ry: Float = isWall ? 0.0 : 1.0;
                for (i in 0...frames.length) {
                    if (frames[i] == null) {
                        continue;
                    }
                    var tile: h2d.Tile = null;
                    var noblood: Bool = (Main.ME == null || Main.ME.options.noBlood != false) && {
                        var lib = this.level.slib;
                        var k = group + "_noblood";
                        if (k == null || i < 0 || !lib.groups.exists(k)) false else {
                            var g = lib.groups.get(k);
                            g.frames.length > i && g.frames[i] != null;
                        }
                    };
                    if (noblood) {
                        tile = this.level.slib.getTile(group + "_noblood", i, rx, ry);
                    } else {
                        tile = this.level.slib.getTile(group, i, rx, ry);
                    }
                    for (deck in decks) {
                        deck.push({ tile: tile, name: group, once: once, id: i });
                    }
                }
                return true;
            }
            for (type => decks in types) {
                if (addToJunkDeck(decks, type, type.indexOf("Once") >= 0)) {
                    break;
                }
            }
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
        for (r in this.lmap.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                var cx: Int;
                cx = m.cx + r.x;
                var cy: Int;
                cy = m.cy + r.y;
                var mKind: String;
                mKind = m.kind;
                switch (mKind) {
                    case "FireDeco":
                        this.addFireDeco(m, cx, cy, m.xr, m.yr, null, null, null, r.flags.toInt() & 4 != 0, m.dir, 0.5, false);
                    case "GodRayDeco":
                        this.addGodRayDeco(m, cx, cy, m.xr, m.yr, null, null, null, r.flags.toInt() & 4 != 0, m.dir, 0.5, false);
                    case "LoreDeco":
                        this.addLoreDeco(m, cx, cy, m.xr, m.yr, null, null, null, r.flags.toInt() & 4 != 0, m.dir, 0.5, false);
                    default:
                        continue;
                }
            }
            var rRType: String;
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
        var dist: Float = 28.799999999999997;
        for (flask in this.posFlasks) {
            var flaskX: Float;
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
            var m: Marker = rseed.arrayPick(cast fms);
            var mWidth: Int = m.width;
            var mWidth2: Float = m.width;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            var mCx: Int = m.cx;
            x = (sr.x + m.cx + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * mWidth2) * 24.0;
            var mHeight: Int = m.height;
            var mHeight2: Float = m.height;
            var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed2;
            var mCy: Int = m.cy;
            y = (sr.y + m.cy + (2.0 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (mHeight2 - 2.0))) * 24.0;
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
        var itemData: Dynamic;
        var item2: Rows.ItemRow2;
        var list: Array<String>;
        var itemsNeeded: Array<String>;
        var p: tool.FPoint;
        var m: tool.ItemMetaManager.ItemProgress;
        var item: Rows.ItemRow2;
        var rseed: Rand = new Rand(this.level.map.seed);
        rseed.initSeed(this.level.game.user.userId, null);
        var enumParam: String;
        var onlySkin: Bool = sr.rTemplate == "SkinningRoom";
        if (onlySkin) {
            var items: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
            for (item3 in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
                var fromItem: tool.InventItem = tool.InventItem.fromItem(item3.id, null);
                if (fromItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = fromItem.kind;
                    switch (kind2) {
                        case Weapon(enumParam372):
                            enumParam = enumParam372;
                        case Active(enumParam373):
                            enumParam = enumParam373;
                        case Talisman(enumParam374):
                            enumParam = enumParam374;
                        case BagItem(enumParam375):
                            enumParam = enumParam375;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam376):
                            enumParam = enumParam376;
                        case PreciousLoot(enumParam377):
                            enumParam = enumParam377;
                        case Meta(enumParam378):
                            enumParam = enumParam378;
                        case Perk(enumParam379):
                            enumParam = enumParam379;
                        case Skin(enumParam380):
                            enumParam = enumParam380;
                        case Head(enumParam381):
                            enumParam = enumParam381;
                        case Aspect(enumParam382):
                            enumParam = enumParam382;
                        case BossRushStatueUnlock(enumParam383):
                            enumParam = enumParam383;
                    }
                    itemData = dataItem.byId.get(enumParam);
                    fromItem._itemData = itemData;
                }
                var flag: Bool;
                if (fromItem._itemData.group == 13 && !fromItem.hasTag("NotRealItem")) {
                    var dlc2: String = item3.dlc;
                    enumParam = dlc2;
                    if (dlc2 != null) {
                        enumParam = dlc2;
                        var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc2);
                        if (tool.DLC.installMaskCacheDirty) {
                            var installMask: Int = 0;
                            var n: Int = 1;
                            for (allEnum in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                    installMask = installMask | n;
                                }
                                n = n << 1;
                            }
                            tool.DLC.installMask = installMask;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                flag = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                flag = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                flag = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                flag = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                flag = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    items.push(item3);
                }
            }
            list = ([] : Array<String>);
            for (item4 in items) {
                list.push(item4.id);
            }
            itemsNeeded = list;
        } else {
            var inventItems: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
            for (item5 in Cdb.getAllItemsInGame(true)) {
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam384):
                            enumParam = enumParam384;
                        case Active(enumParam385):
                            enumParam = enumParam385;
                        case Talisman(enumParam386):
                            enumParam = enumParam386;
                        case BagItem(enumParam387):
                            enumParam = enumParam387;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam388):
                            enumParam = enumParam388;
                        case PreciousLoot(enumParam389):
                            enumParam = enumParam389;
                        case Meta(enumParam390):
                            enumParam = enumParam390;
                        case Perk(enumParam391):
                            enumParam = enumParam391;
                        case Skin(enumParam392):
                            enumParam = enumParam392;
                        case Head(enumParam393):
                            enumParam = enumParam393;
                        case Aspect(enumParam394):
                            enumParam = enumParam394;
                        case BossRushStatueUnlock(enumParam395):
                            enumParam = enumParam395;
                    }
                    itemData = dataItem2.byId.get(enumParam);
                    item5._itemData = itemData;
                }
                var flag2: Bool;
                var dlc3: String = item5._itemData.dlc;
                enumParam = dlc3;
                if (dlc3 != null) {
                    enumParam = dlc3;
                    var enumFromCdbId2: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc3);
                    if (tool.DLC.installMaskCacheDirty) {
                        var installMask2: Int = 0;
                        var n2: Int = 1;
                        for (allEnum2 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum2))) {
                                installMask2 = installMask2 | n2;
                            }
                            n2 = n2 << 1;
                        }
                        tool.DLC.installMask = installMask2;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId2) {
                        case RiseOfTheGiant:
                            flag2 = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            flag2 = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            flag2 = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            flag2 = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            flag2 = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    inventItems.push(item5);
                }
            }
            list = ([] : Array<String>);
            for (inventItem in inventItems) {
                var kind4: tool.InventItemKind = inventItem.kind;
                switch (kind4) {
                    case Weapon(enumParam396):
                        enumParam = enumParam396;
                    case Active(enumParam397):
                        enumParam = enumParam397;
                    case Talisman(enumParam398):
                        enumParam = enumParam398;
                    case BagItem(enumParam399):
                        enumParam = enumParam399;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam400):
                        enumParam = enumParam400;
                    case PreciousLoot(enumParam401):
                        enumParam = enumParam401;
                    case Meta(enumParam402):
                        enumParam = enumParam402;
                    case Perk(enumParam403):
                        enumParam = enumParam403;
                    case Skin(enumParam404):
                        enumParam = enumParam404;
                    case Head(enumParam405):
                        enumParam = enumParam405;
                    case Aspect(enumParam406):
                        enumParam = enumParam406;
                    case BossRushStatueUnlock(enumParam407):
                        enumParam = enumParam407;
                }
                list.push(enumParam);
            }
            itemsNeeded = list;
        }
        var numFlaskNeed: Int = itemsNeeded.length;
        var markers: Array<Marker> = ([] : Array<Marker>);
        for (item6 in sr.getMarkersOfType("CustomDeco")) {
            if (item6.customId.indexOf("flaskZone", null) != -1) {
                markers.push(item6);
            }
        }
        var fzs: Array<Marker> = markers;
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
                itemData = Data.item.byId.get(m.itemId);
                item = itemData;
                if (item == null) {
                    continue;
                }
                if (m.unlocked && (onlySkin || item.cellCost > 0)) {
                    var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed;
                    (new en.deco.CellFlask(this.level, p.x, p.y, ((Std.int(seed) & 1073741823) : Int) % numFlaskNeed, tool.InventItem.fromItem(item.id, null))).init();
                } else {
                    var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed2;
                    (new en.deco.CellFlask(this.level, p.x, p.y, ((Std.int(seed2) & 1073741823) : Int) % numFlaskNeed, null)).init();
                }
            } catch (e:String) {
                var seed3: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed3;
                (new en.deco.CellFlask(this.level, p.x, p.y, ((Std.int(seed3) & 1073741823) : Int) % numFlaskNeed, null)).init();
            }
            idx++;
            if (idx >= this.posFlasks.length) {
                break;
            }
        }
    }

    public function initBossParts(sr: Room, list: Array<Rows.MobRow>, forceDisplay: Bool = false): Void {
        var rseed: Rand = new Rand(this.level.map.seed);
        rseed.initSeed(this.level.game.user.userId, null);
        var x: Float;
        var y: Float;
        if (list == null) {
            var mobs: Array<Rows.MobRow> = ([] : Array<Rows.MobRow>);
            for (item in (cast (cast (Data.mob.all)) : Array<Rows.MobRow>)) {
                if (item.genTags & 1 << 2 != 0 && item.genTags & 1 << 6 == 0 && item.id != "AmazonTactic" && item.id != "AmazonBrutal" && item.id != "Collector") {
                    mobs.push(item);
                }
            }
            list = mobs;
        }
        var numPartNeed: Int = list.length;
        var fzs: Array<Marker> = ([] : Array<Marker>);
        for (item2 in sr.getMarkersOfType("CustomDeco")) {
            if (item2.customId.indexOf("flaskZone", null) != -1) {
                fzs.push(item2);
            }
        }
        var fms: Marker = sr.getMarkersOfType("Flasks")[0];
        this.posFlasks = ([] : Array<tool.FPoint>);
        for (i in 0...numPartNeed) {
            x = (sr.x + fms.cx + fms.width * (i / numPartNeed)) * 24.0;
            var value: Float;
            value = fms.height * 0.65;
            var fmsHeight: Float;
            fmsHeight = fms.height;
            var seed: Float;
            seed = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            y = (sr.y + fms.cy + (value + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * (fmsHeight - value))) * 24.0;
            this.posFlasks.push(new tool.FPoint(x, y));
        }
        var idx: Int = 0;
        for (b in list) {
            var p: tool.FPoint;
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
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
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
        var availableStamps: RandDeck<{ var size: Int; var id: String; }> = new RandDeck(this.rng.random);
        var sequenceOwner = this;
        var levelSlib: SpriteLib = sequenceOwner.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("stampWallSmall") && (levelSlib.groups.get("stampWallSmall") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 1, id: "stampWallSmall" });
        }
        var levelSlib2: SpriteLib = sequenceOwner.level.slib;
        if (0 >= 0 && levelSlib2.groups.exists("stampWallMedium") && (levelSlib2.groups.get("stampWallMedium") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 2, id: "stampWallMedium" });
        }
        var levelSlib3: SpriteLib = sequenceOwner.level.slib;
        if (0 >= 0 && levelSlib3.groups.exists("stampWallBig") && (levelSlib3.groups.get("stampWallBig") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 3, id: "stampWallBig" });
        }
        var levelSlib4: SpriteLib = sequenceOwner.level.slib;
        if (0 >= 0 && levelSlib4.groups.exists("stampWallHuge") && (levelSlib4.groups.get("stampWallHuge") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 4, id: "stampWallHuge" });
        }
        var levelSlib5: SpriteLib = sequenceOwner.level.slib;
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
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                var flag: Bool;
                if (df & 16384 != 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid: Int = (cx >= 0 && cx < lmap2.wid && cy + 1 >= 0 && cy + 1 < lmap2.hei ? lmap2.decoGrid[cx + (cy + 1) * lmap2.wid] : 0);
                    flag = decoGrid & 16384 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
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
        var dirtPresenceByPositionId: haxe.ds.IntMap<Bool> = new haxe.ds.IntMap<Bool>();
        var tileName: String;
        var i: Int = 0;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                tileName = null;
                var n: Int;
                n = i;
                i++;
                if (n % 30 == 0) {
                    Boot.tryRender();
                }
                var lmap8: LevelMap;
                lmap8 = this.lmap;
                var flag: Bool;
                var lmap: LevelMap;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    if (lmap8.collisions[cx + cy * lmap8.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderUp", cx, this.lmap.getGroundY(cx, cy))) {
                        flag = true;
                    } else {
                        lmap = this.lmap;
                        flag = cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei && lmap.collisions[cx + cy * lmap.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                    }
                } else {
                    lmap = this.lmap;
                    flag = cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei && lmap.collisions[cx + cy * lmap.wid] & 32 != 0 && this.lmap.hasMarker("VineLadderDown", cx, cy - 1);
                }
                if (flag) {
                    super.addTile(this.groupFrontWalls, "vineTopOff", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                }
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var flag2: Bool;
                if (lmap9.hasCollEq(cx, cy, 225, 1)) {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    flag2 = !(cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei && lmap10.collisions[cx + cy * lmap10.wid] & 64 != 0);
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap11: LevelMap;
                    lmap11 = this.lmap;
                    var lc: Bool;
                    if (lmap11.hasCollEq(cx - 1, cy, 225, 1)) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var n2: Int;
                        n2 = cx - 1;
                        var flag3: Bool;
                        if (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            if (lmap2.collisions[n2 + cy * lmap2.wid] & 8 != 0) {
                                if (lmap2.hasColl(n2, cy + 1)) {
                                    flag3 = n2 >= 0 && n2 < lmap2.wid && cy - 1 >= 0 && cy - 1 < lmap2.hei && lmap2.collisions[n2 + (cy - 1) * lmap2.wid] & 512 != 0;
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                        lc = !flag3;
                    } else {
                        lc = false;
                    }
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    var rc: Bool;
                    if (lmap12.hasCollEq(cx + 1, cy, 225, 1)) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var n3: Int;
                        n3 = cx + 1;
                        var flag4: Bool;
                        if (cx + 1 >= 0 && cx + 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            if (lmap3.collisions[n3 + cy * lmap3.wid] & 8 != 0) {
                                if (lmap3.hasColl(n3, cy + 1)) {
                                    flag4 = n3 >= 0 && n3 < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei && lmap3.collisions[n3 + (cy - 1) * lmap3.wid] & 512 != 0;
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                        rc = !flag4;
                    } else {
                        rc = false;
                    }
                    var lmap13: LevelMap;
                    lmap13 = this.lmap;
                    var decoGrid: Int = (cx >= 0 && cx < lmap13.wid && cy >= 0 && cy < lmap13.hei ? lmap13.decoGrid[cx + cy * lmap13.wid] : 0);
                    var isLadder: Bool;
                    isLadder = decoGrid & 16384 != 0;
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var flag5: Bool;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        if (lmap4.collisions[cx + cy * lmap4.wid] & 8 != 0) {
                            if (lmap4.hasColl(cx, cy + 1)) {
                                flag5 = cx >= 0 && cx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei && lmap4.collisions[cx + (cy - 1) * lmap4.wid] & 512 != 0;
                            } else {
                                flag5 = true;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = false;
                    }
                    if (!flag5 && !isLadder) {
                        tileName = "dirt";
                        if (!lc || !rc) {
                            tileName = "stoneWall";
                        }
                        var flag6: Bool;
                        if (this.useStonePlatform) {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var decoGrid2: Int = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0);
                            flag6 = decoGrid2 & 1048576 != 0;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var lmap14: LevelMap;
                            lmap14 = this.lmap;
                            if (!(lmap14.hasCollEq(cx - 1, cy, 225, 1))) {
                                tileName = "stonePlatformRight";
                            } else {
                                var lmap6: LevelMap;
                                lmap6 = this.lmap;
                                tileName = (!(lmap6.hasCollEq(cx + 1, cy, 225, 1)) ? "stonePlatformLeft" : "stonePlatform");
                            }
                        }
                        if (tileName == "dirt") {
                            dirtPresenceByPositionId.set(this.getPositionId(cx, cy, this.lmap.wid), true);
                        } else {
                            super.addTile(this.groupFrontWalls, tileName, cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                        }
                        var lmap15: LevelMap;
                        lmap15 = this.lmap;
                        var flag7: Bool;
                        if (lmap15.hasCollEq(cx, cy - 1, 225, 1)) {
                            var lmap16: LevelMap;
                            lmap16 = this.lmap;
                            flag7 = cx >= 0 && cx < lmap16.wid && cy - 1 >= 0 && cy - 1 < lmap16.hei && lmap16.collisions[cx + (cy - 1) * lmap16.wid] & 64 != 0;
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            var lmap17: LevelMap;
                            lmap17 = this.lmap;
                            var decoGrid3: Int = (cx >= 0 && cx < lmap17.wid && cy >= 0 && cy < lmap17.hei ? lmap17.decoGrid[cx + cy * lmap17.wid] : 0);
                            flag8 = decoGrid3 & 16777216 == 0;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var t: String;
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
                        var lmap18: LevelMap;
                        lmap18 = this.lmap;
                        var flag9: Bool;
                        if (lmap18.hasCollEq(cx, cy + 1, 225, 1)) {
                            var lmap7: LevelMap;
                            lmap7 = this.lmap;
                            flag9 = cx >= 0 && cx < lmap7.wid && cy + 1 >= 0 && cy + 1 < lmap7.hei && lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 64 != 0;
                        } else {
                            flag9 = true;
                        }
                        var flag10: Bool;
                        if (flag9) {
                            if (this.useStonePlatform) {
                                var lmap19: LevelMap;
                                lmap19 = this.lmap;
                                var decoGrid4: Int = (cx >= 0 && cx < lmap19.wid && cy >= 0 && cy < lmap19.hei ? lmap19.decoGrid[cx + cy * lmap19.wid] : 0);
                                flag10 = decoGrid4 & 1048576 == 0;
                            } else {
                                flag10 = true;
                            }
                        } else {
                            flag10 = false;
                        }
                        if (flag10) {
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
        var pendingTileBoundaries: Array<hxd.clipper.Rect> = ([] : Array<hxd.clipper.Rect>);
        var currentTileBoundary: hxd.clipper.Rect = null;
        var hasDirt: Bool = false;
        this.dirtTileBoundaries = ([] : Array<hxd.clipper.Rect>);
        var getCurrentTileData: ((Int, Int) -> hxd.clipper.Rect) = function(cx: Int, cy: Int): hxd.clipper.Rect {
            for (i in 0...pendingTileBoundaries.length) {
                if (cx >= pendingTileBoundaries[i].left && pendingTileBoundaries[i].right >= cx) {
                    return pendingTileBoundaries[i];
                }
                if (cx - 1 >= pendingTileBoundaries[i].left && pendingTileBoundaries[i].right >= cx - 1 && cy == pendingTileBoundaries[i].top) {
                    return pendingTileBoundaries[i];
                }
            }
            return null;
        };
        for (cy in 0...this.lmap.hei) {
            for (cx in 0...this.lmap.wid) {
                currentTileBoundary = getCurrentTileData(cx, cy);
                hasDirt = dirtPresenceByPositionId.get(this.getPositionId(cx, cy, this.lmap.wid)) != null;
                if (hasDirt) {
                    if (currentTileBoundary == null) {
                        pendingTileBoundaries.push(new hxd.clipper.Rect(cx, cy, cx, cy));
                    } else {
                        if (cx > currentTileBoundary.right) {
                            currentTileBoundary.right = cx;
                        }
                        if (cy > currentTileBoundary.bottom && cx == currentTileBoundary.right) {
                            currentTileBoundary.bottom = cy;
                        }
                    }
                } else {
                    if (currentTileBoundary != null && currentTileBoundary.top != cy) {
                        currentTileBoundary.bottom = cy;
                        pendingTileBoundaries.remove(currentTileBoundary);
                        currentTileBoundary.right += 1;
                        this.dirtTileBoundaries.push(currentTileBoundary);
                        if (cx > currentTileBoundary.left && cx <= currentTileBoundary.right) {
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
        for (tileBoundary in this.dirtTileBoundaries) {
            var dirtTile: h2d.Tile;
            dirtTile = this.groupFrontWalls.getTile("dirt", 0, (0 : Float));
            var tilePosX: Int;
            tilePosX = (tileBoundary.left : Int) * 24;
            var tilePosY: Int;
            tilePosY = (tileBoundary.top : Int) * 24;
            var tileWidth: Int;
            tileWidth = ((tileBoundary.right : Int) - (tileBoundary.left : Int)) * 24;
            var tileHeight: Int;
            tileHeight = ((tileBoundary.bottom : Int) - (tileBoundary.top : Int)) * 24;
            dirtTile.scaleToSize(tileWidth, tileHeight);
            this.groupFrontWalls.add(tilePosX, tilePosY, dirtTile);
        }
    }

    public function renderOneWay(cx: Int, cy: Int, leftCorner: Bool, rightCorner: Bool, isLadder: Bool): Void {
        var hasCollEq: Bool;
        if (!isLadder && leftCorner) {
            var lmap2: LevelMap = this.lmap;
            var n: Int = cx - 1;
            hasCollEq = lmap2.hasCollEq(n, cy + 1, 225, 1);
        } else {
            hasCollEq = false;
        }
        var flag: Bool;
        if (hasCollEq) {
            var lmap4: LevelMap = this.lmap;
            var n2: Int = cx - 1;
            var n3: Int = cy + 1;
            var flag2: Bool;
            if (n2 >= 0 && n2 < lmap4.wid && cy + 1 >= 0 && cy + 1 < lmap4.hei) {
                if (lmap4.collisions[n2 + n3 * lmap4.wid] & 8 != 0) {
                    if (lmap4.hasColl(n2, n3 + 1)) {
                        flag2 = n2 >= 0 && n2 < lmap4.wid && n3 - 1 >= 0 && n3 - 1 < lmap4.hei && lmap4.collisions[n2 + (n3 - 1) * lmap4.wid] & 512 != 0;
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
        } else {
            flag = false;
        }
        var flag3: Bool;
        if (flag) {
            var lmap5: LevelMap = this.lmap;
            var n4: Int = cx + 1;
            if (cx + 1 >= 0 && cx + 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                if (lmap5.collisions[n4 + cy * lmap5.wid] & 8 != 0) {
                    if (lmap5.hasColl(n4, cy + 1)) {
                        flag3 = n4 >= 0 && n4 < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei && lmap5.collisions[n4 + (cy - 1) * lmap5.wid] & 512 != 0;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3) {
            var lmap6: LevelMap = this.lmap;
            var n5: Int = cx + 2;
            if (cx + 2 >= 0 && cx + 2 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                if (lmap6.collisions[n5 + cy * lmap6.wid] & 8 != 0) {
                    if (lmap6.hasColl(n5, cy + 1)) {
                        flag4 = n5 >= 0 && n5 < lmap6.wid && cy - 1 >= 0 && cy - 1 < lmap6.hei && lmap6.collisions[n5 + (cy - 1) * lmap6.wid] & 512 != 0;
                    } else {
                        flag4 = true;
                    }
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
        } else {
            flag4 = false;
        }
        if (flag4) {
            super.addTile(this.groupGameplayProps, "woodenCornerLeft", cx, cy, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
        } else {
            var lmap7: LevelMap = this.lmap;
            var decoGrid: Int = (cx + 1 >= 0 && cx + 1 < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + 1 + cy * lmap7.wid] : 0);
            var hasCollEq2: Bool;
            if (decoGrid & 16384 == 0) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                hasCollEq2 = lmap3.hasCollEq(cx + 2, cy, 225, 1);
            } else {
                hasCollEq2 = false;
            }
            var flag5: Bool;
            if (hasCollEq2) {
                var lmap8: LevelMap;
                lmap8 = this.lmap;
                var n6: Int;
                n6 = cx + 2;
                var flag6: Bool;
                if (cx + 2 >= 0 && cx + 2 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    if (lmap8.collisions[n6 + cy * lmap8.wid] & 8 != 0) {
                        if (lmap8.hasColl(n6, cy + 1)) {
                            flag6 = n6 >= 0 && n6 < lmap8.wid && cy - 1 >= 0 && cy - 1 < lmap8.hei && lmap8.collisions[n6 + (cy - 1) * lmap8.wid] & 512 != 0;
                        } else {
                            flag6 = true;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            var hasCollEq3: Bool;
            if (flag5) {
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var n7: Int;
                n7 = cx + 2;
                hasCollEq3 = lmap9.hasCollEq(n7, cy + 1, 225, 1);
            } else {
                hasCollEq3 = false;
            }
            var flag7: Bool;
            if (hasCollEq3) {
                var lmap10: LevelMap;
                lmap10 = this.lmap;
                var n8: Int;
                n8 = cx + 2;
                var n9: Int;
                n9 = cy + 1;
                var flag8: Bool;
                if (n8 >= 0 && n8 < lmap10.wid && cy + 1 >= 0 && cy + 1 < lmap10.hei) {
                    if (lmap10.collisions[n8 + n9 * lmap10.wid] & 8 != 0) {
                        if (lmap10.hasColl(n8, n9 + 1)) {
                            flag8 = n8 >= 0 && n8 < lmap10.wid && n9 - 1 >= 0 && n9 - 1 < lmap10.hei && lmap10.collisions[n8 + (n9 - 1) * lmap10.wid] & 512 != 0;
                        } else {
                            flag8 = true;
                        }
                    } else {
                        flag8 = false;
                    }
                } else {
                    flag8 = false;
                }
                flag7 = !flag8;
            } else {
                flag7 = false;
            }
            var flag9: Bool;
            if (flag7) {
                var lmap11: LevelMap;
                lmap11 = this.lmap;
                var n10: Int;
                n10 = cx + 1;
                if (cx + 1 >= 0 && cx + 1 < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                    if (lmap11.collisions[n10 + cy * lmap11.wid] & 8 != 0) {
                        if (lmap11.hasColl(n10, cy + 1)) {
                            flag9 = n10 >= 0 && n10 < lmap11.wid && cy - 1 >= 0 && cy - 1 < lmap11.hei && lmap11.collisions[n10 + (cy - 1) * lmap11.wid] & 512 != 0;
                        } else {
                            flag9 = true;
                        }
                    } else {
                        flag9 = false;
                    }
                } else {
                    flag9 = false;
                }
            } else {
                flag9 = false;
            }
            var flag10: Bool;
            if (flag9) {
                var lmap12: LevelMap;
                lmap12 = this.lmap;
                var n11: Int;
                n11 = cx - 1;
                if (cx - 1 >= 0 && cx - 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                    if (lmap12.collisions[n11 + cy * lmap12.wid] & 8 != 0) {
                        if (lmap12.hasColl(n11, cy + 1)) {
                            flag10 = n11 >= 0 && n11 < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei && lmap12.collisions[n11 + (cy - 1) * lmap12.wid] & 512 != 0;
                        } else {
                            flag10 = true;
                        }
                    } else {
                        flag10 = false;
                    }
                } else {
                    flag10 = false;
                }
            } else {
                flag10 = false;
            }
            if (flag10) {
                super.addTile(this.groupGameplayProps, "woodenCornerRight", cx + 1, cy, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
            }
        }
        var t: String = "woodenPlatform";
        if (isLadder) {
            t = "ladderPlatform";
        } else {
            var lmap13: LevelMap = this.lmap;
            if (!(lmap13.hasCollEq(cx - 1, cy, 225, 1))) {
                t = t + "_left";
            } else {
                var lmap14: LevelMap;
                lmap14 = this.lmap;
                if (!(lmap14.hasCollEq(cx + 1, cy, 225, 1))) {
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
            var value: Float;
            switch (type) {
                case TopLeft:
                    suffix = "Left";
                    value = 0.0;
                    xr = 0.0;
                    dx = 0;
                case TopRight:
                    suffix = "Right";
                    value = 1.0;
                    xr = 1.0;
                    dx = 0;
                default:
                    return;
            }
            if (wid >= 6 && hei >= this.bigFrontCornerMinHei) {
                super.addTile(this.groupFrontWalls, "blackBeam_top" + suffix, cx - dx, cy - 1, value, cast 0, xr, null, null, null, null, null, null, null);
            } else {
                super.addTile(this.groupFrontWalls, "littleBlackBeam_top" + suffix, cx - dx, cy, value, cast 0, xr, null, null, null, null, null, null, null);
            }
            var l: PointLight = super.addDecoLight((cx + 0.5 * dx) * 24.0, (cy + 0.5) * 24.0, this.getHighlightColor());
            l.visibilityGroup = 0;
            return;
        }
    }

    public override function renderFloorStamps(): Void {
        for (room in this.lmap.rooms) {
            for (marker in room.getMarkersOfType("BreakableWall")) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var noFrontDeco: DecoFlag;
                noFrontDeco = DecoFlag.NoFrontDeco;
                var n: Int;
                n = room.x + marker.cx;
                var n2: Int;
                n2 = room.y + marker.cy + marker.height;
                var markerWidth: Int;
                markerWidth = marker.width;
                var markerHeight:Int = 1;
                for (i in 0...markerHeight) {
                    for (i2 in 0...markerWidth) {
                        var n3: Int;
                        n3 = n + i2 + (n2 + i) * lmap.wid;
                        var decoGrid: Array<Int>;
                        decoGrid = lmap.decoGrid;
                        var n4: Int;
                        n4 = 1 << Type.enumIndex(noFrontDeco);
                        var oldFlags:Int = decoGrid[n3];
                        decoGrid[n3] = oldFlags | n4;
                    }
                }
            }
        }
        this.addCeilingStamps("stampCeiling", null, null);
        this.addFloorStamps("floorStamp", null, null);
    }

    public override function renderSlopes(): Void {
        var flipMode: TileFlipMode;
        var isTop: Bool;
        var isBot: Bool;
        for (cx in 0...this.lmap.wid) {
            for (cy in 0...this.lmap.hei) {
                if (this.lmap.hasMarker("InvisibleSlopes", cx, cy)) {
                    continue;
                }
                var lmap4: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei && lmap4.collisions[cx + cy * lmap4.wid] & 512 != 0) {
                    var lmap2: LevelMap = this.lmap;
                    var isFlipped: Bool = lmap2.collisions[cx + cy * lmap2.wid] & 1024 != 0;
                    flipMode = (isFlipped ? TileFlipMode.FlipX : TileFlipMode.None);
                    var tileName: String = "stairs";
                    var tileUnderName: String = "stairsCorner";
                    if (!({ var map: LevelMap = this.lmap; var px: Int = cx + 1; var py: Int = cy - 1; px >= 0 && px < map.wid && py >= 0 && py < map.hei && map.collisions[px + py * map.wid] & 512 != 0; })) {
                        isTop = !({ var map: LevelMap = this.lmap; var px: Int = cx - 1; var py: Int = cy - 1; px >= 0 && px < map.wid && py >= 0 && py < map.hei && map.collisions[px + py * map.wid] & 512 != 0; });
                    } else {
                        isTop = false;
                    }
                    if (!({ var map: LevelMap = this.lmap; var px: Int = cx + 1; var py: Int = cy + 1; px >= 0 && px < map.wid && py >= 0 && py < map.hei && map.collisions[px + py * map.wid] & 512 != 0; })) {
                        isBot = !({ var map: LevelMap = this.lmap; var px: Int = cx - 1; var py: Int = cy + 1; px >= 0 && px < map.wid && py >= 0 && py < map.hei && map.collisions[px + py * map.wid] & 512 != 0; });
                    } else {
                        isBot = false;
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
                    var tile: h2d.Tile = this.groupFrontWallProps.getTileRandom(tileName, (null : Null<Float>), this.rng.random, flipMode, Main.ME != null && Main.ME.options.noBlood == false);
                    var pixelX: Float = cx * 24 - (isFlipped ? tile.width - 24 : 0);
                    var pixelY: Float = cy * 24;
                    super.addPixelTile(this.groupFrontWallProps, tile, pixelX, pixelY, 268435456, null, null, null, null, null);
                    tile = this.groupFrontWallProps.getTileRandom(tileUnderName, (null : Null<Float>), this.rng.random, flipMode, Main.ME != null && Main.ME.options.noBlood == false);
                    pixelX = cx * 24 - (isFlipped ? tile.width - 24 : 0);
                    pixelY = (cy + 1) * 24;
                    super.addPixelTile(this.groupFrontWallProps, tile, pixelX, pixelY, null, null, null, null, null, null);
                }
            }
        }
    }

    public override function renderFakeBlackWalls(): Void {
        super.renderFakeBlackWalls();
        inline function isFlagged(lm: LevelMap, px: Int, py: Int, mask: Int): Bool {
            return px >= 0 && px < lm.wid && py >= 0 && py < lm.hei && lm.collisions[px + py * lm.wid] & mask != 0;
        }
        inline function isOneWay(lm: LevelMap, px: Int, py: Int): Bool {
            var res: Bool;
            if (px >= 0 && px < lm.wid && py >= 0 && py < lm.hei) {
                if (lm.collisions[px + py * lm.wid] & 8 != 0) {
                    if (lm.hasColl(px, py + 1)) {
                        res = isFlagged(lm, px, py - 1, 512);
                    } else {
                        res = true;
                    }
                } else {
                    res = false;
                }
            } else {
                res = false;
            }
            return res;
        }
        for (r in this.level.map.rooms) {
            var sprName: String;
            for (m in r.getMarkersOfType("FakeBlackWall")) {
                for (cx in r.x + m.cx...(r.x + m.cx + m.width)) {
                    for (cy in r.y + m.cy...(r.y + m.cy + m.height)) {
                        if (this.lmap.hasCollEq(cx, cy, 225, 1) && !isFlagged(this.lmap, cx, cy, 64) && !isOneWay(this.lmap, cx, cy)) {
                            continue;
                        }
                        sprName = (Main.ME.options.altFakeBlackWalls ? (({ var lib: SpriteLib = this.level.slib; var k: String = "override_" + "fakeBlackWall_light"; (k == null ? lib.currentGroup : lib.groups.get(k)); }) != null ? "override_" + "fakeBlackWall_light" : "fakeBlackWall_light") : (({ var lib: SpriteLib = this.level.slib; var k: String = "override_" + "fakeBlackWall"; (k == null ? lib.currentGroup : lib.groups.get(k)); }) != null ? "override_" + "fakeBlackWall" : "fakeBlackWall"));
                        var groupFrontWalls2: StaticGeometryGroup = this.groupFrontWalls;
                        var n: Int = Std.int((cx + 0.5) * 24.0);
                        var n2: Int = Std.int((cy + 0.5) * 24.0);
                        var value: Float = this.rng.random(2) * 2 - 1;
                        var value2: Float = this.rng.random(2) * 2 - 1;
                        var tileRandom: h2d.Tile = (StringTools.startsWith(sprName, "override_") ? this.level.slib.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null) : Assets.common.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null));
                        if (tileRandom == null) {
                            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                        } else {
                            var objectFromTile: h2d.TileGroup = groupFrontWalls2.getObjectFromTile(tileRandom);
                            if (objectFromTile != null) {
                                objectFromTile.content.addTransform(n, n2, value, value2, 0.0, objectFromTile.curColor, tileRandom);
                            }
                        }
                    }
                }
            }
            for (m in r.getMarkersOfType("SecretBlackWall")) {
                var n3: Int = r.x + m.cx + m.width;
                for (cx in r.x + m.cx...n3) {
                    var n4: Int = r.y + m.cy + m.height;
                    for (cy in r.y + m.cy...n4) {
                        if (this.lmap.hasCollEq(cx, cy, 225, 1) && !isFlagged(this.lmap, cx, cy, 64) && !isOneWay(this.lmap, cx, cy)) {
                            continue;
                        }
                        sprName = (({ var lib: SpriteLib = this.level.slib; var k: String = "override_" + "secretBlackWall"; (k == null ? lib.currentGroup : lib.groups.get(k)); }) != null ? "override_" + "secretBlackWall" : "secretBlackWall");
                        var groupFrontWalls3: StaticGeometryGroup = this.groupFrontWalls;
                        var n5: Int = Std.int((cx + 0.5) * 24.0);
                        var n6: Int = Std.int((cy + 0.5) * 24.0);
                        var value3: Float = this.rng.random(2) * 2 - 1;
                        var value4: Float = this.rng.random(2) * 2 - 1;
                        var tileRandom2: h2d.Tile = (StringTools.startsWith(sprName, "override_") ? this.level.slib.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null) : Assets.common.getTileRandom(sprName, 0.5, 0.5, this.rng.random, null));
                        if (tileRandom2 == null) {
                            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                        } else {
                            var objectFromTile2: h2d.TileGroup = groupFrontWalls3.getObjectFromTile(tileRandom2);
                            if (objectFromTile2 != null) {
                                objectFromTile2.content.addTransform(n5, n6, value3, value4, 0.0, objectFromTile2.curColor, tileRandom2);
                            }
                        }
                    }
                }
            }
        }
    }

    public function isValidForPlants(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var decoGrid: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
        var flag: Bool;
        if (decoGrid & 268452032 == 64) {
            var lmap3: LevelMap = this.lmap;
            flag = cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei && lmap3.collisions[cx + cy * lmap3.wid] & 64 != 0;
        } else {
            return false;
        }
        return !flag;
    }

    public override function renderFrontVegetation(): Void {
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.2;
        var threshold: Float = 1.0 - this.lmap.biome.vegetation;
        if (threshold >= 1.0) {
            return;
        }
        var hasOnewaySpecificFoliage: Bool = this.level.slib.groups.get("onewayFoliage") != null;
        var addElem: ((String, Int, Int, Float, Float, Null<Float>, Null<Float>) -> Void) = function(k, k1, cx, cy, sx, sy: Null<Float> = 0.5, xr: Null<Float> = 0.5) {
        var flag: Bool;
        var lmap3: LevelMap;
        var flag2: Bool;
        var layer: StaticGeometryGroup = this.groupFrontWallProps;
        if (k == "groundFoliage" && hasOnewaySpecificFoliage) {
            var lmap2: LevelMap = this.lmap;
            if (k1 >= 0 && k1 < lmap2.wid && cx >= 0 && cx < lmap2.hei) {
                if (k1 >= 0 && k1 < lmap2.wid && cx >= 0 && cx < lmap2.hei) {
                    if (lmap2.collisions[k1 + cx * lmap2.wid] & 8 != 0) {
                        if (lmap2.hasColl(k1, cx + 1)) {
                            var rpAbove = cx - 1;
                            flag = k1 >= 0 && k1 < lmap2.wid && rpAbove >= 0 && rpAbove < lmap2.hei && lmap2.collisions[k1 + rpAbove * lmap2.wid] & 512 != 0;
                        } else {
                            flag = true;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var lmap4: LevelMap = this.lmap;
            if (lmap4.hasCollEq(k1 - 1, cx, 225, 1)) {
                lmap3 = this.lmap;
                flag2 = !(lmap3.hasCollEq(k1 + 1, cx, 225, 1));
            } else {
                flag2 = true;
            }
            if (flag2) {
                return;
            }
            k = "onewayFoliage";
            layer = this.groupMainProps;
        }
        var t: h2d.Tile = this.level.slib.getTileRandom(k, 0.5, 0.5, this.rng.random, null);
        var n: Int = Std.int((k1 + cast(sy, Float) + 0.5) * 24.0);
        var n2: Int = Std.int((cx + cast(xr, Float) + 0.5) * 24.0);
        if (t == null) {
            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
        } else {
            var objectFromTile: h2d.TileGroup = layer.getObjectFromTile(t);
            if (objectFromTile != null) {
                objectFromTile.content.addTransform(n, n2, cy, sx, 0.0, objectFromTile.curColor, t);
            }
        }
        return;
    };
        var randScale: Bool = this.lmap.biome.vegetationRandScale;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var p: Float;
                p = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5;
                if (!(p < threshold) && this.isValidForPlants(cx, cy)) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var seed: Float;
                    seed = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = seed;
                    var flag3: Bool;
                    if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.85) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        flag3 = !(lmap5.hasColl(cx, cy - 1));
                    } else {
                        flag3 = false;
                    }
                    var s: Float;
                    if (flag3) {
                        if (randScale) {
                            var rng3: Rand;
                            rng3 = this.rng;
                            var seed8: Float;
                            seed8 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = seed8;
                            s = 0.75 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
                        } else {
                            s = 1.0;
                        }
                        var flag4: Bool;
                        if (this.lmap.biome.id == "Astrolab") {
                            var lmap6: LevelMap;
                            lmap6 = this.lmap;
                            var decoGrid: Int = (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0);
                            flag4 = decoGrid & 16777216 == 0;
                        } else {
                            flag4 = true;
                        }
                        if (flag4) {
                            var rng10: Rand;
                            rng10 = this.rng;
                            var seed9: Float;
                            seed9 = (rng10.seed * 16807.0) % 2147483647.0;
                            rng10.seed = seed9;
                            var value: Float;
                            value = s * (((Std.int(seed9) & 1073741823) : Int) % 2 * 2 - 1);
                            var rng4: Rand;
                            rng4 = this.rng;
                            var flag5: Null<Bool>;
                            flag5 = true;
                            if (flag5 == null) {
                                flag5 = false;
                            }
                            var seed10: Float;
                            seed10 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = seed10;
                            var value2: Float;
                            value2 = ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * 0.2;
                            var n3: Int;
                            if (cast(flag5, Bool)) {
                                var seed11: Float;
                                seed11 = (rng4.seed * 16807.0) % 2147483647.0;
                                rng4.seed = seed11;
                                n3 = ((Std.int(seed11) & 1073741823) : Int) % 2 * 2 - 1;
                            } else {
                                n3 = 1;
                            }
                            var rng5: Rand;
                            rng5 = this.rng;
                            var seed12: Float;
                            seed12 = (rng5.seed * 16807.0) % 2147483647.0;
                            rng5.seed = seed12;
                            addElem("groundFoliage", cx, cy, value, s, value2 * n3, -(0.6 + ((Std.int(seed12) & 1073741823) : Int) % 10007 / 10007.0 * 0.09999999999999998));
                        }
                    }
                    var rng11: Rand;
                    rng11 = this.rng;
                    var seed13: Float;
                    seed13 = (rng11.seed * 16807.0) % 2147483647.0;
                    rng11.seed = seed13;
                    var flag6: Bool;
                    if (((Std.int(seed13) & 1073741823) : Int) % 10007 / 10007.0 < 0.65) {
                        var lmap7: LevelMap;
                        lmap7 = this.lmap;
                        flag6 = !(lmap7.hasColl(cx, cy + 1));
                    } else {
                        flag6 = false;
                    }
                    var hasCollEq: Bool;
                    if (flag6) {
                        var lmap8: LevelMap;
                        lmap8 = this.lmap;
                        hasCollEq = lmap8.hasCollEq(cx, cy - 1, 225, 1);
                    } else {
                        hasCollEq = false;
                    }
                    var hasCollEq2: Bool;
                    if (hasCollEq) {
                        var lmap9: LevelMap;
                        lmap9 = this.lmap;
                        hasCollEq2 = lmap9.hasCollEq(cx - 1, cy, 225, 1);
                    } else {
                        hasCollEq2 = false;
                    }
                    var hasCollEq3: Bool;
                    if (hasCollEq2) {
                        var lmap10: LevelMap;
                        lmap10 = this.lmap;
                        hasCollEq3 = lmap10.hasCollEq(cx + 1, cy, 225, 1);
                    } else {
                        hasCollEq3 = false;
                    }
                    if (hasCollEq3) {
                        if (randScale) {
                            var rng12: Rand;
                            rng12 = this.rng;
                            var seed14: Float;
                            seed14 = (rng12.seed * 16807.0) % 2147483647.0;
                            rng12.seed = seed14;
                            s = 0.75 + ((Std.int(seed14) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
                        } else {
                            s = 1.0;
                        }
                        var rng13: Rand;
                        rng13 = this.rng;
                        var seed15: Float;
                        seed15 = (rng13.seed * 16807.0) % 2147483647.0;
                        rng13.seed = seed15;
                        var value3: Float;
                        value3 = s * (((Std.int(seed15) & 1073741823) : Int) % 2 * 2 - 1);
                        var rng14: Rand;
                        rng14 = this.rng;
                        var flag7: Null<Bool>;
                        flag7 = true;
                        if (flag7 == null) {
                            flag7 = false;
                        }
                        var seed16: Float;
                        seed16 = (rng14.seed * 16807.0) % 2147483647.0;
                        rng14.seed = seed16;
                        var value4: Float;
                        value4 = ((Std.int(seed16) & 1073741823) : Int) % 10007 / 10007.0 * 0.2;
                        var n4: Int;
                        if (cast(flag7, Bool)) {
                            var seed17: Float;
                            seed17 = (rng14.seed * 16807.0) % 2147483647.0;
                            rng14.seed = seed17;
                            n4 = ((Std.int(seed17) & 1073741823) : Int) % 2 * 2 - 1;
                        } else {
                            n4 = 1;
                        }
                        var rng6: Rand;
                        rng6 = this.rng;
                        var seed18: Float;
                        seed18 = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = seed18;
                        addElem("roofMoss", cx, cy, value3, s, value4 * n4, 0.55 + ((Std.int(seed18) & 1073741823) : Int) % 10007 / 10007.0 * 0.1499999999999999);
                    }
                    var rng15: Rand;
                    rng15 = this.rng;
                    var seed19: Float;
                    seed19 = (rng15.seed * 16807.0) % 2147483647.0;
                    rng15.seed = seed19;
                    var flag8: Bool;
                    if (((Std.int(seed19) & 1073741823) : Int) % 10007 / 10007.0 < 0.85) {
                        var lmap11: LevelMap;
                        lmap11 = this.lmap;
                        flag8 = !(lmap11.hasColl(cx - 1, cy));
                    } else {
                        flag8 = false;
                    }
                    var flag9: Bool;
                    if (flag8) {
                        if (hasOnewaySpecificFoliage) {
                            var lmap12: LevelMap;
                            lmap12 = this.lmap;
                            var flag10: Bool;
                            if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                                if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                                    if (lmap12.collisions[cx + cy * lmap12.wid] & 8 != 0) {
                                        if (lmap12.hasColl(cx, cy + 1)) {
                                            var rpAbove2 = cy - 1;
                                            flag10 = cx >= 0 && cx < lmap12.wid && rpAbove2 >= 0 && rpAbove2 < lmap12.hei && lmap12.collisions[cx + rpAbove2 * lmap12.wid] & 512 != 0;
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                            flag9 = !flag10;
                        } else {
                            flag9 = true;
                        }
                    } else {
                        flag9 = false;
                    }
                    var i: Int;
                    if (flag9) {
                        i = 0;
                        var rng16: Rand;
                        rng16 = this.rng;
                        var seed20: Float;
                        seed20 = (rng16.seed * 16807.0) % 2147483647.0;
                        rng16.seed = seed20;
                        var n5: Int;
                        n5 = 2 + ((Std.int(seed20) & 1073741823) : Int) % 2;
                        while (i < n5) {
                            i++;
                            if (randScale) {
                                var rng17: Rand;
                                rng17 = this.rng;
                                var seed21: Float;
                                seed21 = (rng17.seed * 16807.0) % 2147483647.0;
                                rng17.seed = seed21;
                                s = 0.5 + ((Std.int(seed21) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
                            } else {
                                s = 1.0;
                            }
                            var rng18: Rand;
                            rng18 = this.rng;
                            var seed2: Float;
                            seed2 = rng18.seed;
                            var seed22: Float;
                            seed22 = (rng18.seed * 16807.0) % 2147483647.0;
                            rng18.seed = seed22;
                            var value5: Float;
                            value5 = s * (((Std.int(seed22) & 1073741823) : Int) % 2 * 2 - 1);
                            var value6: Float;
                            if (this.flipPlantsVertically) {
                                var rng7: Rand;
                                rng7 = this.rng;
                                var seed23: Float;
                                seed23 = (rng7.seed * 16807.0) % 2147483647.0;
                                rng7.seed = seed23;
                                value6 = s * (((Std.int(seed23) & 1073741823) : Int) % 2 * 2 - 1);
                            } else {
                                value6 = s;
                            }
                            var rng19: Rand;
                            rng19 = this.rng;
                            var seed3: Float;
                            seed3 = rng19.seed;
                            var seed24: Float;
                            seed24 = (rng19.seed * 16807.0) % 2147483647.0;
                            rng19.seed = seed24;
                            var value7: Float;
                            value7 = -(0.1 + ((Std.int(seed24) & 1073741823) : Int) % 10007 / 10007.0 * 0.4);
                            var rng8: Rand;
                            rng8 = this.rng;
                            var flag11: Null<Bool>;
                            flag11 = true;
                            if (flag11 == null) {
                                flag11 = false;
                            }
                            var seed4: Float;
                            seed4 = rng8.seed;
                            var seed25: Float;
                            seed25 = (rng8.seed * 16807.0) % 2147483647.0;
                            rng8.seed = seed25;
                            var value8: Float;
                            value8 = ((Std.int(seed25) & 1073741823) : Int) % 10007 / 10007.0;
                            var n6: Int;
                            if (cast(flag11, Bool)) {
                                var seed26: Float;
                                seed26 = (rng8.seed * 16807.0) % 2147483647.0;
                                rng8.seed = seed26;
                                n6 = ((Std.int(seed26) & 1073741823) : Int) % 2 * 2 - 1;
                            } else {
                                n6 = 1;
                            }
                            addElem("leaf", cx, cy, value5, value6, value7, value8 * 0.4 * n6);
                        }
                    }
                    var rng20: Rand;
                    rng20 = this.rng;
                    var seed27: Float;
                    seed27 = (rng20.seed * 16807.0) % 2147483647.0;
                    rng20.seed = seed27;
                    var flag12: Bool;
                    if (((Std.int(seed27) & 1073741823) : Int) % 10007 / 10007.0 < 0.85) {
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        flag12 = !(lmap13.hasColl(cx + 1, cy));
                    } else {
                        flag12 = false;
                    }
                    var flag13: Bool;
                    if (flag12) {
                        if (hasOnewaySpecificFoliage) {
                            var lmap14: LevelMap;
                            lmap14 = this.lmap;
                            var flag14: Bool;
                            if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                                if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                                    if (lmap14.collisions[cx + cy * lmap14.wid] & 8 != 0) {
                                        if (lmap14.hasColl(cx, cy + 1)) {
                                            var rpAbove3 = cy - 1;
                                            flag14 = cx >= 0 && cx < lmap14.wid && rpAbove3 >= 0 && rpAbove3 < lmap14.hei && lmap14.collisions[cx + rpAbove3 * lmap14.wid] & 512 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = false;
                                }
                            } else {
                                flag14 = false;
                            }
                            flag13 = !flag14;
                        } else {
                            flag13 = true;
                        }
                    } else {
                        flag13 = false;
                    }
                    if (flag13) {
                        i = 0;
                        var rng21: Rand;
                        rng21 = this.rng;
                        var seed28: Float;
                        seed28 = (rng21.seed * 16807.0) % 2147483647.0;
                        rng21.seed = seed28;
                        var n7: Int;
                        n7 = 2 + ((Std.int(seed28) & 1073741823) : Int) % 2;
                        while (i < n7) {
                            i++;
                            if (randScale) {
                                var rng22: Rand;
                                rng22 = this.rng;
                                var seed29: Float;
                                seed29 = (rng22.seed * 16807.0) % 2147483647.0;
                                rng22.seed = seed29;
                                s = 0.5 + ((Std.int(seed29) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
                            } else {
                                s = 1.0;
                            }
                            var rng23: Rand;
                            rng23 = this.rng;
                            var seed5: Float;
                            seed5 = rng23.seed;
                            var seed30: Float;
                            seed30 = (rng23.seed * 16807.0) % 2147483647.0;
                            rng23.seed = seed30;
                            var value9: Float;
                            value9 = s * (((Std.int(seed30) & 1073741823) : Int) % 2 * 2 - 1);
                            var value10: Float;
                            if (this.flipPlantsVertically) {
                                var rng24: Rand;
                                rng24 = this.rng;
                                var seed31: Float;
                                seed31 = (rng24.seed * 16807.0) % 2147483647.0;
                                rng24.seed = seed31;
                                value10 = s * (((Std.int(seed31) & 1073741823) : Int) % 2 * 2 - 1);
                            } else {
                                value10 = s;
                            }
                            var rng25: Rand;
                            rng25 = this.rng;
                            var seed6: Float;
                            seed6 = rng25.seed;
                            var seed32: Float;
                            seed32 = (rng25.seed * 16807.0) % 2147483647.0;
                            rng25.seed = seed32;
                            var value11: Float;
                            value11 = 0.1 + ((Std.int(seed32) & 1073741823) : Int) % 10007 / 10007.0 * 0.4;
                            var rng9: Rand;
                            rng9 = this.rng;
                            var flag15: Null<Bool>;
                            flag15 = true;
                            if (flag15 == null) {
                                flag15 = false;
                            }
                            var seed7: Float;
                            seed7 = rng9.seed;
                            var seed33: Float;
                            seed33 = (rng9.seed * 16807.0) % 2147483647.0;
                            rng9.seed = seed33;
                            var value12: Float;
                            value12 = ((Std.int(seed33) & 1073741823) : Int) % 10007 / 10007.0;
                            var n8: Int;
                            if (cast(flag15, Bool)) {
                                var seed34: Float;
                                seed34 = (rng9.seed * 16807.0) % 2147483647.0;
                                rng9.seed = seed34;
                                n8 = ((Std.int(seed34) & 1073741823) : Int) % 2 * 2 - 1;
                            } else {
                                n8 = 1;
                            }
                            addElem("leaf", cx, cy, value9, value10, value11, value12 * 0.4 * n8);
                        }
                    }
                }
            }
        }
    }

    public override function renderGroundSmoke(): Void {
        var tile: h2d.Tile = Assets.common.getTile("smokeS", 0, 0.0, 1.0, null);
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var start: Int;
            start = -1;
            var xmin: Int;
            xmin = start;
            var n: Int;
            n = 0;
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            while (n < lmapWid) {
                var cx: Int;
                cx = n;
                var xmax: Int;
                xmax = cx;
                xmax = cx;
                n++;
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var decoGrid: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                var flag: Bool;
                if (decoGrid & 512 != 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid2: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                    flag = decoGrid2 & 131072 == 0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var decoGrid3: Int = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
                    flag2 = decoGrid3 & 134217728 == 0;
                } else {
                    flag2 = false;
                }
                var isValid: Bool;
                isValid = flag2 && cx < this.lmap.wid - 1;
                if (start < 0 && isValid) {
                    start = cx;
                } else {
                    if (start >= 0 && !isValid) {
                        var width: Int;
                        width = cx - start;
                        if (width < 4) {
                            start = -1;
                        } else {
                            var tgSmoke: h2d.TileGroup;
                            tgSmoke = this.tgSmoke;
                            tgSmoke.content.addTransform(start * 24, (cy + 1) * 24, width * 24 / tile.width, 1.0, 0.0, tgSmoke.curColor, tile);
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
        var b: h2d.Bitmap;
        for (p in (cast this.waterPools : Array<Array<{ var b: h2d.Bitmap; var dx: Float; }>>)) {
            for (e1001 in p) {
                var e1001B: h2d.Bitmap = e1001.b;
                if (e1001B != null && e1001B.parent != null) {
                    e1001B.parent.removeChild(e1001B);
                }
            }
        }
        this.waterPools = cast ([] : Array<Array<{ var b: h2d.Bitmap; var dx: Float; }>>);
        var padding: Int = 5;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var waterTile: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/waterSurface.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        for (room in this.lmap.rooms) {
            for (m in room.getMarkersOfType("Water")) {
                var dh: Float = m.yr * 24.0;
                var x: Int = (room.x + m.cx) * 24;
                var y: Float = (room.y + m.cy) * 24 + dh;
                var bArray: Array<{ var b: h2d.Bitmap; var dx: Float; }>;
                bArray = ([] : Array<{ var b: h2d.Bitmap; var dx: Float; }>);
                var n: Int = 4;
                var bTile2: h2d.Tile;
                for (i in 0...n) {
                    b = new h2d.Bitmap(waterTile.clone(), null);
                    this.level.scroller.addChildAt(b, this.waterLayer);
                    b.x = x;
                    b.y = y;
                    bTile2 = b.tile;
                    var value: Float = m.width * 24 + padding * 2;
                    var n2: Int;
                    if (value > 0.0) {
                        var n3: Int = Std.int(value + 0.5);
                        n2 = (n3 < value ? n3 + 1 : n3);
                    } else {
                        if (value < 0.0) {
                            var n4: Int = Std.int(value - 0.5);
                            n2 = (n4 < value ? n4 + 1 : n4);
                        } else {
                            n2 = 0;
                        }
                    }
                    var value2: Float = m.height * 24 + padding;
                    var n5: Int;
                    if (value2 > 0.0) {
                        var n7: Int = Std.int(value2 + 0.5);
                        n5 = (n7 < value2 ? n7 + 1 : n7);
                    } else {
                        if (value2 < 0.0) {
                            var n8: Int = Std.int(value2 - 0.5);
                            n5 = (n8 < value2 ? n8 + 1 : n8);
                        } else {
                            n5 = 0;
                        }
                    }
                    bTile2.setSize(n2, n5);
                    b.set_tileWrap(true);
                    var bColor: h3d.Vector = b.color;
                    var lmapBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
                    lmapBiome = (cast this.lmap.biome);
                    var water2: Int = lmapBiome.water;
                    var rpAlpha = 255.0;
                    var n9: Int = Std.int(rpAlpha) << 24 | water2;
                    bColor.x = (n9 >> 16 & 255) / 255.0;
                    bColor.y = (n9 >> 8 & 255) / 255.0;
                    bColor.z = (n9 & 255) / 255.0;
                    bColor.w = (n9 >>> 24) / 255.0;
                    b.alpha = 0.6;
                    bArray.push({ b: b, dx: i * 24 });
                }
                this.waterPools.push(bArray);
                var bitmap: h2d.Bitmap = new h2d.Bitmap(h2d.Tile.fromColor(cast(((this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight) : Null<Int>), Int), null, null, null, null), null);
                this.level.scroller.addChildAt(bitmap, this.waterLayer);
                bitmap.x = x;
                bitmap.y = y;
                bitmap.alpha = 0.1;
                bitmap.scaleX = m.width * 24;
                for (i in 0...m.width) {
                    var rng2: Rand = this.rng;
                    var flag: Null<Bool> = true;
                    if (flag == null) {
                        flag = false;
                    }
                    var seed2: Float = rng2.seed;
                    var seed: Float = (seed2 * 16807.0) % 2147483647.0;
                    rng2.seed = seed;
                    var value3: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
                    var rpAmp = value3 * 10.0;
                var n10: Int;
                    if (cast(flag, Bool)) {
                        var seed4: Float = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed4;
                        n10 = ((Std.int(seed4) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        n10 = 1;
                    }
                    var rng3: Rand = this.rng;
                    var seed3: Float = rng3.seed;
                    var seed5: Float = (seed3 * 16807.0) % 2147483647.0;
                    rng3.seed = seed5;
                    super.addDecoLight(x + rpAmp * n10 + (i + 0.5) * 24.0, y - ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 2.0 * 24.0, this.getOverWaterLight());
                }
                var levelFx2: Fx = this.level.fx;
                var rtxe: Null<Float> = null;
                var rtye: Null<Float> = null;
                var rttickSe: Null<Float> = null;
                var e: Emitter = new Emitter("waterTexture", 60);
                if (rtxe != null) e.x = rtxe;
                if (rtye != null) e.y = rtye;
                if (rttickSe != null) e.tickS = rttickSe;
                e.padding = 100;
                var emitters2: Array<Emitter> = cast levelFx2.emitters;
                emitters2.push(e);
                e.activeCond = () -> {
                    var viewport = levelFx2.viewport;
                    var x2 = e.x;
                    var y2 = e.y;
                    var padding2 = e.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding2 < x2) return false;
                    if (viewport.x - (viewport.wid >> 1) - padding2 > x2 + e.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding2 < y2) return false;
                    if (viewport.y - (viewport.hei >> 1) - padding2 > y2 + e.hei) return false;
                    return true;
                };
                var wid: Null<Float> = (m.width * 24 : Float);
                var hei: Null<Float> = m.height * 24 - dh;
                e.x = x;
                e.y = y;
                if (wid != null) {
                    e.wid = cast(wid, Float);
                }
                if (hei != null) {
                    e.hei = cast(hei, Float);
                }
                if (hei == null && wid != null) {
                    e.hei = cast(wid, Float);
                }
                e.tickS = 0.03;
                e.onActivate = () -> {
        bitmap.set_visible(true);
        var n11: Int = 0;
        while (true) {
            var length: Int = bArray.length;
            if (n11 >= length) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[n11];
            n11++;
            e.b.set_visible(true);
        }
        return;
    };
                e.onDeactivate = () -> {
        bitmap.set_visible(false);
        var n11: Int = 0;
        while (true) {
            var length: Int = bArray.length;
            if (n11 >= length) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[n11];
            n11++;
            e.b.set_visible(false);
        }
        return;
    };
                var t: Int = 0;
                e.onUpdate = () -> {
        var i: Int = 0;
        var n11: Int = 0;
        while (true) {
            var length: Int = bArray.length;
            if (n11 >= length) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[n11];
            n11++;
            var bTile: h2d.Tile = e.b.tile;
            var value4: Float = e.dx + i * 30;
            var value5: Float = Math.cos(t * 0.02 + i);
            var n12: Int = Std.int(value4 + value5 * 4.0);
            var value6: Float = Math.cos(i * 1.5 + t * 0.06);
            bTile.setPosition(n12, Std.int(4.0 + value6 * 4.0));
            e.dx -= 0.15;
            i++;
        }
        t++;
        return;
    };
                var levelFx3: Fx = this.level.fx;
                var rtxe1: Null<Float> = null;
                var rtye1: Null<Float> = null;
                var rttickSe1: Null<Float> = null;
                var e1: Emitter = new Emitter("waterPool", 60);
                if (rtxe1 != null) e1.x = rtxe1;
                if (rtye1 != null) e1.y = rtye1;
                if (rttickSe1 != null) e1.tickS = rttickSe1;
                e1.padding = 100;
                var emitters3: Array<Emitter> = cast levelFx3.emitters;
                emitters3.push(e1);
                e1.activeCond = () -> {
                    var viewport = levelFx3.viewport;
                    var x2 = e1.x;
                    var y2 = e1.y;
                    var padding2 = e1.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding2 < x2) return false;
                    if (viewport.x - (viewport.wid >> 1) - padding2 > x2 + e1.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding2 < y2) return false;
                    if (viewport.y - (viewport.hei >> 1) - padding2 > y2 + e1.hei) return false;
                    return true;
                };
                var wid2: Null<Float> = (m.width * 24 : Float);
                var hei2: Null<Float> = m.height * 24 - dh;
                e1.x = x;
                e1.y = y;
                if (wid2 != null) {
                    e1.wid = cast(wid2, Float);
                }
                if (hei2 != null) {
                    e1.hei = cast(hei2, Float);
                }
                if (hei2 == null && wid2 != null) {
                    e1.hei = cast(wid2, Float);
                }
                e1.tickS = 0.5;
                e1.onUpdate = () -> {
        this.level.fx.waterPoolDisp(e1.x + rnd(6.0, e1.wid - 6.0), e1.y + rnd(3.0, e1.hei - 6.0));
        this.level.fx.waterPoolDisp(e1.x + rnd(6.0, e1.wid - 6.0), e1.y + rnd(3.0, e1.hei - 6.0));
        this.level.fx.waterDirt(e1.x + rnd(2.0, e1.wid - 2.0), e1.y + rnd(3.0, e1.hei), e1.y + 3.0);
        var i: Int = 0;
        var value7: Float = 0.3 * e1.wid / 24.0;
        var n13: Int;
        if (value7 > 0.0) {
            var n6: Int = Std.int(value7 + 0.5);
            n13 = (n6 < value7 ? n6 + 1 : n6);
        } else {
            if (value7 < 0.0) {
                var n14: Int = Std.int(value7 - 0.5);
                n13 = (n14 < value7 ? n14 + 1 : n14);
            } else {
                n13 = 0;
            }
        }
        while (i < n13) {
            i++;
            this.level.fx.waterPoolSurface(e1.x + rnd(14.0, e1.wid - 14.0), e1.y + rnd(0.0, 1.0, true));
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
        var poolAvailability = [];
        for (size in pool) {
            poolAvailability.push(this.groupBackWalls.exists('$tname$size', 0, !(Main.ME != null && Main.ME.options.noBlood == false)));
        }
        var prevSize:Int = trSize;
        var slicing:Array<Int> = [];
        while (trSize > 0) {
            for (i in 0...pool.length) {
                if (!poolAvailability[i]) {
                    continue;
                }
                var size:Int = pool[i];
                if (trSize >= size) {
                    trSize -= size;
                    slicing.push(size);
                    break;
                }
            }
            if (prevSize == trSize) {
                return [];
            }
        }
        return slicing;
    }

    public function renderHorizontalWallTransition(t: DecoTransition, left: Bool): Void {
        var tname: String = "wallTr";
        var forcedWidth: Int = this.getForcedWallTrWidth();
        var wid: Int = (forcedWidth > 0 ? forcedWidth : t.xmax - t.xmin);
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
        var tx: Int;
        if (left) {
            tname = tname + "Left";
            cx = t.xmax - wid;
            tx = cx;
        } else {
            tx = cx - 1;
        }
        while (heights.length > 0) {
            var h: Null<Int> = heights.pop();
            var groupBackWalls: StaticGeometryGroup = this.groupBackWalls;
            super.addTile(groupBackWalls, "" + tname + (h == null ? null : Std.string(h)), tx, ty, null, null, null, null, null, null, null, null, null, null);
            ty += cast(h, Int);
        }
        var n: Int = cy + hei;
        for (ty in cy...n) {
            var n2: Int = cx + wid;
            for (tx in cx...n2) {
                var lmap: LevelMap = this.lmap;
                var wid2: Int = lmap.wid;
                var n3: Int = tx + ty * wid2;
                var decoGrid: Array<Int> = lmap.decoGrid;
                var varrmw: Int = decoGrid[n3];
                decoGrid[n3] = varrmw | 16;
            }
        }
    }

    public function renderVerticalWallTransition(t: DecoTransition, down: Bool): Void {
        var tname: String = "wallTrVert" + (down ? "Down" : "");
        var wid: Int = t.xmax - t.xmin;
        var hei: Int = 1;
        var cx: Int = t.xmin;
        var cy: Int = t.ymin;
        var tx: Int = cx;
        var ty: Int;
        if (down) {
            ty = cy - 1;
        } else {
            cy = t.ymax - hei;
            ty = cy;
        }
        var widths: Array<Int> = this.getSlicingForWallTransition(wid, tname, this.wallVerticalTrWidthPool);
        while (widths.length > 0) {
            var w: Null<Int> = widths.pop();
            var groupBackWalls: StaticGeometryGroup = this.groupBackWalls;
            var str: String = "" + tname;
            var str2: String = (w == null ? null : Std.string(w));
            super.addTile(groupBackWalls, str + str2, tx, ty, null, null, null, null, null, null, null, null, null, null);
            tx += cast(w, Int);
        }
        var n: Int = cy + hei;
        for (ty in cy...n) {
            var n2: Int;
            n2 = cx + wid;
            for (tx in cx...n2) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var wid2: Int;
                wid2 = lmap.wid;
                var n3: Int;
                n3 = tx + ty * lmap.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid[n3];
                decoGrid[n3] = varrmw | 16;
            }
        }
    }

    public override function renderWallTransitions(): Void {
        var transitions: Array<DecoTransition> = cast this.listWallTransitions();
        for (t in transitions) {
            var enumIndex: Int;
            enumIndex = Type.enumIndex(t.dir);
            switch (enumIndex) {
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
        var lmapWid: Int = this.lmap.wid;
        for (cx in 0...lmapWid) {
            var lmapHei: Int;
            lmapHei = this.lmap.hei;
            for (cy in 0...lmapHei) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var decoGrid: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
                if (decoGrid & 1024 != 0) {
                    var l: PointLight;
                    l = super.addDecoLight(cx * 24, (cy + 1.5) * 24.0, this.getHighlightColor());
                    l.visibilityGroup = 0;
                }
            }
        }
    }

    public function addFloorStamps(name: String, scale: Null<Float>, ratio: Null<Float>): Void {
        if (scale == null) {
            scale = 0.11;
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
                    var rng: Rand;
                    rng = this.rng;
                    var seed: Float;
                    seed = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed;
                    if (cast(ratio, Float) >= ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0) {
                        newSegs.push(s);
                    }
                } else {
                    var rmap: RandMap;
                    rmap = new RandMap(s.b.x - s.a.x, BiomeDisp.NOISE_FREQS, BiomeDisp.NOISE_WEIGHTS, this.rng.rand);
                    var th: Float;
                    th = rmap.getDensityThreshold(cast(ratio, Float));
                    var start: Int;
                    start = -1;
                    var n: Int;
                    n = s.b.x - s.a.x;
                    for (i in 0...n) {
                        var v: Float;
                        v = rmap.data[i];
                        if (start < 0 && v >= th) {
                            start = i;
                        }
                        if (start >= 0 && v < th) {
                            var n2: Int;
                            n2 = s.a.x + i;
                            newSegs.push(new Segment(new Vertex(s.a.x + start, s.a.y, 0), new Vertex(n2, s.a.y, 0)));
                        }
                        if (v < th) {
                            start = -1;
                        }
                    }
                    if (start >= 0) {
                        var n3: Int;
                        n3 = s.a.x + (s.b.x - s.a.x);
                        newSegs.push(new Segment(new Vertex(s.a.x + start, s.a.y, 0), new Vertex(n3, s.a.y, 0)));
                    }
                }
            }
            segs = newSegs;
        }
        for (s in segs) {
            var rects: Array<Rectangle>;
            rects = this.lmap.parser.scanRectangles(s, 2, colSelector, null);
            var byX: (Rectangle, Rectangle)->Int = (a, b) -> a.x - b.x;
            rects.sort(byX);
            for (i in 0...rects.length) {
                this._addFloorStamps(rects[i], i == 0, i == rects.length - 1);
            }
        }
    }

    public function _addFloorStamps(r: Rectangle, first: Bool, last: Bool): Void {
        var setFlags: Int = 16777216;
        var pwid: Int = r.wid * 24;
        var phei: Int = r.hei * 24 + this.floorStampOffset;
        var px: Int = r.x * 24;
        var py: Int = r.y * 24 - this.floorStampOffset;
        var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
        if (first && last) {
            if (this.floorStampDecksLR.length > 0) {
                var deck: SizedTileDeck;
                deck = null;
                var bestHei: Int;
                bestHei = 0;
                var floorStampDecksLR2: Array<SizedTileDeck>;
                floorStampDecksLR2 = cast this.floorStampDecksLR;
                var length: Int;
                length = floorStampDecksLR2.length;
                for (i in 0...length) {
                    var d: SizedTileDeck;
                    d = floorStampDecksLR2[i];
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
                var phwid: Int;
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
            var px2: Float = px;
            super.addPixelTile(this.groupFrontWallProps, t.tile, px2, py, setFlags, null, null, null, null, null);
            pwid -= t.wid;
            px += t.wid;
        }
    }

    public function addCeilingStamps(name: String, scale: Null<Float> = 0.15, ratio: Null<Float>): Void {
        var self: BiomeDisp = this;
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
        for (cy in 0...this.lmap.hei - 1) {
            var cx: Int;
            cx = 0;
            while (cx < this.lmap.wid) {
                var w: Int;
                w = 0;
                while (true) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var x1: Int = cx + w;
                    var decoGrid3: Int = (x1 >= 0 && x1 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[x1 + cy * lmap3.wid] : 0);
                    var flag: Bool;
                    if (decoGrid3 & mask == req) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var n: Int = cx + w;
                        var y2: Int = cy + 1;
                        var decoGrid4: Int = (n >= 0 && n < lmap2.wid && y2 >= 0 && y2 < lmap2.hei ? lmap2.decoGrid[n + y2 * lmap2.wid] : 0);
                        flag = decoGrid4 & cmask == creq;
                    } else {
                        flag = false;
                    }
                    if (flag && (!usePerlin || (perlin.perlin(this.level.map.seed, (cx + w) * cast(scale, Float), cy * cast(scale, Float), 4) + 1.0) * 0.5 >= threshold)) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var n2: Int;
                        n2 = cx + w + cy * lmap4.wid;
                        var decoGrid: Array<Int>;
                        decoGrid = lmap4.decoGrid;
                        var varrmw: Int;
                        varrmw = decoGrid[n2];
                        decoGrid[n2] = varrmw | 33554432;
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
                        var t: h2d.Tile;
                        var tw: Int;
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
                        var rng: Rand;
                        rng = self.rng;
                        var seed: Float;
                        seed = (rng.seed * 16807.0) % 2147483647.0;
                        rng.seed = seed;
                        if (((Std.int(seed) & 1073741823) : Int) % 2 == 0) {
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
        var self = this;
        var get2: LibGroup = this.level.slib.groups.get("roofLeft");
        var frame: FrameData = (get2 == null ? null : get2.frames[0]);
        var thei: Int = Std.int(frame.realHei / 24.0);
        var rects: Array<Pkg_level_BiomeDisp_MarkerRect> = ([] : Array<Pkg_level_BiomeDisp_MarkerRect>);
        var cy: Int;
        var xmin: Int;
        var xmax: Int;
        var ymin: Int;
        var ymax: Int;
        var cx: Int;
        var rect: Pkg_level_BiomeDisp_MarkerRect;
        for (r in this.level.map.rooms) {
            for (m in r.getMarkersOfType(marker)) {
                cy = r.y + m.cy + yOffset;
                xmin = r.x + m.cx;
                xmax = r.x + m.cx + m.width;
                ymin = cy - (thei - 1);
                ymax = cy + 1;
                cx = xmin;
                while (cx < xmax) {
                    while (true) {
                        var lmap3: LevelMap;
                        lmap3 = self.lmap;
                        var decoGrid: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                        var flag: Bool;
                        if (decoGrid & 64 == 0) {
                            var lmap2: LevelMap;
                            lmap2 = self.lmap;
                            var decoGrid2: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                            flag = decoGrid2 & 8 == 0;
                        } else {
                            flag = false;
                        }
                        if (flag || cx >= xmax) {
                            break;
                        }
                        cx++;
                    }
                    var startX: Int;
                    startX = cx;
                    cx++;
                    while (true) {
                        var lmap4: LevelMap;
                        lmap4 = self.lmap;
                        var decoGrid3: Int = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
                        var flag2: Bool;
                        if (decoGrid3 & 64 == 0) {
                            var lmap5: LevelMap;
                            lmap5 = self.lmap;
                            var decoGrid4: Int = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0);
                            flag2 = decoGrid4 & 8 == 0;
                        } else {
                            flag2 = false;
                        }
                        if (!flag2 || cx >= xmax) {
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
            var valid: Bool;
            valid = true;
            for (cx in rect.xmin...rect.xmax) {
                var cRoom: Room;
                cRoom = this.lmap.getRoomAt(cx, rect.ymax - 1);
                for (cy in rect.ymin...rect.ymax) {
                    var r: Room;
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
        var fn: ((Dynamic, Dynamic) -> Int) = function(a: Pkg_level_BiomeDisp_MarkerRect, b: Pkg_level_BiomeDisp_MarkerRect): Int {
            if (a.cy == b.cy) {
                return a.xmin - b.xmin;
            }
            return a.cy - b.cy;
        };
        rects.sort(fn);
        var i: Int = 0;
        var mergedRects: Array<Pkg_level_BiomeDisp_MarkerRect> = ([] : Array<Pkg_level_BiomeDisp_MarkerRect>);
        while (i < rects.length) {
            var n: Int = i;
            i++;
            var r: Pkg_level_BiomeDisp_MarkerRect = rects[n];
            mergedRects.push(r);
            while (i < rects.length) {
                var next: Pkg_level_BiomeDisp_MarkerRect;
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
        var flag: Bool;
        var cx: Int;
        var straightWid: Int;
        var get3: LibGroup;
        var frame: FrameData;
        var bigWid: Int;
        var get4: LibGroup;
        var frame2: FrameData;
        var smallWid: Int;
        var get2: LibGroup = this.level.slib.groups.get("roofLeft");
        var frame3: FrameData = (get2 == null ? null : get2.frames[0]);
        var thei: Int = Math.ceil(frame3.hei / 24.0);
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
                if (!(lmap2.hasColl(xmin - 1, ty))) {
                    hasLeftWall = false;
                    break;
                }
            }
            hasRightWall = true;
            for (ty in visibleYMin...ymax) {
                lmap3 = this.lmap;
                if (xmax >= 0 && xmax < lmap3.wid && ty >= 0 && ty < lmap3.hei) {
                    flag = lmap3.collisions[xmax + ty * lmap3.wid] & 1 != 0;
                } else {
                    flag = true;
                }
                if (!flag) {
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
                    frame = null;
                } else {
                    frame = get3.frames[0];
                }
                bigWid = Math.ceil(frame.wid / 24.0);
                get4 = this.level.slib.groups.get("domeRoofSmall");
                if (get4 == null) {
                    frame2 = null;
                } else {
                    frame2 = get4.frames[0];
                }
                smallWid = Math.ceil(frame2.wid / 24.0);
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
        super.renderRoofs();
        var levelSlib: SpriteLib = this.level.slib;
        var flag: Bool;
        if (0 >= 0 && levelSlib.groups.exists("roofLeft") && (levelSlib.groups.get("roofLeft") : LibGroup).frames.length > 0) {
            var levelSlib2: SpriteLib = this.level.slib;
            flag = !(0 >= 0 && levelSlib2.groups.exists("roofRight") && (levelSlib2.groups.get("roofRight") : LibGroup).frames.length > 0);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        var rects: Array<Pkg_level_BiomeDisp_MarkerRect> = this.getOverStructureRects("OverStructure", 0);
        rects = cast rects.concat(this.getOverStructureRects("OverStructure2", -1));
        rects = this.mergeOverStructureRects(rects);
        this.renderOverStructure(rects);
    }

    public override function renderStructures(): Void {
        super.renderStructures();
        var levelSlib: SpriteLib = this.level.slib;
        var zero: Int = 0;
        if (zero >= 0 && levelSlib.groups.exists("woodenBeam") && (levelSlib.groups.get("woodenBeam") : LibGroup).frames.length > zero) {
            for (r in this.level.map.rooms) {
                for (m in r.getMarkersOfType("UnderStructure")) {
                    var rng: Rand;
                    rng = this.rng;
                    var n: Int;
                    n = m.width - 4;
                    var seed: Float;
                    seed = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed;
                    var cx: Int;
                    cx = r.x + m.cx + ((Std.int(seed) & 1073741823) : Int) % ((n + 1) : Int);
                    var cy: Int;
                    cy = r.y + m.cy - 1;
                    var hei: Int;
                    hei = 1;
                    while (true) {
                        var hasColl: Bool = this.lmap.hasColl(cx, cy + hei);
                        var hasColl2: Bool;
                        if (hasColl) {
                            hasColl2 = this.lmap.hasColl(cx + 1, cy + hei);
                        } else {
                            hasColl2 = false;
                        }
                        var hasColl3: Bool;
                        if (hasColl2) {
                            hasColl3 = this.lmap.hasColl(cx + 2, cy + hei);
                        } else {
                            hasColl3 = false;
                        }
                        var hasColl4: Bool;
                        if (hasColl3) {
                            hasColl4 = this.lmap.hasColl(cx + 3, cy + hei);
                        } else {
                            hasColl4 = false;
                        }
                        if (!(if (!hasColl4) {
                            var n2: Null<Int>;
                            n2 = 0;
                            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                            var lootFlag: Null<Int> = null;
                            var gameplayFlag: Null<Int> = null;
                            var metaFlag: Null<Int> = null;
                            var visualFlag: Null<Int> = null;
                            infosFlagsProps = this.lmap.infos.flagsProps;
                            !(n2 != null ? infosFlagsProps.genFlags & 1 << cast(n2, Int) != 0 : (lootFlag != null ? infosFlagsProps.lootFlags & 1 << cast(lootFlag, Int) != 0 : (gameplayFlag != null ? infosFlagsProps.gameplayFlags & 1 << cast(gameplayFlag, Int) != 0 : (metaFlag != null ? infosFlagsProps.metaFlags & 1 << cast(metaFlag, Int) != 0 : (visualFlag != null ? infosFlagsProps.visualFlags & 1 << cast(visualFlag, Int) != 0 : true))))) || !this.lmap.hasMarker("BgWall", cx, cy + hei) || !this.lmap.hasMarker("BgWall", cx + 1, cy + hei) || !this.lmap.hasMarker("BgWall", cx + 2, cy + hei) || !this.lmap.hasMarker("BgWall", cx + 3, cy + hei);
                        } else false)) {
                            break;
                        }
                        hei++;
                    }
                    var remainingHei: Int;
                    remainingHei = hei;
                    var levelSlib2: SpriteLib;
                    levelSlib2 = this.level.slib;
                    var t: h2d.Tile;
                    var zeroTop: Int = 0;
                    if (zeroTop >= 0 && levelSlib2.groups.exists("woodenBeamTop") && (levelSlib2.groups.get("woodenBeamTop") : LibGroup).frames.length > zeroTop) {
                        t = this.level.slib.getTileRandom("woodenBeamTop", 0.0, 0.0, this.rng.random, null);
                        var th: Int = Std.int(t.height / 24.0);
                        if (hei >= th) {
                            this.groupBackWalls.add(cx * 24, cy * 24, t);
                            cy += th;
                            remainingHei = hei - th;
                        }
                    }
                    while (remainingHei > 0) {
                        t = this.level.slib.getTileRandom("woodenBeam", 0.0, 0.0, this.rng.random, null);
                        var th: Int = Std.int(t.height / 24.0);
                        if (remainingHei < th) {
                            break;
                        }
                        this.groupBackWalls.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                    while (remainingHei > 0) {
                        t = this.level.slib.getTileRandom("woodenBeamBot", 0.0, 0.0, this.rng.random, null);
                        var th: Int = Std.int(t.height / 24.0);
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
        var sbAddProps: HSpriteBatch = this.sbAddProps;
        if (sbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var light_: HSpriteBE = new HSpriteBE(sbAddProps, assetsFx, group, 0);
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
        var lmap2: LevelMap = this.lmap;
        var n: Int = Std.int(px / 24.0);
        var n2: Int = Std.int(py / 24.0) - 1;
        var decoGrid3: Int = (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei ? lmap2.decoGrid[n + n2 * lmap2.wid] : 0);
        if (decoGrid3 & 262144 != 0 && checkWallUsed) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var n3: Int = Std.int(px / 24.0);
        var n4: Int = Std.int(py / 24.0) - 1;
        var decoGrid4: Int = (n3 >= 0 && n3 < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[n3 + n4 * lmap3.wid] : 0);
        if (decoGrid4 & 64 != 0) {
            return;
        }
        var lmap4: LevelMap = this.lmap;
        var n5: Int = Std.int(px / 24.0);
        var n6: Int = Std.int(py / 24.0) - 1;
        var decoGrid5: Int = (n5 >= 0 && n5 < lmap4.wid && n6 >= 0 && n6 < lmap4.hei ? lmap4.decoGrid[n5 + n6 * lmap4.wid] : 0);
        if (decoGrid5 & 16384 != 0) {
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
        var animManager: AnimManager = light_._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.5;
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
            var ex: Null<Float> = null;
            var ey: Null<Float> = null;
            var tickS: Null<Float> = null;
            var e: Emitter = new Emitter("torch", 60);
            if (ex != null) {
                e.x = ex;
            }
            if (ey != null) {
                e.y = ey;
            }
            if (tickS != null) {
                e.tickS = tickS;
            }
            e.padding = 100;
            fx.emitters.push(e);
            e.activeCond = () -> {
        var viewport: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
            return false;
        }
        return true;
    };
            var w: Null<Float> = null;
            var h: Null<Float> = null;
            e.x = px1;
            e.y = py1 - 2;
            if (w != null) {
                e.wid = w;
            }
            if (h != null) {
                e.hei = h;
            }
            if (h == null && w != null) {
                e.hei = w;
            }
            e.padding = 50;
            e.tickS = 0.3;
            var __cap0: ((Float, Float, Int) -> Void) = fx.torchFlame;
            var __cap1: Float = e.x;
            var __cap2: Float = e.y;
            var __cap3: Int = this.fxTorchEmitterColor;
            e.onUpdate = (function(): Void {
                __cap0(__cap1, __cap2, __cap3);
            });
        }
        var lmap5: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var n7: Int = Std.int(px1 / 24);
        var n8: Int = Std.int(py1 / 24) - 1;
        for (i in 0...(cast 2 : Int)) {
            for (i2 in 0...(cast 1 : Int)) {
                var n9: Int = n7 + i2 + (n8 + i) * lmap5.wid;
                var decoGrid: Array<Int> = lmap5.decoGrid;
                var n10: Int = 1 << Type.enumIndex(wallUsed);
                decoGrid[n9] = (decoGrid[n9] : Int) | n10;
            }
        }
        this.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/torch_loop1.wav", hxd.res.Sound); }) : hxd.res.Sound), px1, py1, 0.1);
    }

    public function addLantern(px: Float, py: Float, fxOnly: Bool = false): Void {
        var flag2: Bool;
        if (!fxOnly) {
            var lmap2: LevelMap = this.lmap;
            var n: Int = Std.int(px / 24.0);
            var n2: Int = Std.int(py / 24.0) - 1;
            var decoGrid: Int = (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei ? lmap2.decoGrid[n + n2 * lmap2.wid] : 0);
            decoGrid = decoGrid & 262144;
            flag2 = decoGrid != 0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        if (!fxOnly) {
            var tile: h2d.Tile = Assets.common.getTile("lantern", 0, 0.5, 0.5, null);
            this.addPixelTile(this.groupBackWallProps, tile, px1, py1, 262144, null, null, null, null, null);
        }
        this.lightPoints.push(new tool.CPoint(px1, py1));
        var assetsFx2: SpriteLib = Assets.fx;
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        var n3: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        if (sbAddProps2.tile.isDisposed() && assetsFx2.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var fxA: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx2, "lanternFxA", n3);
        var fxAPivot: SpritePivot = fxA.pivot;
        fxAPivot.centerFactorX = cast(centerFactorX, Float);
        fxAPivot.centerFactorY = cast(centerFactorY, Float);
        fxAPivot.usingFactor = true;
        fxAPivot.isUndefined = false;
        fxA.updateTile();
        fxA.x = px1;
        fxA.y = py1;
        fxA.a = 0.5;
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps3: HSpriteBatch = this.sbAddProps;
        var n4: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        if (sbAddProps3.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps3.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps3, assetsFx, "lanternFxB", n4);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(centerFactorX2, Float);
        pivot.centerFactorY = cast(centerFactorY2, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        hSpriteBE.x = px1;
        hSpriteBE.y = py1;
        hSpriteBE.a = 0.5;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        this.lanterns.push({ a: fxA, b: hSpriteBE, t: 0.003 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.007 });
        if (this.lmap.decoGrid != null) {
            var lmap3: LevelMap = this.lmap;
            var flag: DecoFlag = DecoFlag.WallUsed;
            var x0: Int = Std.int(px1 / 24);
            var y0: Int = Std.int(py1 / 24) - 1;
            inline function addFlagRect(x: Int, y: Int, w: Int, h: Int): Void {
                for (dy in 0...h) {
                    for (dx in 0...w) {
                        var cell: Int = x + dx + (y + dy) * lmap3.wid;
                        var grid: Array<Int> = lmap3.decoGrid;
                        var bit: Int = 1 << Type.enumIndex(flag);
                        var old: Int = grid[cell];
                        grid[cell] = old | bit;
                    }
                }
            }
            addFlagRect(x0, y0, 1, 2);
        }
        this.addDecoLight(px1, py1, "Lantern");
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
        var animManager: AnimManager = light_._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.5;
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
        var nx: Null<Float> = null;
        var ny: Null<Float> = null;
        var nt: Null<Float> = null;
        var e: Emitter = new Emitter("brasero", 60);
        if (nx != null) {
            e.x = cast(nx, Float);
        }
        if (ny != null) {
            e.y = cast(ny, Float);
        }
        if (nt != null) {
            e.tickS = cast(nt, Float);
        }
        e.padding = 100;
        fx.emitters.push(e);
        e.activeCond = () -> {
            var viewport: Viewport = fx.viewport;
            var x2: Float = e.x;
            var y2: Float = e.y;
            var padding: Int = e.padding;
            if (x2 > viewport.x + (viewport.wid >> 1) + padding) {
                return false;
            }
            if (x2 + e.wid < viewport.x - (viewport.wid >> 1) - padding) {
                return false;
            }
            if (y2 > viewport.y + (viewport.hei >> 1) + padding) {
                return false;
            }
            if (y2 + e.hei < viewport.y - (viewport.hei >> 1) - padding) {
                return false;
            }
            return true;
        };
        var w: Null<Float> = null;
        var h: Null<Float> = null;
        e.x = px;
        e.y = py - 42.0;
        if (w != null) {
            e.wid = cast(w, Float);
        }
        if (h != null) {
            e.hei = cast(h, Float);
        }
        if (h == null && w != null) {
            e.hei = cast(w, Float);
        }
        e.padding = 50;
        e.tickS = 0.3;
        var torchFlame: ((Float, Float, Int) -> Void) = fx.torchFlame;
        var __cap1: Float = e.x;
        var __cap2: Float = e.y;
        e.onUpdate = () -> torchFlame(__cap1, __cap2, 16731392);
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
            var animManager: AnimManager = light_._animManager;
            if (!animManager.destroyed && animManager.stack.length > 0) {
                animManager.stack[animManager.stack.length - 1].speed = 0.5;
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
            var nx: Null<Float> = null;
            var ny: Null<Float> = null;
            var nt: Null<Float> = null;
            var e: Emitter = new Emitter("cauldron", 60);
            if (nx != null) {
                e.x = cast(nx, Float);
            }
            if (ny != null) {
                e.y = cast(ny, Float);
            }
            if (nt != null) {
                e.tickS = cast(nt, Float);
            }
            e.padding = 100;
            fx.emitters.push(e);
            e.activeCond = () -> {
                var viewport: Viewport = fx.viewport;
                var x2: Float = e.x;
                var y2: Float = e.y;
                var padding: Int = e.padding;
                if (x2 > viewport.x + (viewport.wid >> 1) + padding) {
                    return false;
                }
                if (x2 + e.wid < viewport.x - (viewport.wid >> 1) - padding) {
                    return false;
                }
                if (y2 > viewport.y + (viewport.hei >> 1) + padding) {
                    return false;
                }
                if (y2 + e.hei < viewport.y - (viewport.hei >> 1) - padding) {
                    return false;
                }
                return true;
            };
            var w: Null<Float> = null;
            var h: Null<Float> = null;
            e.x = px;
            e.y = py - 62.400000000000006;
            if (w != null) {
                e.wid = cast(w, Float);
            }
            if (h != null) {
                e.hei = cast(h, Float);
            }
            if (h == null && w != null) {
                e.hei = cast(w, Float);
            }
            e.padding = 50;
            e.tickS = 0.3;
            var torchFlame: ((Float, Float, Int) -> Void) = fx.torchFlame;
            var __cap1: Float = e.x;
            var __cap2: Float = e.y;
            e.onUpdate = () -> torchFlame(__cap1, __cap2, 16731392);
            this.lightPoints.push(new tool.CPoint(px, py));
        }
    }

    public function addCandle(px: Int, py: Int): Void {
        var variants: Array<String> = ["A", "B"];
        var rng: Rand = this.rng;
        var variantsLength: Int = variants.length;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var variant: String = variants[((Std.int(seed) & 1073741823) : Int) % variantsLength];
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
        var animManager: AnimManager = fx._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.25;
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

    public function isHole(r: Room, cx: Int, cy: Int, holeGrid: Array<Bool>): Bool {
        var tx: Int = cx - r.x;
        var ty: Int = cy - r.y;
        if (tx < 0 || tx >= r.wid || ty < 0 || ty >= r.hei) {
            return false;
        }
        return holeGrid[tx + ty * r.wid];
    }

    public function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        return rGrid;
    }

    public function createHoles(r: Room, stamps: Bool, forceHoles: Bool = false, addBackground: Bool = true): Void {
        if (!forceHoles && r.rType != "Combat" && (this.level.map.id != "TopClockTower" || r.rType != "Boss")) {
            return;
        }
        var n: Int = r.wid * r.hei;
        var list: Array<Bool> = [];
        if (n > 0) {
            list[n - 1] = cast(null, Bool);
        }
        var rgrid: Array<Bool> = list;
        var rHei: Int = r.hei;
        for (y in 0...rHei) {
            var rWid: Int;
            rWid = r.wid;
            for (x in 0...rWid) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var n2: Int;
                n2 = r.x + x;
                var n3: Int;
                n3 = r.y + y;
                var decoGrid3: Int = (n2 >= 0 && n2 < lmap3.wid && n3 >= 0 && n3 < lmap3.hei ? lmap3.decoGrid[n2 + n3 * lmap3.wid] : 0);
                var flag: Bool;
                if (decoGrid3 & 2 == 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var n4: Int;
                    n4 = r.x + x;
                    var n5: Int;
                    n5 = r.y + y;
                    var decoGrid4: Int = (n4 >= 0 && n4 < lmap2.wid && n5 >= 0 && n5 < lmap2.hei ? lmap2.decoGrid[n4 + n5 * lmap2.wid] : 0);
                    flag = decoGrid4 & 32 == 0;
                } else {
                    flag = false;
                }
                var n6: Int;
                n6 = x + y * r.wid;
                rgrid[n6] = flag;
            }
        }
        var holeGrid: Array<Bool> = this.createHoleGrid(r, rgrid);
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
        var n7: Int = r.y + r.hei;
        for (cy in r.y...n7) {
            var n8: Int;
            n8 = r.x + r.wid;
            for (cx in r.x...n8) {
                if (!this.isHole(r, cx, cy, holeGrid)) {
                    continue;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var wid: Int;
                wid = lmap4.wid;
                var n9: Int;
                n9 = cx + cy * lmap4.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap4.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid[n9];
                decoGrid[n9] = varrmw | 16;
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

    public function drawHoleStamps(r: Room, hg: Array<Bool>): Void {
        var n: Int = r.y + r.hei + 1;
        for (cy in r.y...n) {
            var n2: Int;
            n2 = r.x + r.wid + 1;
            for (cx in r.x...n2) {
                var sample: Int;
                sample = 0;
                sample = sample | (this.isHole(r, cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (this.isHole(r, cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (this.isHole(r, cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (this.isHole(r, cx, cy, hg) ? 1 : 0) << 3;
                var t: h2d.Tile;
                t = null;
                var a: Float;
                a = 0.0;
                var pi: Float;
                var pi2: Float;
                var pi3: Float;
                var pi4: Float;
                var pi5: Float;
                switch (sample) {
                    case 1:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        pi = Math.PI;
                        pi = -Math.PI;
                        pi *= 0.5;
                        a = pi;
                    case 2:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 3:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        pi2 = Math.PI;
                        pi2 = -Math.PI;
                        pi2 *= 0.5;
                        a = pi2;
                    case 4:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 5:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 7:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        pi3 = Math.PI;
                        pi3 = -Math.PI;
                        pi3 *= 0.5;
                        a = pi3;
                    case 8:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        pi4 = Math.PI;
                        pi4 = Math.PI * 0.5;
                        a = pi4;
                    case 10:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 11:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = 0.0;
                    case 12:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        pi5 = Math.PI;
                        pi5 = Math.PI * 0.5;
                        a = pi5;
                    case 13:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI;
                    case 14:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI * 0.5;
                    default:
                        continue;
                }
                var groupBackWallProps: StaticGeometryGroup;
                groupBackWallProps = this.groupBackWallProps;
                if (t == null) {
                    tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                } else {
                    var objectFromTile: h2d.TileGroup;
                    objectFromTile = groupBackWallProps.getObjectFromTile(t);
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
        if (blendMode == null) {
            blendMode = h2d.BlendMode.None;
        }
        var bmp: h2d.Bitmap = new h2d.Bitmap(t, null);
        var wid: Int = t.width;
        var hei: Int = t.height;
        if (repeat) {
            bmp.set_tileWrap(true);
            t.innerTex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        }
        bmp.x = xmin * 24;
        bmp.y = ymin * 24;
        bmp.blendMode = blendMode;
        t.setSize((xmax - xmin) * 24, (ymax - ymin) * 24);
        this.bgScrolls.push({
            xmin: xmin,
            xmax: xmax,
            ymin: ymin,
            ymax: ymax,
            bmp: bmp,
            wid: wid,
            hei: hei,
            speedX: speedX,
            speedY: (speedY != null ? cast(speedY, Float) : speedX),
            moveX: moveX
        });
        this.level.scroller.addChildAt(bmp, Const.DP_BACKGROUND);
        return bmp;
    }

    public function addObject(n: String, cx: Int, cy: Int): Void {
        var a: Array<tool.CPoint> = this.objPoints.get(n);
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
        var animManager: AnimManager = fx._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.25;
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
        var animManager2: AnimManager = fx._animManager;
        if (!animManager2.destroyed && animManager2.stack.length > 0) {
            animManager2.stack[animManager2.stack.length - 1].speed = 0.25;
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
        var ms: Array<Marker> = r.getMarkersOfType("SpecialEquipment");
        for (m in ms) {
            var x: Float;
            var px: Int = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
            var y: Float;
            var py: Int = Std.int((r.y + m.cy + m.height) * 24);
            x = 0.0;
            y = 0.0;
            var flag: Bool;
            if (!(this.lmap.infos.dlc != "Purple" && pr.Game.ME.user.br_numActivated() == 5)) {
                var rpGen2: Null<Int> = null;
                var n: Null<Int> = 6;
                var rpGameplay2: Null<Int> = null;
                var rpMeta2: Null<Int> = null;
                var rpVisual2: Null<Int> = null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lmap.infos.flagsProps;
                if (rpGen2 != null) {
                    flag = infosFlagsProps.genFlags & 1 << cast(rpGen2, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.lootFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (rpGameplay2 != null) {
                            flag = infosFlagsProps.gameplayFlags & 1 << cast(rpGameplay2, Int) != 0;
                        } else {
                            if (rpMeta2 != null) {
                                flag = infosFlagsProps.metaFlags & 1 << cast(rpMeta2, Int) != 0;
                            } else {
                                if (rpVisual2 != null) {
                                    flag = infosFlagsProps.visualFlags & 1 << cast(rpVisual2, Int) != 0;
                                } else {
                                    flag = true;
                                }
                            }
                        }
                    }
                }
            } else { flag = true; }
            var tileName: String = (flag ? "collectorBackEmpty" : "collectorBack");
            var assetsCommon: SpriteLib = Assets.common;
            var rpFrame = 0;
            if (tileName == null || rpFrame < 0 || !assetsCommon.groups.exists(tileName) || (assetsCommon.groups.get(tileName) : LibGroup).frames .length <= rpFrame) {
                throw "Unknown group " + tileName;
            }
            var currentGroup: LibGroup = (tileName == null ? assetsCommon.currentGroup : assetsCommon.groups.get(tileName));
            if (currentGroup.frames.length > 1) {
                var rpSmooth: Null<Bool> = null;
                var rpParent: h2d.Object = null;
                var hSprite: HSprite = new HSprite(Assets.common, tileName, 0, null);
                if (rpParent != null) {
                    rpParent.addChild(hSprite);
                }
                var pivot: SpritePivot = hSprite.pivot;
                pivot.centerFactorX = 0.0;
                pivot.centerFactorY = 0.0;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                if (rpSmooth != null) {
                    hSprite.smooth = rpSmooth;
                }
                var hspr: HSprite = hSprite;
                var anim: AnimManager = hspr.get_anim();
                var play: AnimManager = anim.play(tileName, null, null);
                var loop: AnimManager = play.loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = 0.05;
                }
                var hsprPivot: SpritePivot = hspr.pivot;
                hsprPivot.centerFactorX = 0.5;
                hsprPivot.centerFactorY = 1.0;
                hsprPivot.usingFactor = true;
                hsprPivot.isUndefined = false;
                hspr.x = px;
                hspr.y = py;
                this.level.scroller.addChildAt(hspr, Const.DP_ROOM_BACK_DECO);
                var setFlags: Int = 786432;
                var xmin: Int = r.x + m.cx;
                var xmax: Int = r.x + m.cx + m.width;
                var ymin: Int = r.y + m.cy;
                var ymax: Int = r.y + m.cy + m.height;
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        var lmap: LevelMap = this.lmap;
                        var rpGrid = lmap.decoGrid;
                        rpGrid[cx + cy * lmap.wid] = lmap.decoGrid[cx + cy * lmap.wid] | setFlags;
                    }
                }
                var iPoint: h2d.col.IPoint;
                if (!hspr.destroyed && hspr.lib != null && hspr.groupName != null && hspr.frameData != null) {
                    var hsprFrameData: FrameData = hspr.frameData;
                    hspr.rawTile.setPosition(hsprFrameData.x, hsprFrameData.y);
                    hspr.rawTile.setSize(hsprFrameData.wid, hsprFrameData.hei);
                    var realX: Float = hsprFrameData.realX;
                    var realY: Float = hsprFrameData.realY;
                    var realWid: Float = hsprFrameData.realWid;
                    var realHei: Float = hsprFrameData.realHei;
                    iPoint = new h2d.col.IPoint();
                    var rpPivot = hspr.pivot;
                    if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                        iPoint.x = -Std.int(hspr.pivot.coordX + realX);
                        iPoint.y = -Std.int(hspr.pivot.coordY + realY);
                    } else {
                        var rpPivot2 = hspr.pivot;
                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                            iPoint.x = -Std.int(realWid * hspr.pivot.centerFactorX + realX);
                            iPoint.y = -Std.int(realHei * hspr.pivot.centerFactorY + realY);
                        }
                    }
                } else {
                    var realX: Float = hspr.rawTile.width;
                    var realY: Float = hspr.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var rpPivot3 = hspr.pivot;
                    if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                        iPoint.x = -Std.int(hspr.pivot.coordX);
                        iPoint.y = -Std.int(hspr.pivot.coordY);
                    } else {
                        var rpPivot4 = hspr.pivot;
                        if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                            iPoint.x = -Std.int(realX * hspr.pivot.centerFactorX);
                            iPoint.y = -Std.int(realY * hspr.pivot.centerFactorY);
                        }
                    }
                }
                var hsprRawTile: h2d.Tile = hspr.rawTile;
                hsprRawTile.dx = iPoint.x;
                var hsprRawTile2: h2d.Tile = hspr.rawTile;
                hsprRawTile2.dy = iPoint.y;
                x = px - hspr.rawTile.width * 0.5;
                y = py;
            } else {
                var tile: h2d.Tile = Assets.common.getTile(tileName, 0, 0.5, 1.0, null);
                super.addPixelTile(this.groupBackWallProps, tile, px, py, 786432, null, null, null, null, null);
                x = px - tile.width * 0.5;
                y = py;
            }
            var flag2: Bool;
            if (!(this.lmap.infos.dlc != "Purple" && pr.Game.ME.user.br_numActivated() == 5)) {
                var rpGen: Null<Int> = null;
                var n2: Null<Int> = 6;
                var rpGameplay: Null<Int> = null;
                var rpMeta: Null<Int> = null;
                var rpVisual: Null<Int> = null;
                var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lmap.infos.flagsProps;
                if (rpGen != null) {
                    flag2 = infosFlagsProps2.genFlags & 1 << cast(rpGen, Int) != 0;
                } else {
                    if (n2 != null) {
                        flag2 = infosFlagsProps2.lootFlags & 1 << cast(n2, Int) != 0;
                    } else {
                        if (rpGameplay != null) {
                            flag2 = infosFlagsProps2.gameplayFlags & 1 << cast(rpGameplay, Int) != 0;
                        } else {
                            if (rpMeta != null) {
                                flag2 = infosFlagsProps2.metaFlags & 1 << cast(rpMeta, Int) != 0;
                            } else {
                                if (rpVisual != null) {
                                    flag2 = infosFlagsProps2.visualFlags & 1 << cast(rpVisual, Int) != 0;
                                } else {
                                    flag2 = true;
                                }
                            }
                        }
                    }
                }
            } else { flag2 = true; }
            if (!flag2) {
                var fx: HSpriteBE = this.addLightFX("fxCandleCollectorLeft");
                var fxPivot: SpritePivot = fx.pivot;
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
                var animManager: AnimManager = fx._animManager;
                if (!animManager.destroyed && animManager.stack.length > 0) {
                    animManager.stack[animManager.stack.length - 1].speed = 0.5;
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
                var animManager2: AnimManager = fx._animManager;
                animManager2.unsync();
                fx = this.addLightFX("fxCandleCollectorRight");
                var fxPivot2: SpritePivot = fx.pivot;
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
                var animManager3: AnimManager = fx._animManager;
                if (!animManager3.destroyed && animManager3.stack.length > 0) {
                    animManager3.stack[animManager3.stack.length - 1].speed = 0.5;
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
                var levelFx: Fx = this.level.fx;
                var rtxe: Null<Float> = null;
                var rtye: Null<Float> = null;
                var rttickSe: Null<Float> = null;
                var e: Emitter = new Emitter("collectorBg", 60);
                if (rtxe != null) e.x = rtxe;
                if (rtye != null) e.y = rtye;
                if (rttickSe != null) e.tickS = rttickSe;
                e.padding = 100;
                levelFx.emitters.push(e);
                e.activeCond = () -> {
                    var viewport = levelFx.viewport;
                    var x2 = e.x;
                    var y2 = e.y;
                    var padding = e.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) return false;
                    return true;
                };
                var rpW:Null<Float> = null; var rpH:Null<Float> = null;
                e.x = x + 76.80000000000001;
                e.y = y - 96.0;
                if (rpW != null) e.wid = cast(rpW, Float);
                if (rpH != null) e.hei = cast(rpH, Float);
                if (rpH == null && rpW != null) e.hei = cast(rpW, Float);
                e.tickS = 0.03;
                e.onUpdate = () -> {
        this.level.fx.collectorBubbles(e.x, e.y, 32.0, 15226780, null, null);
        this.level.fx.collectorSmoke(e.x, e.y, 32.0, 15226780, null);
        return;
    };
                var levelFx2: Fx = this.level.fx;
                var rtxe1: Null<Float> = null;
                var rtye1: Null<Float> = null;
                var rttickSe1: Null<Float> = null;
                var e1: Emitter = new Emitter("collectorBg", 60);
                if (rtxe1 != null) e1.x = rtxe1;
                if (rtye1 != null) e1.y = rtye1;
                if (rttickSe1 != null) e1.tickS = rttickSe1;
                e1.padding = 100;
                levelFx2.emitters.push(e1);
                e1.activeCond = () -> {
                    var viewport = levelFx2.viewport;
                    var x2 = e1.x;
                    var y2 = e1.y;
                    var padding = e1.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e1.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e1.hei) return false;
                    return true;
                };
                var rpW:Null<Float> = null; var rpH:Null<Float> = null;
                e1.x = x + 230.0;
                e1.y = y - 144.0;
                if (rpW != null) e1.wid = cast(rpW, Float);
                if (rpH != null) e1.hei = cast(rpH, Float);
                if (rpH == null && rpW != null) e1.hei = cast(rpW, Float);
                e1.tickS = 0.03;
                e1.onUpdate = () -> {
        this.level.fx.collectorBubbles(e1.x, e1.y, 64.0, 8428515, 2.34, cast 20);
        this.level.fx.collectorSmoke(e1.x, e1.y, 64.0, 8428515, 2);
        return;
    };
                var levelFx3: Fx = this.level.fx;
                var rtxe2: Null<Float> = null;
                var rtye2: Null<Float> = null;
                var rttickSe2: Null<Float> = null;
                var e2: Emitter = new Emitter("collectorBg", 60);
                if (rtxe2 != null) e2.x = rtxe2;
                if (rtye2 != null) e2.y = rtye2;
                if (rttickSe2 != null) e2.tickS = rttickSe2;
                e2.padding = 100;
                levelFx3.emitters.push(e2);
                e2.activeCond = () -> {
                    var viewport = levelFx3.viewport;
                    var x2 = e2.x;
                    var y2 = e2.y;
                    var padding = e2.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e2.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e2.hei) return false;
                    return true;
                };
                var rpW:Null<Float> = null; var rpH:Null<Float> = null;
                e2.x = x + 330.0;
                e2.y = y - 48.0;
                if (rpW != null) e2.wid = cast(rpW, Float);
                if (rpH != null) e2.hei = cast(rpH, Float);
                if (rpH == null && rpW != null) e2.hei = cast(rpW, Float);
                e2.tickS = 0.03;
                e2.onUpdate = () -> {
        this.level.fx.collectorBubbles(e2.x, e2.y, 32.0, 14595681, 1.5, cast 7);
        this.level.fx.collectorSmoke(e2.x, e2.y, 32.0, 14595681, null);
        return;
    };
                var levelFx4: Fx = this.level.fx;
                var rtxe3: Null<Float> = null;
                var rtye3: Null<Float> = null;
                var rttickSe3: Null<Float> = null;
                var e3: Emitter = new Emitter("collectorBg", 60);
                if (rtxe3 != null) e3.x = rtxe3;
                if (rtye3 != null) e3.y = rtye3;
                if (rttickSe3 != null) e3.tickS = rttickSe3;
                e3.padding = 100;
                levelFx4.emitters.push(e3);
                e3.activeCond = () -> {
                    var viewport = levelFx4.viewport;
                    var x2 = e3.x;
                    var y2 = e3.y;
                    var padding = e3.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e3.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e3.hei) return false;
                    return true;
                };
                var rpW:Null<Float> = null; var rpH:Null<Float> = null;
                e3.x = x + 435.0;
                e3.y = y - 84.0;
                if (rpW != null) e3.wid = cast(rpW, Float);
                if (rpH != null) e3.hei = cast(rpH, Float);
                if (rpH == null && rpW != null) e3.hei = cast(rpW, Float);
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
        super.decorateRoom(r);
        if (r.rType == "Treasure" || r.rType == "CursedTreasure" || r.rType == "SubLevelTreasure" || r.rType == "MultiTreasure" || r.rType == "BankEntrance") {
            var m = r.getMarker("SpecialEquipment", null);
            var px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
            var py = Std.int((r.y + m.cy + m.height) * 24);
            this.addTorch(px - 168, py - 96, null);
            this.addTorch(px + 168, py - 96, null);
            super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("treasureAltar", 0, 0.5, 1.0, null), px, py, 262144, null, null, null, null, null);
            super.addDecoLight(px, py - 144, "AmbientLight");
            super.disableDecoratorAt(r.x, r.y, r.wid, r.hei);
        } else {
            if (r.rType == "EliteJail") {
                var m = r.getMarker("EliteShrine", null);
                var px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                var py = Std.int((r.y + m.cy + m.height) * 24);
                this.addTorch(px - 168, py - 96, null);
                this.addTorch(px + 168, py - 96, null);
                super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("eliteRoomBack", 0, 0.5, 1.0, null), px, py, 262144, null, null, null, null, null);
                this.addEliteFront(px, py);
                super.addDecoLight(px, py - 144, "AmbientLight");
            } else {
                if (r.rType == "Collector") {
                    this.addCollectorDeco(r);
                } else {
                    if (r.rType == "MetaLadderKey" || r.rType == "MetaTeleportKey") {
                        var m = r.getMarker("EliteShrine", null);
                        var px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                        var py = Std.int((r.y + m.cy + m.height) * 24);
                        this.addTorch(px - 144, py - 72, null);
                        this.addTorch(px + 144, py - 72, null);
                        super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("eliteLogoBack", 0, 0.5, 0.5, null), px, py - 120, 262144, null, null, null, null, null);
                        this.addEliteFront(px, py);
                        super.addDecoLight(px, py - 144, "AmbientLight");
                    } else {
                        if (r.rType == "Healing") {
                            var m = r.getMarker("SpecialEquipment", null);
                            var px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                            var py = Std.int((r.y + m.cy + m.height) * 24);
                            super.addPixelTile(this.groupBackWallProps, Assets.common.getTile("HealFlaskBack", 0, 0.5, 1.0, null), px, py, 262144, null, null, null, null, null);
                        } else {
                            if (r.rType == "Blacksmith") {
                                var lightColor: Int = 16746560;
                                var lightPart: Int = 15349282;
                                var depth: Float = 0.35;
                                var m = r.getMarker("SpecialEquipment", null);
                                var px = Std.int((r.x + m.cx + m.width * 0.5) * 24.0);
                                var py = Std.int((r.y + m.cy + m.height) * 24);
                                var tile = Assets.common.getTile("foundryBack", 0, 0.5, 1.0, null);
                                super.addPixelTile(this.groupBackProps, tile, px, py, 786432, null, null, null, null, null);
                                var cells: Array<{ var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; }>;
                                cells = ([] : Array<{ var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; }>);
                                var junks: Array<{ var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; }>;
                                var minX: Int;
                                var maxX: Int;
                                junks = ([] : Array<{ var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; }>);
                                minX = Std.int((r.x + m.cx + 3) * 24);
                                maxX = Std.int((r.x + m.cx + 5) * 24);
                                var i: Int;
                                for (i in 0...3) {
                                    var assetsCommon: SpriteLib = Assets.common;
                                    var randomFn: Int->Int = null;
                                    var spriteParent:Null<h2d.Object> = null;
                                    var frameIndex = 0;
                                    if (frameIndex < 0 || !assetsCommon.groups.exists("foundryJunk") || (assetsCommon.groups.get("foundryJunk") : LibGroup).frames.length <= frameIndex) {
                                        throw "Unknown group " + "foundryJunk";
                                    }
                                    var randomFn2 = randomFn == null ? Std.random : randomFn;
                                    var n:Null<Int> = randomFn2(assetsCommon.groups.get("foundryJunk").frames.length);
                                    var defaultSmoothing:Null<Bool> = null;
                                    if (n == null) {
                                        n = 0;
                                    }
                                    var junk: HSprite = new HSprite(assetsCommon, "foundryJunk", n);
                                    if (spriteParent != null) {
                                        spriteParent.addChild(junk);
                                    }
                                    var junkPivot: SpritePivot = junk.pivot;
                                    junkPivot.centerFactorX = 0.0;
                                    junkPivot.centerFactorY = 0.0;
                                    junkPivot.usingFactor = true;
                                    junkPivot.isUndefined = false;
                                    if (defaultSmoothing != null) {
                                        junk.smooth = defaultSmoothing;
                                    }
                                    var junkPivot2: SpritePivot = junk.pivot;
                                    junkPivot2.centerFactorX = 0.5;
                                    junkPivot2.centerFactorY = 1.0;
                                    junkPivot2.usingFactor = true;
                                    junkPivot2.isUndefined = false;
                                    var none: h2d.BlendMode = h2d.BlendMode.None;
                                    junk.blendMode = none;
                                    (cast junk.addShader(new NormalMap(junk.lib.getNormalMapFromSprite(junk))) : NormalMap);
                                    this.applyLayerConf(junk, "MainBackProps");
                                    {
                                        var junkX: Float = Std.int((r.x + m.cx + 3 + i) * 24) + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                                        var junkY: Float = Std.int((r.y + m.cy + m.height) * 24) - 40;
                                        junk.x = junkX;
                                        junk.y = junkY;
                                    }
                                    this.level.scroller.addChildAt(junk, Const.DP_ROOM_BACK_DECO + 1);
                                    var baseY = junk.y;
                                    var dir = Std.random(2) * 2 - 1;
                                    junks.push({hs: junk, speedY: (0:Float), baseY:baseY, dy:(0:Float), dx:(0:Float), dir:dir, minX:minX, maxX:maxX});
                                }
                                minX = this.level.map.getLeftWall(r.x + m.cx, r.y + m.cy, null) * 24;
                                maxX = this.level.map.getRightWall(r.x + m.cx, r.y + m.cy, null) * 24;
                                for (i in 0...(m.width * 2)) {
                                    if (Std.random(100) < 60) {
                                        var assetsCommon2: SpriteLib = Assets.common;
                                        var str: String = (Std.random(100) < 20 ? "foundryJunk" : "foundryRock");
                                        var randomFn: Int->Int = null;
                                        var spriteParent:Null<h2d.Object> = null;
                                        var frameIndex = 0;
                                        if (str == null || frameIndex < 0 || !assetsCommon2.groups.exists(str) || (assetsCommon2.groups.get(str) : LibGroup).frames.length <= frameIndex) {
                                            throw "Unknown group " + str;
                                        }
                                        var currentGroup: LibGroup;
                                        if (str == null) {
                                            currentGroup = assetsCommon2.currentGroup;
                                        } else {
                                            var groups3: haxe.ds.StringMap<LibGroup> = assetsCommon2.groups;
                                            currentGroup = groups3.get(str);
                                        }
                                        var randomFn3 = randomFn == null ? Std.random : randomFn;
                                        var n2:Null<Int> = randomFn3(currentGroup.frames.length);
                                        var defaultSmoothing:Null<Bool> = null;
                                        if (n2 == null) {
                                            n2 = 0;
                                        }
                                        var junk1: HSprite = new HSprite(assetsCommon2, str, n2);
                                        if (spriteParent != null) {
                                            spriteParent.addChild(junk1);
                                        }
                                        var junk1Pivot: SpritePivot = junk1.pivot;
                                        junk1Pivot.centerFactorX = 0.0;
                                        junk1Pivot.centerFactorY = 0.0;
                                        junk1Pivot.usingFactor = true;
                                        junk1Pivot.isUndefined = false;
                                        if (defaultSmoothing != null) {
                                            junk1.smooth = defaultSmoothing;
                                        }
                                        var junk1Pivot2: SpritePivot = junk1.pivot;
                                        junk1Pivot2.centerFactorX = 0.5;
                                        junk1Pivot2.centerFactorY = 1.0;
                                        junk1Pivot2.usingFactor = true;
                                        junk1Pivot2.isUndefined = false;
                                        var none2: h2d.BlendMode = h2d.BlendMode.None;
                                        junk1.blendMode = none2;
                                        (cast junk1.addShader(new NormalMap(junk1.lib.getNormalMapFromSprite(junk1))) : NormalMap);
                                        this.applyLayerConf(junk1, "MainBackProps");
                                        {
                                            var junkX: Float = Std.int((r.x + m.cx + i * 0.5) * 24.0) + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                                            var junkY: Float = Std.int((r.y + m.cy + m.height) * 24);
                                            junk1.x = junkX;
                                            junk1.y = junkY;
                                        }
                                        this.level.scroller.addChildAt(junk1, Const.DP_ROOM_BACK_DECO + 1);
                                        var baseY = junk1.y;
                                        var dir = Std.random(2) * 2 - 1;
                                        junks.push({hs: junk1, speedY: (0:Float), baseY:baseY, dy:(0:Float), dx:(0:Float), dir:dir, minX:minX, maxX:maxX});
                                    }
                                }
                                {
                                    var n3: Null<Int> = 0;
                                    var centerFactorX: Null<Float> = 0.5;
                                    var centerFactorY: Null<Float> = cast 0;
                                    var defaultSmoothing:Null<Bool> = null;
                                    var spriteParent:Null<h2d.Object> = null;
                                    if (centerFactorY == null) {
                                        centerFactorY = 0.0;
                                    }
                                    if (centerFactorX == null) {
                                        centerFactorX = 0.0;
                                    }
                                    if (n3 == null) {
                                        n3 = 0;
                                    }
                                    var hammerBot: HSprite = new HSprite(Assets.common, "foundryHammerBot", n3);
                                    if (spriteParent != null) {
                                        spriteParent.addChild(hammerBot);
                                    }
                                    var hammerBotPivot: SpritePivot = hammerBot.pivot;
                                    hammerBotPivot.centerFactorX = cast(centerFactorX, Float);
                                    hammerBotPivot.centerFactorY = cast(centerFactorY, Float);
                                    hammerBotPivot.usingFactor = true;
                                    hammerBotPivot.isUndefined = false;
                                    if (defaultSmoothing != null) {
                                        hammerBot.smooth = defaultSmoothing;
                                    }
                                    hammerBot.blendMode = h2d.BlendMode.None;
                                    (cast hammerBot.addShader(new NormalMap(hammerBot.lib.getNormalMapFromSprite(hammerBot))) : NormalMap);
                                    this.applyLayerConf(hammerBot, "MainBackProps");
                                    {
                                        var x: Float = Std.int((r.x + m.cx + 5) * 24);
                                        var y:Float = Std.int((r.y + m.cy) * 24);
                                        hammerBot.x = x;
                                        hammerBot.y = y;
                                    }
                                    this.level.scroller.addChildAt(hammerBot, Const.DP_ROOM_BACK_DECO);
                                    var n4: Null<Int> = 0;
                                    var centerFactorX2: Null<Float> = 0.5;
                                    var centerFactorY2: Null<Float> = cast 0;
                                    var defaultSmoothing:Null<Bool> = null;
                                    var spriteParent:Null<h2d.Object> = null;
                                    if (centerFactorY2 == null) {
                                        centerFactorY2 = 0.0;
                                    }
                                    if (centerFactorX2 == null) {
                                        centerFactorX2 = 0.0;
                                    }
                                    if (n4 == null) {
                                        n4 = 0;
                                    }
                                    var hammerTop: HSprite = new HSprite(Assets.common, "foundryHammerTop", n4);
                                    if (spriteParent != null) {
                                        spriteParent.addChild(hammerTop);
                                    }
                                    var hammerTopPivot: SpritePivot = hammerTop.pivot;
                                    hammerTopPivot.centerFactorX = cast(centerFactorX2, Float);
                                    hammerTopPivot.centerFactorY = cast(centerFactorY2, Float);
                                    hammerTopPivot.usingFactor = true;
                                    hammerTopPivot.isUndefined = false;
                                    if (defaultSmoothing != null) {
                                        hammerTop.smooth = defaultSmoothing;
                                    }
                                    hammerTop.blendMode = h2d.BlendMode.None;
                                    (cast hammerTop.addShader(new NormalMap(hammerTop.lib.getNormalMapFromSprite(hammerTop))) : NormalMap);
                                    this.applyLayerConf(hammerTop, "MainBackProps");
                                    {
                                        var x4: Float = Std.int((r.x + m.cx + 5) * 24);
                                        var y8:Float = Std.int((r.y + m.cy) * 24);
                                        hammerTop.x = x4;
                                        hammerTop.y = y8;
                                    }
                                    this.level.scroller.addChildAt(hammerTop, Const.DP_ROOM_BACK_DECO);
                                    var centerFactorX3: Null<Float> = 0.5;
                                    var centerFactorY3: Null<Float> = cast 1;
                                    var defaultSmoothing:Null<Bool> = null;
                                    var spriteParent:Null<h2d.Object> = null;
                                    if (centerFactorY3 == null) {
                                        centerFactorY3 = 0.0;
                                    }
                                    if (centerFactorX3 == null) {
                                        centerFactorX3 = 0.0;
                                    }
                                    var light2: HSprite = new HSprite(Assets.common, "foundryLight2", 0);
                                    if (spriteParent != null) {
                                        spriteParent.addChild(light2);
                                    }
                                    var light2Pivot: SpritePivot = light2.pivot;
                                    light2Pivot.centerFactorX = cast(centerFactorX3, Float);
                                    light2Pivot.centerFactorY = cast(centerFactorY3, Float);
                                    light2Pivot.usingFactor = true;
                                    light2Pivot.isUndefined = false;
                                    if (defaultSmoothing != null) {
                                        light2.smooth = defaultSmoothing;
                                    }
                                    light2.x = px;
                                    light2.y = py;
                                    light2.alpha = 0.0;
                                    light2.blendMode = h2d.BlendMode.Add;
                                    this.level.scroller.addChildAt(light2, Const.DP_ROOM_BACK_FX);
                                    {
                                        var y9 = hammerTop.y;
                                        var iPoint: h2d.col.IPoint;
                                        if (!hammerTop.destroyed && hammerTop.lib != null && hammerTop.groupName != null && hammerTop.frameData != null) {
                                            var hammerTopFrameData: FrameData = hammerTop.frameData;
                                            hammerTop.rawTile.setPosition(hammerTopFrameData.x, hammerTopFrameData.y);
                                            hammerTop.rawTile.setSize(hammerTopFrameData.wid, hammerTopFrameData.hei);
                                            var realX2: Float = hammerTopFrameData.realX;
                                            var realY2: Float = hammerTopFrameData.realY;
                                            var realWid2: Float = hammerTopFrameData.realWid;
                                            var realHei2: Float = hammerTopFrameData.realHei;
                                            iPoint = new h2d.col.IPoint();
                                            var rpPivot = hammerTop.pivot;
                                            if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                                                iPoint.x = -Std.int(hammerTop.pivot.coordX + realX2);
                                                iPoint.y = -Std.int(hammerTop.pivot.coordY + realY2);
                                            } else {
                                                var rpPivot2 = hammerTop.pivot;
                                                if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                                    iPoint.x = -Std.int(realWid2 * hammerTop.pivot.centerFactorX + realX2);
                                                    iPoint.y = -Std.int(realHei2 * hammerTop.pivot.centerFactorY + realY2);
                                                }
                                            }
                                        } else {
                                            var rawTileWidth: Float = hammerTop.rawTile.width;
                                            var rawTileHeight: Float = hammerTop.rawTile.height;
                                            iPoint = new h2d.col.IPoint();
                                            var rpPivot3 = hammerTop.pivot;
                                            if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                                                iPoint.x = -Std.int(hammerTop.pivot.coordX);
                                                iPoint.y = -Std.int(hammerTop.pivot.coordY);
                                            } else {
                                                var rpPivot4 = hammerTop.pivot;
                                                if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                                    iPoint.x = -Std.int(rawTileWidth * hammerTop.pivot.centerFactorX);
                                                    iPoint.y = -Std.int(rawTileHeight * hammerTop.pivot.centerFactorY);
                                                }
                                            }
                                        }
                                        hammerTop.rawTile.dx = iPoint.x;
                                        hammerTop.rawTile.dy = iPoint.y;
                                        var y10: Float = y9 - (hammerTop.rawTile.height >> 1);
                                        hammerTop.y = y10;
                                    }
                                    {
                                        var y9 = hammerTop.y;
                                        var iPoint2: h2d.col.IPoint;
                                        if (!hammerTop.destroyed && hammerTop.lib != null && hammerTop.groupName != null && hammerTop.frameData != null) {
                                            var hammerTopFrameData2: FrameData = hammerTop.frameData;
                                            hammerTop.rawTile.setPosition(hammerTopFrameData2.x, hammerTopFrameData2.y);
                                            hammerTop.rawTile.setSize(hammerTopFrameData2.wid, hammerTopFrameData2.hei);
                                            var realX3: Float = hammerTopFrameData2.realX;
                                            var realY3: Float = hammerTopFrameData2.realY;
                                            var realWid3: Float = hammerTopFrameData2.realWid;
                                            var realHei3: Float = hammerTopFrameData2.realHei;
                                            iPoint2 = new h2d.col.IPoint();
                                            var rpPivot5 = hammerTop.pivot;
                                            if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                                                iPoint2.x = -Std.int(hammerTop.pivot.coordX + realX3);
                                                iPoint2.y = -Std.int(hammerTop.pivot.coordY + realY3);
                                            } else {
                                                var rpPivot6 = hammerTop.pivot;
                                                if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                                                    iPoint2.x = -Std.int(realWid3 * hammerTop.pivot.centerFactorX + realX3);
                                                    iPoint2.y = -Std.int(realHei3 * hammerTop.pivot.centerFactorY + realY3);
                                                }
                                            }
                                        } else {
                                            var rawTileWidth2: Float = hammerTop.rawTile.width;
                                            var rawTileHeight2: Float = hammerTop.rawTile.height;
                                            iPoint2 = new h2d.col.IPoint();
                                            var rpPivot7 = hammerTop.pivot;
                                            if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                                                iPoint2.x = -Std.int(hammerTop.pivot.coordX);
                                                iPoint2.y = -Std.int(hammerTop.pivot.coordY);
                                            } else {
                                                var rpPivot8 = hammerTop.pivot;
                                                if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                                                    iPoint2.x = -Std.int(rawTileWidth2 * hammerTop.pivot.centerFactorX);
                                                    iPoint2.y = -Std.int(rawTileHeight2 * hammerTop.pivot.centerFactorY);
                                                }
                                            }
                                        }
                                        hammerTop.rawTile.dx = iPoint2.x;
                                        hammerTop.rawTile.dy = iPoint2.y;
                                        var y11: Float = y9 + hammerTop.rawTile.height;
                                        hammerBot.y = y11;
                                    }
                                    var isAscending = false;
                                    var stopBot = false;
                                    var ceil = Std.int((r.y + m.cy) * 24);
                                    var hei = 137;
                                    var offsetY: Int = 15;
                                    var lightHammer: PointLight = super.addLight(hammerTop.x, ceil + hei, lightColor, 6.0, 0.0, null, null);
                                    var speedDt: Float = 0.5;
                                    var speedUpDt: Float = 0.05;
                                    var speedUp = 3.0;
                                    var speedDown = 7.0;
                                    var sfxAscendingDone = false;
                                    if (this.level.game.user.br_getDifficulty() > 0) {
                                        super.createChildProcess((function(alpha: Process): Void {
                                            inline function refreshHammerTop():Void {
                                                var origin:h2d.col.IPoint;
                                                if (!hammerTop.destroyed && hammerTop.lib != null && hammerTop.groupName != null && hammerTop.frameData != null) {
                                                    var hammerTopFrameData: FrameData = hammerTop.frameData;
                                                    hammerTop.rawTile.setPosition(hammerTopFrameData.x, hammerTopFrameData.y);
                                                    hammerTop.rawTile.setSize(hammerTopFrameData.wid, hammerTopFrameData.hei);
                                                    var realX2: Float = hammerTopFrameData.realX;
                                                    var realY2: Float = hammerTopFrameData.realY;
                                                    var realWid2: Float = hammerTopFrameData.realWid;
                                                    var realHei2: Float = hammerTopFrameData.realHei;
                                                    origin = new h2d.col.IPoint();
                                                    var rpPivot = hammerTop.pivot;
                                                    if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                                                        origin.x = -Std.int(hammerTop.pivot.coordX + realX2);
                                                        origin.y = -Std.int(hammerTop.pivot.coordY + realY2);
                                                    } else {
                                                        var rpPivot2 = hammerTop.pivot;
                                                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                                            origin.x = -Std.int(realWid2 * hammerTop.pivot.centerFactorX + realX2);
                                                            origin.y = -Std.int(realHei2 * hammerTop.pivot.centerFactorY + realY2);
                                                        }
                                                    }
                                                } else {
                                                    var rawTileWidth: Float = hammerTop.rawTile.width;
                                                    var rawTileHeight: Float = hammerTop.rawTile.height;
                                                    origin = new h2d.col.IPoint();
                                                    var rpPivot3 = hammerTop.pivot;
                                                    if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                                                        origin.x = -Std.int(hammerTop.pivot.coordX);
                                                        origin.y = -Std.int(hammerTop.pivot.coordY);
                                                    } else {
                                                        var rpPivot4 = hammerTop.pivot;
                                                        if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                                            origin.x = -Std.int(rawTileWidth * hammerTop.pivot.centerFactorX);
                                                            origin.y = -Std.int(rawTileHeight * hammerTop.pivot.centerFactorY);
                                                        }
                                                    }
                                                }
                                                hammerTop.rawTile.dx = origin.x;
                                                hammerTop.rawTile.dy = origin.y;
                                            }
                                            inline function refreshHammerBot():Void {
                                                var origin:h2d.col.IPoint;
                                                if (!hammerBot.destroyed && hammerBot.lib != null && hammerBot.groupName != null && hammerBot.frameData != null) {
                                                    var hammerBotFrameData: FrameData = hammerBot.frameData;
                                                    hammerBot.rawTile.setPosition(hammerBotFrameData.x, hammerBotFrameData.y);
                                                    hammerBot.rawTile.setSize(hammerBotFrameData.wid, hammerBotFrameData.hei);
                                                    var realX2: Float = hammerBotFrameData.realX;
                                                    var realY2: Float = hammerBotFrameData.realY;
                                                    var realWid2: Float = hammerBotFrameData.realWid;
                                                    var realHei2: Float = hammerBotFrameData.realHei;
                                                    origin = new h2d.col.IPoint();
                                                    var rpPivot = hammerBot.pivot;
                                                    if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                                                        origin.x = -Std.int(hammerBot.pivot.coordX + realX2);
                                                        origin.y = -Std.int(hammerBot.pivot.coordY + realY2);
                                                    } else {
                                                        var rpPivot2 = hammerBot.pivot;
                                                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                                            origin.x = -Std.int(realWid2 * hammerBot.pivot.centerFactorX + realX2);
                                                            origin.y = -Std.int(realHei2 * hammerBot.pivot.centerFactorY + realY2);
                                                        }
                                                    }
                                                } else {
                                                    var rawTileWidth: Float = hammerBot.rawTile.width;
                                                    var rawTileHeight: Float = hammerBot.rawTile.height;
                                                    origin = new h2d.col.IPoint();
                                                    var rpPivot3 = hammerBot.pivot;
                                                    if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                                                        origin.x = -Std.int(hammerBot.pivot.coordX);
                                                        origin.y = -Std.int(hammerBot.pivot.coordY);
                                                    } else {
                                                        var rpPivot4 = hammerBot.pivot;
                                                        if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                                            origin.x = -Std.int(rawTileWidth * hammerBot.pivot.centerFactorX);
                                                            origin.y = -Std.int(rawTileHeight * hammerBot.pivot.centerFactorY);
                                                        }
                                                    }
                                                }
                                                hammerBot.rawTile.dx = origin.x;
                                                hammerBot.rawTile.dy = origin.y;
                                            }
                                            var junk: { var baseY: Float; var dir: Int; var dx: Float; var dy: Float; var hs: HSprite; var maxX: Float; var minX: Float; var speedY: Float; };
                                            if (!this.cd.fastCheck.exists(96468992)) {
                                                if (isAscending) {
                                                    var sfxAscendingDone2: Bool = sfxAscendingDone;
                                                    if (!sfxAscendingDone2) {
                                                        sfxAscendingDone = true;
                                                        this.level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/forge_piston_up.wav", hxd.res.Sound); }) : hxd.res.Sound), hammerBot.x, hammerBot.y, 0.5, null, null);
                                                    }
                                                    var hammerTop2: HSprite = hammerTop;
                                                    var centerFactorX: Float = hammerTop2.y - speedUp * this.tmod;
                                                    hammerTop2.y = centerFactorX;
                                                    var y2: Float = hammerTop.y;
                                                    var scaleY: Float;
                                                    refreshHammerTop();
                                                    if (y2 + hammerTop.rawTile.height < hammerBot.y) {
                                                        stopBot = false;
                                                    }
                                                    if (!(stopBot)) {
                                                        var y3: Float = hammerTop.y;
                                                        refreshHammerTop();
                                                        var y12: Float = y3 + hammerTop.rawTile.height;
                                                        hammerBot.y = y12;
                                                    }
                                                    var speedUp2: Float = speedUp;
                                                    if (speedUp2 < 0.0) {
                                                        speedDown = 0.0;
                                                        sfxAscendingDone = false;
                                                        isAscending = false;
                                                    }
                                                    speedUp -= speedUpDt * this.tmod;
                                                } else {
                                                    var hammerTop3: HSprite = hammerTop;
                                                    var y4: Float = hammerTop3.y;
                                                    var speedDown2: Float = (stopBot ? 2.0 : speedDown);
                                                    var currentGroup: Float = y4 + speedDown2 * this.tmod;
                                                    hammerTop3.y = currentGroup;
                                                    var y5: Float = hammerTop.y;
                                                    refreshHammerTop();
                                                    var value2: Float = y5 + hammerTop.rawTile.height;
                                                    var value3 = ceil + hei;
                                                    var y10: SpritePivot;
                                                    refreshHammerBot();
                                                    var value4:Float = value3 - hammerBot.rawTile.height + offsetY;
                                                    if (value2 >= value4) {
                                                        speedUp = 3.0;
                                                        isAscending = true;
                                                        {
                                                            var value = ceil + hei;
                                                            refreshHammerTop();
                                                            var n5: Int = value - hammerTop.rawTile.height;
                                                            refreshHammerBot();
                                                            var n6: Int = n5 - hammerBot.rawTile.height;
                                                            var offsetY2: Int = offsetY;
                                                            var topY:Float = n6 + offsetY2;
                                                            hammerTop.y = topY;
                                                        }
                                                        var cd3: Cooldown = this.cd;
                                                        var cd2: Cooldown = this.cd;
                                                        cd3._setF(96468992, (0.75 + Math.random() * 0.75) * cd2.baseFps, true, null);
                                                    }
                                                    var stopBot2: Bool = stopBot;
                                                    if (!stopBot2) {
                                                        var y6: Float = hammerTop.y;
                                                        refreshHammerTop();
                                                        var y13: Float = y6 + hammerTop.rawTile.height;
                                                        hammerBot.y = y13;
                                                        var y7: Float = hammerBot.y;
                                                        refreshHammerBot();
                                                        var value6: Float = y7 + hammerBot.rawTile.height;
                                                        var value7:Float = ceil + hei;
                                                        if (value6 >= value7) {
                                                            stopBot = true;
                                                            {
                                                                var value = ceil + hei;
                                                                refreshHammerBot();
                                                                var rawTileHeight: Int = hammerBot.rawTile.height;
                                                                var botY:Float = value - rawTileHeight;
                                                                hammerBot.y = botY;
                                                            }
                                                            var dur: Float = 1.0 + Math.random();
                                                            var pxTw: Tweenie = alpha.tw;
                                                            var _tween: Tween = pxTw.create_(function(): Dynamic { return light2.alpha; },function(alpha: Dynamic): Void { light2.alpha = cast(alpha, Float); },cast 1,0.0, null,dur * 1000.0);
                                                            var pxTw2: Tweenie = alpha.tw;
                                                            _tween = pxTw2.create_(function(): Dynamic { return lightHammer.shader.intensity; },function(alpha: Dynamic): Void { lightHammer.shader.intensity = cast(alpha, Float); },1.5,0.0, null,dur * 1000.0);
                                                            var levelViewport: Viewport = this.level.viewport;
                                                            var value8: Float = px - levelViewport.x;
                                                            var flag2: Bool;
                                                            var absDelta = value8 < 0.0 ? -value8 : value8;
                                                            if (((levelViewport.wid >> 1) + 300 : Float) >= absDelta) {
                                                                var value9: Float = py - levelViewport.y;
                                                                flag2 = (value9 < 0.0 ? -value9 : value9) <= ((levelViewport.hei >> 1) + 300 : Float);
                                                            } else {
                                                                flag2 = false;
                                                            }
                                                            if (flag2) {
                                                                {
                                                                    var value = 0;
                                                                    while (value < junks.length) {
                                                                        junk = junks[value];
                                                                        value++;
                                                                        if (junk.dir == -1 && junk.hs.x - junk.minX < 10.0) {
                                                                            @:bypassAccessor junk.dir = 1;
                                                                        } else {
                                                                            if (junk.dir == 1 && junk.maxX - junk.hs.x < 10.0) {
                                                                                @:bypassAccessor junk.dir = -1;
                                                                            }
                                                                        }
                                                                        var junkDir: Float = junk.dir;
                                                                        var random2: Float = Math.random();
                                                                        junk.dx = junkDir * random2;
                                                                        var random3: Int = Std.random(2);
                                                                        @:bypassAccessor junk.dir = random3 * 2 - 1;
                                                                        junk.dy = -(1.5 + Math.random() * 1.5);
                                                                        junk.speedY = 0.2 + Math.random() * 0.09999999999999998;
                                                                    }
                                                                }
                                                                {
                                                                    var value = 0;
                                                                    while (value < cells.length) {
                                                                        var cell = cells[value];
                                                                        value++;
                                                                        cell.dy = -(1.5 + Math.random()) * cell.mult;
                                                                    }
                                                                }
                                                                this.level.viewport.shakeS(0.0, 0.2, 1.0);
                                                                this.level.viewport.bumpAng(1.57, 0.66);
                                                                this.level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/forge_piston_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), hammerBot.x, hammerBot.y, 0.5, null, null);
                                                                this.level.fx.blacksmithDrop();
                                                                var levelFx: Fx = this.level.fx;
                                                                var x2: Float = hammerBot.x;
                                                                refreshHammerBot();
                                                                var value10: Float = x2 - (hammerBot.rawTile.width >> 1);
                                                                var x3: Float = hammerBot.x;
                                                                refreshHammerBot();
                                                                levelFx.forgeHammerHit(value10, x3 + (hammerBot.rawTile.width >> 1), ceil + hei, lightPart);
                                                            }
                                                        }
                                                    }
                                                    speedDown += speedDt * this.tmod;
                                                }
                                            }
                                            var n7: Int = 0;
                                            while (n7 < junks.length) {
                                                junk = junks[n7];
                                                n7++;
                                                var junkHs: HSprite = junk.hs;
                                                junkHs.x = junkHs.x + junk.dx * alpha.tmod;
                                                var junkDx: Float = junk.dx;
                                                var value11: Float = Math.pow(0.9, alpha.tmod);
                                                junk.dx = junkDx * value11;
                                                var junkHs2: HSprite = junk.hs;
                                                junkHs2.y = junkHs2.y + junk.dy * alpha.tmod;
                                                var dy2: Float = junk.dy + junk.speedY * alpha.tmod;
                                                junk.dy = dy2;
                                                var hsY: Float = junk.hs.y;
                                                if (junk.baseY < hsY) {
                                                    junk.dx = 0.0;
                                                    junk.dy = 0.0;
                                                    var junkHs4: HSprite = junk.hs;
                                                    junkHs4.y = junk.baseY;
                                                }
                                            }
                                        }), null, null);
                                    }
                                }
                                var centerFactorX4: Null<Float> = 0.5;
                                var centerFactorY4: Null<Float> = cast 1;
                                var defaultSmoothing:Null<Bool> = null;
                                var spriteParent:Null<h2d.Object> = null;
                                if (centerFactorY4 == null) {
                                    centerFactorY4 = 0.0;
                                }
                                if (centerFactorX4 == null) {
                                    centerFactorX4 = 0.0;
                                }
                                var hSprite: HSprite = new HSprite(Assets.common, "foundryLight1", 0);
                                if (spriteParent != null) {
                                    spriteParent.addChild(hSprite);
                                }
                                var pivot2: SpritePivot = hSprite.pivot;
                                pivot2.centerFactorX = cast(centerFactorX4, Float);
                                pivot2.centerFactorY = cast(centerFactorY4, Float);
                                pivot2.usingFactor = true;
                                pivot2.isUndefined = false;
                                if (defaultSmoothing != null) {
                                    hSprite.smooth = defaultSmoothing;
                                }
                                var sprLight: HSprite = hSprite;
                                sprLight.alpha = 0.5;
                                sprLight.x = px;
                                sprLight.y = py;
                                sprLight.blendMode = h2d.BlendMode.Add;
                                var lightHoven1: PointLight = super.addLight(px - 24, py - 96, lightColor, 6.0, 0.0, null, null);
                                var lightHoven2: PointLight = super.addLight(px + 12.0, py - 36.0, lightColor, 6.0, 0.0, null, null);
                                var n8: Null<Int> = 0;
                                var centerFactorX5: Null<Float> = 0.5;
                                var centerFactorY5: Null<Float> = cast 1;
                                var defaultSmoothing:Null<Bool> = null;
                                var spriteParent:Null<h2d.Object> = null;
                                if (centerFactorY5 == null) {
                                    centerFactorY5 = 0.0;
                                }
                                if (centerFactorX5 == null) {
                                    centerFactorX5 = 0.0;
                                }
                                if (n8 == null) {
                                    n8 = 0;
                                }
                                var bellow: HSprite = new HSprite(Assets.common, "foundryBellows", n8);
                                if (spriteParent != null) {
                                    spriteParent.addChild(bellow);
                                }
                                var bellowPivot: SpritePivot = bellow.pivot;
                                bellowPivot.centerFactorX = cast(centerFactorX5, Float);
                                bellowPivot.centerFactorY = cast(centerFactorY5, Float);
                                bellowPivot.usingFactor = true;
                                bellowPivot.isUndefined = false;
                                if (defaultSmoothing != null) {
                                    bellow.smooth = defaultSmoothing;
                                }
                                bellow.blendMode = h2d.BlendMode.None;
                                (cast bellow.addShader(new NormalMap(bellow.lib.getNormalMapFromSprite(bellow))) : NormalMap);
                                this.applyLayerConf(bellow, "MainBackProps");
                                {
                                    var value5 = Std.int((r.x + m.cx) * 24) + 5;
                                    var iPoint3: h2d.col.IPoint;
                                    if (!bellow.destroyed && bellow.lib != null && bellow.groupName != null && bellow.frameData != null) {
                                        var bellowFrameData: FrameData = bellow.frameData;
                                        bellow.rawTile.setPosition(bellowFrameData.x, bellowFrameData.y);
                                        bellow.rawTile.setSize(bellowFrameData.wid, bellowFrameData.hei);
                                        var realX4: Float = bellowFrameData.realX;
                                        var realY4: Float = bellowFrameData.realY;
                                        var realWid4: Float = bellowFrameData.realWid;
                                        var realHei4: Float = bellowFrameData.realHei;
                                        iPoint3 = new h2d.col.IPoint();
                                        var rpPivot9 = bellow.pivot;
                                        if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                                            iPoint3.x = -Std.int(bellow.pivot.coordX + realX4);
                                            iPoint3.y = -Std.int(bellow.pivot.coordY + realY4);
                                        } else {
                                            var rpPivot10 = bellow.pivot;
                                            if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                                                iPoint3.x = -Std.int(realWid4 * bellow.pivot.centerFactorX + realX4);
                                                iPoint3.y = -Std.int(realHei4 * bellow.pivot.centerFactorY + realY4);
                                            }
                                        }
                                    } else {
                                        var rawTileWidth3: Float = bellow.rawTile.width;
                                        var rawTileHeight3: Float = bellow.rawTile.height;
                                        iPoint3 = new h2d.col.IPoint();
                                        var rpPivot11 = bellow.pivot;
                                        if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                                            iPoint3.x = -Std.int(bellow.pivot.coordX);
                                            iPoint3.y = -Std.int(bellow.pivot.coordY);
                                        } else {
                                            var rpPivot12 = bellow.pivot;
                                            if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                                                iPoint3.x = -Std.int(rawTileWidth3 * bellow.pivot.centerFactorX);
                                                iPoint3.y = -Std.int(rawTileHeight3 * bellow.pivot.centerFactorY);
                                            }
                                        }
                                    }
                                    bellow.rawTile.dx = iPoint3.x;
                                    bellow.rawTile.dy = iPoint3.y;
                                    var bellowX:Float = value5 + (bellow.rawTile.width >> 1);
                                    bellow.x = bellowX;
                                    bellow.y = py - 96 + 3;
                                }
                                this.level.scroller.addChildAt(bellow, Const.DP_ROOM_BACK_DECO);
                                var n9: Null<Int> = 0;
                                var centerFactorX6: Null<Float> = 0.5;
                                var centerFactorY6: Null<Float> = cast 1;
                                var defaultSmoothing:Null<Bool> = null;
                                var spriteParent:Null<h2d.Object> = null;
                                if (centerFactorY6 == null) {
                                    centerFactorY6 = 0.0;
                                }
                                if (centerFactorX6 == null) {
                                    centerFactorX6 = 0.0;
                                }
                                if (n9 == null) {
                                    n9 = 0;
                                }
                                var topBellow: HSprite = new HSprite(Assets.common, "foundryBellowsTop", n9);
                                if (spriteParent != null) {
                                    spriteParent.addChild(topBellow);
                                }
                                var topBellowPivot: SpritePivot = topBellow.pivot;
                                topBellowPivot.centerFactorX = cast(centerFactorX6, Float);
                                topBellowPivot.centerFactorY = cast(centerFactorY6, Float);
                                topBellowPivot.usingFactor = true;
                                topBellowPivot.isUndefined = false;
                                if (defaultSmoothing != null) {
                                    topBellow.smooth = defaultSmoothing;
                                }
                                topBellow.blendMode = h2d.BlendMode.None;
                                (cast topBellow.addShader(new NormalMap(topBellow.lib.getNormalMapFromSprite(topBellow))) : NormalMap);
                                this.applyLayerConf(topBellow, "MainBackProps");
                                this.level.scroller.addChildAt(topBellow, Const.DP_ROOM_BACK_DECO);
                                if (this.level.game.user.br_getDifficulty() > 0) {
                                    var isAscending1 = false;
                                    var speedUp1 = 0.03;
                                    var speedUpDt = 0.0005;
                                    var speedDown1 = 0.008;
                                    var speedDt = 0.001;
                                    var sfxInDone = false;
                                    var sfxOutDone = false;
                                    super.createChildProcess((function(alpha: Process): Void {
                                        inline function refreshBellow():Void {
                                            var origin:h2d.col.IPoint;
                                            if (!bellow.destroyed && bellow.lib != null && bellow.groupName != null && bellow.frameData != null) {
                                                var bellowFrameData: FrameData = bellow.frameData;
                                                bellow.rawTile.setPosition(bellowFrameData.x, bellowFrameData.y);
                                                bellow.rawTile.setSize(bellowFrameData.wid, bellowFrameData.hei);
                                                var realX2: Float = bellowFrameData.realX;
                                                var realY2: Float = bellowFrameData.realY;
                                                var realWid2: Float = bellowFrameData.realWid;
                                                var realHei2: Float = bellowFrameData.realHei;
                                                origin = new h2d.col.IPoint();
                                                var rpPivot = bellow.pivot;
                                                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                                                    origin.x = -Std.int(bellow.pivot.coordX + realX2);
                                                    origin.y = -Std.int(bellow.pivot.coordY + realY2);
                                                } else {
                                                    var rpPivot2 = bellow.pivot;
                                                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                                        origin.x = -Std.int(realWid2 * bellow.pivot.centerFactorX + realX2);
                                                        origin.y = -Std.int(realHei2 * bellow.pivot.centerFactorY + realY2);
                                                    }
                                                }
                                            } else {
                                                var rawTileWidth: Float = bellow.rawTile.width;
                                                var rawTileHeight: Float = bellow.rawTile.height;
                                                origin = new h2d.col.IPoint();
                                                var rpPivot3 = bellow.pivot;
                                                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                                                    origin.x = -Std.int(bellow.pivot.coordX);
                                                    origin.y = -Std.int(bellow.pivot.coordY);
                                                } else {
                                                    var rpPivot4 = bellow.pivot;
                                                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                                        origin.x = -Std.int(rawTileWidth * bellow.pivot.centerFactorX);
                                                        origin.y = -Std.int(rawTileHeight * bellow.pivot.centerFactorY);
                                                    }
                                                }
                                            }
                                            bellow.rawTile.dx = origin.x;
                                            bellow.rawTile.dy = origin.y;
                                        }
                                        var cdFastCheck: haxe.ds.IntMap<Dynamic> = this.cd.fastCheck;
                                        if (!cdFastCheck.exists(100663296)) {
                                            var isAscending2: Bool = isAscending1;
                                            if (isAscending2) {
                                                var y8: Bool = sfxInDone;
                                                if (!y8) {
                                                    sfxInDone = true;
                                                    this.level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/forge_bellows_in.wav", hxd.res.Sound); }) : hxd.res.Sound), bellow.x, bellow.y, 0.25, null, null);
                                                }
                                                var randomFn2: HSprite = bellow;
                                                var scaleY4: Float = randomFn2.scaleY + speedUp1 * this.tmod;
                                                randomFn2.scaleY = scaleY4;
                                                var speedUp3: Float = speedUp1;
                                                if (speedUp3 < 0.0) {
                                                    sfxInDone = false;
                                                    isAscending1 = false;
                                                    speedDown1 = 0.0;
                                                }
                                                speedUp1 -= 0.0005 * this.tmod;
                                            } else {
                                                var sfxOutDone2: Bool = sfxOutDone;
                                                if (!sfxOutDone2) {
                                                    sfxOutDone = true;
                                                    this.level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/forge_bellows_out.wav", hxd.res.Sound); }) : hxd.res.Sound), bellow.x, bellow.y, 0.25, null, null);
                                                }
                                                var bellow2: HSprite = bellow;
                                                var scaleY: Float = bellow2.scaleY - speedDown1 * this.tmod;
                                                bellow2.scaleY = scaleY;
                                                var scaleY2: Float = bellow.scaleY;
                                                if (scaleY2 <= 0.2) {
                                                    sfxOutDone = false;
                                                    isAscending1 = true;
                                                    bellow.scaleY = 0.2;
                                                    speedUp1 = 0.03;
                                                    var cd3: Cooldown = this.cd;
                                                    var cd2: Cooldown = this.cd;
                                                    cd3._setF(100663296, (0.4 + Math.random() * 0.19999999999999996) * cd2.baseFps, true, null);
                                                }
                                                var levelViewport: Viewport = this.level.viewport;
                                                var value12: Float = px - levelViewport.x;
                                                var flag: Bool;
                                                var absDelta = value12 < 0.0 ? -value12 : value12;
                                                if (((levelViewport.wid >> 1) + 300 : Float) >= absDelta) {
                                                    var value13: Float = py - levelViewport.y;
                                                    flag = (value13 < 0.0 ? -value13 : value13) <= ((levelViewport.hei >> 1) + 300 : Float);
                                                } else {
                                                    flag = false;
                                                }
                                                if (flag) {
                                                    this.level.fx.forgeHoverPuff(lightHoven1.x, lightHoven1.y, 12.0, lightPart, 1);
                                                    this.level.fx.forgeHoverPuff(lightHoven2.x, lightHoven2.y, 7.199999999999999, lightPart, 2);
                                                }
                                                speedDown1 += speedDt * this.tmod;
                                            }
                                            hSprite.alpha = 1.2 - bellow.scaleY * 0.75;
                                            lightHoven1.shader.intensity = hSprite.alpha;
                                            lightHoven2.shader.intensity = hSprite.alpha;
                                            var x2: Float = bellow.x;
                                            var y2: Float = bellow.y;
                                            var scaleY3: Float = bellow.scaleY;
                                            var n: Float;
                                            refreshBellow();
                                            var y14: Float = y2 - scaleY3 * bellow.rawTile.height;
                                            topBellow.x = x2;
                                            topBellow.y = y14;
                                        }
                                    }), null, null);
                                }
                                var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{inner:16721408}];
                                var centerFactorX7: Null<Float> = 0.5;
                                var centerFactorY7: Null<Float> = cast 1;
                                var defaultSmoothing:Null<Bool> = null;
                                var spriteParent:Null<h2d.Object> = null;
                                if (centerFactorY7 == null) {
                                    centerFactorY7 = 0.0;
                                }
                                if (centerFactorX7 == null) {
                                    centerFactorX7 = 0.0;
                                }
                                var foundry: HSprite = new HSprite(Assets.common, "foundry", 0);
                                if (spriteParent != null) {
                                    spriteParent.addChild(foundry);
                                }
                                var foundryPivot: SpritePivot = foundry.pivot;
                                foundryPivot.centerFactorX = cast(centerFactorX7, Float);
                                foundryPivot.centerFactorY = cast(centerFactorY7, Float);
                                foundryPivot.usingFactor = true;
                                foundryPivot.isUndefined = false;
                                if (defaultSmoothing != null) {
                                    foundry.smooth = defaultSmoothing;
                                }
                                foundry.blendMode = h2d.BlendMode.None;
                                foundry.x = px;
                                foundry.y = py;
                                (cast foundry.addShader(new NormalMap(foundry.lib.getNormalMapFromSprite(foundry))) : NormalMap);
                                (cast foundry.addShader(new GlowKey(colorsData)) : GlowKey);
                                this.applyLayerConf(foundry, "MainBackProps");
                                this.level.scroller.addChildAt(foundry, Const.DP_ROOM_BACK_DECO);
                                var defaultSmoothing:Null<Bool> = null;
                                var spriteParent:Null<h2d.Object> = null;
                                var hSprite2: HSprite = new HSprite(Assets.common, "foundryCellsContainer", 0);
                                if (spriteParent != null) {
                                    spriteParent.addChild(hSprite2);
                                }
                                var pivot3: SpritePivot = hSprite2.pivot;
                                pivot3.centerFactorX = 0.0;
                                pivot3.centerFactorY = 0.0;
                                pivot3.usingFactor = true;
                                pivot3.isUndefined = false;
                                if (defaultSmoothing != null) {
                                    hSprite2.smooth = defaultSmoothing;
                                }
                                var cellsContainer: HSprite = hSprite2;
                                cellsContainer.blendMode = h2d.BlendMode.None;
                                cellsContainer.x = px - 108.0 - 4.0;
                                cellsContainer.y = py - 204.0;
                                (cast cellsContainer.addShader(new NormalMap(cellsContainer.lib.getNormalMapFromSprite(cellsContainer))) : NormalMap);
                                this.applyLayerConf(cellsContainer, "MainBackProps");
                                for (i in 0...4) {
                                    var n11: Null<Int> = 0;
                                    var centerFactorX8: Null<Float> = 0.5;
                                    var centerFactorY8:Null<Float> = 0.5;
                                    var defaultSmoothing:Null<Bool> = null;
                                    var spriteParent:Null<h2d.Object> = null;
                                    if (centerFactorY8 == null) {
                                        centerFactorY8 = 0.0;
                                    }
                                    if (centerFactorX8 == null) {
                                        centerFactorX8 = 0.0;
                                    }
                                    if (n11 == null) {
                                        n11 = 0;
                                    }
                                    var cell1: HSprite = new HSprite(Assets.gameElements, "cell", n11);
                                    if (spriteParent != null) {
                                        spriteParent.addChild(cell1);
                                    }
                                    var cell1Pivot: SpritePivot = cell1.pivot;
                                    cell1Pivot.centerFactorX = cast(centerFactorX8, Float);
                                    cell1Pivot.centerFactorY = cast(centerFactorY8, Float);
                                    cell1Pivot.usingFactor = true;
                                    cell1Pivot.isUndefined = false;
                                    if (defaultSmoothing != null) {
                                        cell1.smooth = defaultSmoothing;
                                    }
                                    {
                                        var y9 = 0.5 + Math.random() * 0.25;
                                        cell1.scaleX = y9;
                                        cell1.scaleY = y9;
                                    }
                                    {
                                        var cellY = cellsContainer.y + (Math.random() * (Std.random(2) * 2 - 1) + 2.0)*24.0;
                                        var iPoint4: h2d.col.IPoint;
                                        if (!cell1.destroyed && cell1.lib != null && cell1.groupName != null && cell1.frameData != null) {
                                            var cell1FrameData: FrameData = cell1.frameData;
                                            cell1.rawTile.setPosition(cell1FrameData.x, cell1FrameData.y);
                                            cell1.rawTile.setSize(cell1FrameData.wid, cell1FrameData.hei);
                                            var realX2: Float = cell1FrameData.realX;
                                            var realY2: Float = cell1FrameData.realY;
                                            var realWid2: Float = cell1FrameData.realWid;
                                            var realHei2: Float = cell1FrameData.realHei;
                                            iPoint4 = new h2d.col.IPoint();
                                            var rpPivot = cell1.pivot;
                                            if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                                                iPoint4.x = -Std.int(cell1.pivot.coordX + realX2);
                                                iPoint4.y = -Std.int(cell1.pivot.coordY + realY2);
                                            } else {
                                                var rpPivot2 = cell1.pivot;
                                                if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                                    iPoint4.x = -Std.int(realWid2 * cell1.pivot.centerFactorX + realX2);
                                                    iPoint4.y = -Std.int(realHei2 * cell1.pivot.centerFactorY + realY2);
                                                }
                                            }
                                        } else {
                                            var rawTileWidth: Float = cell1.rawTile.width;
                                            var rawTileHeight: Float = cell1.rawTile.height;
                                            iPoint4 = new h2d.col.IPoint();
                                            var rpPivot3 = cell1.pivot;
                                            if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                                                iPoint4.x = -Std.int(cell1.pivot.coordX);
                                                iPoint4.y = -Std.int(cell1.pivot.coordY);
                                            } else {
                                                var rpPivot4 = cell1.pivot;
                                                if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                                    iPoint4.x = -Std.int(rawTileWidth * cell1.pivot.centerFactorX);
                                                    iPoint4.y = -Std.int(rawTileHeight * cell1.pivot.centerFactorY);
                                                }
                                            }
                                        }
                                        cell1.rawTile.dx = iPoint4.x;
                                        cell1.rawTile.dy = iPoint4.y;
                                        cell1.y = cellY - cell1.rawTile.width * cell1.scaleX * 0.5;
                                    }
                                    var level4: pr.Level = this.level;
                                    level4.scroller.addChildAt(cell1, Const.DP_ROOM_BACK_DECO);
                                    var scale = cell1.scaleX;
                                    var startY = cell1.y;
                                    var speed = 10.0 + Math.random()*10.0;
                                    var amplitude = 0.25 + Math.random()*0.25;
                                    cells.push({ hs:cell1, scale:scale, baseY:startY, dy:(0:Float), mult:(1:Float), speedX:speed, rangeX:amplitude });
                                }
                                {
                                    var cellOffY: Float = 18.0;
                                    for (i in 0...cells.length) {
                                        var hs2: HSprite = cells[i].hs;
                                        var cellsContainerX: Float = cellsContainer.x;
                                        var x5: Float = cellsContainerX + 40.8;
                                        hs2.x = x5;
                                        var hs3: HSprite = cells[i].hs;
                                        var cellsContainerY: Float = cellsContainer.y;
                                        var value14: Float = cellsContainerY + 44.400000000000006 - cellOffY;
                                        var nextY = value14 + cellOffY*2.0*(i / cells.length) + Math.random()*3.0*(Std.random(2)*2-1);
                                        hs3.y = nextY;
                                        cells[i].baseY = cells[i].hs.y;
                                    }
                                    var l: PointLight = super.addLight(cells[0].hs.x, cells[1].hs.y, 1043692, 0.0, 2.0, null, null);
                                    this.applyLightConf(l, "FoundryCell");
                                }
                                super.createChildProcess((function(alpha: Process): Void {
                                    var n10: Int = 0;
                                    while (n10 < cells.length) {
                                        var c: { var baseY: Float; var dy: Float; var hs: HSprite; var mult: Float; var rangeX: Float; var scale: Float; var speedX: Float; } = cells[n10];
                                        n10++;
                                        var cHs: HSprite = c.hs;
                                        var effectTime = alpha.ftime;
                                        var cScale: Float = c.scale;
                                        var value15: Float = Math.sin(Std.int(effectTime) / c.speedX);
                                        var scaleX: Float = cScale + value15 * 0.1;
                                        cHs.scaleX = scaleX;
                                        cHs.scaleY = scaleX;
                                        var cHs2: HSprite = c.hs;
                                        cHs2.y = cHs2.y + c.dy * alpha.tmod;
                                        c.dy += 0.3 * alpha.tmod;
                                        var hsY: Float = c.hs.y;
                                        if (c.baseY < hsY) {
                                            c.dy = 0.0;
                                            var cHs3: HSprite = c.hs;
                                            cHs3.y = c.baseY;
                                        }
                                        var cHs4: HSprite = c.hs;
                                        var cellsContainerFtime: Float = alpha.ftime;
                                        var x2: Float = cellsContainer.x;
                                        var value16: Float = Math.cos(Std.int(cellsContainerFtime) / c.speedX);
                                        var x6: Float = x2 + (value16 * c.rangeX + 1.7) * 24.0;
                                        cHs4.x = x6;
                                    }
                                }), null, null);
                                this.level.scroller.addChildAt(cellsContainer, Const.DP_ROOM_BACK_DECO);
                                this.level.scroller.addChildAt(sprLight, Const.DP_ROOM_BACK_DECO);
                                this.level.scroller.addChildAt(super.addDecoLight((r.x + m.cx + 5) * 24, (r.y + m.cy + 8) * 24, "Foundry"), Const.DP_ROOM_MAIN_BACK);
                                this.level.scroller.addChildAt(super.addDecoLight((r.x + m.cx + 1) * 24, (r.y + m.cy + 12) * 24, "FoundryBack"), Const.DP_ROOM_MAIN_BACK);
                            }
                        }
                    }
                }
            }
        }
        {
            var n12: Int = 0;
            var markersOfType: Array<Marker> = r.getMarkersOfType("BreakableGround");
            while (n12 < markersOfType.length) {
                var m = markersOfType[n12];
                n12++;
                var level5: pr.Level = this.level;
                var levelSlib: SpriteLib = level5.slib;
                var str2: String = "override_" + "groundHole";
                var currentGroup2: LibGroup;
                if (str2 == null) {
                    currentGroup2 = levelSlib.currentGroup;
                } else {
                    var groups4: haxe.ds.StringMap<LibGroup> = levelSlib.groups;
                    currentGroup2 = groups4.get(str2);
                }
                var sprName: String = (currentGroup2 != null ? "override_" + "groundHole" : "groundHole");
                var startsWith: Bool = StringTools.startsWith(sprName, "override_");
                var chosenTile = if (startsWith) {
                    var level6: pr.Level = this.level;
                    level6.slib.getTile(sprName, 0, 0.0, 0.0,null);
                } else {
                    Assets.common.getTile(sprName, 0, 0.0, 0.0,null);
                };
                var t = chosenTile;
                t.scaleToSize(m.width * 24, m.height * 24);
                for (cx in r.x + m.cx...r.x + m.cx + m.width) {
                    var lmap2: LevelMap = this.lmap;
                    var value17 = r.y + m.cy - 1;
                    var row = value17;
                    lmap2.decoGrid[cx+value17*lmap2.wid] = lmap2.decoGrid[cx+row*lmap2.wid] | 524288;
                }
                super.addPixelTile(this.groupMainProps, t, (r.x+m.cx)*24, (r.y+m.cy)*24, 262144, null, null, null, null, null);
            }
        }
        for (m in r.getMarkersOfType("BreakableWall")) {
            var tile = Assets.common.getTile("groundHole", 0, 0.0, 1.0, null);
            tile.scaleToSize(m.height*24,m.width*24);
            var value18 = (r.x+m.cx)*24;
            var value19 = (r.y+m.cy)*24;
            var tileDx: Int = tile.dx;
            var xmin: Int = Math.floor((value18 + tileDx) / 24.0);
            var tileDy: Int = tile.dy;
            var ymin: Int = Math.floor((value19 + tileDy) / 24.0);
            var tileDx2: Int = tile.dx;
            var n13: Int = value18 + tileDx2;
            var tileWidth: Int = tile.width;
            var xmax: Int = Math.ceil((((n13 + tileWidth) / 24.0) : Float));
            var tileDy2: Int = tile.dy;
            var n14: Int = value19 + tileDy2;
            var tileHeight: Int = tile.height;
            var ymax: Int = Math.ceil((((n14 + tileHeight) / 24.0) : Float));
            for (cy in ymin...ymax) {
                for (cx in xmin - 1...(xmax + 1)) {
                    var lmap3: LevelMap = this.lmap;
                    var wid: Int = lmap3.wid;
                    var scaleY: Int = cx + cy * wid;
                    var decoGrid: Array<Int> = lmap3.decoGrid;
                    var varrmw: Int = decoGrid[scaleY];
                    decoGrid[scaleY] = varrmw | 262144;
                }
            }
            var groupMainProps: StaticGeometryGroup = this.groupMainProps;
            var value20 = Std.int(value18);
            var value21 = Std.int(value19);
            var value22 = Math.PI*0.5;
            if (tile == null) {
                tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
            } else {
                var objectFromTile: h2d.TileGroup = groupMainProps.getObjectFromTile(tile);
                if (objectFromTile != null) {
                    objectFromTile.content.addTransform(value20, value21, 1.0, 1.0, value22, objectFromTile.curColor, tile);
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
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            switch (m.customId) {
                case "armory":
                    super.addTile(this.groupBackProps, "armory_corps", mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                    super.addTile(this.groupFrontWallProps, "armory_dome", mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "bannerSpawn":
                    super.addTile(this.groupBackProps, "bannerBig", mcx, mcy, 0.5, cast 0, 0.5, cast 0, null, null, null, null, null, null);
                case "PrisonwoodenBeam", "alchemyBibli", "armor", "billot", "spawnerDecoPlatform", "spawnerJunk", "spawnerPillar":
                    super.addTile(this.groupBackProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "brasero":
                    this.addBrasero(Std.int((mcx + m.xr) * 24.0), Std.int((mcy + m.yr + 1.0) * 24.0));
                case "candle":
                    this.addCandle(Std.int((mcx + m.xr) * 24.0), Std.int((mcy + m.yr + 1.0) * 24.0));
                case "flagMetaObject":
                    var t: h2d.Tile = Assets.common.getTileRandom("flagMetaObject", 0.5, 0.0, this.rng.random, null);
                    var px: Float = (r.x + m.cx + m.width * 0.5) * 24.0;
                    var py: Int = (r.y + m.cy) * 24;
                    super.addPixelTile(this.groupBackProps, t, px, py + 72, 262144, null, null, null, null, null);
                    this.addLantern(px, py + 48);
                    var l: PointLight = super.addLight(px, py + 120, 16777215, 6.0, 0.8, 0.2, false);
                    l.depth = 0.5;
                    var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; }> = [];
                    var assetsFx: SpriteLib = Assets.fx;
                    var sbAddProps: HSpriteBatch = this.sbAddProps;
                    var centerFactorX: Null<Float> = 0.5;
                    var centerFactorY: Null<Float> = 0.0;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    if (sbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                        sbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
                    }
                    var light_: HSpriteBE = new HSpriteBE(sbAddProps, assetsFx, "treasureGodRay", 0);
                    var light_Pivot: SpritePivot = light_.pivot;
                    light_Pivot.centerFactorX = cast(centerFactorX, Float);
                    light_Pivot.centerFactorY = cast(centerFactorY, Float);
                    light_Pivot.usingFactor = true;
                    light_Pivot.isUndefined = false;
                    light_.updateTile();
                    light_.a = 0.75;
                    light_.x = px;
                    light_.y = py - 36.0;
                    this.bossFlags.push({ x: px, y: py, h: m.height * 24, rays: cast rays });
                case "lantern":
                    this.addLantern(Std.int((mcx + m.xr) * 24.0), Std.int((mcy + m.yr + 1.0) * 24.0));
                case "bibliRoof", "prionSmallWindow":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "skeletonSpawn":
                    super.addTile(this.groupBackProps, "skeletonSpawn", mcx, mcy, cast 0, 0.76, cast 0, 0.76, null, null, null, null, null, null);
                case "spawnerWindow":
                    super.addTile(this.groupBackWallProps, "spawnerWindow", mcx, mcy, 0.5, 0.5, 0.5, 0.5, null, null, null, null, null, null);
                    var window: HSpriteBE = super.addFX("spawnWindow", mcx, mcy, 0.31, 0.44);
                    super.addLight(window.x, window.y + 72.0, 1046779, 4.0, 0.8, 0.2, false);
                case "torch":
                    var n: Int = Std.int((mcx + m.xr) * 24.0);
                    this.addTorch(n, Std.int((mcy + m.yr + 1.0) * 24.0), null);
                case "towerBottomLeft":
                    super.addTile(this.groupBackWalls, "towerBottom", mcx + 2, mcy, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
                    super.addTile(this.groupFrontWalls, "towerBottom", mcx - 10, mcy + 1, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
                case "towerBottomRight":
                    super.addTile(this.groupBackWalls, "towerBottom", mcx - 3, mcy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                    super.addTile(this.groupFrontWalls, "towerBottom", mcx + 10, mcy + 2, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                case "weaponDeco":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
            }
        }
    }

    public function hasObjectNear(n: String, cx: Int, cy: Int, dist: Float): Bool {
        var a: Array<tool.CPoint> = cast this.objPoints.get(n);
        if (a == null) {
            return false;
        }
        var d: Float = dist * dist;
        for (p in a) {
            var value: Float;
            if (null != null) {
                var pCx: Float;
                pCx = p.cx;
                var pCy: Float;
                pCy = p.cy;
                var cx2: Float;
                cx2 = null.cx;
                var cy2: Float;
                cy2 = null.cy;
                value = Math.sqrt((pCx - cx2) * (pCx - cx2) + (pCy - cy2) * (pCy - cy2));
            } else {
                var pCx2: Float;
                pCx2 = p.cx;
                var pCy2: Float;
                pCy2 = p.cy;
                var cx3: Float;
                cx3 = cx;
                var cy3: Float;
                cy3 = cy;
                value = Math.sqrt((pCx2 - cx3) * (pCx2 - cx3) + (pCy2 - cy3) * (pCy2 - cy3));
            }
            if (value < d) {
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
        super.postUpdate();
        var flag: Bool;
        if (!ui.Console.ME.flags.exists("nofx")) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.06 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(109051904)) {
                flag2 = true;
            } else {
                cd2._setF(109051904, value, true, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            this.updateBiomeFx();
        }
        var vp: Viewport = this.level.viewport;
        var t: h2d.Tile;
        for (l in this.lanterns) {
            var margin: Int = 100;
            var value2: Float;
            value2 = l.a.x - vp.x;
            var flag3: Bool;
            if ((value2 < 0.0 ? -value2 : value2) <= (((vp.wid >> 1) + margin) : Float)) {
                var value3: Float;
                value3 = l.a.y - vp.y;
                flag3 = (value3 < 0.0 ? -value3 : value3) <= (((vp.hei >> 1) + margin) : Float);
            } else {
                flag3 = false;
            }
            if (flag3) {
                l.a.visible = l.b.visible = true;
                var lA: HSpriteBE;
                lA = l.a;
                lA.a = 0.25 + Math.cos(this.ftime * l.t) * 0.2;
                var lB: HSpriteBE = l.b;
                lB.a = 0.2 + l.a.a * 0.12 + Math.random() * 0.15;
            } else {
                l.a.visible = l.b.visible = false;
            }
        }
        for (l1 in this.lightFX) {
            var margin: Int = 100;
            var value4: Float;
            value4 = l1.x - vp.x;
            var visible: Bool;
            if ((value4 < 0.0 ? -value4 : value4) <= (((vp.wid >> 1) + margin) : Float)) {
                var value5: Float;
                value5 = l1.y - vp.y;
                visible = (value5 < 0.0 ? -value5 : value5) <= (((vp.hei >> 1) + margin) : Float);
            } else {
                visible = false;
            }
            l1.visible = visible;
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
            var xmid: Float;
            xmid = (e.xmin + e.xmax) * 24 * 0.5;
            var ymid: Float;
            ymid = (e.ymin + e.ymax) * 24 * 0.5;
            t = e.bmp.tile;
            var dx: Float;
            dx = (vp.x - xmid) * (1.0 - e.speedX);
            var dy: Float;
            dy = (vp.y - ymid) * (1.0 - e.speedY);
            var offX: Float = (e.moveX != null ? cast(e.moveX, Float) * this.ftime * e.speedX : 0.0);
            t.setPosition(-Std.int(((e.xmax : Int) - (e.xmin : Int)) * 0.5 * 24.0) + (e.wid >> 1) - Math.round(dx) - Math.round(offX), -Std.int(((e.ymax : Int) - (e.ymin : Int)) * 0.5 * 24.0) + (e.hei >> 1) - Math.round(dy));
        }
        for (f in this.bossFlags) {
            this.level.fx.bossFlagDust(f.x, f.y, f.h, 16762368);
            for (r in (cast f.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; }>)) {
                var value6: Float;
                value6 = Math.cos(r.t + this.ftime / 60.0 * r.speed);
                var alpha: Float = (value6 + 1.0) * 0.5;
                r.be.a = alpha * 0.1;
            }
        }
    }

    public function canStampOn(df: Int): Bool {
        return df & 8 != 0 && df & 16 == 0 && df & 262144 == 0 && df & 8388608 == 0;
    }

    public function addWallStamp(cx: Int, cy: Int, size: Int, id: String): Bool {
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var n: Int;
                n = cx + i;
                var df: Int;
                if (n >= 0 && n < lmap2.wid && cy + j >= 0 && cy + j < lmap2.hei) {
                    df = lmap2.decoGrid[n + (cy + j) * lmap2.wid];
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
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var wid: Int;
                wid = lmap3.wid;
                var n2: Int;
                n2 = cx + i + (cy + j) * lmap3.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap3.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid[n2];
                decoGrid[n2] = varrmw | 8388608;
            }
        }
        return true;
    }

    public override function addJunk(z: DecoZone): Void {
        var d: Float = this.lmap.biome.floorJunkDensity;
        if (d > 0.0 && z.hasGround && z.flags & 2097152 == 0) {
            this._addFloorJunk(z, d);
        }
        var d2: Float = this.lmap.biome.wallJunkDensity;
        if (d2 > 0.0 && z.flags & 8 != 0) {
            this._addWallJunk(z, d2);
        }
    }

    public function _addFloorJunk(z: DecoZone, density: Float): Void {
        var inside: Bool = z.flags & 8 != 0;
        var deck: RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }>;
        switch (this.junkMode) {
            case JunkMode.OnlyInside:
                deck = inside ? this.floorJunkDeck : null;
            case JunkMode.InsideOutside:
                deck = inside ? this.floorJunkDeck : this.outsideJunkDeck;
            case JunkMode.SameInsideOutside:
                deck = this.floorJunkDeck;
            default:
                deck = null;
        }
        if (deck == null) {
            return;
        }
        if (deck == this.floorJunkDeck && this.floorWallJunkDeck.size > 0 && z.gFlags & 8 != 0 && z.flags & 16 == 0 && z.flags & 262144 == 0) {
            deck = this.floorWallJunkDeck;
        }
        if (deck.size == 0) {
            return;
        }
        var remainingWid: Int = (z.xmax - z.xmin) * 24;
        var tile: h2d.Tile;
        var entries: Array<{ var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }; var px: Int; }> = ([] : Array<{ var entry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }; var px: Int; }>);
        var px: Int = z.xmin * 24;
        while (remainingWid > 0) {
            tile = (cast deck.peek() : { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }).tile;
            if (remainingWid < tile.width) {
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
        var py: Int = z.ymax * 24;
        var ranges: Array<{ var xmax: Int; var xmin: Int; }> = ([] : Array<{ var xmax: Int; var xmin: Int; }>);
        for (e in entries) {
            tile = super.addPixelTile(this.floorJunkTileGroup, e.entry.tile, e.px, py, this.junkDecoFlags, 524288, null, (function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, fx: Float, fy: Float, gx: Float, gy: Float): Void {
                ranges.push({ xmax: xmax, xmin: xmin });
                this.onAddFloorJunk(e.entry, e.px, py, xmin, xmax, ymin, ymax);
            }), null, null);
        }
        for (r in ranges) {
            var rXmax: Int = r.xmax;
            for (cx in r.xmin...rXmax) {
                var lmap: LevelMap = this.lmap;
                var wid2: Int = lmap.wid;
                var idx: Int = cx + (z.ymax - 1) * lmap.wid;
                var wid3: Int = lmap.wid;
                lmap.decoGrid[idx] = lmap.decoGrid[cx + (z.ymax - 1) * lmap.wid] | 524288;
            }
        }
    }

    public function _addWallJunk(z: DecoZone, density: Float, nrelax: Int = 6): Void {
        var deck: RandDeck<{ var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }> = this.wallJunkDeck;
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
            var e: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; } = deck.pop();
            var area: Int = e.tile.width * e.tile.height;
            tiles.push(e);
            remainingArea -= area;
        }
        if (tiles.length == 0) {
            return;
        }
        var bounds: h2d.col.Bounds = this.tmpBounds;
        var xMin: Float = z.xmin * 24;
        var yMin: Float = z.ymin * 24;
        bounds.xMin = xMin;
        bounds.yMin = yMin;
        bounds.xMax = xMin + cwid * 24;
        bounds.yMax = yMin + chei * 24;
        var points: Array<h2d.col.Point> = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, bounds.xMin + 6.0, bounds.yMin + 6.0, bounds.xMax - 6.0, bounds.yMax - 6.0, tiles.length);
        try {
            if (points.length > 1) {
                var diag: h2d.col.Voronoi.Diagram = this.voronoi.compute(points, bounds);
                if (points.length < nrelax) {
                    nrelax = points.length;
                }
                for (k in 0...nrelax) {
                    diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                }
                var centroids: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
                for (c in (cast diag.cells : Array<h2d.col.Voronoi.Cell>)) {
                    centroids.push(tool.VoronoiExt.cellCentroid(c));
                }
                points = centroids;
            }
            var setFlags: Int = 262144;
            var abortFlags: Int = 3063890;
            var reqFlags: Int = 8;
            for (i in 0...points.length) {
                var p: h2d.col.Point = points[i];
                var e: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; } = tiles[i];
                var t: h2d.Tile = super.addPixelTile(this.groupBackWallProps, e.tile, p.x, p.y, setFlags, abortFlags, reqFlags, (function(n: Int, __a1: Int, __a2: Int, __a3: Int, __a4: Float, __a5: Float, __a6: Float, __a7: Float): Void {
                    this.onAddWallJunk(e, p.x, p.y, n, __a1, __a2, __a3);
                    if (e.once) {
                        deck.remove(e);
                    }
                }), null, null);
                }
        } catch (error:Dynamic) {
        }
    }

    public function onAddFloorJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
    }

    public function onAddWallJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
    }
}
