// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Process;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.Scatterer;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_18936;
import level.BiomeDisp;
class TopClockTower extends BiomeDisp {
    public var speedMult: Float;
    public var oldSpeedMult: Float;
    public var biome: String;
    public var clockX: Int;
    public var clockY: Int;
    public var minutePointer: HSprite;
    public var hourPointer: HSprite;
    public var runes: Array<{ var ang: Float; var hs: HSprite; }>;
    public var angccFixed: Float;
    public var circleClockFixed: HSprite;
    public var angccRotating: Float;
    public var circleClockRotating: HSprite;
    public var gears: Array<{ var delay: Float; var hbe: HSpriteBE; }>;
    public var clockIsBroken: Bool;
    public var bossRoom: Room;
    public var lc: Marker;
    public var sbAlcovesTorches: HSpriteBatch;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        super(p, m, null);
        this.biome = biome;
        this.gears = ([] : Array<{ var delay: Float; var hbe: HSpriteBE; }>);
        this.speedMult = 1.0;
        this.oldSpeedMult = 1.0;
        this.clockIsBroken = false;
        Assets.loadAtlas(DynamicLoadAtlas.FxTimeKeeper);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbAlcovesTorches = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.sbAlcovesTorches.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.sbAlcovesTorches, Const.DP_ROOM_WALLS_FX);
        }
    }

    public override function decorateRoom(r: Room): Void {
        var ceil: Int;
        var startX: Int;
        var lmap3: LevelMap;
        var lmap2: LevelMap;
        var var107: Int;
        var var109: Int;
        var var28: Bool;
        var var163: Bool;
        var endX: Int;
        var lmap4: LevelMap;
        var lmap5: LevelMap;
        var var192: Int;
        var var194: Int;
        var var251: Bool;
        var var253: Bool;
        var offsetX: Int;
        var ids: Array<String>;
        var id: String;
        var levelSlib: SpriteLib;
        var sbLevelPropsFront2: HSpriteBatch;
        var hbe: HSpriteBE;
        var hbePivot: SpritePivot;
        var hbePivot2: SpritePivot;
        var rng2: Rand;
        var var316: Int;
        var seed2: Float;
        var var320: Float;
        var var330: Int;
        var rng3: Rand;
        var var338: Int;
        var seed3: Float;
        var var343: Float;
        var var353: Int;
        var rng4: Rand;
        var var366: Float;
        super.decorateRoom(r);
        if (r.rType == "Boss") {
            this.bossRoom = r;
            this.lc = r.getMarker("CustomDeco", "clock");
            this.clockX = this.lc.cx;
            this.clockY = this.lc.cy - 2;
            super.createHoles(r, false);
            var s_src = [-10, 10];
            for (s in s_src) {
                ceil = this.lmap.getCeilY(this.bossRoom.x + this.clockX, this.bossRoom.y + this.clockY, null, null);
                startX = this.bossRoom.x + this.clockX + s;
                while (true) {
                    lmap3 = this.lmap;
                    if (!(startX - 1 < 0 || startX - 1 >= lmap3.wid || ceil < 0 || ceil >= lmap3.hei || lmap3.collisions[startX - 1 + ceil * lmap3.wid] & 1 != 0)) {
                        lmap2 = this.lmap;
                        var107 = startX - 1;
                        var109 = ceil - 1;
                        if (var107 >= 0 && var107 < lmap2.wid && ceil - 1 >= 0 && ceil - 1 < lmap2.hei) {
                            if (var107 >= 0 && var107 < lmap2.wid && var109 >= 0 && var109 < lmap2.hei) {
                                if (lmap2.collisions[var107 + var109 * lmap2.wid] & 8 != 0) {
                                    if (var107 < 0 || var107 >= lmap2.wid || var109 + 1 < 0 || var109 + 1 >= lmap2.hei || lmap2.collisions[var107 + (var109 + 1) * lmap2.wid] & 1 != 0) {
                                        var28 = var107 >= 0 && var107 < lmap2.wid && var109 - 1 >= 0 && var109 - 1 < lmap2.hei && lmap2.collisions[var107 + (var109 - 1) * lmap2.wid] & 512 != 0;
                                    } else {
                                        var28 = true;
                                    }
                                } else {
                                    var28 = false;
                                }
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                        var163 = !var28;
                    } else {
                        var163 = false;
                    }
                    if (!var163) {
                        break;
                    }
                    startX--;
                }
                endX = this.bossRoom.x + this.clockX + s;
                while (true) {
                    lmap4 = this.lmap;
                    if (!(endX + 1 < 0 || endX + 1 >= lmap4.wid || ceil < 0 || ceil >= lmap4.hei || lmap4.collisions[endX + 1 + ceil * lmap4.wid] & 1 != 0)) {
                        lmap5 = this.lmap;
                        var192 = endX + 1;
                        var194 = ceil - 1;
                        if (var192 >= 0 && var192 < lmap5.wid && ceil - 1 >= 0 && ceil - 1 < lmap5.hei) {
                            if (var192 >= 0 && var192 < lmap5.wid && var194 >= 0 && var194 < lmap5.hei) {
                                if (lmap5.collisions[var192 + var194 * lmap5.wid] & 8 != 0) {
                                    if (var192 < 0 || var192 >= lmap5.wid || var194 + 1 < 0 || var194 + 1 >= lmap5.hei || lmap5.collisions[var192 + (var194 + 1) * lmap5.wid] & 1 != 0) {
                                        var251 = var192 >= 0 && var192 < lmap5.wid && var194 - 1 >= 0 && var194 - 1 < lmap5.hei && lmap5.collisions[var192 + (var194 - 1) * lmap5.wid] & 512 != 0;
                                    } else {
                                        var251 = true;
                                    }
                                } else {
                                    var251 = false;
                                }
                            } else {
                                var251 = false;
                            }
                        } else {
                            var251 = false;
                        }
                        var253 = !var251;
                    } else {
                        var253 = false;
                    }
                    if (!var253) {
                        break;
                    }
                    endX++;
                }
                while (endX >= startX) {
                    offsetX = endX - startX;
                    ids = ["engrenageSmall"];
                    if (offsetX >= 2) {
                        ids.push("engrenageMedium");
                    }
                    if (offsetX >= 3) {
                        ids.push("engrenageBig");
                    }
                    id = this.rng.arrayPick((cast ids : Array<Dynamic>));
                    levelSlib = this.level.slib;
                    sbLevelPropsFront2 = this.sbLevelPropsFront;
                    if (sbLevelPropsFront2.tile.isDisposed() && levelSlib.pages.length == 1) {
                        sbLevelPropsFront2.tile.setTexture(levelSlib.pages[0].innerTex);
                    }
                    hbe = new HSpriteBE(sbLevelPropsFront2, levelSlib, id, 0);
                    hbePivot = hbe.pivot;
                    hbePivot.centerFactorX = 0.0;
                    hbePivot.centerFactorY = 0.0;
                    hbePivot.usingFactor = true;
                    hbePivot.isUndefined = false;
                    hbe.updateTile();
                    if (hbe._animManager == null) {
                        hbe._animManager = new AnimManager(hbe);
                        if (hbe.batch != null) {
                            hbe.batch.hasUpdate = true;
                        }
                        if (hbe.onAnimManAlloc != null) {
                            hbe.onAnimManAlloc(hbe._animManager);
                        }
                    }
                    hbe._animManager.genSpeed = 0.25;
                    hbePivot2 = hbe.pivot;
                    hbePivot2.centerFactorX = 0.5;
                    hbePivot2.centerFactorY = 0.5;
                    hbePivot2.usingFactor = true;
                    hbePivot2.isUndefined = false;
                    hbe.updateTile();
                    switch (id) {
                        case "engrenageBig":
                            startX += 2;
                            hbe.x = startX * 24;
                            startX += 2;
                        case "engrenageMedium":
                            rng2 = this.rng;
                            var316 = startX + (offsetX > 3 ? 3 : offsetX);
                            seed2 = rng2.seed;
                            var320 = (rng2.seed * 16807.0) % 2147483647.0;
                            rng2.seed = var320;
                            var330 = ((Std.int(var320) & 1073741823) : Int) % ((startX + (offsetX > 3 ? 3 : offsetX) - var316 + 1) : Int);
                            startX = var316 + var330;
                            hbe.x = (var316 + var330) * 24;
                            startX++;
                        case "engrenageSmall":
                            rng3 = this.rng;
                            var338 = startX + (offsetX > 3 ? 3 : offsetX);
                            seed3 = rng3.seed;
                            var343 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = var343;
                            var353 = ((Std.int(var343) & 1073741823) : Int) % ((startX + (offsetX > 3 ? 3 : offsetX) - var338 + 1) : Int);
                            startX = var338 + var353;
                            hbe.x = (var338 + var353) * 24;
                            startX++;
                    }
                    hbe.y = ceil * 24;
                    rng4 = this.rng;
                    var366 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var366;
                    this.gears.push(cast { hbe: hbe, delay: ((Std.int(var366) & 1073741823) : Int) % 10007 / 10007.0 });
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0 || !z.hasGround) {
            return;
        }
        if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
            this.addAlcoves(z);
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var levelSlib: SpriteLib;
        var rngRandom: ((Int) -> Int);
        var var36: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var frame: Int;
        var zXmin: Int;
        var var41: Int;
        var var102: Int;
        var var39: Float;
        var tileWidth: Int;
        var var42: Float;
        var var104: Int;
        var var107: Float;
        var tileWidth2: Int;
        var var110: Float;
        var px: Int;
        var groupBackWallProps2: StaticGeometryGroup;
        var var45: Null<Int>;
        var t: h2d.Tile;
        var sbAlcovesTorches2: HSpriteBatch;
        var var117: hl.Ref<Int>;
        var var53: hl.Bytes;
        var var119: String;
        var tile2: h2d.Tile;
        var fxLevelCandlePages: Array<h2d.Tile>;
        var var55: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var fxPivot2: SpritePivot;
        var var158: AnimManager;
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...nalcoves) {
            levelSlib = this.level.slib;
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "alcove";
            }
            var36 = (rngRandom == null ? Std.random : rngRandom);
            groups2 = levelSlib.groups;
            get2 = levelSlib.groups.get("alcove");
            frames2 = get2.frames;
            frame = var36(get2.frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            zXmin = z.xmin;
            var41 = 24;
            var102 = zXmin * var41;
            var39 = var102;
            tileWidth = tile.width;
            var42 = margin + tile.width;
            var41 = 1;
            var104 = i + var41;
            var107 = var39 + var42 * var104;
            tileWidth2 = tile.width;
            var41 = 1;
            var110 = tileWidth2 >> 1;
            px = Std.int(var107 - var110);
            groupBackWallProps2 = this.groupBackWallProps;
            var41 = 786432;
            var45 = var41;
            t = super.addPixelTile(groupBackWallProps2, tile, px, floorY, var45, null, null, null, null, null);
            if (t == null) {
                continue;
            }
            if (fxLevelCandle != null) {
                sbAlcovesTorches2 = this.sbAlcovesTorches;
                var41 = (frame < 0 ? 0 : (frame > 4 ? 4 : frame));
                var117 = new hl.Ref(var41);
                var53 = Native.n6267_itos(var41, var117);
                var119 = "fxCandleAlcove_" + (@:privateAccess String.__alloc__(var53, var41));
                if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    tile2 = sbAlcovesTorches2.tile;
                    fxLevelCandlePages = cast fxLevelCandle.pages;
                    var41 = 0;
                    var55 = fxLevelCandlePages[var41];
                    tile2.setTexture(var55.innerTex);
                }
                var41 = 0;
                fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var119, var41);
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
                fx._animManager.play(var119, 99999, null);
                fxPivot2 = fx.pivot;
                fxPivot2.centerFactorX = 0.5;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = px;
                fx.y = floorY;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var158 = fx._animManager;
                if (!var158.destroyed && var158.stack.length > 0) {
                    var158.stack[var158.stack.length - 1].speed = (frame != 2 && frame != 3 ? 0.25 : 0.5);
                }
            }
            super.addDecoLight(px, floorY - 24, "Lantern");
        }
    }

    public override function renderBackWalls(): Void {
        var ang: Float;
        var var85: Null<Int>;
        var var27: Null<Float>;
        var var28: Null<Float>;
        var rune: HSprite;
        var runePivot: SpritePivot;
        var var40: Int;
        var var102: Float;
        var var107: Float;
        var mcx: Int;
        var mcy: Int;
        var var262: Int;
        super.renderBackWalls();
        super.addPixelTile(this.groupBackWalls, this.level.slib.getTileRandom("hugeClock", 0.5, 0.5, null, null), (this.bossRoom.x + this.clockX) * 24, (this.bossRoom.y + this.clockY) * 24, null, null, null, null, null, null);
        this.runes = ([] : Array<{ var ang: Float; var hs: HSprite; }>);
        for (i in 0...12) {
            ang = 0.5233333333333333 * i;
            var85 = i;
            var27 = 0.5;
            var28 = 0.5;
            if (var28 == null) {
                var28 = 0.0;
            }
            if (var27 == null) {
                var27 = 0.0;
            }
            if (var85 == null) {
                var85 = 0;
            }
            rune = new HSprite(this.level.slib, "clockRune", var85, null);
            if (null != null) {
                null.addChild(rune);
            }
            runePivot = rune.pivot;
            runePivot.centerFactorX = cast(var27, Float);
            runePivot.centerFactorY = cast(var28, Float);
            runePivot.usingFactor = true;
            runePivot.isUndefined = false;
            if (null != null) {
                rune.smooth = null;
            }
            rune.blendMode = h2d.BlendMode.Add;
            var40 = this.bossRoom.x;
            var102 = this.bossRoom.x + this.clockX + Math.cos(ang) * 7.6;
            var40 = this.bossRoom.y;
            var40 = this.bossRoom.y + this.clockY;
            var107 = Math.sin(ang);
            rune.posChanged = true;
            rune.x = var102 * 24.0;
            rune.posChanged = true;
            rune.y = (var40 + var107 * 7.8) * 24.0;
            this.level.scroller.addChildAt(rune, Const.DP_ROOM_WALLS_FX);
            this.runes.push(cast { hs: rune, ang: ang });
        }
        var var116: Null<Int> = 0;
        var var118: Null<Float> = 0.5;
        var var120: Null<Float> = 0.5;
        if (var120 == null) {
            var120 = 0.0;
        }
        if (var118 == null) {
            var118 = 0.0;
        }
        if (var116 == null) {
            var116 = 0;
        }
        var hSprite: HSprite = new HSprite(this.level.slib, "clockMinuteHarm", var116, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var118, Float);
        pivot2.centerFactorY = cast(var120, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.minutePointer = hSprite;
        var minutePointer2: HSprite = this.minutePointer;
        minutePointer2.posChanged = true;
        var var15: Int = (this.bossRoom.x + this.clockX) * 24;
        minutePointer2.x = var15;
        minutePointer2.posChanged = true;
        var15 = (this.bossRoom.y + this.clockY) * 24;
        minutePointer2.y = var15;
        this.level.scroller.addChildAt(this.minutePointer, Const.DP_ROOM_WALLS_FX);
        var var148: Null<Int> = 0;
        var var150: Null<Float> = 0.5;
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var150 == null) {
            var150 = 0.0;
        }
        if (var148 == null) {
            var148 = 0;
        }
        var hSprite2: HSprite = new HSprite(this.level.slib, "clockHourArm", var148, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var150, Float);
        pivot3.centerFactorY = cast(var48, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.hourPointer = hSprite2;
        var hourPointer2: HSprite = this.hourPointer;
        hourPointer2.posChanged = true;
        var40 = (this.bossRoom.x + this.clockX) * 24;
        hourPointer2.x = var40;
        hourPointer2.posChanged = true;
        var40 = (this.bossRoom.y + this.clockY) * 24;
        hourPointer2.y = var40;
        this.level.scroller.addChildAt(this.hourPointer, Const.DP_ROOM_WALLS_FX);
        var var177: Null<Int> = 0;
        var var179: Null<Float> = 0.5;
        var var53: Null<Float> = 0.5;
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var179 == null) {
            var179 = 0.0;
        }
        if (var177 == null) {
            var177 = 0;
        }
        var hSprite3: HSprite = new HSprite(this.level.slib, "clockCog", var177, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var179, Float);
        pivot4.centerFactorY = cast(var53, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.circleClockFixed = hSprite3;
        var circleClockFixed2: HSprite = this.circleClockFixed;
        circleClockFixed2.posChanged = true;
        var var41: Int = (this.bossRoom.x + this.clockX) * 24;
        circleClockFixed2.x = var41;
        circleClockFixed2.posChanged = true;
        var41 = (this.bossRoom.y + this.clockY) * 24;
        circleClockFixed2.y = var41;
        this.level.scroller.addChildAt(this.circleClockFixed, Const.DP_ROOM_WALLS_BG);
        var var208: Null<Int> = 0;
        var var210: Null<Float> = 0.5;
        var var60: Null<Float> = 0.5;
        if (var60 == null) {
            var60 = 0.0;
        }
        if (var210 == null) {
            var210 = 0.0;
        }
        if (var208 == null) {
            var208 = 0;
        }
        var hSprite4: HSprite = new HSprite(this.level.slib, "clockCircle", var208, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var210, Float);
        pivot5.centerFactorY = cast(var60, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.circleClockRotating = hSprite4;
        var circleClockRotating2: HSprite = this.circleClockRotating;
        circleClockRotating2.posChanged = true;
        var var229: Int = this.bossRoom.x + this.clockX;
        circleClockRotating2.x = var229 * 24;
        circleClockRotating2.posChanged = true;
        var var237: Int = this.bossRoom.y + this.clockY;
        circleClockRotating2.y = var237 * 24;
        this.level.scroller.addChildAt(this.circleClockRotating, Const.DP_ROOM_WALLS_BG);
        for (m in this.bossRoom.getMarkersOfType("CustomDeco")) {
            mcx = this.bossRoom.x + m.cx;
            mcy = this.bossRoom.y + m.cy;
            if (m.customId == "clockRock") {
                var262 = Std.int(m.width / 9.0);
                for (i in 0...var262) {
                    super.addTile(this.groupBackProps, "clockRocks", mcx + i * 9, mcy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                }
            }
        }
        super.addBrasero((this.bossRoom.x + this.lc.cx - 10) * 24, (this.bossRoom.y + this.lc.cy + 1) * 24);
        super.addBrasero((this.bossRoom.x + this.lc.cx + 11) * 24, (this.bossRoom.y + this.lc.cy + 1) * 24);
        this.angccRotating = 3.14;
        this.angccFixed = 3.14;
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Dynamic>): Array<Dynamic> {
        var rWid: Int;
        var var10: Int;
        var var32: Int;
        var var35: Int;
        var rHei: Int = r.hei;
        for (y in 0...rHei) {
            rWid = r.wid;
            for (x in 0...rWid) {
                var10 = x + y * r.wid;
                rGrid[var10] = false;
            }
        }
        if (r.rType == "Boss") {
            var lc: Marker = r.getMarker("CustomDeco", "clock");
            var var27: Int = this.clockY + 3;
            for (y in this.clockY - 9...var27) {
                var32 = lc.cx + 10;
                for (x in lc.cx - 9...var32) {
                    var35 = x + y * r.wid;
                    rGrid[var35] = true;
                }
            }
        }
        return rGrid;
    }

    public override function renderFloorStamps(): Void {
    }

    public override function render(): Void {
        super.render();
        this.renderBackGround();
    }

    public function renderBackGround(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "sky", 0, (null : libs.heaps.slib.TileFlipMode)), p);
        e.posChanged = true;
        e.y = -1.0;
        var var14: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - var14) * p.scrollX + var14) / e.tile.width;
        var14 = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleY = ((pBounds2.yMax - pBounds2.yMin - var14) * p.scrollY + var14) / e.tile.height;
        e.blendMode = h2d.BlendMode.None;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.7294117647058823;
        eColor.y = 0.10588235294117647;
        eColor.z = 0.33725490196078434;
        eColor.w = 1.0;
        super.applyLayerConf(e, "BackgroundFar");
        p = super.createParallax(Const.DP_BACKGROUND, 0.05, cast 0);
        p.posChanged = true;
        var var7: Int = (this.bossRoom.x + this.lc.cx + 5) * 24;
        p.x = var7;
        p.posChanged = true;
        var7 = (this.bossRoom.y + this.lc.cy - 20) * 24;
        p.y = var7;
        var scat: Scatterer = new Scatterer(p);
        var moon: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "clockMoon", 0, 0.5, 0.5, null), scat);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        moon.blendMode = h2d.BlendMode.None;
        var tileCloud: h2d.Tile = (cast hxd.Res.get_loader().loadCache("clockCloud.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        tileCloud.setSize(Std.int(this.level.map.wid * 24 / 1.0), tileCloud.height);
        var cloudBmp: h2d.Bitmap = new h2d.Bitmap(tileCloud, null);
        cloudBmp.set_tileWrap(true);
        this.level.scroller.addChildAt(cloudBmp, Const.DP_BACKGROUND);
        var cloudX: Array<Float> = [0.0];
        super.createChildProcess((__anon_33389).bind(__ClosureCtx_18936.Ctx(cloudBmp, cloudX, this), _), null, null);
        var var55: Null<Int> = 0;
        var var108: Null<Float> = 0.5;
        var var110: Null<Float> = 0.5;
        if (var110 == null) {
            var110 = 0.0;
        }
        if (var108 == null) {
            var108 = 0.0;
        }
        if (var55 == null) {
            var55 = 0;
        }
        var clockBloom: HSprite = new HSprite(this.level.slib, "clockBloom", var55, null);
        if (null != null) {
            null.addChild(clockBloom);
        }
        var clockBloomPivot: SpritePivot = clockBloom.pivot;
        clockBloomPivot.centerFactorX = cast(var108, Float);
        clockBloomPivot.centerFactorY = cast(var110, Float);
        clockBloomPivot.usingFactor = true;
        clockBloomPivot.isUndefined = false;
        if (null != null) {
            clockBloom.smooth = null;
        }
        clockBloom.posChanged = true;
        var var126: Int = this.bossRoom.x + this.clockX;
        clockBloom.x = var126 * 24;
        clockBloom.posChanged = true;
        var var134: Int = this.bossRoom.y + this.clockY;
        clockBloom.y = var134 * 24;
        this.level.scroller.addChildAt(clockBloom, Const.DP_ROOM_WALLS_BG);
    }

    public override function postUpdate(): Void {
        var var14: Bool;
        var var83: Float;
        var var17: CdInst;
        var var96: CdInst;
        var var106: Bool;
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var _tween: Tween;
        var var119: (Void -> Float);
        var var121: ((Float) -> Void);
        var var47: h2d.col.IPoint;
        var var257: h2d.col.IPoint;
        var minutePointerRotation: Float;
        var var386: Float;
        var var387: Float;
        var var395: Float;
        var var402: Float;
        var g: { var delay: Float; var hbe: HSpriteBE; };
        var cd3: Cooldown;
        var var60: Int;
        var var425: Int;
        var var429: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var var432: Bool;
        var var438: Float;
        var var440: CdInst;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var var456: CdInst;
        var var458: hl.Ref<Int>;
        var var459: hl.Bytes;
        var var461: String;
        var var463: String;
        var var464: hl.Ref<Int>;
        var var465: hl.Bytes;
        var gHbe: HSpriteBE;
        var var475: AnimManager;
        var var479: Bool;
        var tw4: Tweenie;
        var var481: (Void -> Dynamic);
        var var482: (Void -> Float);
        var var483: ((Dynamic) -> Void);
        var var484: ((Float) -> Void);
        super.postUpdate();
        if (this.clockIsBroken) {
            return;
        }
        var absSpeedMult: Float = Math.abs(this.speedMult);
        var ratio: Float = this.speedMult / absSpeedMult;
        var step: Float = 6.28;
        if (Math.abs(this.speedMult) > 30.0) {
            step *= absSpeedMult / 30.0;
            absSpeedMult = 30.0;
        }
        if (this.oldSpeedMult == this.speedMult) {
            var cd2: Cooldown = this.cd;
            var var78: Float = 1.0 / absSpeedMult * this.cd.baseFps;
            if (cd2.fastCheck.exists(452984832)) {
                var14 = true;
            } else {
                var83 = Math.ffloor(var78 * 1000.0) / 1000.0;
                var17 = cd2._getCdObject(452984832);
                if (var17 == null || var83 >= var17.frames || !false) {
                    if (var83 <= 0.0) {
                        if (var17 != null) {
                            cd2.cdList.remove(var17);
                            var17.frames = 0.0;
                            var17.cb = null;
                            cd2.fastCheck.remove(var17.k);
                        }
                    } else {
                        cd2.fastCheck.set(452984832, true);
                        if (var17 != null) {
                            var17.frames = var83;
                        } else {
                            cd2.cdList.push(new CdInst(452984832, var83));
                        }
                    }
                    if (null != null) {
                        if (var83 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var96 = cd2._getCdObject(452984832);
                            if (var96 == null) {
                                throw 'cannot bind onComplete(${452984832}): cooldown ${452984832} isn\'t running';
                            }
                            var96.cb = null;
                        }
                    }
                }
                var14 = false;
            }
            var106 = !var14;
        } else {
            var106 = true;
        }
        if (var106) {
            var tw2: Tweenie = this.tw;
            var var28: (Void -> Dynamic) = () -> this.minutePointer.rotation;
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0MinutePointer: HSprite = this.minutePointer;
        arg0MinutePointer.posChanged = true;
        arg0MinutePointer.rotation = cast(_setV, Float);
    };
            var31 = var30;
            _tween = tw2.create_(var29, var31, null, this.minutePointer.rotation + step / 60.0 * ratio, TType.TElasticEnd, 0.2 / absSpeedMult * 1000.0);
            var tw3: Tweenie = this.tw;
            var var118: (Void -> Dynamic) = () -> this.hourPointer.rotation;
            if (var118 == null) {
                var119 = null;
            } else {
                var119 = () -> cast(var118(), Float);
            }
            var var120: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HourPointer: HSprite = this.hourPointer;
        arg0HourPointer.posChanged = true;
        arg0HourPointer.rotation = cast(_setV, Float);
    };
            var121 = var120;
            _tween = tw3.create_(var119, var121, null, this.hourPointer.rotation + step / 720.0 * ratio, TType.TBurnOut, 0.2 / absSpeedMult * 1000.0);
        }
        this.oldSpeedMult = this.speedMult;
        this.angccFixed += this.tmod * 0.01 * this.speedMult;
        var circleClockFixed4: HSprite = this.circleClockFixed;
        var var13: Int = (this.bossRoom.x + this.clockX) * 24;
        var var147: Float = Math.cos(this.angccFixed);
        var circleClockFixed2: HSprite = this.circleClockFixed;
        if (!circleClockFixed2.destroyed && circleClockFixed2.lib != null && circleClockFixed2.groupName != null && circleClockFixed2.frameData != null) {
            var frameData2: FrameData = circleClockFixed2.frameData;
            circleClockFixed2.rawTile.setPosition(frameData2.x, frameData2.y);
            circleClockFixed2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var47 = new h2d.col.IPoint();
            if (!circleClockFixed2.pivot.isUndefined && !circleClockFixed2.pivot.usingFactor) {
                var47.x = -Std.int(circleClockFixed2.pivot.coordX + realX2);
                var47.y = -Std.int(circleClockFixed2.pivot.coordY + realY2);
            } else {
                if (!circleClockFixed2.pivot.isUndefined && circleClockFixed2.pivot.usingFactor) {
                    var47.x = -Std.int(realWid2 * circleClockFixed2.pivot.centerFactorX + realX2);
                    var47.y = -Std.int(realHei2 * circleClockFixed2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = circleClockFixed2.rawTile.width;
            var rawTileHeight: Float = circleClockFixed2.rawTile.height;
            var47 = new h2d.col.IPoint();
            if (!circleClockFixed2.pivot.isUndefined && !circleClockFixed2.pivot.usingFactor) {
                var47.x = -Std.int(circleClockFixed2.pivot.coordX);
                var47.y = -Std.int(circleClockFixed2.pivot.coordY);
            } else {
                if (!circleClockFixed2.pivot.isUndefined && circleClockFixed2.pivot.usingFactor) {
                    var47.x = -Std.int(rawTileWidth * circleClockFixed2.pivot.centerFactorX);
                    var47.y = -Std.int(rawTileHeight * circleClockFixed2.pivot.centerFactorY);
                }
            }
        }
        circleClockFixed2.rawTile.dx = var47.x;
        circleClockFixed2.rawTile.dy = var47.y;
        var var230: Float = var13 + var147 * (circleClockFixed2.rawTile.width * 0.5 + 40.0);
        var var234: Int = this.bossRoom.y + this.clockY;
        var var238: Float = Math.sin(this.angccFixed);
        var circleClockFixed3: HSprite = this.circleClockFixed;
        if (!circleClockFixed3.destroyed && circleClockFixed3.lib != null && circleClockFixed3.groupName != null && circleClockFixed3.frameData != null) {
            var frameData3: FrameData = circleClockFixed3.frameData;
            circleClockFixed3.rawTile.setPosition(frameData3.x, frameData3.y);
            circleClockFixed3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var257 = new h2d.col.IPoint();
            if (!circleClockFixed3.pivot.isUndefined && !circleClockFixed3.pivot.usingFactor) {
                var257.x = -Std.int(circleClockFixed3.pivot.coordX + realX3);
                var257.y = -Std.int(circleClockFixed3.pivot.coordY + realY3);
            } else {
                if (!circleClockFixed3.pivot.isUndefined && circleClockFixed3.pivot.usingFactor) {
                    var257.x = -Std.int(realWid3 * circleClockFixed3.pivot.centerFactorX + realX3);
                    var257.y = -Std.int(realHei3 * circleClockFixed3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = circleClockFixed3.rawTile.width;
            var rawTileHeight2: Float = circleClockFixed3.rawTile.height;
            var257 = new h2d.col.IPoint();
            if (!circleClockFixed3.pivot.isUndefined && !circleClockFixed3.pivot.usingFactor) {
                var257.x = -Std.int(circleClockFixed3.pivot.coordX);
                var257.y = -Std.int(circleClockFixed3.pivot.coordY);
            } else {
                if (!circleClockFixed3.pivot.isUndefined && circleClockFixed3.pivot.usingFactor) {
                    var257.x = -Std.int(rawTileWidth2 * circleClockFixed3.pivot.centerFactorX);
                    var257.y = -Std.int(rawTileHeight2 * circleClockFixed3.pivot.centerFactorY);
                }
            }
        }
        circleClockFixed3.rawTile.dx = var257.x;
        circleClockFixed3.rawTile.dy = var257.y;
        circleClockFixed4.posChanged = true;
        circleClockFixed4.x = var230;
        circleClockFixed4.posChanged = true;
        circleClockFixed4.y = var234 * 24 + var238 * (circleClockFixed3.rawTile.width * 0.5 + 40.0);
        var circleClockFixed5: HSprite = this.circleClockFixed;
        circleClockFixed5.posChanged = true;
        circleClockFixed5.rotation = this.angccFixed * 1.5;
        this.angccRotating += this.tmod * 0.005 * this.speedMult;
        var circleClockRotating2: HSprite = this.circleClockRotating;
        var13 = this.bossRoom.x + this.clockX;
        var var353: Float = Math.cos(this.angccRotating) * 6.0;
        var var356: Float = (var13 + var353) * 24.0;
        var13 = this.bossRoom.y + this.clockY;
        var var363: Float = Math.sin(this.angccRotating) * 6.0;
        var var366: Float = (var13 + var363) * 24.0;
        circleClockRotating2.posChanged = true;
        circleClockRotating2.x = var356;
        circleClockRotating2.posChanged = true;
        circleClockRotating2.y = var366;
        var circleClockRotating3: HSprite = this.circleClockRotating;
        circleClockRotating3.posChanged = true;
        circleClockRotating3.rotation -= this.tmod * 0.01 * this.speedMult;
        for (r in this.runes) {
            minutePointerRotation = this.minutePointer.rotation;
            var386 = r.ang - 1.57;
            var387 = minutePointerRotation;
            while (var387 < -3.141592653589793) {
                var387 += 6.283185307179586;
            }
            while (var387 > 3.141592653589793) {
                var387 -= 6.283185307179586;
            }
            var395 = var386;
            while (var395 < -3.141592653589793) {
                var395 += 6.283185307179586;
            }
            while (var395 > 3.141592653589793) {
                var395 -= 6.283185307179586;
            }
            var402 = var387 - var395;
            while (var402 < -3.141592653589793) {
                var402 += 6.283185307179586;
            }
            while (var402 > 3.141592653589793) {
                var402 -= 6.283185307179586;
            }
            r.hs.alpha = 0.2 + (var402 < 0.0 ? -var402 : var402) / 3.14 * 0.8;
        }
        var gearsLength: Int = this.gears.length;
        for (i in 0...gearsLength) {
            g = this.gears[i];
            cd3 = this.cd;
            var60 = i & 4194303;
            var425 = 411041792 | var60;
            var429 = g.delay * this.cd.baseFps;
            fastCheck2 = cd3.fastCheck;
            if (cd3.fastCheck.exists(var425)) {
                var432 = true;
            } else {
                var438 = Math.ffloor(var429 * 1000.0) / 1000.0;
                var440 = cd3._getCdObject(var425);
                if (var440 == null || var438 >= var440.frames || !false) {
                    if (var438 <= 0.0) {
                        if (var440 != null) {
                            cd3.cdList.remove(var440);
                            var440.frames = 0.0;
                            var440.cb = null;
                            fastCheck3 = cd3.fastCheck;
                            var60 = var440.k;
                            fastCheck3.remove(var60);
                        }
                    } else {
                        cd3.fastCheck.set(var425, true);
                        if (var440 != null) {
                            var440.frames = var438;
                        } else {
                            var60 = cd3.cdList.push(new CdInst(var425, var438));
                        }
                    }
                    if (null != null) {
                        if (var438 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var456 = cd3._getCdObject(var425);
                            if (var456 == null) {
                                var60 = var425;
                                var458 = new hl.Ref(var60);
                                var459 = Native.n6267_itos(var60, var458);
                                var461 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var459, var60));
                                var463 = var461 + "): cooldown ";
                                var60 = var425;
                                var464 = new hl.Ref(var60);
                                var465 = Native.n6267_itos(var60, var464);
                                throw var463 + (@:privateAccess String.__alloc__(var465, var60)) + " isn't running";
                            }
                            var456.cb = null;
                        }
                    }
                }
                var432 = false;
            }
            if (!var432) {
                gHbe = g.hbe;
                if (gHbe._animManager == null) {
                    gHbe._animManager = new AnimManager(gHbe);
                    if (gHbe.batch != null) {
                        gHbe.batch.hasUpdate = true;
                    }
                    if (gHbe.onAnimManAlloc != null) {
                        gHbe.onAnimManAlloc(gHbe._animManager);
                    }
                }
                var475 = gHbe._animManager;
                var479 = !(!var475.destroyed && var475.stack.length > 0);
            } else {
                var479 = false;
            }
            if (var479) {
                tw4 = this.tw;
                var481 = () -> g.hbe.rotation;
                if (var481 == null) {
                    var482 = null;
                } else {
                    var482 = () -> cast(var481(), Float);
                }
                var483 = (_setV) -> g.hbe.rotation = cast(_setV, Float);
                var484 = var483;
                _tween = tw4.create_(var482, var484, null, g.hbe.rotation + 0.10466666666666667 * ratio, TType.TElasticEnd, 200.0);
            }
        }
    }

    public override function clear(): Void {
        var e: h2d.Object<Dynamic>;
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object<Dynamic>> = cast this.sbAlcovesTorches.children;
            var length2: Int = sbAlcovesTorchesChildren.length;
            for (var6 in 0...length2) {
                e = sbAlcovesTorchesChildren[var6];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbAlcovesTorches2: HSpriteBatch = this.sbAlcovesTorches;
        if (sbAlcovesTorches2 != null && sbAlcovesTorches2.parent != null) {
            sbAlcovesTorches2.parent.removeChild(sbAlcovesTorches2);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.FxTimeKeeper);
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public static function __anon_33389(cloudBmp: __ClosureCtx_18936, cloudX: Process): Void {
        var var14: Float = Math.cos((switch (cloudBmp) { case __ClosureCtx_18936.Ctx(_, _, __param): __param; }).ftime / 100.0);
        (switch (cloudBmp) { case __ClosureCtx_18936.Ctx(__param, _, _): __param; }).posChanged = true;
        (switch (cloudBmp) { case __ClosureCtx_18936.Ctx(__param, _, _): __param; }).y = var14 * 10.0;
        var var8: Array<Float> = (switch (cloudBmp) { case __ClosureCtx_18936.Ctx(_, __param, _): __param; });
        var8[0] = var8[0] + 0.4;
        (switch (cloudBmp) { case __ClosureCtx_18936.Ctx(__param, _, _): __param; }).tile.setPosition(Std.int((switch (cloudBmp) { case __ClosureCtx_18936.Ctx(_, __param, _): __param; })[0]), 0);
    }
}
