// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import shader.Foggy;
import shader.ReflectIgnored;

class PurpleGarden extends BiomeDisp {
    public var sbGodRays: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, (cast Data.level.byId.get("PurpleGarden") : Rows.LevelRow2).parallax);
        this.floorStampOffset = 5;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchDoubleBlue";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.fxTorchEmitterColor = 9239547;
    }

    public override function initGroups(): Void {
        super.initGroups();
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbGodRays = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbGodRays.blendMode = h2d.BlendMode.Add;
        (cast this.sbGodRays.addShader(new ReflectIgnored()) : ReflectIgnored);
        this.sbGodRays.alpha = 0.5;
        this.level.scroller.addChildAt(this.sbGodRays, Const.DP_ROOM_BACK_FX);
    }

    public function towerPartRand(n: Int, ratio: Float, lastFrame: Int): Int {
        var value: Float = n * ratio;
        var nAug: Int = n + Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var i: Int = ((Std.int(seed) & 1073741823) : Int) % nAug;
        if (i == lastFrame && i != 0) {
            i++;
        }
        return (i >= n ? 0 : i);
    }

    public function placeTower(x: Float, y: Float, hei: Float, px: Float, py: Float, group: ParallaxGroup): Void {
        var remainingHei: Float = hei;
        var lastFrameUsed = 0;
        while (remainingHei > 0.0) {
            var levelSlib: SpriteLib = this.level.slib;
            var towerPartRand: ((Int) -> Int) = (n) -> this.towerPartRand(n, 0.5, lastFrameUsed);
            var firstFrame = 0;
            if (firstFrame < 0 || !levelSlib.groups.exists("bgFrontTowerMiddle") || (levelSlib.groups.get("bgFrontTowerMiddle") : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + "bgFrontTowerMiddle";
            }
            var frame = (towerPartRand == null ? Std.random : towerPartRand)((levelSlib.groups.get("bgFrontTowerMiddle") : LibGroup).frames.length);
            lastFrameUsed = frame;
            var t: h2d.Tile = this.level.slib.getTile("bgFrontTowerMiddle", lastFrameUsed, px, py, null);
            y -= t.height;
            group.parallaxAdd(x, y, t);
            remainingHei -= t.height;
        }
    }

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
        this.renderBgGrids();
    }

    public function renderBgGrids(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rpFrame = 0;
        if (rpFrame < 0 || !levelSlib.groups.exists("bgGrille") || (levelSlib.groups.get("bgGrille") : LibGroup).frames.length <= rpFrame) {
            return;
        }
        var grids: Array<Grid> = ([] : Array<Grid>);
        var addToGrids: ((Int, Int) -> Void) = function(cx: Int, cy: Int) {
        for (i in 0...grids.length) {
            var lastGrid: Grid = grids[grids.length - (i + 1)];
            if (lastGrid.yPos == cy && lastGrid.rightPos == cx - 1) {
                lastGrid.rightPos = cx;
                return;
            }
        }
        var newGrid: Grid = new Grid(cx, cy);
        grids.push(newGrid);
    };

        for (room in (cast this.lmap.rooms : Array<Room>)) {
            if (room.rGroup == 116 && room.name != "towerBase" && room.name != "towerTop" && room.name != "towerTopLore") {
                continue;
            }
            for (y in 0...room.hei) {
                for (x in 0...room.wid) {
                    var cx = room.x + x;
                    var cy = room.y + y;
                    var flagsToTest: Int = (room.name == "start" ? 2568 : 2570);
                    var expectedResult: Int = 512;
                    var lmap3: LevelMap = this.lmap;
                    if ((cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0) & flagsToTest == expectedResult) {
                            addToGrids(cx, cy);
                    }
                }
            }
        }
        var i: Int = 0;
        var minHoleLength: Int = 3;
        var maxHoleLength: Int = 6;
        while (i < grids.length) {
            var curGrid: Grid = grids[i];
            var rng2: Rand = this.rng;
            var seed: Float = rng2.seed * 16807.0;
            seed %= 2147483647.0;
            rng2.seed = seed;
            var seed2: Float = ((Std.int(seed) & 1073741823) : Int) % 100;
            var seed3: Float = 90.0 / curGrid.get_length();
            if (seed2 < seed3) {
                i++;
            } else {
                var rng3: Rand = this.rng;
                var length: Int = curGrid.get_length();
                var prevMaxHoleLength: Int = maxHoleLength - 1;
                seed2 = rng3.seed * 16807.0;
                seed2 %= 2147483647.0;
                rng3.seed = seed2;
                var holeLength: Int = (Std.int(seed2) & 1073741823) % (length < prevMaxHoleLength ? length : prevMaxHoleLength) + minHoleLength;
                if (curGrid.get_length() < holeLength) {
                    holeLength = curGrid.get_length();
                }
                var rng4: Rand = this.rng;
                var value = curGrid.get_length() + 1 - holeLength;
                seed3 = rng4.seed * 16807.0;
                seed3 %= 2147483647.0;
                rng4.seed = seed3;
                var holePos = (Std.int(seed3) & 1073741823) % value;
                grids.remove(curGrid);
                var hasAddedGrid: Bool = false;
                if (holePos > 0) {
                    var leftGrid: Grid = new Grid(curGrid.leftPos, curGrid.yPos, holePos + 1);
                    grids.insert(i, leftGrid);
                    i++;
                }
                if (holePos + holeLength < curGrid.get_length()) {
                    var rightGrid: Grid = new Grid(curGrid.leftPos + holePos + holeLength, curGrid.yPos, curGrid.get_length() - (holePos + holeLength));
                    grids.insert(i, rightGrid);
                    i++;
                }
            }
        }
        for (grid in grids) {
            var t: h2d.Tile = null;
            {
            var lmap4: LevelMap = this.lmap;
            var prevLeftPos: Int = grid.leftPos - 1;
            var gridYPos: Int = grid.yPos;
            var hasColl: Bool = lmap4.hasColl(prevLeftPos, gridYPos);
            if (hasColl) {
                t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
            } else {
                var lmap2: LevelMap = this.lmap;
                var holePos = grid.leftPos - 1;
                var nextYPos: Int = grid.yPos + 1;
                var hasColl2: Bool = lmap2.hasColl(holePos, nextYPos);
                if (!hasColl2) {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                } else {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                }
            }
            this.groupBackProps.add(grid.leftPos * 24, (grid.yPos + 1) * 24, t);
            }
            for (x in grid.leftPos + 1...grid.rightPos) {
                t = this.level.slib.getTileRandom("bgGrille", 0.0, 1.0, this.rng.random, null);
                this.groupBackProps.add(x * 24, (grid.yPos + 1) * 24, t);
            }
            t = null;
            var lmap5: LevelMap = this.lmap;
            var nextRightPos: Int = grid.rightPos + 1;
            var gridYPos2: Int = grid.yPos;
            var hasColl3: Bool = lmap5.hasColl(nextRightPos, gridYPos2);
            if (hasColl3) {
                t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
            } else {
                var lmap6: LevelMap = this.lmap;
                var nextRightPos: Int = grid.rightPos + 1;
                var nextYPos: Int = grid.yPos + 1;
                var hasColl4: Bool = lmap6.hasColl(nextRightPos, nextYPos);
                if (!hasColl4) {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                } else {
                    t = this.level.slib.getTile("bgGrille", 0, 0.0, 1.0, null);
                }
            }
            this.groupBackProps.add(grid.rightPos * 24, (grid.yPos + 1) * 24, t);
        }
    }

    public override function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name == "PGarden_fogtest") {
            var tex: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
            tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
            var smokeShader: Foggy = new Foggy(tex);
            (cast pg.addShader(smokeShader) : Foggy);
            if (this.lmap.biome.smokeShader != null) {
                var sdat: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; };
                sdat = this.lmap.biome.smokeShader;
                if (sdat.mode != null) {
                    smokeShader.mode = cast(sdat.mode, Int);
                }
                if (sdat.alpha != null) {
                    smokeShader.alpha = cast(sdat.alpha, Float);
                }
                if (sdat.contrib != null) {
                    smokeShader.contrib = cast(sdat.contrib, Float);
                }
                if (sdat.power != null) {
                    smokeShader.power = cast(sdat.power, Float);
                }
                if (sdat.scale != null) {
                    smokeShader.scale = cast(sdat.scale, Float);
                }
                if (sdat.speed != null) {
                    smokeShader.speed = cast(sdat.speed, Float);
                }
            }
        }
        var value: Float = 1e+20;
        var value2: Float = 1e+20;
        var value3: Float = -1e+20;
        var value4: Float = -1e+20;
        var flag: Bool = true;
        for (room in this.lmap.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "CustomSpot" && marker.customId == "groundLevel") {
                    var n: Int;
                    n = room.x + marker.cx;
                    var n2: Int;
                    n2 = room.y + marker.cy;
                    if (flag || n < value) {
                        value = n;
                    }
                    if (flag || n2 < value2) {
                        value2 = n2;
                    }
                    if (flag || value3 < n + marker.width) {
                        value3 = n + marker.width;
                    }
                    if (flag || value4 < n2 + marker.height) {
                        value4 = n2 + marker.height;
                    }
                    flag = false;
                }
            }
        }
        var groundLevel: Int = Std.int((this.lmap.hei - value2) * 24.0);
        var groundLevelWhenParallaxAreCorrect: Int = 768;
        var correctionY: Int = groundLevelWhenParallaxAreCorrect - groundLevel;
        if (p != null) {
            p.y += correctionY;
        }
        if (pg != null) {
            pg.y += correctionY;
        }
    }

    public override function parallaxHFill(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        var newOnAdd: ((Float, Float, Int) -> Void) = onAdd;
        if (inf.name == "PGarden_FrontTower") {
            newOnAdd = (function(x: Float, y: Float, i: Int): Void {
                if (onAdd != null) {
                    onAdd(x, y, i);
                }
                var bounds: h2d.col.Bounds = p.bounds;
                var hei: Float = bounds.yMax - bounds.yMin - y;
                this.placeTower(x, y, hei, inf.pivotX, inf.pivotY, p);
            });
        }
        super.parallaxHFill(p, cast tiles, inf, rng, newOnAdd, y, null);
    }

    public function addColumns(r: Room): Void {
        var abortFlags: Int = 262144;
        for (pf in this.lmap.getRoomPlatforms(r.id, true)) {
            if (pf.wid < 5) {
                continue;
            }
            var xmin: Int;
            xmin = -1;
            var xmax: Int;
            xmax = -1;
            var height: Int;
            height = -1;
            var left: Int;
            left = pf.left;
            var right: Int;
            right = pf.left + pf.wid - 1;
            var nextRight: Int;
            nextRight = right + 1;
            for (x in left...nextRight) {
                var curHeight: Int;
                curHeight = 0;
                var shouldBreak: Bool;
                shouldBreak = false;
                while (true) {
                    var flag: Bool;
                    if (r.y < pf.walkY - curHeight) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var diff: Int;
                        diff = pf.walkY - curHeight;
                        var flag2: Bool;
                        if (x >= 0 && x < lmap3.wid && diff >= 0 && diff < lmap3.hei) {
                            if (lmap3.hasCollEq(x, diff, 225, 1)) {
                                var flag3: Bool;
                                if (x >= 0 && x < lmap3.wid && diff >= 0 && diff < lmap3.hei) {
                                    if (lmap3.collisions[x + diff * lmap3.wid] & 8 != 0) {
                                        if (lmap3.hasColl(x, diff + 1)) {
                                            flag3 = x >= 0 && x < lmap3.wid && diff - 1 >= 0 && diff - 1 < lmap3.hei && lmap3.collisions[x + (diff - 1) * lmap3.wid] & 512 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                                flag2 = !flag3;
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
                    if (!flag) {
                        break;
                    }
                    curHeight++;
                }
                if (shouldBreak) {
                    break;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var pfCollY: Int;
                pfCollY = pf.collY;
                var flag4: Bool;
                if (x >= 0 && x < lmap4.wid && pfCollY >= 0 && pfCollY < lmap4.hei) {
                    if (lmap4.hasCollEq(x, pfCollY, 225, 1)) {
                        var flag5: Bool;
                        if (x >= 0 && x < lmap4.wid && pfCollY >= 0 && pfCollY < lmap4.hei) {
                            if (lmap4.collisions[x + pfCollY * lmap4.wid] & 8 != 0) {
                                if (lmap4.hasColl(x, pfCollY + 1)) {
                                    flag5 = x >= 0 && x < lmap4.wid && pfCollY - 1 >= 0 && pfCollY - 1 < lmap4.hei && lmap4.collisions[x + (pfCollY - 1) * lmap4.wid] & 512 != 0;
                                } else {
                                    flag5 = true;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                        flag4 = !flag5;
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = false;
                }
                var flag6: Bool;
                if (flag4 && (xmin == -1 || curHeight == height)) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var diff: Int;
                    diff = pf.walkY - curHeight;
                    if (x >= 0 && x < lmap2.wid && diff >= 0 && diff < lmap2.hei) {
                        if (lmap2.hasCollEq(x, diff, 225, 1)) {
                            var flag7: Bool;
                            if (x >= 0 && x < lmap2.wid && diff >= 0 && diff < lmap2.hei) {
                                if (lmap2.collisions[x + diff * lmap2.wid] & 8 != 0) {
                                    if (lmap2.hasColl(x, diff + 1)) {
                                        flag7 = x >= 0 && x < lmap2.wid && diff - 1 >= 0 && diff - 1 < lmap2.hei && lmap2.collisions[x + (diff - 1) * lmap2.wid] & 512 != 0;
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                            flag6 = !flag7;
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    if (xmin == -1) {
                        xmin = x;
                        height = curHeight;
                    }
                    xmax = x;
                } else {
                    if (xmin != -1) {
                        if (xmax - xmin > 6) {
                            this.addColumnsInArea(xmin, xmax, pf.walkY - height + 1, pf.walkY);
                        }
                        xmin = -1;
                        height = -1;
                    }
                }
            }
        }
    }

    public function addColumnsInArea(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var setFlags: Int = 262144;
        var abortFlags: Int = 0;
        var requiredFlags: Int = 0;
        var group: StaticGeometryGroup = this.groupBackWallProps;
        var width: Int = xmax - xmin + 1;
        var margin: Int = 2;
        var padding: Int = 4;
        this.fillHorizontalCentered(width, margin, padding, xmin, ymax, 0.5, 1.0, 0.9, ["columnTileBase"], setFlags, abortFlags, requiredFlags, group, (function(str: String, pixelPosX: Int, pixelPosY: Int, __a3: Int, heightBase: Int): Void {
            var tileTop: h2d.Tile = group.getTile("columnTileTop", 0, 0.5, 1.0, TileFlipMode.None, Main.ME != null && Main.ME.options.noBlood == false);
            var curPixY: Int = pixelPosY - heightBase;
            var nTry: Int = 0;
            while ((curPixY - tileTop.height) > ymin * 24 && nTry < 100) {
                var group2: StaticGeometryGroup = group;
                var this2: PurpleGarden = this;
                var rng: Rand = this2.rng;
                var tile: h2d.Tile = group2.getTileRandom("columnTile", 0.5, 1.0, this2.rng.random, TileFlipMode.None, Main.ME != null && Main.ME.options.noBlood == false);
                nTry++;
                var tileHeight: Int;
                tileHeight = tile.height;
                var diff: Int;
                diff = curPixY - tileTop.height;
                if (diff - ymin * 24 >= tileHeight) {
                    var this3: PurpleGarden = this;
                    this3.addPixelTile(group, tile, (pixelPosX), (curPixY), setFlags, abortFlags, null, null, null, null);
                    curPixY -= tile.height;
                }
            }
            if (nTry >= 100) {
                tool.log.LogUtils.logWarning("Number of tries over 100 in column placement for seed " + this.level.map.seed, cast { fileName: "src/level/disp/PurpleGarden.hx", lineNumber: 309, className: "level.disp.PurpleGarden", methodName: "addColumnsInArea" });
            }
            var this4: PurpleGarden = this;
            this4.addPixelTile(group, tileTop, pixelPosX, curPixY, setFlags, (abortFlags), null, null, null, null);
        }));
    }

    public function addAlcoves(z: DecoZone): Void {
        if (z.xmax - z.xmin < 4 || z.ymax - z.ymin < 5) {
            return;
        }
        var abortFlags: Int = 262144;
        var requiredFlags: Int = 8;
        var flag: Bool;
        if (this.isAboveGround(z) && !this.level.isSubLevel) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            flag = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 <= 0.66;
        } else {
            flag = true;
        }
        if (flag) {
            var setFlags: Int = 786432;
            var assetList: Array<String> = ["alcove"];
            if (z.flags & 2097152 == 0) {
                assetList.push("cheminee");
            }
            this.fillHorizontalCenteredZone(z, 1, 3, z.ymax - 1, 0.0, 1.0, 0.7, assetList, setFlags, abortFlags, requiredFlags, this.groupBackWallProps, null);
        } else {
            this.fillHorizontalCenteredZone(z, 1, 3, z.ymax - 1, 0.0, 1.0, 0.7, ["arche_open"], 786448, abortFlags, requiredFlags, this.groupBackWallProps, null);
        }
    }

    public function addSmallWindows(z: DecoZone, tileNames: Array<String>): Void {
        if (z.xmax - z.xmin < 4 || z.ymax - z.ymin < 6) {
            return;
        }
        var setFlags: Int = 262160;
        var abortFlags: Int = 262160;
        var requiredFlags: Int = 8;
        var marginY: Int = 3;
        var paddingY: Int = 4;
        var marginX: Int = 1;
        var paddingX: Int = 0;
        var toFillY: Int = z.ymax - z.ymin - marginY;
        var curY: Int = z.ymax - 1;
        while (marginY < toFillY) {
            var maxHei: Int = this.fillHorizontalCenteredZone(z, marginX, paddingX, curY, 0.0, 1.0, 1.0, tileNames, setFlags, abortFlags, requiredFlags, this.groupBackWalls, function(tileName: String, pixelPosX: Int, pixelPosY: Int, wid: Int, hei: Int) {
        var levelSlib2: SpriteLib;
        var arg0SbGodRays2: HSpriteBatch;
        var n: Null<Int>;
        var centerFactorX: Null<Float>;
        var centerFactorY: Null<Float>;
        var hSpriteBE: HSpriteBE;
        var pivot: SpritePivot;
        this.addDecoLight(pixelPosX + wid * 0.5, pixelPosY - hei / 4.0, "PurpleGardenWindow");
        if (tileName != "window_A" && tileName != "window_A_G") {
            if (tileName == "windowC") {
                levelSlib2 = this.level.slib;
                arg0SbGodRays2 = this.sbGodRays;
                n = 0;
                centerFactorX = cast 1;
                centerFactorY = cast 0;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                if (arg0SbGodRays2.tile.isDisposed() && levelSlib2.pages.length == 1) {
                    arg0SbGodRays2.tile.setTexture(levelSlib2.pages[0].innerTex);
                }
                hSpriteBE = new HSpriteBE(arg0SbGodRays2, levelSlib2, "castleWindowGlow_b", n);
                pivot = hSpriteBE.pivot;
                pivot.centerFactorX = cast(centerFactorX, Float);
                pivot.centerFactorY = cast(centerFactorY, Float);
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                hSpriteBE.updateTile();
                hSpriteBE.x = pixelPosX + wid - 14;
                hSpriteBE.y = pixelPosY - hei + 18;
            }
        } else {
            var levelSlib: SpriteLib = this.level.slib;
            var arg0SbGodRays: HSpriteBatch = this.sbGodRays;
            var n2: Null<Int> = 0;
            var centerFactorX2: Null<Float> = cast 1;
            var centerFactorY2: Null<Float> = cast 0;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            if (arg0SbGodRays.tile.isDisposed() && levelSlib.pages.length == 1) {
                arg0SbGodRays.tile.setTexture(levelSlib.pages[0].innerTex);
            }
            var godRay: HSpriteBE = new HSpriteBE(arg0SbGodRays, levelSlib, "castleWindowGlow", n2);
            var godRayPivot: SpritePivot = godRay.pivot;
            godRayPivot.centerFactorX = cast(centerFactorX2, Float);
            godRayPivot.centerFactorY = cast(centerFactorY2, Float);
            godRayPivot.usingFactor = true;
            godRayPivot.isUndefined = false;
            godRay.updateTile();
            godRay.x = pixelPosX + wid;
            godRay.y = pixelPosY - hei + 33;
        }
    });
            toFillY -= maxHei + paddingY;
            curY -= maxHei + paddingY;
        }
    }

    public function fillHorizontalCenteredZone(z: DecoZone, marginX: Int, paddingX: Int, curY: Int, pivotX: Float, pivotY: Float, placeChance: Float, tileNames: Array<String>, setFlags: Int, abortFlags: Int, requiredFlags: Int, group: StaticGeometryGroup, onAdd: ((String, Int, Int, Int, Int) -> Void)): Int {
        return this.fillHorizontalCentered(z.xmax - z.xmin, marginX, paddingX, z.xmin, curY, pivotX, pivotY, placeChance, tileNames, setFlags, abortFlags, requiredFlags, group, onAdd);
    }

    public function fillHorizontalCentered(widthToFill: Int, marginX: Int, paddingX: Int, initX: Int, curY: Int, pivotX: Float, pivotY: Float, placeChance: Float, tileNames: Array<String>, setFlags: Int, abortFlags: Int, requiredFlags: Int, group: StaticGeometryGroup, onAdd: ((String, Int, Int, Int, Int) -> Void)): Int {
        var toFillX: Int = widthToFill - marginX;
        var curX: Int = initX + marginX;
        var maxHei: Int = 0;
        var objectsToPlace: Array<{ var name: String; var tile: h2d.Tile; var x: Int; }> = ([] : Array<{ var name: String; var tile: h2d.Tile; var x: Int; }>);
        while (marginX < toFillX) {
            var tileName: String = this.rng.arrayPick(cast tileNames);
            var tile: h2d.Tile = group.getTileRandom(tileName, pivotX, pivotY, this.rng.random, TileFlipMode.None, Main.ME != null && Main.ME.options.noBlood == false);
            if (tile == null) {
                break;
            }
            var wid: Int = Std.int(tile.width * 0.041666666666666664);
            var hei: Int = Std.int(tile.height * 0.041666666666666664);
            if (maxHei < hei) {
                maxHei = hei;
            }
            if (toFillX - wid < marginX) {
                break;
            }
            objectsToPlace.push({ x: curX, tile: tile, name: tileName });
            toFillX -= wid;
            curX += wid;
            if (marginX < toFillX - paddingX) {
                toFillX -= paddingX;
                curX += paddingX;
            } else {
                break;
            }
        }
        var centerOffset: Int = Std.int(toFillX / 2);
        for (object in objectsToPlace) {
            var pixelPosX: Int;
            pixelPosX = (object.x + centerOffset) * 24;
            var pixelPosY: Int;
            pixelPosY = (curY + 1) * 24;
            var rng: Rand;
            rng = this.rng;
            var seed: Float;
            seed = rng.seed;
            var seed3: Float;
            seed3 = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed3;
            if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < placeChance) {
                var success: Bool;
                success = super.addPixelTile(group, object.tile, pixelPosX, pixelPosY, setFlags, abortFlags, requiredFlags, null, null, null) != null;
                if (success && onAdd != null) {
                    onAdd(object.name, pixelPosX, pixelPosY, object.tile.width, object.tile.height);
                }
            }
        }
        return maxHei;
    }

    public function isAboveGround(z: DecoZone): Bool {
        var value: Float = 1e+20;
        var value2: Float = 1e+20;
        var value3: Float = -1e+20;
        var value4: Float = -1e+20;
        var flag: Bool = true;
        for (room in this.lmap.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "CustomSpot" && marker.customId == "groundLevel") {
                    var n: Int;
                    n = room.x + marker.cx;
                    var n2: Int;
                    n2 = room.y + marker.cy;
                    if (flag || n < value) {
                        value = n;
                    }
                    if (flag || n2 < value2) {
                        value2 = n2;
                    }
                    if (flag || value3 < n + marker.width) {
                        value3 = n + marker.width;
                    }
                    if (flag || value4 < n2 + marker.height) {
                        value4 = n2 + marker.height;
                    }
                    flag = false;
                }
            }
        }
        return z.ymax <= value4;
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.flags & 16 == 0 && z.flags & 8 != 0) {
            if (z.hasGround) {
                this.addAlcoves(z);
            }
            if (this.isAboveGround(z) && !this.level.isSubLevel) {
                this.addSmallWindows(z, ["meurtriere", "window_A", "window_A_G", "window_B", "window_B_G", "windowC"]);
            } else {
                this.addSmallWindows(z, ["window_B", "window_B_G", "vitrail"]);
            }
        }
    }

    public function shouldSkipLightPoint(px: Int, py: Int, maxDist: Int): Bool {
        for (p in this.lightPoints) {
            var pCx: Float;
            pCx = p.cx;
            var pCy: Float;
            pCy = p.cy;
            if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < maxDist * maxDist) {
                return true;
            }
        }
        return false;
    }

    public function addLights(r: Room): Void {
        if (r.rTemplate == "PGTowerTopLore") {
            this.addCarriageDoorLights(r);
        }
        var n: Int = r.y + r.hei;
        for (cy in r.y...n) {
            var n2: Int;
            n2 = r.x + r.wid;
            for (cx in r.x...n2) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var decoFlags: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                if (decoFlags & 512 != 0 && decoFlags & 2 == 0) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var hasCollBit: Bool = (cx >= 0 && cx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei ? lmap3.collisions[cx + (cy - 1) * lmap3.wid] & 1 != 0 : true);
                    var hasColl: Bool;
                    if (!hasCollBit) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        hasColl = lmap4.hasColl(cx - 1, cy);
                    } else {
                        hasColl = true;
                    }
                    var hasColl2: Bool;
                    if (!hasColl) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        hasColl2 = lmap5.hasColl(cx + 1, cy);
                    } else {
                        hasColl2 = true;
                    }
                    var hasColl3: Bool;
                    if (!hasColl2) {
                        var lmap6: LevelMap;
                        lmap6 = this.lmap;
                        var leftCx: Int;
                        leftCx = cx - 1;
                        hasColl3 = lmap6.hasColl(leftCx, cy + 1);
                        hasColl3 = !hasColl3;
                    } else {
                        hasColl3 = true;
                    }
                    if (hasColl3) {
                        continue;
                    }
                    var px: Int;
                    px = cx * 24 + 6;
                    var py: Int;
                    py = (cy + 1) * 24;
                    hasColl3 = this.shouldSkipLightPoint(px, py, 240);
                    if (hasColl3) {
                        continue;
                    }
                    var rng2: Rand;
                    rng2 = this.rng;
                    var seed: Float;
                    seed = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = seed;
                    if (!(((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.2)) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var seed2: Float;
                        seed2 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = seed2;
                        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
                            py -= 72;
                            hasColl3 = this.lmap.hasZoneDecoFlag(DecoFlag.Water, cx - 1, cy - 3, 3, 2);
                            if (!hasColl3) {
                                var lmap7: LevelMap;
                                lmap7 = this.lmap;
                                var bgWall: DecoFlag;
                                bgWall = DecoFlag.BgWall;
                                hasColl3 = true;
                                if (lmap7.hasZoneDecoFlag(bgWall, cx - 1, cy - 3, 3, 2, true) && !this.lmap.hasZoneDecoFlag(DecoFlag.BgWallHole, cx - 1, cy - 3, 3, 2)) {
                                    super.addTorch(px, py, null);
                                }
                            }
                        } else {
                            var rng4: Rand;
                            rng4 = this.rng;
                            var seed3: Float;
                            seed3 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = seed3;
                            if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.33) {
                                py -= 72;
                                if (this.lmap.hasZoneDecoFlag(DecoFlag.BgWall, cx - 1, cy - 3, 3, 2, true) && !this.lmap.hasZoneDecoFlag(DecoFlag.BgWallHole, cx - 1, cy - 3, 3, 2)) {
                                    super.addLantern(px, py);
                                }
                            } else {
                                var rng5: Rand;
                                rng5 = this.rng;
                                var seed4: Float;
                                seed4 = (rng5.seed * 16807.0) % 2147483647.0;
                                rng5.seed = seed4;
                                if (((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
                                    var lmap8: LevelMap;
                                    lmap8 = this.lmap;
                                    if (!(lmap8.hasColl(cx, cy - 4))) {
                                        super.addCauldronBrasero(px, py, "fireCauldronPurple");
                                    }
                                } else {
                                    if (decoFlags & 2097152 == 0) {
                                        super.addCandle(px, py);
                                        this.lightPoints.push(new tool.CPoint(px, py));
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function addCarriageDoorLights(r: Room): Void {
        var markers: Array<Marker> = r.getMarkersOfType("LoreDeco");
        var carriageMarker: Marker = null;
        for (marker in markers) {
            if (marker.customId == "rondoCarriage") {
                carriageMarker = marker;
                break;
            }
        }
        if (carriageMarker == null) {
            return;
        }
        var markerPosX: Int = (r.x + carriageMarker.cx) * 24;
        var markerPosY: Int = (r.y + carriageMarker.cy + 1) * 24;
        super.addCauldronBrasero(markerPosX - 24, markerPosY, "fireCauldronPurple");
        super.addCauldronBrasero(markerPosX - 120, markerPosY, "fireCauldronPurple");
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        this.addLights(r);
        if (this.level.map.infos.group != 1) {
            this.addColumns(r);
        }
    }

    public override function clear(): Void {
        super.clear();
        var sbGodRaysChildren: Array<h2d.Object> = cast this.sbGodRays.children;
        var length: Int = sbGodRaysChildren.length;
        for (i in 0...length) {
            var e: h2d.Object;
            e = sbGodRaysChildren[i];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbGodRays: HSpriteBatch = this.sbGodRays;
        if (sbGodRays != null && sbGodRays.parent != null) {
            sbGodRays.parent.removeChild(sbGodRays);
        }
    }

    public override function onAddWallJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (deckEntry.name == "wallJunk/vitrail") {
            super.addDecoLight(px, py + 36.0, "PurpleGardenVitrail");
            super.addDecoLight(px + 24.0, py + 120.0, "PurpleGardenVitrail");
            super.addDecoLight(px - 24.0, py + 120.0, "PurpleGardenVitrail");
        } else {
            if (deckEntry.name == "wallJunk/rosace") {
                super.addDecoLight(px, (ymin + ymax) * 24 / 2.0, "PurpleGardenRosace");
            }
        }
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

    public function hasNormalTransitions(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var decoGrid: Int = (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx - 1 + cy * lmap2.wid] : 0);
        var flag: Bool;
        if (decoGrid & 16 == 0) {
            var lmap3: LevelMap = this.lmap;
            var leftCx: Int = cx - 1;
            var decoGrid2: Int = (leftCx >= 0 && leftCx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei ? lmap3.decoGrid[leftCx + (cy - 1) * lmap3.wid] : 0);
            flag = decoGrid2 & 16 != 0;
        } else {
            flag = true;
        }
        var flag2: Bool;
        if (!flag) {
            var lmap4: LevelMap = this.lmap;
            var decoGrid3: Int = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
            flag2 = decoGrid3 & 16 != 0;
        } else {
            flag2 = true;
        }
        var decoGrid4: Int;
        if (!flag2) {
            var lmap5: LevelMap = this.lmap;
            if (cx >= 0 && cx < lmap5.wid && cy - 1 >= 0 && cy - 1 < lmap5.hei) {
                decoGrid4 = lmap5.decoGrid[cx + (cy - 1) * lmap5.wid];
            } else {
                decoGrid4 = 0;
            }
        } else {
            return true;
        }
        return decoGrid4 & 16 != 0;
    }

    public override function renderWallTransitions(): Void {
        super.renderWallTransitions();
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
                if (!this.isOnlyCollision(cx, cy) && !this.hasNormalTransitions(cx, cy)) {
                    sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                    sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                    sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                    sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                    var t: h2d.Tile = null;
                    var a: Float = 0.0;
                    switch (sample) {
                        case 1:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtTopLeft", 0.5, 0.5, this.rng.random, null);
                        case 2:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtTopRight", 0.5, 0.5, this.rng.random, null);
                        case 3:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampDown", 0.5, 0.5, this.rng.random, null);
                        case 4:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtDownLeft", 0.5, 0.5, this.rng.random, null);
                        case 5:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampSideRight", 0.5, 0.5, this.rng.random, null);
                        case 7:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntTopLeft", 0.5, 0.5, this.rng.random, null);
                        case 8:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerExtDownRight", 0.5, 0.5, this.rng.random, null);
                        case 10:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampSideLeft", 0.5, 0.5, this.rng.random, null);
                        case 11:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntTopRight", 0.5, 0.5, this.rng.random, null);
                        case 12:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampTop", 0.5, 0.5, this.rng.random, null);
                        case 13:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntDownLeft", 0.5, 0.5, this.rng.random, null);
                        case 14:
                            t = this.level.slib.getTileRandom("rockStamp/rockStampCornerIntDownRight", 0.5, 0.5, this.rng.random, null);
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
    }

    public override function renderCustomDeco(r: Room): Void {
        super.renderCustomDeco(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            var t: h2d.Tile;
            var centerX: Float;
            var centerY: Float;
            switch (mCustomId) {
                case "arche":
                    super.addTile(this.groupBackWalls, m.customId, mcx, mcy, cast 0, cast 0, cast 0, cast 0, 16, null, null, null, null, null);
                case "rosace":
                    t = this.groupBackWalls.getTile(m.customId, 0, 0.5, cast 0, null);
                    centerX = mcx * 24 + t.width / 2.0;
                    centerY = mcy * 24 + t.height / 2.0;
                    super.addPixelTile(this.groupBackWalls, t, centerX, mcy * 24, 16, null, null, null, null, null);
                    super.addDecoLight(centerX, centerY, "PurpleGardenRosace");
                default:
                    continue;
            }
        }
    }
}

class Grid {
    public var leftPos: Int;
    public var rightPos: Int;
    public var yPos: Int;

    public function new(cx: Int, cy: Int, length: Int = 1) {
        this.leftPos = cx;
        this.rightPos = cx + length - 1;
        this.yPos = cy;
    }

    public function get_length(): Int {
        return this.rightPos + 1 - this.leftPos;
    }
}
