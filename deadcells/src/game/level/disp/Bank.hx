// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.SpriteLib;

class Bank extends BiomeDisp {
    public var darkSprites: Array<h2d.Graphics>;
    public var candleLights: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap) {
        this.darkSprites = ([] : Array<h2d.Graphics>);
        super(p, map, (cast Data.level.byId.get("Bank") : Rows.LevelRow2).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxGoldGorger);
        this.floorStampOffset = 5;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchPurple";
        this.fxCauldron = "fxTorchPurple";
        this.fxBrasero = "fxTorchYellow";
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.candleLights = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.candleLights.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.candleLights, Const.DP_ROOM_BACK_FX);
        }
    }

    public override function render(): Void {
        Boot.tryRender();
        this.lmap.initDecoFlags();
        Boot.tryRender();
        super.render();
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        this.addStoneStamps();
        this.renderWindows();
    }

    public function addStoneStamps(): Void {
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.5;
        var flags: Int = 16777216;
        for (y in 0...(this.lmap.hei >> 1)) {
            for (x in 0...(this.lmap.wid >> 1)) {
                var cx: Int;
                cx = x << 1;
                var cy: Int;
                cy = y << 1;
                var v: Float;
                v = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap: LevelMap = this.lmap;
                var flag: Bool;
                if (lmap.hasCollEq(cx, cy, 225, 1)) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    flag = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    flag = false;
                }
                var hasCollEq: Bool;
                if (flag) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var x1: Int;
                    x1 = cx + 1;
                    hasCollEq = lmap4.hasCollEq(x1, cy, 225, 1);
                } else {
                    hasCollEq = false;
                }
                var flag2: Bool;
                if (hasCollEq) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var x1b: Int;
                    x1b = cx + 1;
                    flag2 = !(x1b >= 0 && x1b < lmap5.wid && cy >= 0 && cy < lmap5.hei && lmap5.collisions[x1b + cy * lmap5.wid] & 64 != 0);
                } else {
                    flag2 = false;
                }
                var hasCollEq2: Bool;
                if (flag2) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var y1: Int;
                    y1 = cy + 1;
                    hasCollEq2 = lmap6.hasCollEq(cx, y1, 225, 1);
                } else {
                    hasCollEq2 = false;
                }
                var flag3: Bool;
                if (hasCollEq2) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var y1b: Int;
                    y1b = cy + 1;
                    flag3 = !(cx >= 0 && cx < lmap7.wid && y1b >= 0 && y1b < lmap7.hei && lmap7.collisions[cx + y1b * lmap7.wid] & 64 != 0);
                } else {
                    flag3 = false;
                }
                var hasCollEq3: Bool;
                if (flag3) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var x1c: Int;
                    x1c = cx + 1;
                    var y1c: Int;
                    y1c = cy + 1;
                    hasCollEq3 = lmap8.hasCollEq(x1c, y1c, 225, 1);
                } else {
                    hasCollEq3 = false;
                }
                var flag4: Bool;
                if (hasCollEq3) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var x1d: Int;
                    x1d = cx + 1;
                    var y1d: Int;
                    y1d = cy + 1;
                    flag4 = !(x1d >= 0 && x1d < lmap9.wid && y1d >= 0 && y1d < lmap9.hei && lmap9.collisions[x1d + y1d * lmap9.wid] & 64 != 0);
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var p: Float;
                    p = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5;
                    if (threshold < p) {
                        var t: h2d.Tile;
                        t = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                        var rng: Rand;
                        rng = this.rng;
                        var seed: Float;
                        seed = (rng.seed * 16807.0) % 2147483647.0;
                        rng.seed = seed;
                        if (((Std.int(seed) & 1073741823) : Int) % 2 == 0) {
                            t.flipX();
                            t.dx = -Std.int(0.0 * t.width);
                            t.dy = -Std.int(0.0 * t.height);
                        }
                        super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                    }
                }
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        if (r.flags.toInt() & 512 != 0) {
            var posX: Int = (r.x + 1) * 24;
            var posY: Int = (r.y + 1) * 24;
            var wid: Int = (r.wid - 1) * 24;
            var hei: Int = (r.hei - 1) * 24;
            var ds: h2d.Graphics = new h2d.Graphics(null);
            ds.blendMode = h2d.BlendMode.Alpha;
            ds.beginFill(1114154, 0.4);
            ds.drawRect(posX, posY, wid, hei);
            ds.endFill();
            this.level.scroller.addChildAt(ds, Const.DP_ROOM_BACK);
            this.darkSprites.push(ds);
        }
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "entryDoor") {
                super.addTile(this.groupBackWallProps2, "exitDoorBank", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "clientsCorpes") {
                super.addTile(this.groupBackProps, "clientsCorpes", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "fenceEnd") {
                super.addTile(this.groupFrontWallProps, "fenceEnd", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "fenceTile") {
                super.addTile(this.groupFrontWallProps, "fenceTile", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counter") {
                super.addTile(this.groupFrontWallProps, "counter", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counterBack") {
                super.addTile(this.groupBackProps, "counterBack", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counterBack") {
                super.addTile(this.groupBackProps, "counterBack", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "counterCeiling") {
                super.addTile(this.groupFrontWallProps, "counterCeiling", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "exitBankSign") {
                super.addTile(this.groupBackWallProps2, "exitBankSign", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, true);
            }
            if (m.customId == "parkourBankSign") {
                super.addTile(this.groupBackWallProps2, "parkourBankSign", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, true);
            }
            if (m.customId == "guillainBag0") {
                super.addTile(this.groupFrontWalls, "guillainBag0", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainBag1") {
                super.addTile(this.groupFrontWalls, "guillainBag1", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainBag2") {
                super.addTile(this.groupFrontWalls, "guillainBag2", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainChest0") {
                super.addTile(this.groupFrontWalls, "guillainChest0", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainChest1") {
                super.addTile(this.groupFrontWalls, "guillainChest1", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "guillainChest2") {
                super.addTile(this.groupFrontWalls, "guillainChest2", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "bankChandelier") {
                super.addTile(this.groupFrontWallProps, "bankChandelier", r.x + m.cx, r.y + m.cy, cast 0, cast 0, cast 0, null, null, null, null, null, null, null);
                var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
                if (fxLevelCandle != null) {
                    var candleLights: HSpriteBatch;
                    candleLights = this.candleLights;
                    var isDisposed: Bool;
                    isDisposed = candleLights.tile.isDisposed();
                    if (isDisposed && fxLevelCandle.pages.length == 1) {
                        candleLights.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(candleLights, fxLevelCandle, "fxCandleChandelierBank", 0);
                    var fxPivot: SpritePivot;
                    fxPivot = fx.pivot;
                    fxPivot.centerFactorX = 0.0;
                    fxPivot.centerFactorY = 0.0;
                    fxPivot.usingFactor = true;
                    fxPivot.isUndefined = false;
                    fx.updateTile();
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    fx._animManager.play("fxCandleChandelierBank", 99999, null);
                    fx.x = (r.x + m.cx) * 24 - 1;
                    fx.y = (r.y + m.cy) * 24;
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    var anim: AnimManager = fx._animManager;
                    var speed: Float = 0.25 + (Std.random(20) - 10) / 300.0;
                    if (!anim.destroyed && anim.stack.length > 0) {
                        anim.stack[anim.stack.length - 1].speed = speed;
                    }
                    fx.setFrame(Std.random(fx.group.frames.length));
                    super.addDecoLight((r.x + m.cx) * 24 + 1.5, (r.y + m.cy) * 24 - 24, "BankChandelier");
                }
            }
            if (m.customId == "darkRoomGradient") {
                var n: Null<Int> = 0;
                var centerFactorX: Null<Float> = cast 0;
                var centerFactorY: Null<Float> = cast 0;
                var rtSpriteSmooth: Null<Bool> = null;
                var rtSpriteParent: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                var grad: HSprite = new HSprite(this.level.slib, "bankRampParkourroom", n);
                if (rtSpriteParent != null) {
                    rtSpriteParent.addChild(grad);
                }
                var gradPivot: SpritePivot = grad.pivot;
                gradPivot.centerFactorX = cast(centerFactorX, Float);
                gradPivot.centerFactorY = cast(centerFactorY, Float);
                gradPivot.usingFactor = true;
                gradPivot.isUndefined = false;
                if (rtSpriteSmooth != null) {
                    grad.smooth = rtSpriteSmooth;
                }
                grad.x = (r.x + m.cx) * 24 - 2;
                grad.y = (r.y + m.cy) * 24;
                grad.scaleX = 2.0;
                grad.scaleY = 2.5;
                grad.alpha = 0.4;
                this.level.scroller.addChildAt(grad, Const.DP_ROOM_BACK);
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.hasGround && z.flags & 16 == 0 && z.flags & 8 != 0 && z.flags & 64 == 0 && z.ymax - z.ymin >= 5 && z.xmax - z.xmin >= 5) {
            this.addAlcoves(z, 5);
        }
        if (!z.hasGround && z.xmax - z.xmin < z.ymax - z.ymin && z.ymax - z.ymin > 2 && z.xmax - z.xmin >= 2) {
            var flag: Bool;
            if (z.hasCeiling && z.flags & 262144 == 0 && z.flags & 2 == 0 && z.flags & 256 == 0) {
                var rooms: Array<Room>;
                rooms = ([] : Array<Room>);
                for (room in z.rooms) {
                    if (room.flags.toInt() & 512 != 0) {
                        rooms.push(room);
                    }
                }
                flag = rooms.length == 0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                if (z.flags & 16 == 0) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var seed: Float;
                    seed = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = seed;
                    flag2 = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.75;
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                var n: Int = z.xmax - z.xmin - 1;
                if (n == 0) {
                    n = 1;
                }
                var dx: Float = (z.xmax - z.xmin) * 24 / (n + 1);
                var dy: Float = (z.ymax - z.ymin) * 24 / (n + 1);
                var heights: Array<Int> = [];
                for (i in 0...n) {
                    var rng3: Rand = this.rng;
                    var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    heights.push(Std.int((i + 1) * dy + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 24.0));
                }
                Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                for (i in 0...n) {
                    var px: Int = Std.int(z.xmin * 24 + dx * (i + 1));
                    this.addSuspendedChest(z, px, z.ymin * 24, cast(heights.pop(), Int));
                }
            }
        }
    }

    public function addSuspendedChest(z: DecoZone, px: Int, py: Int, phei: Int): Void {
        var ymax: Int = py + phei;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var posX: Float = px + (-12.0 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
        (new en.deco.SuspendedChest(this.level, posX, ymax, "chainTile", "chainBot", false)).init();
        var lmap: LevelMap = this.lmap;
        var noDeco: DecoFlag = DecoFlag.NoDeco;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var diff: Int = z.xmax - z.xmin;
        var diff2: Int = z.ymax - z.ymin;
        for (i in 0...diff2) {
            for (i2 in 0...diff) {
                var idx: Int;
                idx = zXmin + i2 + (zYmin + i) * lmap.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var n4: Int;
                n4 = 1 << Type.enumIndex(noDeco);
                var varrmw: Int;
                varrmw = decoGrid[idx];
                decoGrid[idx] = varrmw | n4;
            }
        }
    }

    public function addAlcoves(zone: DecoZone, _size: Int): Void {
        if (zone.xmax - zone.xmin < 6) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcoveInside", 0.0, 1.0, this.rng.random, null);
        var floorY: Int = zone.ymax * 24;
        var lightY: Int = floorY - 72;
        var posX: Int = zone.xmin;
        var tWidth: Int = _size;
        var tHeight: Int = _size;
        var outside: Bool = false;
        while (zone.xmax >= posX + tWidth) {
            var px: Int = posX * 24;
            if (this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX - 1, zone.ymin, tWidth + 2, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.Collision, posX - 1, zone.ymin, tWidth + 2, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.Door, posX - 1, zone.ymin, tWidth + 2, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.Water, posX - 1, zone.ymin, tWidth + 2, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.NoDeco, posX - 1, zone.ymin, tWidth + 2, tHeight)) {
                posX += tWidth;
                continue;
            }
                if (!this.lmap.hasZoneDecoFlag(DecoFlag.BgWall, posX - 1, zone.ymin, tWidth + 2, tHeight, true)) {
                    outside = true;
                }
                var t: h2d.Tile = null;
                var roll: Float = this.rng.random(10007);
                roll /= 10007.0;
                if (roll < 0.8 && !outside) {
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var rngRandom: ((Int) -> Int);
                    rngRandom = this.rng.random;
                    var zero: Int = 0;
                    if (zero < 0 || !levelSlib.groups.exists("alcoveInside") || (levelSlib.groups.get("alcoveInside") : LibGroup).frames.length <= zero) {
                        throw "Unknown group " + "alcoveInside";
                    }
                                        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("alcoveInside") : LibGroup).frames.length);
                    t = this.level.slib.getTile("alcoveInside", frame, 0.0, 1.0, null);
                } else {
                    var roll2: Float;
                    roll2 = this.rng.random(10007);
                    roll2 /= 10007.0;
                    if (roll2 < 0.5 && outside) {
                        var levelSlib2: SpriteLib;
                        levelSlib2 = this.level.slib;
                        var rngRandom2: ((Int) -> Int);
                        rngRandom2 = this.rng.random;
                        var zero: Int = 0;
                        if (zero < 0 || !levelSlib2.groups.exists("alcove") || (levelSlib2.groups.get("alcove") : LibGroup).frames.length <= zero) {
                            throw "Unknown group " + "alcove";
                        }
                                            var frame: Int = (rngRandom2 == null ? Std.random : rngRandom2)((levelSlib2.groups.get("alcove") : LibGroup).frames.length);
                        t = this.level.slib.getTile("alcove", frame, 0.0, 1.0, null);
                    }
                }
                if (t != null) {
                    this.groupBackWallProps.add(posX * 24, floorY, t);
                    var lmap: LevelMap;
                    lmap = this.lmap;
                    var wallUsed: DecoFlag;
                    wallUsed = DecoFlag.WallUsed;
                    var zoneYmin: Int;
                    zoneYmin = zone.ymin;
                    for (i in 0...tHeight) {
                        for (i2 in 0...tWidth) {
                            var idx: Int;
                            idx = posX + i2 + (zoneYmin + i) * lmap.wid;
                            var decoGrid: Array<Int>;
                            decoGrid = lmap.decoGrid;
                            var n2: Int;
                            n2 = 1 << Type.enumIndex(wallUsed);
                            var varrmw: Int;
                            varrmw = decoGrid[idx];
                            decoGrid[idx] = varrmw | n2;
                        }
                    }
                }
                outside = false;
                posX += tWidth;
        }
    }

    public override function renderStructures(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("columnTile") && (levelSlib.groups.get("columnTile") : LibGroup).frames.length > 0) {
            for (r in this.level.map.rooms) {
                for (m in r.getMarkersOfType("UnderStructure")) {
                    var rng: Rand;
                    rng = this.rng;
                    var n: Int;
                    n = m.width - 4;
                    var seed: Float;
                    seed = rng.seed;
                    var seed3: Float;
                    seed3 = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed3;
                    var cx: Int;
                    cx = r.x + m.cx + ((Std.int(seed3) & 1073741823) : Int) % ((n + 1) : Int);
                    var cy: Int;
                    cy = r.y + m.cy - 1;
                    var hei: Int;
                    hei = 1;
                    while (true) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var n2: Int;
                        n2 = cy + hei;
                        var flag: Bool;
                        if (cx >= 0 && cx < lmap3.wid && cy + hei >= 0 && cy + hei < lmap3.hei) {
                            flag = lmap3.collisions[cx + n2 * lmap3.wid] & 1 != 0;
                        } else {
                            flag = true;
                        }
                        var flag2: Bool;
                        if (flag) {
                            var lmap2: LevelMap;
                            lmap2 = this.lmap;
                            var rightCx: Int;
                            rightCx = cx + 1;
                            flag2 = rightCx < 0 || rightCx >= lmap2.wid || cy + hei < 0 || cy + hei >= lmap2.hei || lmap2.collisions[rightCx + (cy + hei) * lmap2.wid] & 1 != 0;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var n4: Int;
                            n4 = cx + 2;
                            flag3 = n4 < 0 || n4 >= lmap4.wid || cy + hei < 0 || cy + hei >= lmap4.hei || lmap4.collisions[n4 + (cy + hei) * lmap4.wid] & 1 != 0;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var n5: Int;
                            n5 = cx + 3;
                            flag4 = n5 < 0 || n5 >= lmap5.wid || cy + hei < 0 || cy + hei >= lmap5.hei || lmap5.collisions[n5 + (cy + hei) * lmap5.wid] & 1 != 0;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            break;
                        }
                        hei++;
                    }
                    var remainingHei: Int;
                    remainingHei = hei;
                    var levelSlib2: SpriteLib;
                    levelSlib2 = this.level.slib;
                    var t: h2d.Tile;
                    var th: Int;
                    if (0 >= 0 && levelSlib2.groups.exists("columnTileTop") && (levelSlib2.groups.get("columnTileTop") : LibGroup).frames.length > 0) {
                        t = this.level.slib.getTileRandom("column/columnTileTop", 0.0, 0.0, this.rng.random, null);
                        th = Std.int(t.height / 24.0);
                        if (hei >= th) {
                            this.groupBackWallProps2.add(cx * 24, cy * 24, t);
                            cy += th;
                            remainingHei = hei - th;
                        }
                    }
                    while (remainingHei > 1) {
                        t = this.level.slib.getTileRandom("column/columnTile", 0.0, 0.0, this.rng.random, null);
                        th = Std.int(t.height / 24.0);
                        if (th < remainingHei) {
                            this.groupBackWallProps2.add(cx * 24, cy * 24, t);
                            cy += th;
                            remainingHei -= th;
                        }
                    }
                    while (remainingHei > 0) {
                        t = this.level.slib.getTileRandom("column/columnTileBase", 0.0, 0.0, this.rng.random, null);
                        th = Std.int(t.height / 24.0);
                        if (remainingHei < th) {
                            break;
                        }
                        this.groupBackWallProps2.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                }
            }
        }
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
        super.renderLadders();
        super.renderWallStamps();
        var size: Int = 4;
        var lmapHei2: Int = this.lmap.hei;
        for (cy in 0...lmapHei2) {
            var lmapWid2: Int;
            lmapWid2 = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                if (cy % size == 0 && cx % size == 0) {
                    this.tryAddWallPattern(cx, cy, size, "backWall/backWallPatern");
                }
            }
        }
        this.renderTorches();
    }

    public function renderTorches(): Void {
        var ncolSelector: Selector = new Selector(8, 13418650, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect in rects) {
            if (rect.wid >= 3 && rect.hei >= 3) {
                rectangles.push(rect);
            }
        }
        rects = rectangles;
        for (r in rects) {
            if (Math.random() < 0.5) {
                super.addTorch((r.x + r.wid * 0.5) * 24.0, (r.y + r.hei - 2) * 24, null);
            }
        }
    }

    public override function getStampWallThreshold(): Float {
        return 1.0;
    }

    public function canStampOnAlt(df: Int, canBePlaced: Bool = false): Bool {
        return (df & 8 != 0 || canBePlaced && df & 64 != 0) && df & 16 == 0 && df & 8388608 == 0;
    }

    public override function addWallStamp(cx: Int, cy: Int, size: Int, id: String): Bool {
        var canBePlaced: Bool = false;
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap2: LevelMap = this.lmap;
                var xx: Int = cx + i;
                var yy: Int = cy + j;
                var df: Int = (xx >= 0 && xx < lmap2.wid && yy >= 0 && yy < lmap2.hei ? lmap2.decoGrid[xx + yy * lmap2.wid] : 0);
                canBePlaced = (!canBePlaced ? this.canStampOnAlt(df) : canBePlaced);
                var canStampOnAlt: Bool = this.canStampOnAlt(df, canBePlaced);
                if (!canStampOnAlt) {
                    return false;
                }
            }
        }
        super.addTile(this.groupBackWalls, id, cx, cy, null, null, null, null, null, null, null, null, null, null);
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap3: LevelMap = this.lmap;
                var idx: Int = cx + i + (cy + j) * lmap3.wid;
                var decoGrid: Array<Int> = lmap3.decoGrid;
                var varrmw: Int = decoGrid[idx];
                decoGrid[idx] = varrmw | 8388608;
            }
        }
        return true;
    }

    public override function addCeilingStamps(name: String, scale: Null<Float> = 0.15, ratio: Null<Float>): Void {
        super.addCeilingStamps(name, scale, cast 1);
    }

    public override function addCeilingStampTile(cx: Int, cy: Int, t: h2d.Tile): Void {
        this.groupFrontWalls.add(cx * 24, cy * 24, t);
    }

    public function canAddWallPatternOn(df: Int): Bool {
        if (df & 16 == 0 && df & 8 != 0) {
            return true;
        }
        return df & 8388608 != 0 && df & 8 != 0;
    }

    public function tryAddWallPattern(cx: Int, cy: Int, size: Int, id: String): Bool {
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var r: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        for (i in 0...size) {
            for (j in 0...size) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var n: Int;
                n = cx + j;
                var df: Int = (n >= 0 && n < lmap.wid && cy + i >= 0 && cy + i < lmap.hei ? lmap.decoGrid[n + (cy + i) * lmap.wid] : 0);
                if (this.canAddWallPatternOn(df)) {
                    super.addTile(this.groupBackWalls, id + "" + i + j + r, cx + j, cy + i, null, null, null, null, null, null, null, null, null, null);
                }
            }
        }
        return true;
    }

    public function renderWindows(): Void {
        var size: Int = 4;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                if (cy % size == 0 && cx % size == 0) {
                    var flag: Bool;
                    if (this.canPlaceWindowAt(cx, cy, size)) {
                        var rng: Rand;
                        rng = this.rng;
                        var seed: Float;
                        seed = (rng.seed * 16807.0) % 2147483647.0;
                        rng.seed = seed;
                        flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.4;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var newWindow: String;
                        newWindow = "";
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var n: Int;
                        n = cy + size - 1;
                        var decoGrid: Int = (cx >= 0 && cx < lmap4.wid && cy + size - 1 >= 0 && cy + size - 1 < lmap4.hei ? lmap4.decoGrid[cx + n * lmap4.wid] : 0);
                        var flag2: Bool;
                        if (decoGrid & 64 != 0) {
                            var lmap2: LevelMap;
                            lmap2 = this.lmap;
                            var n2: Int;
                            n2 = cx + size - 1;
                            var n3: Int;
                            n3 = cy + size - 1;
                            var decoGrid2: Int = (n2 >= 0 && n2 < lmap2.wid && cy + size - 1 >= 0 && cy + size - 1 < lmap2.hei ? lmap2.decoGrid[n2 + n3 * lmap2.wid] : 0);
                            flag2 = decoGrid2 & 64 != 0;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            newWindow = "windows/windowArcSmall";
                        } else {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var decoGrid3: Int = (cx >= 0 && cx < lmap5.wid && cy + size >= 0 && cy + size < lmap5.hei ? lmap5.decoGrid[cx + (cy + size) * lmap5.wid] : 0);
                            var flag3: Bool;
                            if (decoGrid3 & 64 != 0) {
                                var lmap3: LevelMap;
                                lmap3 = this.lmap;
                                var n4: Int;
                                n4 = cx + size - 1;
                                var decoGrid4: Int = (n4 >= 0 && n4 < lmap3.wid && cy + size >= 0 && cy + size < lmap3.hei ? lmap3.decoGrid[n4 + (cy + size) * lmap3.wid] : 0);
                                flag3 = decoGrid4 & 64 != 0;
                            } else {
                                flag3 = false;
                            }
                            newWindow = (flag3 ? "windows/windowArc" : "windows/windowSquare");
                        }
                        super.addTileAtFrame(this.groupBackWalls, newWindow, cx, cy, 0, 0.0, 0.0, 0.0, 0.0, 786448, 262144, null, null, null, null);
                    }
                }
            }
        }
    }

    public function canPlaceWindowAt(cx: Int, cy: Int, size: Int): Bool {
        var lmap: LevelMap;
        var n: Int;
        var df: Int;
        var xOffset: Int;
        var yOffset: Int;
        var r: Room = this.level.map.getRoomAt(cx, cy);
        if (r != null && (r.flags.toInt() & 512 != 0 || r.hasParents("NoScrollsParent", true))) {
            return false;
        }
        for (i in 0...size) {
            for (j in 0...size) {
                lmap = this.lmap;
                n = cx + j;
                df = (n >= 0 && n < lmap.wid && cy + i >= 0 && cy + i < lmap.hei ? lmap.decoGrid[n + (cy + i) * lmap.wid] : 0);
                if (df & 16 != 0 || df & 64 != 0 && i != size - 1 || df & 262144 != 0 || df & 2 != 0 || df & 1024 != 0 && df & 2048 == 0 || df & 2097152 != 0 || df & 16384 != 0 || df & 131072 != 0 || df & 4194304 != 0 && df & 65536 != 0 || df & 8 == 0 && i != size - 1) {
                    return false;
                }
                xOffset = 0;
                yOffset = 0;
                if (i == 0) {
                    yOffset--;
                }
                if (i == size - 1) {
                    yOffset++;
                }
                if (!this.checkWindowBorder(cx + j, cy + i + yOffset)) {
                    return false;
                }
                if (j == 0) {
                    xOffset--;
                }
                if (j == size - 1) {
                    xOffset++;
                }
                if (!this.checkWindowBorder(cx + j + xOffset, cy + i)) {
                    return false;
                }
                if (xOffset != 0 && yOffset != 0 && !this.checkWindowBorder(cx + j + xOffset, cy + i + yOffset)) {
                    return false;
                }
            }
        }
        return true;
    }

    public function checkWindowBorder(cx: Int, cy: Int): Bool {
        var lmap: LevelMap = this.lmap;
        var df = cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0;
        if (df & 8 == 0 && df & 64 == 0 || df & 16 != 0 || df & 1024 != 0 || df & 131072 != 0 || df & 4096 != 0) {
            return false;
        }
        return true;
    }

    public function isOnlyCollision(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var decoGrid: Int = (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx - 1 + cy * lmap2.wid] : 0);
        var flag: Bool;
        if (decoGrid & 64 == 0) {
            var lmap3: LevelMap = this.lmap;
            var decoGrid2: Int = (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx - 1 + cy * lmap3.wid] : 0);
            flag = decoGrid2 & 8 != 0;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (flag) {
            var lmap5: LevelMap = this.lmap;
            var leftCx: Int = cx - 1;
            var decoGrid3: Int = (leftCx >= 0 && leftCx < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei ? lmap5.decoGrid[leftCx + (cy - 1) * lmap5.wid] : 0);
            if (decoGrid3 & 64 == 0) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var leftCx: Int;
                leftCx = cx - 1;
                var decoGrid4: Int = (leftCx >= 0 && leftCx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei ? lmap4.decoGrid[leftCx + (cy - 1) * lmap4.wid] : 0);
                flag2 = decoGrid4 & 8 != 0;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var lmap6: LevelMap = this.lmap;
            var decoGrid5: Int = (cx >= 0 && cx < lmap6.wid && cy - 1 >= 0 && cy - 1 < lmap6.hei ? lmap6.decoGrid[cx + (cy - 1) * lmap6.wid] : 0);
            if (decoGrid5 & 64 == 0) {
                var lmap7: LevelMap;
                lmap7 = this.lmap;
                var decoGrid6: Int = (cx >= 0 && cx < lmap7.wid && cy - 1 >= 0 && cy - 1 < lmap7.hei ? lmap7.decoGrid[cx + (cy - 1) * lmap7.wid] : 0);
                flag3 = decoGrid6 & 8 != 0;
            } else {
                flag3 = true;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3) {
            var lmap8: LevelMap = this.lmap;
            var decoGrid7: Int = (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei ? lmap8.decoGrid[cx + cy * lmap8.wid] : 0);
            if (decoGrid7 & 64 == 0) {
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var decoGrid8: Int = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0);
                flag4 = decoGrid8 & 8 != 0;
            } else {
                flag4 = true;
            }
        } else {
            flag4 = false;
        }
        if (flag4) {
            return true;
        }
        return false;
    }

    public override function renderWallTransitions(): Void {
        var n: Int = this.lmap.wid * this.lmap.hei;
        var hg2: Array<Bool> = [];
        if (n > 0) {
            hg2[n - 1] = cast(null, Bool);
        }
        var hg: Array<Bool> = hg2;
        for (y in 0...this.lmap.hei) {
            for (x in 0...this.lmap.wid) {
                var lmap: LevelMap = this.lmap;
                hg[(x + y * this.lmap.wid)] = ((x >= 0 && x < lmap.wid && y >= 0 && y < lmap.hei ? lmap.decoGrid[x + y * lmap.wid] : 0)) & 8 == 0;
            }
        }
        var isHole: ((Int, Int, Array<Bool>) -> Bool) = function(cx: Int, cy: Int, holeGrid: Array<Bool>): Bool {
        if (cx < 0 || cx >= this.lmap.wid || cy < 0 || cy >= this.lmap.hei) {
            return false;
        }
        var arg0Lmap: LevelMap = this.lmap;
        if (((cx >= 0 && cx < arg0Lmap.wid && cy >= 0 && cy < arg0Lmap.hei ? arg0Lmap.decoGrid[cx + cy * arg0Lmap.wid] : 0)) & 64 != 0) {
            return true;
        }
        return holeGrid[cx + cy * this.lmap.wid];
    };
        for (cy in 0...this.lmap.hei) {
            for (cx in 0...this.lmap.wid) {
                var sample: Int = 0;
                if (this.isOnlyCollision(cx, cy)) {
                    continue;
                }
                sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                var t: h2d.Tile = null;
                var a: Float = 0.0;
                switch (sample) {
                    case 1:
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerLeftTop", 0.5, 0.5, this.rng.random, null);
                    case 3:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideTop", 0.5, 0.5, this.rng.random, null);
                    case 4:
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerRightTop", 0.5, 0.5, this.rng.random, null);
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerLeftDown", 0.5, 0.5, this.rng.random, null);
                    case 5:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideLeft", 0.5, 0.5, this.rng.random, null);
                    case 7:
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeLeftTop", 0.5, 0.5, this.rng.random, null);
                    case 8:
                        t = this.level.slib.getTileRandom("backWall/rockStampCornerRightDown", 0.5, 0.5, this.rng.random, null);
                    case 10:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideRight", 0.5, 0.5, this.rng.random, null);
                    case 11:
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeRightTop", 0.5, 0.5, this.rng.random, null);
                    case 12:
                        t = this.level.slib.getTileRandom("backWall/rockStampSideDown", 0.5, 0.5, this.rng.random, null);
                    case 14:
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeRightDown", 0.5, 0.5, this.rng.random, null);
                        t = this.level.slib.getTileRandom("backWall/rockStampEdgeRightDown", 0.5, 0.5, this.rng.random, null);
                    default:
                        continue;
                }
                var group: StaticGeometryGroup = this.groupBackWallProps;
                var px: Int = cx * 24;
                var py: Int = cy * 24;
                if (t == null) {
                    tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                } else {
                    var objectFromTile: h2d.TileGroup = group.getObjectFromTile(t);
                    if (objectFromTile != null) {
                        objectFromTile.content.addTransform(px, py, 1.0, 1.0, a, objectFromTile.curColor, t);
                    }
                }
            }
        }
    }

    public override function clear(): Void {
        super.clear();
        if (this.candleLights != null) {
            var candleLightsChildren: Array<h2d.Object> = cast this.candleLights.children;
            var length: Int = candleLightsChildren.length;
            for (i in 0...length) {
                var e: h2d.Object;
                e = candleLightsChildren[i];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var candleLights: HSpriteBatch = this.candleLights;
        if (candleLights != null && candleLights.parent != null) {
            candleLights.parent.removeChild(candleLights);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
        Assets.disposeAtlas(DynamicLoadAtlas.FxGoldGorger);
    }
}
