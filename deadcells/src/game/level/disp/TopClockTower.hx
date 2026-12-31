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
        super.decorateRoom(r);
        if (r.rType == "Boss") {
            this.bossRoom = r;
            this.lc = r.getMarker("CustomDeco", "clock");
            this.clockX = this.lc.cx;
            this.clockY = this.lc.cy - 2;
            super.createHoles(r, false);
            var s_src = [-10, 10];
            for (s in s_src) {
                var ceil: Int;
                ceil = this.lmap.getCeilY(this.bossRoom.x + this.clockX, this.bossRoom.y + this.clockY, null, null);
                var startX: Int;
                startX = this.bossRoom.x + this.clockX + s;
                while (true) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var flag: Bool;
                    if (!(lmap3.hasColl(startX - 1, ceil))) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var n: Int;
                        n = startX - 1;
                        var n2: Int;
                        n2 = ceil - 1;
                        var flag2: Bool;
                        if (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei) {
                            if (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei) {
                                if (lmap2.collisions[n + n2 * lmap2.wid] & 8 != 0) {
                                    if (lmap2.hasColl(n, n2 + 1)) {
                                        flag2 = n >= 0 && n < lmap2.wid && n2 - 1 >= 0 && n2 - 1 < lmap2.hei && lmap2.collisions[n + (n2 - 1) * lmap2.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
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
                    if (!flag) {
                        break;
                    }
                    startX--;
                }
                var endX: Int;
                endX = this.bossRoom.x + this.clockX + s;
                while (true) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var flag3: Bool;
                    if (!(lmap4.hasColl(endX + 1, ceil))) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        var n3: Int;
                        n3 = endX + 1;
                        var n4: Int;
                        n4 = ceil - 1;
                        var flag4: Bool;
                        if (n3 >= 0 && n3 < lmap5.wid && n4 >= 0 && n4 < lmap5.hei) {
                            if (n3 >= 0 && n3 < lmap5.wid && n4 >= 0 && n4 < lmap5.hei) {
                                if (lmap5.collisions[n3 + n4 * lmap5.wid] & 8 != 0) {
                                    if (lmap5.hasColl(n3, n4 + 1)) {
                                        flag4 = n3 >= 0 && n3 < lmap5.wid && n4 - 1 >= 0 && n4 - 1 < lmap5.hei && lmap5.collisions[n3 + (n4 - 1) * lmap5.wid] & 512 != 0;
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
                        flag3 = !flag4;
                    } else {
                        flag3 = false;
                    }
                    if (!flag3) {
                        break;
                    }
                    endX++;
                }
                while (endX >= startX) {
                    var offsetX: Int;
                    offsetX = endX - startX;
                    var ids: Array<String>;
                    ids = ["engrenageSmall"];
                    if (offsetX >= 2) {
                        ids.push("engrenageMedium");
                    }
                    if (offsetX >= 3) {
                        ids.push("engrenageBig");
                    }
                    var id: String;
                    id = this.rng.arrayPick((cast ids : Array<Dynamic>));
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var sbLevelPropsFront: HSpriteBatch;
                    sbLevelPropsFront = this.sbLevelPropsFront;
                    if (sbLevelPropsFront.tile.isDisposed() && levelSlib.pages.length == 1) {
                        sbLevelPropsFront.tile.setTexture(levelSlib.pages[0].innerTex);
                    }
                    var hbe: HSpriteBE;
                    hbe = new HSpriteBE(sbLevelPropsFront, levelSlib, id, 0);
                    var hbePivot: SpritePivot;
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
                    var hbePivot2: SpritePivot;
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
                            var rng2: Rand;
                            var n5: Int;
                            var seed2: Float;
                            var seed: Float;
                            var n6: Int;
                            rng2 = this.rng;
                            n5 = startX + (offsetX > 3 ? 3 : offsetX);
                            seed2 = rng2.seed;
                            seed = (rng2.seed * 16807.0) % 2147483647.0;
                            rng2.seed = seed;
                            n6 = ((Std.int(seed) & 1073741823) : Int) % ((startX + (offsetX > 3 ? 3 : offsetX) - n5 + 1) : Int);
                            startX = n5 + n6;
                            hbe.x = (n5 + n6) * 24;
                            startX++;
                        case "engrenageSmall":
                            var rng3: Rand;
                            var n7: Int;
                            var seed3: Float;
                            var seed4: Float;
                            var n8: Int;
                            rng3 = this.rng;
                            n7 = startX + (offsetX > 3 ? 3 : offsetX);
                            seed3 = rng3.seed;
                            seed4 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = seed4;
                            n8 = ((Std.int(seed4) & 1073741823) : Int) % ((startX + (offsetX > 3 ? 3 : offsetX) - n7 + 1) : Int);
                            startX = n7 + n8;
                            hbe.x = (n7 + n8) * 24;
                            startX++;
                    }
                    hbe.y = ceil * 24;
                    var rng4: Rand;
                    var seed5: Float;
                    rng4 = this.rng;
                    seed5 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = seed5;
                    this.gears.push({ hbe: hbe, delay: ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 });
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
		var levelSlib: SpriteLib = this.level.slib;
		var rngRandom: ((Int) -> Int) = this.rng.random;
		var zero: Int = 0;
		if (zero < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= zero) {
			throw "Unknown group " + "alcove";
		}
		var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("alcove") : LibGroup).frames.length);
		tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
		var px: Int = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
		var t: h2d.Tile = super.addPixelTile(this.groupBackWallProps, tile, px, floorY, 786432, null, null, null, null, null);
		if (t == null) {
			continue;
		}
		if (fxLevelCandle != null) {
			var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
			var str: String = "fxCandleAlcove_" + (frame < 0 ? 0 : (frame > 4 ? 4 : frame));
			if (sbAlcovesTorches.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
				sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
			}
			var fx: HSpriteBE = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, str, 0);
			var fxPivot: SpritePivot = fx.pivot;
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
			fx._animManager.play(str, 99999, null);
			var fxPivot2: SpritePivot = fx.pivot;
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
			var animManager: AnimManager = fx._animManager;
			if (!animManager.destroyed && animManager.stack.length > 0) {
				animManager.stack[animManager.stack.length - 1].speed = (frame == 2 || frame == 3 ? 0.5 : 0.25);
			}
		}
		super.addDecoLight(px, floorY - 24, "Lantern");
	}
}

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
                super.addPixelTile(this.groupBackWalls, this.level.slib.getTileRandom("hugeClock", 0.5, 0.5, null, null), (this.bossRoom.x + this.clockX) * 24, (this.bossRoom.y + this.clockY) * 24, null, null, null, null, null, null);
        var x: Int;
        this.runes = ([] : Array<{ var ang: Float; var hs: HSprite; }>);
        for (i in 0...12) {
            var ang: Float = 0.5233333333333333 * i;
            var n: Null<Int> = i;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            var rtSpriteSmooth25: Null<Bool> = null;
            var rtSpriteParent25: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var rune: HSprite;
            rune = new HSprite(this.level.slib, "clockRune", n);
            if (rtSpriteParent25 != null) {
                rtSpriteParent25.addChild(rune);
            }
            var runePivot: SpritePivot;
            runePivot = rune.pivot;
            runePivot.centerFactorX = cast(centerFactorX, Float);
            runePivot.centerFactorY = cast(centerFactorY, Float);
            runePivot.usingFactor = true;
            runePivot.isUndefined = false;
            if (rtSpriteSmooth25 != null) {
                rune.smooth = rtSpriteSmooth25;
            }
            rune.blendMode = h2d.BlendMode.Add;
            var runeX: Float = (this.bossRoom.x + this.clockX + Math.cos(ang) * 7.6) * 24.0;
            var runeY: Float = (this.bossRoom.y + this.clockY + Math.sin(ang) * 7.8) * 24.0;
            rune.posChanged = true;
            @:bypassAccessor rune.x = runeX;
            rune.posChanged = true;
            @:bypassAccessor rune.y = runeY;
            this.level.scroller.addChildAt(rune, Const.DP_ROOM_WALLS_FX);
            this.runes.push({ hs: rune, ang: ang });
        }
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var rtSpriteSmooth62: Null<Bool> = null;
        var rtSpriteParent62: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(this.level.slib, "clockMinuteHarm", n2);
        if (rtSpriteParent62 != null) {
            rtSpriteParent62.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX2, Float);
        pivot2.centerFactorY = cast(centerFactorY2, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSpriteSmooth62 != null) {
            hSprite.smooth = rtSpriteSmooth62;
        }
        this.minutePointer = hSprite;
        var minutePointer: HSprite = this.minutePointer;
        minutePointer.posChanged = true;
        var x2: Int = (this.bossRoom.x + this.clockX) * 24;
        @:bypassAccessor minutePointer.x = x2;
        minutePointer.posChanged = true;
        x2 = (this.bossRoom.y + this.clockY) * 24;
        @:bypassAccessor minutePointer.y = x2;
        this.level.scroller.addChildAt(this.minutePointer, Const.DP_ROOM_WALLS_FX);
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var rtSpriteSmooth95: Null<Bool> = null;
        var rtSpriteParent95: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite2: HSprite = new HSprite(this.level.slib, "clockHourArm", n3);
        if (rtSpriteParent95 != null) {
            rtSpriteParent95.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX3, Float);
        pivot3.centerFactorY = cast(centerFactorY3, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rtSpriteSmooth95 != null) {
            hSprite2.smooth = rtSpriteSmooth95;
        }
        this.hourPointer = hSprite2;
        var hourPointer: HSprite = this.hourPointer;
        hourPointer.posChanged = true;
        x = (this.bossRoom.x + this.clockX) * 24;
        @:bypassAccessor hourPointer.x = x;
        hourPointer.posChanged = true;
        x = (this.bossRoom.y + this.clockY) * 24;
        @:bypassAccessor hourPointer.y = x;
        this.level.scroller.addChildAt(this.hourPointer, Const.DP_ROOM_WALLS_FX);
        var n4: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var rtSpriteSmooth128: Null<Bool> = null;
        var rtSpriteParent128: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite3: HSprite = new HSprite(this.level.slib, "clockCog", n4);
        if (rtSpriteParent128 != null) {
            rtSpriteParent128.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX4, Float);
        pivot4.centerFactorY = cast(centerFactorY4, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth128 != null) {
            hSprite3.smooth = rtSpriteSmooth128;
        }
        this.circleClockFixed = hSprite3;
        var circleClockFixed: HSprite = this.circleClockFixed;
        circleClockFixed.posChanged = true;
        var x3: Int = (this.bossRoom.x + this.clockX) * 24;
        @:bypassAccessor circleClockFixed.x = x3;
        circleClockFixed.posChanged = true;
        x3 = (this.bossRoom.y + this.clockY) * 24;
        @:bypassAccessor circleClockFixed.y = x3;
        this.level.scroller.addChildAt(this.circleClockFixed, Const.DP_ROOM_WALLS_BG);
        var n5: Null<Int> = 0;
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = 0.5;
        var rtSpriteSmooth161: Null<Bool> = null;
        var rtSpriteParent161: h2d.Object = null;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite4: HSprite = new HSprite(this.level.slib, "clockCircle", n5);
        if (rtSpriteParent161 != null) {
            rtSpriteParent161.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX5, Float);
        pivot5.centerFactorY = cast(centerFactorY5, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (rtSpriteSmooth161 != null) {
            hSprite4.smooth = rtSpriteSmooth161;
        }
        this.circleClockRotating = hSprite4;
        var circleClockRotating: HSprite = this.circleClockRotating;
        circleClockRotating.posChanged = true;
        var n6: Int = this.bossRoom.x + this.clockX;
        @:bypassAccessor circleClockRotating.x = n6 * 24;
        circleClockRotating.posChanged = true;
        var n7: Int = this.bossRoom.y + this.clockY;
        @:bypassAccessor circleClockRotating.y = n7 * 24;
        this.level.scroller.addChildAt(this.circleClockRotating, Const.DP_ROOM_WALLS_BG);
        for (m in this.bossRoom.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = this.bossRoom.x + m.cx;
            var mcy: Int;
            mcy = this.bossRoom.y + m.cy;
            if (m.customId == "clockRock") {
                for (i in 0...Std.int(m.width / 9.0)) {
                    super.addTile(this.groupBackProps, "clockRocks", mcx + i * 9, mcy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                }
            }
        }
        super.addBrasero((this.bossRoom.x + this.lc.cx - 10) * 24, (this.bossRoom.y + this.lc.cy + 1) * 24);
        super.addBrasero((this.bossRoom.x + this.lc.cx + 11) * 24, (this.bossRoom.y + this.lc.cy + 1) * 24);
        this.angccRotating = 3.14;
        this.angccFixed = 3.14;
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                rGrid[x + y * r.wid] = false;
            }
        }
        if (r.rType == "Boss") {
            var lc: Marker = r.getMarker("CustomDeco", "clock");
            for (y in this.clockY - 9...this.clockY + 3) {
                for (x in lc.cx - 9...lc.cx + 10) {
                    rGrid[x + y * r.wid] = true;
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
        var skyName: String = "bg/" + "sky";
        var e: h2d.Bitmap = new h2d.Bitmap(atlas.getTile(skyName, 0), p);
        e.posChanged = true;
        @:bypassAccessor e.y = -1.0;
        var vwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        @:bypassAccessor e.scaleX = ((pBounds.xMax - pBounds.xMin - vwid) * p.scrollX + vwid) / e.tile.width;
        vwid = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        @:bypassAccessor e.scaleY = ((pBounds2.yMax - pBounds2.yMin - vwid) * p.scrollY + vwid) / e.tile.height;
        e.blendMode = h2d.BlendMode.None;
        var eColor: h3d.Vector = e.color;
        @:bypassAccessor eColor.x = 0.7294117647058823;
        @:bypassAccessor eColor.y = 0.10588235294117647;
        eColor.z = 0.33725490196078434;
        eColor.w = 1.0;
        super.applyLayerConf(e, "BackgroundFar");
        p = super.createParallax(Const.DP_BACKGROUND, 0.05, cast 0);
        p.posChanged = true;
        {
            var x: Int = (this.bossRoom.x + this.lc.cx + 5) * 24;
            @:bypassAccessor p.x = x;
            p.posChanged = true;
            x = (this.bossRoom.y + this.lc.cy - 20) * 24;
            @:bypassAccessor p.y = x;
        }
        var scat: Scatterer = new Scatterer(p);
        var moonName: String = "bg/" + "clockMoon";
        var moon: h2d.Bitmap = new h2d.Bitmap(atlas.getTile(moonName, 0, 0.5, 0.5, null), scat);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        moon.blendMode = h2d.BlendMode.None;
        var tileCloud: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("clockCloud.png", hxd.res.Image); }) : hxd.res.Image).toTile().clone();
        tileCloud.setSize(Std.int(this.level.map.wid * 24 / 1.0), tileCloud.height);
        var cloudBmp: h2d.Bitmap = new h2d.Bitmap(tileCloud, null);
        cloudBmp.set_tileWrap(true);
        this.level.scroller.addChildAt(cloudBmp, Const.DP_BACKGROUND);
        var cloudX: Float = 0.0;
        super.createChildProcess((function(process: Process): Void {
            var bob: Float = Math.cos(this.ftime / 100.0) * 10.0;
            cloudBmp.posChanged = true;
            @:bypassAccessor cloudBmp.y = bob;
            cloudX += 0.4;
            cloudBmp.tile.setPosition(Std.int(cloudX), 0);
        }), null, null);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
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
        var clockBloom: HSprite = new HSprite(this.level.slib, "clockBloom", n);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(clockBloom);
        }
        var clockBloomPivot: SpritePivot = clockBloom.pivot;
        clockBloomPivot.centerFactorX = cast(centerFactorX, Float);
        clockBloomPivot.centerFactorY = cast(centerFactorY, Float);
        clockBloomPivot.usingFactor = true;
        clockBloomPivot.isUndefined = false;
        if (rtSpriteSmooth != null) {
            clockBloom.smooth = rtSpriteSmooth;
        }
        clockBloom.posChanged = true;
        @:bypassAccessor clockBloom.x = (this.bossRoom.x + this.clockX) * 24;
        clockBloom.posChanged = true;
        @:bypassAccessor clockBloom.y = (this.bossRoom.y + this.clockY) * 24;
        this.level.scroller.addChildAt(clockBloom, Const.DP_ROOM_WALLS_BG);
    }

    public override function postUpdate(): Void {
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
        var flag: Bool;
        if (this.oldSpeedMult == this.speedMult) {
            var cd2: Cooldown = this.cd;
            var value: Float = 1.0 / absSpeedMult * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(452984832)) {
                flag2 = true;
            } else {
                cd2._setCd(452984832, value, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        var _tween: Tween;
        if (flag) {
            var tw2: Tweenie = this.tw;

            _tween = tw2.create_(function(): Dynamic { return this.minutePointer.rotation; }, function(_setV: Dynamic) {
        var arg0MinutePointer: HSprite = this.minutePointer;
        arg0MinutePointer.rotation = cast(_setV, Float);
    }, null, this.minutePointer.rotation + step / 60.0 * ratio, TType.TElasticEnd, 0.2 / absSpeedMult * 1000.0);
            var tw3: Tweenie = this.tw;

            _tween = tw3.create_(function(): Dynamic { return this.hourPointer.rotation; }, function(_setV: Dynamic) {
        var arg0HourPointer: HSprite = this.hourPointer;
        arg0HourPointer.rotation = cast(_setV, Float);
    }, null, this.hourPointer.rotation + step / 720.0 * ratio, TType.TBurnOut, 0.2 / absSpeedMult * 1000.0);
        }
        this.oldSpeedMult = this.speedMult;
        this.angccFixed += this.tmod * 0.01 * this.speedMult;
        {
        var circleClockFixed4: HSprite = this.circleClockFixed;
        var n: Int = (this.bossRoom.x + this.clockX) * 24;
        var value2: Float = Math.cos(this.angccFixed);
        var circleClockFixed2: HSprite = this.circleClockFixed;
        var iPoint: h2d.col.IPoint;
        if (!circleClockFixed2.destroyed && circleClockFixed2.lib != null && circleClockFixed2.groupName != null && circleClockFixed2.frameData != null) {
            var frameData2: FrameData = circleClockFixed2.frameData;
            circleClockFixed2.rawTile.setPosition(frameData2.x, frameData2.y);
            circleClockFixed2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var owner2989 = circleClockFixed2.pivot;
            if (!owner2989.isUndefined && !owner2989.usingFactor) {
                iPoint.x = -Std.int(circleClockFixed2.pivot.coordX + realX2);
                iPoint.y = -Std.int(circleClockFixed2.pivot.coordY + realY2);
            } else {
                var owner3318 = circleClockFixed2.pivot;
                if (!owner3318.isUndefined && owner3318.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * circleClockFixed2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * circleClockFixed2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = circleClockFixed2.rawTile.width;
            var rawTileHeight: Float = circleClockFixed2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivotA: libs.heaps.slib.SpritePivot = circleClockFixed2.pivot;
            if (!pivotA.isUndefined && !pivotA.usingFactor) {
                iPoint.x = -Std.int(circleClockFixed2.pivot.coordX);
                iPoint.y = -Std.int(circleClockFixed2.pivot.coordY);
            } else {
                var pivotB: libs.heaps.slib.SpritePivot = circleClockFixed2.pivot;
                if (!pivotB.isUndefined && pivotB.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * circleClockFixed2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * circleClockFixed2.pivot.centerFactorY);
                }
            }
        }
        circleClockFixed2.rawTile.dx = iPoint.x;
        circleClockFixed2.rawTile.dy = iPoint.y;
        var x: Float = n + value2 * (circleClockFixed2.rawTile.width * 0.5 + 40.0);
        var n2: Int = (this.bossRoom.y + this.clockY) * 24;
        var value3: Float = Math.sin(this.angccFixed);
        var circleClockFixed3: HSprite = this.circleClockFixed;
        var iPoint2: h2d.col.IPoint;
        if (!circleClockFixed3.destroyed && circleClockFixed3.lib != null && circleClockFixed3.groupName != null && circleClockFixed3.frameData != null) {
            var frameData3: FrameData = circleClockFixed3.frameData;
            circleClockFixed3.rawTile.setPosition(frameData3.x, frameData3.y);
            circleClockFixed3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var owner5434 = circleClockFixed3.pivot;
            if (!owner5434.isUndefined && !owner5434.usingFactor) {
                iPoint2.x = -Std.int(circleClockFixed3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(circleClockFixed3.pivot.coordY + realY3);
            } else {
                var owner5823 = circleClockFixed3.pivot;
                if (!owner5823.isUndefined && owner5823.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * circleClockFixed3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * circleClockFixed3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = circleClockFixed3.rawTile.width;
            var rawTileHeight2: Float = circleClockFixed3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivotC: libs.heaps.slib.SpritePivot = circleClockFixed3.pivot;
            if (!pivotC.isUndefined && !pivotC.usingFactor) {
                iPoint2.x = -Std.int(circleClockFixed3.pivot.coordX);
                iPoint2.y = -Std.int(circleClockFixed3.pivot.coordY);
            } else {
                var pivotD: libs.heaps.slib.SpritePivot = circleClockFixed3.pivot;
                if (!pivotD.isUndefined && pivotD.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * circleClockFixed3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * circleClockFixed3.pivot.centerFactorY);
                }
            }
        }
        circleClockFixed3.rawTile.dx = iPoint2.x;
        circleClockFixed3.rawTile.dy = iPoint2.y;
        circleClockFixed4.x = x;
        circleClockFixed4.y = n2 + value3 * (circleClockFixed3.rawTile.width * 0.5 + 40.0);
        }
        var circleClockFixed5: HSprite = this.circleClockFixed;
        circleClockFixed5.rotation = this.angccFixed * 1.5;
        this.angccRotating += this.tmod * 0.005 * this.speedMult;
        var circleClockRotating2: HSprite = this.circleClockRotating;
        var x2: Float = (this.bossRoom.x + this.clockX + (Math.cos(this.angccRotating) * 6.0 : Float)) * 24.0;
        var y: Float = (this.bossRoom.y + this.clockY + (Math.sin(this.angccRotating) * 6.0 : Float)) * 24.0;
        circleClockRotating2.x = x2;
        circleClockRotating2.y = y;
        var circleClockRotating3: HSprite = this.circleClockRotating;
        circleClockRotating3.rotation -= this.tmod * 0.01 * this.speedMult;
        for (r in this.runes) {
            var minutePointerRotation: Float;
            minutePointerRotation = this.minutePointer.rotation;
            var value4: Float;
            value4 = r.ang - 1.57;
            var minutePointerRotation2: Float;
            minutePointerRotation2 = minutePointerRotation;
            while (minutePointerRotation2 < -3.141592653589793) {
                minutePointerRotation2 += 6.283185307179586;
            }
            while (minutePointerRotation2 > 3.141592653589793) {
                minutePointerRotation2 -= 6.283185307179586;
            }
            var value5: Float;
            value5 = value4;
            while (value5 < -3.141592653589793) {
                value5 += 6.283185307179586;
            }
            while (value5 > 3.141592653589793) {
                value5 -= 6.283185307179586;
            }
            var value6: Float;
            value6 = minutePointerRotation2 - value5;
            while (value6 < -3.141592653589793) {
                value6 += 6.283185307179586;
            }
            while (value6 > 3.141592653589793) {
                value6 -= 6.283185307179586;
            }
            r.hs.alpha = 0.2 + (value6 < 0.0 ? -value6 : value6) / 3.14 * 0.8;
        }
        for (i in 0...this.gears.length) {
            var g: { var delay: Float; var hbe: HSpriteBE; };
            g = this.gears[i];
            var cd3: Cooldown;
            cd3 = this.cd;
            var n3: Int;
            n3 = i & 4194303;
            var n4: Int;
            n4 = 411041792 | n3;
            var value7: Float;
            value7 = g.delay * this.cd.baseFps;
            var flag3: Bool;
            if (cd3.fastCheck.exists(n4)) {
                flag3 = true;
            } else {
                cd3._setCd(n4, value7, false, null);
                flag3 = false;
            }
            var flag4: Bool;
            if (!flag3) {
                var gHbe: HSpriteBE;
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
                var animManager: AnimManager;
                animManager = gHbe._animManager;
                flag4 = !(!animManager.destroyed && animManager.stack.length > 0);
            } else {
                flag4 = false;
            }
            if (flag4) {
                var tw4: Tweenie;
                tw4 = this.tw;

                _tween = tw4.create_(function(): Dynamic { return g.hbe.rotation; }, function(_setV: Dynamic): Void { g.hbe.rotation = cast(_setV, Float); }, null, g.hbe.rotation + 0.10466666666666667 * ratio, TType.TElasticEnd, 200.0);
            }
        }
    }

    public override function clear(): Void {
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object> = cast this.sbAlcovesTorches.children;
            var length: Int = sbAlcovesTorchesChildren.length;
            for (i in 0...length) {
                var e: h2d.Object;
                e = sbAlcovesTorchesChildren[i];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
        if (sbAlcovesTorches != null && sbAlcovesTorches.parent != null) {
            sbAlcovesTorches.parent.removeChild(sbAlcovesTorches);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.FxTimeKeeper);
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }
}
