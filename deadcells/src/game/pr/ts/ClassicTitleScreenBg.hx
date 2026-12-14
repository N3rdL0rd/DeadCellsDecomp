// This file has been completely decompiled.
package pr.ts;

import libs.Process;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_20547;
import libs.Cooldown.__ClosureCtx_20550;
import libs.Cooldown.__ClosureCtx_20553;
import libs.Cooldown.CdInst;
class ClassicTitleScreenBg extends pr.TitleScreenBgBase {
    public var boat: HSprite;
    public var reflection: HSprite;
    public var leaves: Array<{ var e: HSprite; var x: Float; var y: Float; }>;
    public var birds: Array<{ var e: HSprite; var ox: Float; var oy: Float; var x: Float; var y: Float; }>;
    public var grass: Array<{ var alpha: Float; var dr: Float; var e: HSprite; var ox: Float; var oy: Float; var r: Float; var s: Float; }>;
    public var crowWrapper: h2d.Object<Dynamic>;

    public function new(wrapper: h2d.Object<Dynamic>, titleLib: SpriteLib) {
        var var67: CdInst;
        super(wrapper, titleLib);
        var hSprite: HSprite = new HSprite(titleLib, "titleScreen", 0, null);
        if (wrapper != null) {
            wrapper.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.bg = hSprite;
        var hSprite2: HSprite = new HSprite(titleLib, "titleFrontLand", 0, null);
        if (wrapper != null) {
            wrapper.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.front = hSprite2;
        var frontPivot: SpritePivot = this.front.pivot;
        frontPivot.centerFactorX = 0.0;
        frontPivot.centerFactorY = 1.0;
        frontPivot.usingFactor = true;
        frontPivot.isUndefined = false;
        var cd2: Cooldown = this.cd;
        var var55: Float = Math.ffloor((1.0 + Math.random() * 2.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var var22: CdInst = cd2._getCdObject(264241152);
        if (var22 == null || var55 >= var22.frames || !false) {
            if (var55 <= 0.0) {
                if (var22 != null) {
                    cd2.cdList.remove(var22);
                    var22.frames = 0.0;
                    var22.cb = null;
                    cd2.fastCheck.remove(var22.k);
                }
            } else {
                cd2.fastCheck.set(264241152, true);
                if (var22 != null) {
                    var22.frames = var55;
                } else {
                    cd2.cdList.push(new CdInst(264241152, var55));
                }
            }
            if (null != null) {
                if (var55 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var67 = cd2._getCdObject(264241152);
                    if (var67 == null) {
                        throw 'cannot bind onComplete(${264241152}): cooldown ${264241152} isn\'t running';
                    }
                    var67.cb = null;
                }
            }
        }
        this.initTitleScreen();
        super.onResize();
    }

    public override function initTitleScreen(): Void {
        var titleLib2: SpriteLib;
        var wrapper6: h2d.Object<Dynamic>;
        var var46: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var var40: Int;
        var var431: Null<Int>;
        var ePivot4: SpritePivot;
        var ePivot5: SpritePivot;
        var grass2: Array<{ var alpha: Float; var dr: Float; var e: HSprite; var ox: Float; var oy: Float; var r: Float; var s: Float; }>;
        var var48: { var alpha: Float; var dr: Float; var e: HSprite; var ox: Float; var oy: Float; var r: Float; var s: Float; };
        var eAlpha: Float;
        super.initTitleScreen();
        this.leaves = ([] : Array<{ var e: HSprite; var x: Float; var y: Float; }>);
        var var6: Null<Int> = 0;
        var var8: Null<Float> = 0.3;
        var var9: Null<Float> = 0.5;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var6 == null) {
            var6 = 0;
        }
        var e: HSprite = new HSprite(this.titleLib, "titleLeaves", var6, null);
        if (wrapper2 != null) {
            wrapper2.addChild(e);
        }
        var ePivot3: SpritePivot = e.pivot;
        ePivot3.centerFactorX = cast(var8, Float);
        ePivot3.centerFactorY = cast(var9, Float);
        ePivot3.usingFactor = true;
        ePivot3.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this.leaves.push(cast { e: e, x: cast 545, y: cast 251 });
        var var60: Null<Int> = 0;
        var var62: Null<Float> = 0.3;
        var var64: Null<Float> = 0.5;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        if (var64 == null) {
            var64 = 0.0;
        }
        if (var62 == null) {
            var62 = 0.0;
        }
        if (var60 == null) {
            var60 = 0;
        }
        var e1: HSprite = new HSprite(this.titleLib, "titleLeaves", var60, null);
        if (wrapper3 != null) {
            wrapper3.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(var62, Float);
        e1Pivot.centerFactorY = cast(var64, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this.leaves.push(cast { e: e1, x: cast 545, y: cast 251 });
        this.birds = ([] : Array<{ var e: HSprite; var ox: Float; var oy: Float; var x: Float; var y: Float; }>);
        var makeBird: ((String, Int) -> HSprite) = function(id: String, c: Int): HSprite {
        var arg0Wrapper: h2d.Object<Dynamic> = this.wrapper;
        var e: HSprite = new HSprite(Assets.gameElements, id, 0, null);
        if (arg0Wrapper != null) {
            arg0Wrapper.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        e.get_anim().play(id, 99999, null);
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 0.5;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        e.get_anim().unsync();
        var anim: AnimManager = e.get_anim();
        var var44: Float = 0.15 + Math.random() * 0.05000000000000002;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var44;
        }
        var eColor: h3d.Vector = e.color;
        var var28: Null<Float> = 1.0;
        if (var28 == null) {
            var28 = 1.0;
        }
        var var60: Int = Std.int(cast(var28, Float) * 255.0) << 24 | c;
        eColor.x = (var60 >> 16 & 255) / 255.0;
        eColor.y = (var60 >> 8 & 255) / 255.0;
        eColor.z = (var60 & 255) / 255.0;
        eColor.w = (var60 >>> 24) / 255.0;
        return e;
    };
        this.birds.push(cast { e: makeBird("smallBird", 8988716), x: cast 726, y: cast 312, ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push(cast { e: makeBird("smallBird", 8988716), x: cast 726, y: cast 312, ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push(cast { e: makeBird("smallBird", 8988716), x: cast 726, y: cast 312, ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push(cast { e: makeBird("smallBird", 8988716), x: cast 726, y: cast 312, ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push(cast { e: makeBird("bird", 4860736), x: cast 382, y: cast 258, ox: -5.0 + Math.random() * 18.0, oy: -10.0 + Math.random() * 20.0 });
        this.birds.push(cast { e: makeBird("bird", 4860736), x: cast 382, y: cast 258, ox: -5.0 + Math.random() * 18.0, oy: -10.0 + Math.random() * 20.0 });
        this.birds.push(cast { e: makeBird("bird", 4860736), x: cast 382, y: cast 258, ox: -5.0 + Math.random() * 18.0, oy: -10.0 + Math.random() * 20.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.posChanged = true;
        e.scaleX *= 0.75;
        e.posChanged = true;
        e.scaleY *= 0.75;
        this.birds.push(cast { e: e, x: cast 545, y: cast 67, ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        this.crowWrapper = new h2d.Object<Dynamic>(this.wrapper);
        var wrapper4: h2d.Object<Dynamic> = this.wrapper;
        var hSprite: HSprite = new HSprite(this.titleLib, "titleBoat", 0, null);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.boat = hSprite;
        var boatPivot: SpritePivot = this.boat.pivot;
        boatPivot.centerFactorX = 0.5;
        boatPivot.centerFactorY = 1.0;
        boatPivot.usingFactor = true;
        boatPivot.isUndefined = false;
        var wrapper5: h2d.Object<Dynamic> = this.wrapper;
        var hSprite2: HSprite = new HSprite(this.titleLib, "titleBoat", 0, null);
        if (wrapper5 != null) {
            wrapper5.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.reflection = hSprite2;
        var reflectionPivot: SpritePivot = this.reflection.pivot;
        reflectionPivot.centerFactorX = 0.5;
        reflectionPivot.centerFactorY = 1.0;
        reflectionPivot.usingFactor = true;
        reflectionPivot.isUndefined = false;
        this.grass = ([] : Array<{ var alpha: Float; var dr: Float; var e: HSprite; var ox: Float; var oy: Float; var r: Float; var s: Float; }>);
        var n: Int = 140;
        for (i in 0...n) {
            titleLib2 = this.titleLib;
            wrapper6 = this.wrapper;
            if (0 < 0 || !titleLib2.groups.exists("titleFrontGrass") || (titleLib2.groups.get("titleFrontGrass") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "titleFrontGrass";
            }
            var46 = (null == null ? Std.random : null);
            groups2 = titleLib2.groups;
            get2 = titleLib2.groups.get("titleFrontGrass");
            frames2 = get2.frames;
            var40 = get2.frames.length;
            var40 = var46(get2.frames.length);
            var431 = var40;
            if (var431 == null) {
                var431 = 0;
            }
            e = new HSprite(titleLib2, "titleFrontGrass", var431, null);
            if (wrapper6 != null) {
                wrapper6.addChild(e);
            }
            ePivot4 = e.pivot;
            ePivot4.centerFactorX = 0.0;
            ePivot4.centerFactorY = 0.0;
            ePivot4.usingFactor = true;
            ePivot4.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            ePivot5 = e.pivot;
            ePivot5.centerFactorX = 0.5;
            ePivot5.centerFactorY = 0.5;
            ePivot5.usingFactor = true;
            ePivot5.isUndefined = false;
            e.alpha = 0.75 + Math.random() * 0.15000000000000002;
            grass2 = cast this.grass;
            var48 = cast {};
            var48.e = e;
            var48.ox = Math.random() * 25.0 * (Std.random(2) * 2 - 1) + 400 * i / n;
            var48.oy = -16.0 + Math.random() * 4.0 + 26 * i / n;
            var48.s = (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1);
            var48.r = Math.random() * 0.3 * (Std.random(2) * 2 - 1);
            var48.dr = 0.04 + Math.random() * 0.07999999999999999;
            eAlpha = e.alpha;
            var48.alpha = e.alpha;
            grass2.push(var48);
        }
    }

    public override function updateTitleScreen(): Void {
        var var72: CdInst;
        var bg2: HSprite;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var27: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var x: Float;
        var bg3: HSprite;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var144: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var var195: Float;
        var y: Float;
        var i: Int;
        var var199: Int;
        var vy: Float;
        var var239: Int;
        var var336: Float;
        var eE: HSprite;
        var eR: Float;
        var eDr: Float;
        var var344: Float;
        var var346: Float;
        var var352: Float;
        var eE2: HSprite;
        var eS: Float;
        var var368: Float;
        var eE3: HSprite;
        var eS2: Float;
        var var376: Float;
        var var387: Float;
        var eE4: HSprite;
        var eOx: Float;
        var var403: Float;
        var eE5: HSprite;
        var bg4: HSprite;
        var frameData4: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var428: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight3: Float;
        var rawTile2: h2d.Tile;
        var rawTile3: h2d.Tile;
        var rawTile4: h2d.Tile;
        var off: Int;
        var bE: HSprite;
        var var511: Float;
        var var518: Float;
        var bE2: HSprite;
        var var525: Float;
        var var534: Float;
        var var555: Float;
        var var559: Float;
        var lE: HSprite;
        var lX: Float;
        var var569: Float;
        var lE2: HSprite;
        var lY: Float;
        var var580: Float;
        var lE3: HSprite;
        var var590: Float;
        var lE4: HSprite;
        var var600: Float;
        var lE5: HSprite;
        var var612: Float;
        super.updateTitleScreen();
        if (!this.cd.fastCheck.exists(264241152)) {
            var cd2: Cooldown = this.cd;
            var var59: Float = Math.ffloor((8.0 + Math.random() * 7.0) * this.cd.baseFps * 1000.0) / 1000.0;
            var var11: CdInst = cd2._getCdObject(264241152);
            if (var11 == null || var59 >= var11.frames || !false) {
                if (var59 <= 0.0) {
                    if (var11 != null) {
                        cd2.cdList.remove(var11);
                        var11.frames = 0.0;
                        var11.cb = null;
                        cd2.fastCheck.remove(var11.k);
                    }
                } else {
                    cd2.fastCheck.set(264241152, true);
                    if (var11 != null) {
                        var11.frames = var59;
                    } else {
                        cd2.cdList.push(new CdInst(264241152, var59));
                    }
                }
                if (null != null) {
                    if (var59 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var72 = cd2._getCdObject(264241152);
                        if (var72 == null) {
                            throw 'cannot bind onComplete(${264241152}): cooldown ${264241152} isn\'t running';
                        }
                        var72.cb = null;
                    }
                }
            }
            var var5: Int = Std.random(100);
            if (var5 < 33) {
                bg2 = this.bg;
                if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                    frameData2 = bg2.frameData;
                    bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                    bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                    realX2 = frameData2.realX;
                    realY2 = frameData2.realY;
                    realWid2 = frameData2.realWid;
                    realHei2 = frameData2.realHei;
                    var27 = new h2d.col.IPoint();
                    if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                        var27.x = -Std.int(bg2.pivot.coordX + realX2);
                        var27.y = -Std.int(bg2.pivot.coordY + realY2);
                    } else {
                        if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                            var27.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                            var27.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    rawTileWidth = bg2.rawTile.width;
                    rawTileHeight = bg2.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                        var27.x = -Std.int(bg2.pivot.coordX);
                        var27.y = -Std.int(bg2.pivot.coordY);
                    } else {
                        if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                            var27.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                        }
                    }
                }
                bg2.rawTile.dx = var27.x;
                bg2.rawTile.dy = var27.y;
                x = bg2.rawTile.width;
                bg3 = this.bg;
                if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                    frameData3 = bg3.frameData;
                    bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                    bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                    realX3 = frameData3.realX;
                    realY3 = frameData3.realY;
                    realWid3 = frameData3.realWid;
                    realHei3 = frameData3.realHei;
                    var144 = new h2d.col.IPoint();
                    if (!bg3.pivot.isUndefined && !bg3.pivot.usingFactor) {
                        var144.x = -Std.int(bg3.pivot.coordX + realX3);
                        var144.y = -Std.int(bg3.pivot.coordY + realY3);
                    } else {
                        if (!bg3.pivot.isUndefined && bg3.pivot.usingFactor) {
                            var144.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                            var144.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    rawTileWidth2 = bg3.rawTile.width;
                    rawTileHeight2 = bg3.rawTile.height;
                    var144 = new h2d.col.IPoint();
                    if (!bg3.pivot.isUndefined && !bg3.pivot.usingFactor) {
                        var144.x = -Std.int(bg3.pivot.coordX);
                        var144.y = -Std.int(bg3.pivot.coordY);
                    } else {
                        if (!bg3.pivot.isUndefined && bg3.pivot.usingFactor) {
                            var144.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                            var144.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                        }
                    }
                }
                bg3.rawTile.dx = var144.x;
                bg3.rawTile.dy = var144.y;
                var5 = bg3.rawTile.height;
                var195 = Math.random() * 0.15000000000000002;
                y = var5 * (0.75 + var195);
                i = 0;
                var199 = 4 + Std.random(5);
                while (i < var199) {
                    i++;
                    this.delayer.addS(null, (__anon_34496).bind(__ClosureCtx_20547.Ctx(this.addCrow, x + Math.random() * 50.0, y + Math.random() * 100.0 * (Std.random(2) * 2 - 1), Math.random() * 0.1)), Math.random() * 0.3);
                }
            } else {
                x = 256.0 + Math.random() * 294.0;
                y = 366.0 + Math.random() * 34.0;
                var5 = Std.random(2) * 2 - 1;
                vy = 0.2 + Math.random() * 0.3;
                i = 0;
                var239 = 4 + Std.random(5);
                while (i < var239) {
                    i++;
                    this.delayer.addS(null, (__anon_34497).bind(__ClosureCtx_20550.Ctx(this.addCrow, x + Math.random() * 50.0 * (Std.random(2) * 2 - 1), y + Math.random() * 30.0 * (Std.random(2) * 2 - 1), var5, vy)), Math.random() * 0.3);
                }
            }
        }
        var boat2: HSprite = this.boat;
        var var278: Float = 429.0 + 5.0 * Math.cos(this.ftime * 0.007);
        boat2.posChanged = true;
        boat2.x = var278;
        var boat3: HSprite = this.boat;
        boat3.posChanged = true;
        boat3.y = 431.0;
        var boat4: HSprite = this.boat;
        var var291: Float = 0.03 * Math.cos(1.5 + this.ftime * 0.023);
        boat4.posChanged = true;
        boat4.rotation = var291;
        var boat5: HSprite = this.boat;
        var var301: Float = 1.0 + 0.16 * Math.cos(this.ftime * 0.01);
        boat5.posChanged = true;
        boat5.scaleX = var301;
        var reflection2: HSprite = this.reflection;
        reflection2.posChanged = true;
        reflection2.x = this.boat.x;
        reflection2.posChanged = true;
        reflection2.y = this.boat.y;
        var reflection3: HSprite = this.reflection;
        reflection3.posChanged = true;
        reflection3.rotation = this.boat.rotation;
        var reflection4: HSprite = this.reflection;
        reflection4.posChanged = true;
        reflection4.scaleX = this.boat.scaleX;
        var reflection5: HSprite = this.reflection;
        reflection5.posChanged = true;
        var boatScaleY: Float = this.boat.scaleY;
        reflection5.scaleY = -boatScaleY * 0.7;
        this.reflection.alpha = 0.18;
        var i1: Int = 0;
        for (e in this.grass) {
            var336 = 6.28 * i1 / this.grass.length;
            eE = e.e;
            eR = e.r;
            eDr = e.dr;
            var344 = Math.cos(var336 + this.ftime * 0.04);
            var346 = eR + eDr * var344;
            var352 = Math.sin(var336 + this.ftime * 0.01);
            eE.posChanged = true;
            eE.rotation = var346 + 0.1 * var352;
            eE2 = e.e;
            eS = e.s;
            var368 = Math.cos(i1 * 0.3 + var336 + this.ftime * 0.1);
            eE2.posChanged = true;
            eE2.scaleX = eS * (1.0 + 0.03 * var368);
            eE3 = e.e;
            eS2 = e.s;
            var376 = (eS2 < 0.0 ? -eS2 : eS2);
            var387 = Math.sin(i1 * 0.3 + var336 + this.ftime * 0.12);
            eE3.posChanged = true;
            eE3.scaleY = var376 * (1.0 + 0.015 * var387);
            eE4 = e.e;
            eOx = e.ox;
            var403 = Math.cos(var336 + this.ftime * 0.1 + i1 * 0.2);
            eE4.posChanged = true;
            eE4.x = eOx + 0.66 * var403;
            eE5 = e.e;
            bg4 = this.bg;
            if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
                frameData4 = bg4.frameData;
                bg4.rawTile.setPosition(frameData4.x, frameData4.y);
                bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
                realX4 = frameData4.realX;
                realY4 = frameData4.realY;
                realWid4 = frameData4.realWid;
                realHei4 = frameData4.realHei;
                var428 = new h2d.col.IPoint();
                if (!bg4.pivot.isUndefined && !bg4.pivot.usingFactor) {
                    var428.x = -Std.int(bg4.pivot.coordX + realX4);
                    var428.y = -Std.int(bg4.pivot.coordY + realY4);
                } else {
                    if (!bg4.pivot.isUndefined && bg4.pivot.usingFactor) {
                        var428.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                        var428.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                rawTileWidth3 = bg4.rawTile.width;
                rawTileHeight3 = bg4.rawTile.height;
                var428 = new h2d.col.IPoint();
                if (!bg4.pivot.isUndefined && !bg4.pivot.usingFactor) {
                    var428.x = -Std.int(bg4.pivot.coordX);
                    var428.y = -Std.int(bg4.pivot.coordY);
                } else {
                    if (!bg4.pivot.isUndefined && bg4.pivot.usingFactor) {
                        var428.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                        var428.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                    }
                }
            }
            rawTile2 = bg4.rawTile;
            bg4.rawTile.dx = var428.x;
            rawTile3 = bg4.rawTile;
            bg4.rawTile.dy = var428.y;
            eE5.posChanged = true;
            rawTile4 = bg4.rawTile;
            eE5.y = bg4.rawTile.height + e.oy;
            i1++;
        }
        i = 0;
        for (b in this.birds) {
            off = i * 2;
            bE = b.e;
            var511 = b.x + b.ox;
            var518 = Math.cos(off + this.ftime * 0.016);
            bE.posChanged = true;
            bE.x = var511 + 8.0 * var518;
            bE2 = b.e;
            var525 = b.y + b.oy;
            var534 = Math.sin(off + this.ftime * 0.009);
            bE2.posChanged = true;
            bE2.y = var525 + (2 + i) * var534;
            i++;
        }
        var i2: Int = 0;
        for (l in this.leaves) {
            var555 = i2 * 2 + 0.5 + 0.5 * Math.cos(this.ftime * 0.02);
            var559 = var555 + Math.random() * 0.2;
            l.e.alpha = 0.8;
            lE = l.e;
            lX = l.x;
            var569 = Math.cos(var559 + this.ftime * 0.052);
            lE.posChanged = true;
            lE.x = lX + 0.5 * var569;
            lE2 = l.e;
            lY = l.y;
            var580 = Math.sin(var559 + this.ftime * 0.041);
            lE2.posChanged = true;
            lE2.y = lY + 0.3 * var580;
            lE3 = l.e;
            var590 = Math.cos(var559 + this.ftime * 0.03);
            lE3.posChanged = true;
            lE3.rotation = 0.015 * var590;
            lE4 = l.e;
            var600 = Math.cos(var559 + this.ftime * 0.065);
            lE4.posChanged = true;
            lE4.scaleX = -(1.0 + 0.01 * var600);
            lE5 = l.e;
            var612 = Math.sin(var559 + this.ftime * 0.052);
            lE5.posChanged = true;
            lE5.scaleY = 1.0 + 0.015 * var612;
            i2++;
        }
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.0): Void {
        super.blur(sigma, gain);
        for (g in this.grass) {
            g.e.alpha = 1.0;
        }
    }

    public override function unblur(): Void {
        for (g in this.grass) {
            g.e.alpha = g.alpha;
        }
    }

    public function addCrow(col: Int, x: Float, y: Float, dir: Int, vy: Float, z: Float, progressive: Bool): Void {
        var var10: hl.Bytes = new hl.Bytes(8);
        var10.setF64(0 << 3, (progressive ? 0.35 : 1.0));
        var spdMul: Array<Float> = cast hl.types.ArrayBase.allocF64(var10, 1);
        var spd: Float = 0.5 + 0.5 * (1.0 - z);
        var crowWrapper2: h2d.Object<Dynamic> = this.crowWrapper;
        var e: HSprite = new HSprite(Assets.gameElements, "critterCrowFly", 0, null);
        if (crowWrapper2 != null) {
            crowWrapper2.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        e.get_anim().play("critterCrowFly", 99999, null);
        var anim: AnimManager = e.get_anim();
        var var60: Float = 0.35 + Math.random() * 0.15000000000000002;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var60;
        }
        e.get_anim().unsync();
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 0.5;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        var eColor: h3d.Vector = e.color;
        var var37: Null<Float> = 1.0;
        if (var37 == null) {
            var37 = 1.0;
        }
        var var83: Int = Std.int(cast(var37, Float) * 255.0) << 24 | col;
        eColor.x = (var83 >> 16 & 255) / 255.0;
        eColor.y = (var83 >> 8 & 255) / 255.0;
        eColor.z = (var83 & 255) / 255.0;
        eColor.w = (var83 >>> 24) / 255.0;
        var var114: Float = (0.5 + Math.random() * 0.19999999999999996) * (1.0 - z);
        e.posChanged = true;
        e.scaleX = var114;
        e.posChanged = true;
        e.scaleY = var114;
        e.alpha = 0.0;
        e.posChanged = true;
        e.scaleX *= dir;
        e.posChanged = true;
        e.x = x;
        e.posChanged = true;
        e.y = y;
        var var127: Float = Math.random() * 2.0;
        var dx: Float = dir * (5.0 + var127) * spd;
        var dy: Float = -(dx < 0.0 ? -dx : dx) * vy * (0.9 + Math.random() * 0.20000000000000007) * spd;
        super.createChildProcess((__anon_34498).bind(__ClosureCtx_20553.Ctx(spdMul, e, dx, dy, this), _), function(p: Process) {
        if (e != null && e.parent != null) {
            e.parent.removeChild(e);
        }
    }, true);
    }

    public function oceanFx(): Void {
        var z: Float;
        var p: HParticle;
        var var201: Float;
        var i: Int = 0;
        while (i < 4) {
            i++;
            z = Math.random();
            var var36: Float = 470.0 + Math.random() * 140.0;
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", 0.0, 0.0, null, null)), var36, 431.0 + (1.0 - z) * 66.0, false, null, null);
            var pT: h2d.Tile = p.t;
            var width2: Int = pT.width;
            pT.dx = -Std.int(0.8 * pT.width);
            var height2: Int = pT.height;
            pT.dy = -Std.int(pT.height);
            p.animXr = 0.8;
            p.animYr = 1.0;
            var var58: Float = 16777215 >>> 16;
            var var64: Float = ((16575687 >>> 16) - var58) * 1.0;
            var var65: Float = var58 + var64;
            p.r = Std.int((var58 + var64 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0))) / 255.0;
            var var79: Float = 16777215 >>> 8 & 255;
            var var87: Float = var79 + ((16575687 >>> 8 & 255) - var79) * 1.0;
            p.g = Std.int((var87 > 0.0 ? var87 + 0.5 : (var87 < 0.0 ? var87 - 0.5 : 0.0))) / 255.0;
            var var99: Float = 16777215 & 255;
            var var104: Float = ((16575687 & 255) - var99) * 1.0;
            var var105: Float = var99 + var104;
            p.b = Std.int((var99 + var104 > 0.0 ? var105 + 0.5 : (var105 < 0.0 ? var105 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.7 + Math.random() * 0.20000000000000007) * (1.0 - z * 0.5), 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
            p.dx = (-2.0 + Math.random() * 2.5) * (1.0 - z);
            var var149: Float = (1.0 - z) * (0.2 + Math.random() * 0.14999999999999997);
            p.dy = var149;
            var var159: Float = (1.0 - z * 0.9) * (6.0 + Math.random() * 5.0);
            p.scaleX = var159;
            var pScaleX: Float = p.scaleX;
            p.scaleX *= Std.random(2) * 2 - 1;
            p.scaleY = 1.5 + Math.random() * 0.5;
            p.scaleMul = 0.96 + Math.random() * 0.015000000000000013;
            p.frictX = p.frictY = 0.98;
            p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
            var var188: Float = Math.random() * 0.5;
            var pFps: Int = p.fps;
            var pFps2: Float = p.fps;
            var var191: Float = var188 * pFps2;
            var var193: Float = (var188 * pFps2 < 0.0 ? 0.0 : var191);
            p.visible = !p.killed && var193 <= 0.0;
            p.delayF = var193;
        }
        i = 0;
        while (i < 9) {
            i++;
            if (Std.random(2) == 0) {
                var201 = Math.random() * 0.6;
            } else {
                var201 = 0.8 + Math.random() * 0.19999999999999996;
            }
            z = Math.random();
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", 0.0, 0.0, null, null)), var201 * 800.0, 431.0 + (1.0 - z) * 66.0, false, null, null);
            var pT2: h2d.Tile = p.t;
            var width3: Int = pT2.width;
            pT2.dx = -Std.int(0.8 * pT2.width);
            var height3: Int = pT2.height;
            pT2.dy = -Std.int(pT2.height);
            p.animXr = 0.8;
            p.animYr = 1.0;
            var var248: Float = 16777215 >>> 16;
            var var254: Float = ((16239982 >>> 16) - var248) * 1.0;
            var var255: Float = var248 + var254;
            p.r = Std.int((var248 + var254 > 0.0 ? var255 + 0.5 : (var255 < 0.0 ? var255 - 0.5 : 0.0))) / 255.0;
            var var270: Float = 16777215 >>> 8 & 255;
            var var279: Float = var270 + ((16239982 >>> 8 & 255) - var270) * 1.0;
            p.g = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
            var var292: Float = 16777215 & 255;
            var var298: Float = ((16239982 & 255) - var292) * 1.0;
            var var299: Float = var292 + var298;
            p.b = Std.int((var292 + var298 > 0.0 ? var299 + 0.5 : (var299 < 0.0 ? var299 - 0.5 : 0.0))) / 255.0;
            var var318: Float = (0.7 + Math.random() * 0.20000000000000007) * (1.0 - z * 0.75);
            var var322: Float = var318 * Math.sin(3.14 * var201);
            p.setFadeS(var322, 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
            p.dx = (-2.0 + Math.random() * 2.5) * (1.0 - z);
            var var348: Float = (1.0 - z) * (0.2 + Math.random() * 0.14999999999999997);
            p.dy = var348;
            var var358: Float = (1.0 - z * 0.9) * (4.0 + Math.random() * 5.0);
            p.scaleX = var358;
            var pScaleX2: Float = p.scaleX;
            p.scaleX *= Std.random(2) * 2 - 1;
            p.scaleY = 1.0 + Math.random() * 0.5;
            p.scaleMul = 0.96 + Math.random() * 0.015000000000000013;
            p.frictX = p.frictY = 0.98;
            p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
            var var387: Float = Math.random() * 0.5;
            var pFps3: Int = p.fps;
            var pFps4: Float = p.fps;
            var var390: Float = var387 * pFps4;
            var var392: Float = (var387 * pFps4 < 0.0 ? 0.0 : var390);
            p.visible = !p.killed && var392 <= 0.0;
            p.delayF = var392;
        }
        var var400: Float = 260.0 + Math.random() * 476.0;
        var random2: Float = Math.random();
        p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", 0.0, 0.0, null, null)), var400, 431.0 + random2, false, null, null);
        var pT3: h2d.Tile = p.t;
        pT3.dx = -Std.int(0.8 * pT3.width);
        pT3.dy = -Std.int(0.5 * pT3.height);
        p.animXr = 0.8;
        p.animYr = 0.5;
        var var438: Float = 16777215 >>> 16;
        var var445: Float = var438 + ((16640407 >>> 16) - var438) * 1.0;
        p.r = Std.int((var445 > 0.0 ? var445 + 0.5 : (var445 < 0.0 ? var445 - 0.5 : 0.0))) / 255.0;
        var var460: Float = 16777215 >>> 8 & 255;
        var var469: Float = var460 + ((16640407 >>> 8 & 255) - var460) * 1.0;
        p.g = Std.int((var469 > 0.0 ? var469 + 0.5 : (var469 < 0.0 ? var469 - 0.5 : 0.0))) / 255.0;
        var var482: Float = 16777215 & 255;
        var var489: Float = var482 + ((16640407 & 255) - var482) * 1.0;
        p.b = Std.int((var489 > 0.0 ? var489 + 0.5 : (var489 < 0.0 ? var489 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(0.4 + Math.random() * 0.29999999999999993, 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
        p.dx = -0.1 + Math.random() * 0.35;
        p.dy = Math.random() * 0.05;
        p.scaleX = 3.0 + Math.random() * 3.0;
        p.scaleX *= Std.random(2) * 2 - 1;
        p.scaleY = 1.0 + Math.random() * 0.5;
        p.scaleMul = 0.98 + Math.random() * 0.015000000000000013;
        p.frictX = p.frictY = 0.98;
        p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
        var var558: Float = Math.random() * 0.5 * p.fps;
        var var560: Float = (var558 < 0.0 ? 0.0 : var558);
        p.visible = !p.killed && var560 <= 0.0;
        p.delayF = var560;
        var var568: Float = 260.0 + Math.random() * 476.0;
        var random3: Float = Math.random();
        p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", 0.0, 0.0, null, null)), var568, 431.0 + random3, false, null, null);
        var pT4: h2d.Tile = p.t;
        pT4.dx = -Std.int(0.8 * pT4.width);
        pT4.dy = -Std.int(0.5 * pT4.height);
        p.animXr = 0.8;
        p.animYr = 0.5;
        var var608: Float = 16777215 >>> 16;
        var var615: Float = var608 + ((16640407 >>> 16) - var608) * 1.0;
        p.r = Std.int((var615 > 0.0 ? var615 + 0.5 : (var615 < 0.0 ? var615 - 0.5 : 0.0))) / 255.0;
        var var630: Float = 16777215 >>> 8 & 255;
        var var639: Float = var630 + ((16640407 >>> 8 & 255) - var630) * 1.0;
        p.g = Std.int((var639 > 0.0 ? var639 + 0.5 : (var639 < 0.0 ? var639 - 0.5 : 0.0))) / 255.0;
        var var652: Float = 16777215 & 255;
        var var659: Float = var652 + ((16640407 & 255) - var652) * 1.0;
        p.b = Std.int((var659 > 0.0 ? var659 + 0.5 : (var659 < 0.0 ? var659 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(0.4 + Math.random() * 0.29999999999999993, 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
        p.dx = -0.1 + Math.random() * 0.35;
        p.dy = Math.random() * 0.05;
        p.scaleX = 3.0 + Math.random() * 3.0;
        p.scaleX *= Std.random(2) * 2 - 1;
        p.scaleY = 1.0 + Math.random() * 0.5;
        p.scaleMul = 0.98 + Math.random() * 0.015000000000000013;
        p.frictX = p.frictY = 0.98;
        p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
        var var728: Float = Math.random() * 0.5 * p.fps;
        var var730: Float = (var728 < 0.0 ? 0.0 : var728);
        p.visible = !p.killed && var730 <= 0.0;
        p.delayF = var730;
    }

    public function leavesFx(): Void {
        var var76: CdInst;
        if (this.cd.fastCheck.exists(327155712)) {
            return;
        }
        var cd2: Cooldown = this.cd;
        var var57: Float = Math.ffloor((0.3 + Math.random() * 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
        var var12: CdInst = cd2._getCdObject(327155712);
        if (var12 == null || var57 >= var12.frames || !false) {
            if (var57 <= 0.0) {
                if (var12 != null) {
                    cd2.cdList.remove(var12);
                    var12.frames = 0.0;
                    var12.cb = null;
                    cd2.fastCheck.remove(var12.k);
                }
            } else {
                cd2.fastCheck.set(327155712, true);
                if (var12 != null) {
                    var12.frames = var57;
                } else {
                    cd2.cdList.push(new CdInst(327155712, var57));
                }
            }
            if (null != null) {
                if (var57 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var76 = cd2._getCdObject(327155712);
                    if (var76 == null) {
                        throw 'cannot bind onComplete(${327155712}): cooldown ${327155712} isn\'t running';
                    }
                    var76.cb = null;
                }
            }
        }
        var var92: Float = 613.0 + Math.random() * 40.0;
        var var96: Float = 249.0 + Math.random() * 7.0;
        var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxPixelWhite", 0.0, 0.0, null, null)), var92, var96, false, null, null);
        var var103: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var var109: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(var103 * pT.width);
        pT.dy = -Std.int(var109 * pT.height);
        p.animXr = var103;
        p.animYr = var109;
        p.setFadeS(0.7, 0.2 + Math.random() * 0.2, 0.5 + Math.random() * 0.19999999999999996);
        var var135: Float = 16777215 >>> 16;
        var var142: Float = var135 + ((12418906 >>> 16) - var135) * 1.0;
        p.r = Std.int((var142 > 0.0 ? var142 + 0.5 : (var142 < 0.0 ? var142 - 0.5 : 0.0))) / 255.0;
        var var157: Float = 16777215 >>> 8 & 255;
        var var165: Float = var157 + ((12418906 >>> 8 & 255) - var157) * 1.0;
        p.g = Std.int((var165 > 0.0 ? var165 + 0.5 : (var165 < 0.0 ? var165 - 0.5 : 0.0))) / 255.0;
        var var177: Float = 16777215 & 255;
        var var183: Float = var177 + ((12418906 & 255) - var177) * 1.0;
        p.b = Std.int((var183 > 0.0 ? var183 + 0.5 : (var183 < 0.0 ? var183 - 0.5 : 0.0))) / 255.0;
        p.gx = -(Math.random() * 0.02);
        p.gy = 0.01 + Math.random() * 0.004999999999999999;
        var var204: Float = Math.random() * 0.020000000000000018;
        p.frictX = p.frictY = 0.94 + var204;
        p.dr = (0.03 + Math.random() * 0.05) * (Std.random(2) * 2 - 1);
        p.set_lifeS(1.0 + Math.random());
        var var228: Float = Math.random() * 0.5 * p.fps;
        var var230: Float = (var228 < 0.0 ? 0.0 : var228);
        p.visible = !p.killed && var230 <= 0.0;
        p.delayF = var230;
        var var238: Float = 613.0 + Math.random() * 10.0;
        var var243: Float = 222.0 + Math.random() * 3.0;
        p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxPixelWhite", 0.0, 0.0, null, null)), var238, var243, false, null, null);
        p.rotation = Math.random() * 6.28;
        var var270: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var var277: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var pT2: h2d.Tile = p.t;
        pT2.dx = -Std.int(var270 * pT2.width);
        pT2.dy = -Std.int(var277 * pT2.height);
        p.animXr = var270;
        p.animYr = var277;
        p.setFadeS(0.4, 0.2 + Math.random() * 0.2, 0.5 + Math.random() * 0.19999999999999996);
        var var304: Float = 16777215 >>> 16;
        var var311: Float = var304 + ((13143908 >>> 16) - var304) * 1.0;
        p.r = Std.int((var311 > 0.0 ? var311 + 0.5 : (var311 < 0.0 ? var311 - 0.5 : 0.0))) / 255.0;
        var var326: Float = 16777215 >>> 8 & 255;
        var var335: Float = var326 + ((13143908 >>> 8 & 255) - var326) * 1.0;
        p.g = Std.int((var335 > 0.0 ? var335 + 0.5 : (var335 < 0.0 ? var335 - 0.5 : 0.0))) / 255.0;
        var var348: Float = 16777215 & 255;
        var var354: Float = var348 + ((13143908 & 255) - var348) * 1.0;
        p.b = Std.int((var354 > 0.0 ? var354 + 0.5 : (var354 < 0.0 ? var354 - 0.5 : 0.0))) / 255.0;
        p.gx = -(Math.random() * 0.01);
        p.gy = 0.005 + Math.random() * 0.003;
        var var375: Float = Math.random() * 0.020000000000000018;
        p.frictX = p.frictY = 0.94 + var375;
        p.dr = (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
        p.set_lifeS(1.0 + Math.random());
        var var399: Float = Math.random() * 0.5 * p.fps;
        var var401: Float = (var399 < 0.0 ? 0.0 : var399);
        p.visible = !p.killed && var401 <= 0.0;
        p.delayF = var401;
    }

    public function fogFx(): Void {
        var var33: Float = 233.0 + Math.random() * 546.0;
        var var43: Float = 417.0 + Math.random() * 33.0 * (Std.random(2) * 2 - 1);
        var p: HParticle = this.pool.alloc(this.fxSbAdd, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxBlurrySmoke", 0.0, 0.0, null, null)), var33, var43, false, null, null);
        var var49: Float = 16777215 >>> 16;
        var var25: Float = var49 + ((11557905 >>> 16) - var49) * 1.0;
        p.r = Std.int((var25 > 0.0 ? var25 + 0.5 : (var25 < 0.0 ? var25 - 0.5 : 0.0))) / 255.0;
        var var68: Float = 16777215 >>> 8 & 255;
        var var76: Float = var68 + ((11557905 >>> 8 & 255) - var68) * 1.0;
        p.g = Std.int((var76 > 0.0 ? var76 + 0.5 : (var76 < 0.0 ? var76 - 0.5 : 0.0))) / 255.0;
        var var88: Float = 16777215 & 255;
        var var94: Float = var88 + ((11557905 & 255) - var88) * 1.0;
        p.b = Std.int((var94 > 0.0 ? var94 + 0.5 : (var94 < 0.0 ? var94 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(0.05 + Math.random() * 0.09999999999999999, 0.6, 2.0);
        var var113: Float = Math.random() * 1.5;
        p.scaleX = p.scaleY = 2.5 + var113;
        p.dx = 0.1 + Math.random() * 0.19999999999999998;
        p.dy = -(0.02 + Math.random() * 0.18000000000000002);
        p.rotation = Math.random() * 6.28;
        p.dr = Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(1.0 + Math.random());
    }

    public function godLights(): Void {
        var var15: h2d.col.IPoint;
        var var42: Float = Math.random() * 17.0;
        var bg2: HSprite = this.bg;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX + realX2);
                var15.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                    var15.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var15 = new h2d.col.IPoint();
            if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX);
                var15.y = -Std.int(bg2.pivot.coordY);
            } else {
                if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = var15.x;
        bg2.rawTile.dy = var15.y;
        var var113: Float = var42 + bg2.rawTile.width;
        var var118: Float = -67.0 + Math.random() * 234.0;
        var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxWhiteRay", 0.0, 0.0, null, null)), var113, var118, false, null, null);
        p.setFadeS(0.2 + Math.random() * 0.04999999999999999, 0.6, 0.6);
        p.scaleX = 15.0 + Math.random() * 25.0;
        p.scaleY = 4.0 + Math.random() * 2.0;
        p.scaleMul = 0.97 + Math.random() * 0.040000000000000036;
        p.rotation = 3.14 - 0.35 * (0.8 + Math.random() * 0.3999999999999999);
        var var158: Float = 16777215 >>> 16;
        var var165: Float = var158 + ((15118660 >>> 16) - var158) * 1.0;
        p.r = Std.int((var165 > 0.0 ? var165 + 0.5 : (var165 < 0.0 ? var165 - 0.5 : 0.0))) / 255.0;
        var var180: Float = 16777215 >>> 8 & 255;
        var var188: Float = var180 + ((15118660 >>> 8 & 255) - var180) * 1.0;
        p.g = Std.int((var188 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0))) / 255.0;
        var var200: Float = 16777215 & 255;
        var var206: Float = var200 + ((15118660 & 255) - var200) * 1.0;
        p.b = Std.int((var206 > 0.0 ? var206 + 0.5 : (var206 < 0.0 ? var206 - 0.5 : 0.0))) / 255.0;
        p.set_lifeS(0.6 + Math.random() * 0.4);
    }

    public function dustFx(): Void {
        var var18: h2d.col.IPoint;
        var var139: h2d.col.IPoint;
        var i: Int = 0;
        while (i < 3) {
            i++;
            var z: Float = Math.random() * 0.9;
            var iz: Float = 1.0 - z;
            var bg2: HSprite = this.bg;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData2: FrameData = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var18 = new h2d.col.IPoint();
                if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                    var18.x = -Std.int(bg2.pivot.coordX + realX2);
                    var18.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                        var18.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var18.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bg2.rawTile.width;
                var rawTileHeight: Float = bg2.rawTile.height;
                var18 = new h2d.col.IPoint();
                if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                    var18.x = -Std.int(bg2.pivot.coordX);
                    var18.y = -Std.int(bg2.pivot.coordY);
                } else {
                    if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                        var18.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var18.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            var rawTile2: h2d.Tile = bg2.rawTile;
            bg2.rawTile.dx = var18.x;
            var rawTile3: h2d.Tile = bg2.rawTile;
            bg2.rawTile.dy = var18.y;
            var rawTile4: h2d.Tile = bg2.rawTile;
            var rawTileWidth2: Float = bg2.rawTile.width;
            var var119: Float = Math.random() * rawTileWidth2;
            var bg3: HSprite = this.bg;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData3: FrameData = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                var139 = new h2d.col.IPoint();
                if (!bg3.pivot.isUndefined && !bg3.pivot.usingFactor) {
                    var139.x = -Std.int(bg3.pivot.coordX + realX3);
                    var139.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    if (!bg3.pivot.isUndefined && bg3.pivot.usingFactor) {
                        var139.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        var139.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth3: Float = bg3.rawTile.width;
                var rawTileHeight2: Float = bg3.rawTile.height;
                var139 = new h2d.col.IPoint();
                if (!bg3.pivot.isUndefined && !bg3.pivot.usingFactor) {
                    var139.x = -Std.int(bg3.pivot.coordX);
                    var139.y = -Std.int(bg3.pivot.coordY);
                } else {
                    if (!bg3.pivot.isUndefined && bg3.pivot.usingFactor) {
                        var139.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                        var139.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            var rawTile5: h2d.Tile = bg3.rawTile;
            bg3.rawTile.dx = var139.x;
            var rawTile6: h2d.Tile = bg3.rawTile;
            bg3.rawTile.dy = var139.y;
            var rawTile7: h2d.Tile = bg3.rawTile;
            var rawTileHeight3: Float = bg3.rawTile.height;
            var var211: Float = 0.6 + Math.random() * 0.35;
            var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", 0.0, 0.0, null, null)), var119, rawTileHeight3 * var211, false, null, null);
            var var221: Float = 16777215 >>> 16;
            var var227: Float = ((9849115 >>> 16) - var221) * 1.0;
            var var228: Float = var221 + var227;
            p.r = Std.int((var221 + var227 > 0.0 ? var228 + 0.5 : (var228 < 0.0 ? var228 - 0.5 : 0.0))) / 255.0;
            var var243: Float = 16777215 >>> 8 & 255;
            var var251: Float = var243 + ((9849115 >>> 8 & 255) - var243) * 1.0;
            p.g = Std.int((var251 > 0.0 ? var251 + 0.5 : (var251 < 0.0 ? var251 - 0.5 : 0.0))) / 255.0;
            var var263: Float = 16777215 & 255;
            var var268: Float = ((9849115 & 255) - var263) * 1.0;
            var var269: Float = var263 + var268;
            p.b = Std.int((var263 + var268 > 0.0 ? var269 + 0.5 : (var269 < 0.0 ? var269 - 0.5 : 0.0))) / 255.0;
            var var282: Float = 0.05 + Math.random() * 0.09999999999999999;
            p.scaleX = p.scaleY = var282 * iz;
            p.rotation = Math.random() * 6.28;
            var var292: Float = (0.8 + Math.random() * 0.09999999999999998) * iz;
            p.setFadeS(var292, 1.0, 1.0);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.dx = -(0.3 + Math.random() * 0.7) * iz;
            var var318: Float = (-0.15 + Math.random() * 0.25) * iz;
            p.dy = var318;
            p.gy = Math.random() * 0.005;
            p.set_lifeS(1.2 + Math.random() * 0.30000000000000004);
        }
    }

    public function dustParticlesFX(bigDustColor: Int, bigDustAlpha: Float, smallDustColor: Int, smallDustAlpha: Float): Void {
        var padding: Int;
        var z: Float;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var22: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var153: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var p: HParticle;
        var frameData4: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var362: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight3: Float;
        var frameData5: FrameData;
        var realX5: Float;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var var460: h2d.col.IPoint;
        var rawTileWidth4: Float;
        var rawTileHeight4: Float;
        if (bigDustAlpha > 0.0) {
            padding = 100;
            z = 0.5 + Math.random() * 0.5;
            var var54: Float = -padding;
            var bg2: HSprite = this.bg;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                frameData2 = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                realX2 = frameData2.realX;
                realY2 = frameData2.realY;
                realWid2 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var22 = new h2d.col.IPoint();
                if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                    var22.x = -Std.int(bg2.pivot.coordX + realX2);
                    var22.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                        var22.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var22.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = bg2.rawTile.width;
                rawTileHeight = bg2.rawTile.height;
                var22 = new h2d.col.IPoint();
                if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                    var22.x = -Std.int(bg2.pivot.coordX);
                    var22.y = -Std.int(bg2.pivot.coordY);
                } else {
                    if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                        var22.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var22.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = var22.x;
            bg2.rawTile.dy = var22.y;
            var var127: Float = bg2.rawTile.width + padding;
            var var131: Float = var54 + Math.random() * (var127 - var54);
            var var133: Float = -padding;
            var bg3: HSprite = this.bg;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                frameData3 = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                realX3 = frameData3.realX;
                realY3 = frameData3.realY;
                realWid3 = frameData3.realWid;
                realHei3 = frameData3.realHei;
                var153 = new h2d.col.IPoint();
                if (!bg3.pivot.isUndefined && !bg3.pivot.usingFactor) {
                    var153.x = -Std.int(bg3.pivot.coordX + realX3);
                    var153.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    if (!bg3.pivot.isUndefined && bg3.pivot.usingFactor) {
                        var153.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        var153.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                rawTileWidth2 = bg3.rawTile.width;
                rawTileHeight2 = bg3.rawTile.height;
                var153 = new h2d.col.IPoint();
                if (!bg3.pivot.isUndefined && !bg3.pivot.usingFactor) {
                    var153.x = -Std.int(bg3.pivot.coordX);
                    var153.y = -Std.int(bg3.pivot.coordY);
                } else {
                    if (!bg3.pivot.isUndefined && bg3.pivot.usingFactor) {
                        var153.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                        var153.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = var153.x;
            bg3.rawTile.dy = var153.y;
            var var221: Float = bg3.rawTile.height + padding;
            var var225: Float = var133 + Math.random() * (var221 - var133);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("dustLensFG", 0.0, 0.0, null, null)), var131, var225, false, null, null);
            var var234: Float = 16777215 >>> 16;
            var var240: Float = var234 + ((bigDustColor >>> 16) - var234) * 1.0;
            p.r = Std.int((var240 > 0.0 ? var240 + 0.5 : (var240 < 0.0 ? var240 - 0.5 : 0.0))) / 255.0;
            var var255: Float = 16777215 >>> 8 & 255;
            var var262: Float = var255 + ((bigDustColor >>> 8 & 255) - var255) * 1.0;
            p.g = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) / 255.0;
            var var274: Float = 16777215 & 255;
            var var279: Float = var274 + ((bigDustColor & 255) - var274) * 1.0;
            p.b = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.5 + Math.random() * 0.25) * (0.2 + 0.8 * (1.0 - z)) * bigDustAlpha, 0.9, 1.0);
            var var309: Float = z * (0.4 + Math.random() * 0.19999999999999996);
            p.scaleX = p.scaleY = 0.2 + var309;
            p.dx = (-0.02 + Math.random() * 0.22) * (0.3 + 0.7 * z);
            p.dy = (0.06 + Math.random() * 0.24) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
        if (smallDustAlpha > 0.0) {
            padding = 100;
            z = Math.random() * 0.9;
            var var341: Float = -padding;
            var bg4: HSprite = this.bg;
            if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
                frameData4 = bg4.frameData;
                bg4.rawTile.setPosition(frameData4.x, frameData4.y);
                bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
                realX4 = frameData4.realX;
                realY4 = frameData4.realY;
                realWid4 = frameData4.realWid;
                realHei4 = frameData4.realHei;
                var362 = new h2d.col.IPoint();
                if (!bg4.pivot.isUndefined && !bg4.pivot.usingFactor) {
                    var362.x = -Std.int(bg4.pivot.coordX + realX4);
                    var362.y = -Std.int(bg4.pivot.coordY + realY4);
                } else {
                    if (!bg4.pivot.isUndefined && bg4.pivot.usingFactor) {
                        var362.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                        var362.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                rawTileWidth3 = bg4.rawTile.width;
                rawTileHeight3 = bg4.rawTile.height;
                var362 = new h2d.col.IPoint();
                if (!bg4.pivot.isUndefined && !bg4.pivot.usingFactor) {
                    var362.x = -Std.int(bg4.pivot.coordX);
                    var362.y = -Std.int(bg4.pivot.coordY);
                } else {
                    if (!bg4.pivot.isUndefined && bg4.pivot.usingFactor) {
                        var362.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                        var362.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                    }
                }
            }
            bg4.rawTile.dx = var362.x;
            bg4.rawTile.dy = var362.y;
            var var433: Float = bg4.rawTile.width + padding;
            var var437: Float = var341 + Math.random() * (var433 - var341);
            var var439: Float = -padding;
            var bg5: HSprite = this.bg;
            if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
                frameData5 = bg5.frameData;
                bg5.rawTile.setPosition(frameData5.x, frameData5.y);
                bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
                realX5 = frameData5.realX;
                realY5 = frameData5.realY;
                realWid5 = frameData5.realWid;
                realHei5 = frameData5.realHei;
                var460 = new h2d.col.IPoint();
                if (!bg5.pivot.isUndefined && !bg5.pivot.usingFactor) {
                    var460.x = -Std.int(bg5.pivot.coordX + realX5);
                    var460.y = -Std.int(bg5.pivot.coordY + realY5);
                } else {
                    if (!bg5.pivot.isUndefined && bg5.pivot.usingFactor) {
                        var460.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                        var460.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                rawTileWidth4 = bg5.rawTile.width;
                rawTileHeight4 = bg5.rawTile.height;
                var460 = new h2d.col.IPoint();
                if (!bg5.pivot.isUndefined && !bg5.pivot.usingFactor) {
                    var460.x = -Std.int(bg5.pivot.coordX);
                    var460.y = -Std.int(bg5.pivot.coordY);
                } else {
                    if (!bg5.pivot.isUndefined && bg5.pivot.usingFactor) {
                        var460.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                        var460.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                    }
                }
            }
            bg5.rawTile.dx = var460.x;
            bg5.rawTile.dy = var460.y;
            var var531: Float = bg5.rawTile.height + padding;
            var var535: Float = var439 + Math.random() * (var531 - var439);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", 0.0, 0.0, null, null)), var437, var535, false, null, null);
            var var557: Float = 16777215 >>> 16;
            var var563: Float = var557 + ((smallDustColor >>> 16) - var557) * 1.0;
            p.r = Std.int((var563 > 0.0 ? var563 + 0.5 : (var563 < 0.0 ? var563 - 0.5 : 0.0))) / 255.0;
            var var578: Float = 16777215 >>> 8 & 255;
            var var586: Float = var578 + ((smallDustColor >>> 8 & 255) - var578) * 1.0;
            p.g = Std.int((var586 > 0.0 ? var586 + 0.5 : (var586 < 0.0 ? var586 - 0.5 : 0.0))) / 255.0;
            var var599: Float = 16777215 & 255;
            var var605: Float = var599 + ((smallDustColor & 255) - var599) * 1.0;
            p.b = Std.int((var605 > 0.0 ? var605 + 0.5 : (var605 < 0.0 ? var605 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - z)) * smallDustAlpha, 0.9, 1.0);
            var var636: Float = z * (0.2 + Math.random() * 0.2);
            p.scaleX = p.scaleY = 0.2 + var636;
            p.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
            p.dx = (-0.04 + Math.random() * 0.44) * (0.3 + 0.7 * z);
            p.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
    }

    public override function addFx(): Void {
        var var9: Bool;
        var var45: CdInst;
        super.addFx();
        this.oceanFx();
        this.leavesFx();
        this.fogFx();
        this.godLights();
        this.dustFx();
        var cd2: Cooldown = this.cd;
        var var23: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(318767104)) {
            var9 = true;
        } else {
            var var26: Float = Math.ffloor(var23 * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(318767104);
            if (var13 == null || var26 >= var13.frames || !false) {
                if (var26 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(318767104, true);
                    if (var13 != null) {
                        var13.frames = var26;
                    } else {
                        cd2.cdList.push(new CdInst(318767104, var26));
                    }
                }
                if (null != null) {
                    if (var26 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var45 = cd2._getCdObject(318767104);
                        if (var45 == null) {
                            throw 'cannot bind onComplete(${318767104}): cooldown ${318767104} isn\'t running';
                        }
                        var45.cb = null;
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this.dustParticlesFX(16740671, 1.0, 16033814, 0.7);
        }
    }

    public static function __anon_34496(f: __ClosureCtx_20547): Void {
        (switch (f) { case __ClosureCtx_20547.Ctx(__param, _, _, _): __param; })(1380379, (switch (f) { case __ClosureCtx_20547.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_20547.Ctx(_, _, __param, _): __param; }), -1, 0.2, (switch (f) { case __ClosureCtx_20547.Ctx(_, _, _, __param): __param; }), false);
    }

    public static function __anon_34497(f: __ClosureCtx_20550): Void {
        (switch (f) { case __ClosureCtx_20550.Ctx(__param, _, _, _, _): __param; })(5446174, (switch (f) { case __ClosureCtx_20550.Ctx(_, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_20550.Ctx(_, _, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_20550.Ctx(_, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_20550.Ctx(_, _, _, _, __param): __param; }), 0.4, true);
    }

    public static function __anon_34498(spdMul: __ClosureCtx_20553, e: Process): Void {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var25: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var33: Bool;
        var var2: HSprite = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; });
        var alpha2: Float = var2.alpha;
        var var36: Float = (1.0 - (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; }).alpha) * 0.04;
        var2.alpha = alpha2 + var36 * (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).tmod;
        var var40: HSprite = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; });
        var var57: Float = var40.x + (switch (spdMul) { case __ClosureCtx_20553.Ctx(__param, _, _, _, _): __param; })[0] * (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, __param, _, _): __param; }) * (0.9 + 0.1 * Math.cos((switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).ftime * 0.03)) * (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).tmod;
        var40.posChanged = true;
        var40.x = var57;
        var var58: HSprite = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; });
        var var82: Float = var58.y + (switch (spdMul) { case __ClosureCtx_20553.Ctx(__param, _, _, _, _): __param; })[0] * (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, __param, _): __param; }) * (0.9 + 0.1 * Math.cos((switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).ftime * 0.03)) * (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).tmod;
        var58.posChanged = true;
        var58.y = var82;
        var var84: HSprite = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; });
        var var96: Float = var84.y + 0.5 * Math.cos((switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).ftime * 0.2) * (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).tmod;
        var84.posChanged = true;
        var84.y = var96;
        var var98: Array<Float> = (switch (spdMul) { case __ClosureCtx_20553.Ctx(__param, _, _, _, _): __param; });
        var var104: Float = var98[0];
        var var106: Float = (switch (spdMul) { case __ClosureCtx_20553.Ctx(__param, _, _, _, _): __param; })[0];
        var var112: ClassicTitleScreenBg = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; });
        var98[0] = var104 + (1.0 - var106) * 0.025 * var112.tmod;
        var x2: Float = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; }).x;
        if (!(-20.0 >= x2)) {
            var x3: Float = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, __param, _, _, _): __param; }).x;
            var bg2: HSprite = (switch (spdMul) { case __ClosureCtx_20553.Ctx(_, _, _, _, __param): __param; }).bg;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                frameData2 = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                realX2 = frameData2.realX;
                realY2 = frameData2.realY;
                realWid2 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var25 = new h2d.col.IPoint();
                if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                    var25.x = -Std.int(bg2.pivot.coordX + realX2);
                    var25.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                        var25.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var25.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = bg2.rawTile.width;
                rawTileHeight = bg2.rawTile.height;
                var25 = new h2d.col.IPoint();
                if (!bg2.pivot.isUndefined && !bg2.pivot.usingFactor) {
                    var25.x = -Std.int(bg2.pivot.coordX);
                    var25.y = -Std.int(bg2.pivot.coordY);
                } else {
                    if (!bg2.pivot.isUndefined && bg2.pivot.usingFactor) {
                        var25.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var25.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = var25.x;
            bg2.rawTile.dy = var25.y;
            var33 = x3 >= bg2.rawTile.width + 20.0;
        } else {
            var33 = true;
        }
        if (var33) {
            e.destroyed = true;
        }
    }
}
