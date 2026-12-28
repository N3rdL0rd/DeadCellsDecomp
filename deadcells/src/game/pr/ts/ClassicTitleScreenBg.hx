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
        super(wrapper, titleLib);
        var smooth1: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(titleLib, "titleScreen", 0, null);
        if (wrapper != null) {
            wrapper.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.bg = hSprite;
        var smooth2: Null<Bool> = null;
        var hSprite2: HSprite = new HSprite(titleLib, "titleFrontLand", 0, null);
        if (wrapper != null) {
            wrapper.addChild(hSprite2);
        }
        var pivot2: SpritePivot = hSprite2.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.front = hSprite2;
        var frontPivot: SpritePivot = this.front.pivot;
        frontPivot.centerFactorX = 0.0;
        frontPivot.centerFactorY = 1.0;
        frontPivot.usingFactor = true;
        frontPivot.isUndefined = false;
        var cdA: Cooldown = this.cd;
        var cdB: Cooldown = this.cd;
        cdA._setCd(264241152, (1.0 + Math.random() * 2.0) * cdB.baseFps, false, null);
        this.initTitleScreen();
        super.onResize();
    }

    public override function initTitleScreen(): Void {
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
            var titleLib2: SpriteLib;
            titleLib2 = this.titleLib;
            var wrapper6: h2d.Object<Dynamic>;
            wrapper6 = this.wrapper;
            if (0 < 0 || !titleLib2.groups.exists("titleFrontGrass") || (titleLib2.groups.get("titleFrontGrass") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "titleFrontGrass";
            }
            var var46: ((Int) -> Int);
            var46 = (null == null ? Std.random : null);
            var groups2: haxe.ds.StringMap<LibGroup>;
            groups2 = titleLib2.groups;
            var get2: LibGroup;
            get2 = titleLib2.groups.get("titleFrontGrass");
            var frames2: Array<Dynamic>;
            frames2 = get2.frames;
            var var40: Int;
            var40 = get2.frames.length;
            var40 = var46(get2.frames.length);
            var var431: Null<Int>;
            var431 = var40;
            if (var431 == null) {
                var431 = 0;
            }
            e = new HSprite(titleLib2, "titleFrontGrass", var431, null);
            if (wrapper6 != null) {
                wrapper6.addChild(e);
            }
            var ePivot4: SpritePivot;
            ePivot4 = e.pivot;
            ePivot4.centerFactorX = 0.0;
            ePivot4.centerFactorY = 0.0;
            ePivot4.usingFactor = true;
            ePivot4.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var ePivot5: SpritePivot;
            ePivot5 = e.pivot;
            ePivot5.centerFactorX = 0.5;
            ePivot5.centerFactorY = 0.5;
            ePivot5.usingFactor = true;
            ePivot5.isUndefined = false;
            e.alpha = 0.75 + Math.random() * 0.15000000000000002;
            var grass2: Array<{ var alpha: Float; var dr: Float; var e: HSprite; var ox: Float; var oy: Float; var r: Float; var s: Float; }>;
            grass2 = cast this.grass;
            var var48: { var alpha: Float; var dr: Float; var e: HSprite; var ox: Float; var oy: Float; var r: Float; var s: Float; };
            var48 = cast {};
            var48.e = e;
            var48.ox = Math.random() * 25.0 * (Std.random(2) * 2 - 1) + 400 * i / n;
            var48.oy = -16.0 + Math.random() * 4.0 + 26 * i / n;
            var48.s = (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1);
            var48.r = Math.random() * 0.3 * (Std.random(2) * 2 - 1);
            var48.dr = 0.04 + Math.random() * 0.07999999999999999;
            var eAlpha: Float;
            eAlpha = e.alpha;
            var48.alpha = e.alpha;
            grass2.push(var48);
        }
    }

    public override function updateTitleScreen(): Void {
        super.updateTitleScreen();
        var x: Float;
        var y: Float;
        var i: Int;
        if (!this.cd.fastCheck.exists(264241152)) {
            var cd2: Cooldown = this.cd;
            cd2._setCd(264241152, (8.0 + Math.random() * 7.0) * this.cd.baseFps, false, null);
            var var5: Int = Std.random(100);
            if (var5 < 33) {
                var bg2: HSprite;
                bg2 = this.bg;
                var var27: h2d.col.IPoint;
                if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                    var frameData2: FrameData;
                    frameData2 = bg2.frameData;
                    bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                    bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float;
                    realX2 = frameData2.realX;
                    var realY2: Float;
                    realY2 = frameData2.realY;
                    var realWid2: Float;
                    realWid2 = frameData2.realWid;
                    var realHei2: Float;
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
                    var rawTileWidth: Float;
                    rawTileWidth = bg2.rawTile.width;
                    var rawTileHeight: Float;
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
                var bg3: HSprite;
                bg3 = this.bg;
                var var144: h2d.col.IPoint;
                if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                    var frameData3: FrameData;
                    frameData3 = bg3.frameData;
                    bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                    bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                    var realX3: Float;
                    realX3 = frameData3.realX;
                    var realY3: Float;
                    realY3 = frameData3.realY;
                    var realWid3: Float;
                    realWid3 = frameData3.realWid;
                    var realHei3: Float;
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
                    var rawTileWidth2: Float;
                    rawTileWidth2 = bg3.rawTile.width;
                    var rawTileHeight2: Float;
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
                var var195: Float;
                var195 = Math.random() * 0.15000000000000002;
                y = var5 * (0.75 + var195);
                i = 0;
                var var199: Int;
                var199 = 4 + Std.random(5);
                while (i < var199) {
                    i++;
                    this.delayer.addS(null, function(): Void {

        this.addCrow(1380379, x + Math.random() * 50.0, y + Math.random() * 100.0 * (Std.random(2) * 2 - 1), -1, 0.2, Math.random() * 0.1, false);
    
        }, Math.random() * 0.3);
                }
            } else {
                x = 256.0 + Math.random() * 294.0;
                y = 366.0 + Math.random() * 34.0;
                var5 = Std.random(2) * 2 - 1;
                var vy: Float;
                vy = 0.2 + Math.random() * 0.3;
                i = 0;
                var var239: Int;
                var239 = 4 + Std.random(5);
                while (i < var239) {
                    i++;
                    this.delayer.addS(null, function(): Void {

        this.addCrow(5446174, x + Math.random() * 50.0 * (Std.random(2) * 2 - 1), y + Math.random() * 30.0 * (Std.random(2) * 2 - 1), var5, vy, 0.4, true);
    
        }, Math.random() * 0.3);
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
            var var336: Float;
            var336 = 6.28 * i1 / this.grass.length;
            var eE: HSprite;
            eE = e.e;
            var eR: Float;
            eR = e.r;
            var eDr: Float;
            eDr = e.dr;
            var var344: Float;
            var344 = Math.cos(var336 + this.ftime * 0.04);
            var var346: Float;
            var346 = eR + eDr * var344;
            var var352: Float;
            var352 = Math.sin(var336 + this.ftime * 0.01);
            eE.posChanged = true;
            eE.rotation = var346 + 0.1 * var352;
            var eE2: HSprite;
            eE2 = e.e;
            var eS: Float;
            eS = e.s;
            var var368: Float;
            var368 = Math.cos(i1 * 0.3 + var336 + this.ftime * 0.1);
            eE2.posChanged = true;
            eE2.scaleX = eS * (1.0 + 0.03 * var368);
            var eE3: HSprite;
            eE3 = e.e;
            var eS2: Float;
            eS2 = e.s;
            var var376: Float;
            var376 = (eS2 < 0.0 ? -eS2 : eS2);
            var var387: Float;
            var387 = Math.sin(i1 * 0.3 + var336 + this.ftime * 0.12);
            eE3.posChanged = true;
            eE3.scaleY = var376 * (1.0 + 0.015 * var387);
            var eE4: HSprite;
            eE4 = e.e;
            var eOx: Float;
            eOx = e.ox;
            var var403: Float;
            var403 = Math.cos(var336 + this.ftime * 0.1 + i1 * 0.2);
            eE4.posChanged = true;
            eE4.x = eOx + 0.66 * var403;
            var eE5: HSprite;
            eE5 = e.e;
            var bg4: HSprite;
            bg4 = this.bg;
            var var428: h2d.col.IPoint;
            if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
                var frameData4: FrameData;
                frameData4 = bg4.frameData;
                bg4.rawTile.setPosition(frameData4.x, frameData4.y);
                bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float;
                realX4 = frameData4.realX;
                var realY4: Float;
                realY4 = frameData4.realY;
                var realWid4: Float;
                realWid4 = frameData4.realWid;
                var realHei4: Float;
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
                var rawTileWidth3: Float;
                rawTileWidth3 = bg4.rawTile.width;
                var rawTileHeight3: Float;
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
            var rawTile2: h2d.Tile;
            rawTile2 = bg4.rawTile;
            bg4.rawTile.dx = var428.x;
            var rawTile3: h2d.Tile;
            rawTile3 = bg4.rawTile;
            bg4.rawTile.dy = var428.y;
            eE5.posChanged = true;
            var rawTile4: h2d.Tile;
            rawTile4 = bg4.rawTile;
            eE5.y = bg4.rawTile.height + e.oy;
            i1++;
        }
        i = 0;
        for (b in this.birds) {
            var off: Int;
            off = i * 2;
            var bE: HSprite;
            bE = b.e;
            var var511: Float;
            var511 = b.x + b.ox;
            var var518: Float;
            var518 = Math.cos(off + this.ftime * 0.016);
            bE.posChanged = true;
            bE.x = var511 + 8.0 * var518;
            var bE2: HSprite;
            bE2 = b.e;
            var var525: Float;
            var525 = b.y + b.oy;
            var var534: Float;
            var534 = Math.sin(off + this.ftime * 0.009);
            bE2.posChanged = true;
            bE2.y = var525 + (2 + i) * var534;
            i++;
        }
        var i2: Int = 0;
        for (l in this.leaves) {
            var var555: Float;
            var555 = i2 * 2 + 0.5 + 0.5 * Math.cos(this.ftime * 0.02);
            var var559: Float;
            var559 = var555 + Math.random() * 0.2;
            l.e.alpha = 0.8;
            var lE: HSprite;
            lE = l.e;
            var lX: Float;
            lX = l.x;
            var var569: Float;
            var569 = Math.cos(var559 + this.ftime * 0.052);
            lE.posChanged = true;
            lE.x = lX + 0.5 * var569;
            var lE2: HSprite;
            lE2 = l.e;
            var lY: Float;
            lY = l.y;
            var var580: Float;
            var580 = Math.sin(var559 + this.ftime * 0.041);
            lE2.posChanged = true;
            lE2.y = lY + 0.3 * var580;
            var lE3: HSprite;
            lE3 = l.e;
            var var590: Float;
            var590 = Math.cos(var559 + this.ftime * 0.03);
            lE3.posChanged = true;
            lE3.rotation = 0.015 * var590;
            var lE4: HSprite;
            lE4 = l.e;
            var var600: Float;
            var600 = Math.cos(var559 + this.ftime * 0.065);
            lE4.posChanged = true;
            lE4.scaleX = -(1.0 + 0.01 * var600);
            var lE5: HSprite;
            lE5 = l.e;
            var var612: Float;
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
        var __dcNs: Null<Bool> = null;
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
        if (__dcNs != null) {
            e.smooth = __dcNs;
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
        super.createChildProcess(function(e_p: Process): Void {

        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var25: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var33: Bool;
        var var2: HSprite = e;
        var alpha2: Float = var2.alpha;
        var var36: Float = (1.0 - e.alpha) * 0.04;
        var2.alpha = alpha2 + var36 * this.tmod;
        var var40: HSprite = e;
        var var57: Float = var40.x + spdMul[0] * dx * (0.9 + 0.1 * Math.cos(this.ftime * 0.03)) * this.tmod;
        var40.posChanged = true;
        var40.x = var57;
        var var58: HSprite = e;
        var var82: Float = var58.y + spdMul[0] * dy * (0.9 + 0.1 * Math.cos(this.ftime * 0.03)) * this.tmod;
        var58.posChanged = true;
        var58.y = var82;
        var var84: HSprite = e;
        var var96: Float = var84.y + 0.5 * Math.cos(this.ftime * 0.2) * this.tmod;
        var84.posChanged = true;
        var84.y = var96;
        var var98: Array<Float> = spdMul;
        var var104: Float = var98[0];
        var var106: Float = spdMul[0];
        var var112: ClassicTitleScreenBg = this;
        var98[0] = var104 + (1.0 - var106) * 0.025 * var112.tmod;
        var x2: Float = e.x;
        if (!(-20.0 >= x2)) {
            var x3: Float = e.x;
            var bg2: HSprite = this.bg;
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
            e_p.destroyed = true;
        }
    
        }, function(p: Process) {
        if (e != null && e.parent != null) {
            e.parent.removeChild(e);
        }
    }, true);
    }

    public function oceanFx(): Void {
        var i: Int = 0;
        var z: Float;
        var p: HParticle;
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
            var var201: Float = (Std.random(2) == 0 ? Math.random() * 0.6 : 0.8 + Math.random() * 0.19999999999999996);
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
        if (this.cd.fastCheck.exists(327155712)) {
            return;
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(327155712, (0.3 + Math.random() * 0.3) * this.cd.baseFps, false, null);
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
        var p: HParticle = this.pool.alloc(this.fxSbAdd, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxBlurrySmoke", (null : ((Int) -> Int)), null)), var33, var43, false, null, null);
        var rtRgbMix4: Float = 1.0;
        var var49: Float = (((16777215 : UInt) >>> 16) : UInt);
        var var25: Float = var49 + (((11557905 >>> 16) : UInt) - var49) * rtRgbMix4;
        p.r = Std.int((var25 > 0.0 ? var25 + 0.5 : (var25 < 0.0 ? var25 - 0.5 : 0.0))) / 255.0;
        var var68: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var var76: Float = var68 + (((11557905 >>> 8 & 255) : UInt) - var68) * rtRgbMix4;
        p.g = Std.int((var76 > 0.0 ? var76 + 0.5 : (var76 < 0.0 ? var76 - 0.5 : 0.0))) / 255.0;
        var var88: Float = (((16777215 : UInt) & 255) : UInt);
        var var94: Float = var88 + (((11557905 & 255) : UInt) - var88) * rtRgbMix4;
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
        var var42: Float = Math.random() * 17.0;
        var bg2: HSprite = this.bg;
        var var15: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            var pivot: SpritePivot = bg2.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX + realX2);
                var15.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = bg2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    var15.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var15 = new h2d.col.IPoint();
            var pivot3: SpritePivot = bg2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX);
                var15.y = -Std.int(bg2.pivot.coordY);
            } else {
                var pivot4: SpritePivot = bg2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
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
        var ratio: Float = 1.0;
        var var158: Float = (16777215 >>> 16 : UInt);
        var var165: Float = var158 + (((15118660 >>> 16 : UInt)) - var158) * ratio;
        p.r = Std.int((var165 > 0.0 ? var165 + 0.5 : (var165 < 0.0 ? var165 - 0.5 : 0.0))) / 255.0;
        var var180: Float = ((16777215 >>> 8 & 255) : UInt);
        var var188: Float = var180 + (((15118660 >>> 8 & 255 : UInt)) - var180) * ratio;
        p.g = Std.int((var188 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0))) / 255.0;
        var var200: Float = ((16777215 & 255) : UInt);
        var var206: Float = var200 + (((15118660 & 255 : UInt)) - var200) * ratio;
        p.b = Std.int((var206 > 0.0 ? var206 + 0.5 : (var206 < 0.0 ? var206 - 0.5 : 0.0))) / 255.0;
        p.set_lifeS(0.6 + Math.random() * 0.4);
    }

    public function dustFx(): Void {
        var i: Int = 0;
        while (i < 3) {
            i++;
            var z: Float = Math.random() * 0.9;
            var iz: Float = 1.0 - z;
            var bg2: HSprite = this.bg;
            var var18: h2d.col.IPoint;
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
            var var139: h2d.col.IPoint;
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
        var p: HParticle;
        if (bigDustAlpha > 0.0) {
            padding = 100;
            z = 0.5 + Math.random() * 0.5;
            var var54: Float = -padding;
            var bg2: HSprite = this.bg;
            var var22: h2d.col.IPoint;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var22 = new h2d.col.IPoint();
                var rtDustPivot = bg2.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var22.x = -Std.int(bg2.pivot.coordX + realX2);
                    var22.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var rtDustPivot = bg2.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var22.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var22.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = bg2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = bg2.rawTile.height;
                var22 = new h2d.col.IPoint();
                var rtDustPivot = bg2.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var22.x = -Std.int(bg2.pivot.coordX);
                    var22.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var rtDustPivot = bg2.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var22.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var22.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = var22.x;
            bg2.rawTile.dy = var22.y;
            var var127: Float = (bg2.rawTile.width:Float) + padding;
            var var131: Float = var54 + Math.random() * (var127 - var54);
            var var133: Float = -padding;
            var bg3: HSprite = this.bg;
            var var153: h2d.col.IPoint;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData3: FrameData;
                frameData3 = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var153 = new h2d.col.IPoint();
                var rtDustPivot = bg3.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var153.x = -Std.int(bg3.pivot.coordX + realX3);
                    var153.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    var rtDustPivot = bg3.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var153.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        var153.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = bg3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = bg3.rawTile.height;
                var153 = new h2d.col.IPoint();
                var rtDustPivot = bg3.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var153.x = -Std.int(bg3.pivot.coordX);
                    var153.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var rtDustPivot = bg3.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var153.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                        var153.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = var153.x;
            bg3.rawTile.dy = var153.y;
            var var221: Float = (bg3.rawTile.height:Float) + padding;
            var var225: Float = var133 + Math.random() * (var221 - var133);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("dustLensFG", (null:Int->Int), null)), var131, var225, (null:{var __alloc:Int;}), null);
            var rtMix = 1.0;
            var rtWhitevar234 = 16777215;
            var var234: Float = (rtWhitevar234 >>> 16 : UInt);
            var var240: Float = var234 + ((((bigDustColor >>> 16 : UInt))) - var234) * rtMix;
            p.r = Std.int((var240 > 0.0 ? var240 + 0.5 : (var240 < 0.0 ? var240 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar255 = 16777215;
            var var255: Float = (rtWhitevar255 >>> 8 & 255 : UInt);
            var var262: Float = var255 + ((((bigDustColor >>> 8 & 255 : UInt))) - var255) * rtMix;
            p.g = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar274 = 16777215;
            var var274: Float = (rtWhitevar274 & 255 : UInt);
            var var279: Float = var274 + (((bigDustColor & 255 : UInt)) - var274) * rtMix;
            p.b = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.5 + Math.random() * 0.25) * (0.2 + 0.8 * (1.0 - z)) * bigDustAlpha, 0.9, 1.0);
            p.scaleX = p.scaleY = 0.2 + z * (0.4 + Math.random() * 0.19999999999999996);
            p.dx = (-0.02 + Math.random() * 0.22) * (0.3 + 0.7 * z);
            p.dy = (0.06 + Math.random() * 0.24) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
        if (smallDustAlpha > 0.0) {
            padding = 100;
            z = Math.random() * 0.9;
            var var341: Float = -padding;
            var bg4: HSprite = this.bg;
            var var362: h2d.col.IPoint;
            if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
                var frameData4: FrameData;
                frameData4 = bg4.frameData;
                bg4.rawTile.setPosition(frameData4.x, frameData4.y);
                bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float;
                realX4 = frameData4.realX;
                var realY4: Float;
                realY4 = frameData4.realY;
                var realWid4: Float;
                realWid4 = frameData4.realWid;
                var realHei4: Float;
                realHei4 = frameData4.realHei;
                var362 = new h2d.col.IPoint();
                var rtDustPivot = bg4.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var362.x = -Std.int(bg4.pivot.coordX + realX4);
                    var362.y = -Std.int(bg4.pivot.coordY + realY4);
                } else {
                    var rtDustPivot = bg4.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var362.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                        var362.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float;
                rawTileWidth3 = bg4.rawTile.width;
                var rawTileHeight3: Float;
                rawTileHeight3 = bg4.rawTile.height;
                var362 = new h2d.col.IPoint();
                var rtDustPivot = bg4.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var362.x = -Std.int(bg4.pivot.coordX);
                    var362.y = -Std.int(bg4.pivot.coordY);
                } else {
                    var rtDustPivot = bg4.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var362.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                        var362.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                    }
                }
            }
            bg4.rawTile.dx = var362.x;
            bg4.rawTile.dy = var362.y;
            var var433: Float = (bg4.rawTile.width:Float) + padding;
            var var437: Float = var341 + Math.random() * (var433 - var341);
            var var439: Float = -padding;
            var bg5: HSprite = this.bg;
            var var460: h2d.col.IPoint;
            if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
                var frameData5: FrameData;
                frameData5 = bg5.frameData;
                bg5.rawTile.setPosition(frameData5.x, frameData5.y);
                bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
                var realX5: Float;
                realX5 = frameData5.realX;
                var realY5: Float;
                realY5 = frameData5.realY;
                var realWid5: Float;
                realWid5 = frameData5.realWid;
                var realHei5: Float;
                realHei5 = frameData5.realHei;
                var460 = new h2d.col.IPoint();
                var rtDustPivot = bg5.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var460.x = -Std.int(bg5.pivot.coordX + realX5);
                    var460.y = -Std.int(bg5.pivot.coordY + realY5);
                } else {
                    var rtDustPivot = bg5.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var460.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                        var460.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                var rawTileWidth4: Float;
                rawTileWidth4 = bg5.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = bg5.rawTile.height;
                var460 = new h2d.col.IPoint();
                var rtDustPivot = bg5.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var460.x = -Std.int(bg5.pivot.coordX);
                    var460.y = -Std.int(bg5.pivot.coordY);
                } else {
                    var rtDustPivot = bg5.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var460.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                        var460.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                    }
                }
            }
            bg5.rawTile.dx = var460.x;
            bg5.rawTile.dy = var460.y;
            var var531: Float = (bg5.rawTile.height:Float) + padding;
            var var535: Float = var439 + Math.random() * (var531 - var439);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", (null:Int->Int), null)), var437, var535, (null:{var __alloc:Int;}), null);
            var rtMix = 1.0;
            var rtWhitevar557 = 16777215;
            var var557: Float = (rtWhitevar557 >>> 16 : UInt);
            var var563: Float = var557 + ((((smallDustColor >>> 16 : UInt))) - var557) * rtMix;
            p.r = Std.int((var563 > 0.0 ? var563 + 0.5 : (var563 < 0.0 ? var563 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar578 = 16777215;
            var var578: Float = (rtWhitevar578 >>> 8 & 255 : UInt);
            var var586: Float = var578 + ((((smallDustColor >>> 8 & 255 : UInt))) - var578) * rtMix;
            p.g = Std.int((var586 > 0.0 ? var586 + 0.5 : (var586 < 0.0 ? var586 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar599 = 16777215;
            var var599: Float = (rtWhitevar599 & 255 : UInt);
            var var605: Float = var599 + (((smallDustColor & 255 : UInt)) - var599) * rtMix;
            p.b = Std.int((var605 > 0.0 ? var605 + 0.5 : (var605 < 0.0 ? var605 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - z)) * smallDustAlpha, 0.9, 1.0);
            p.scaleX = p.scaleY = 0.2 + z * (0.2 + Math.random() * 0.2);
            p.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
            p.dx = (-0.04 + Math.random() * 0.44) * (0.3 + 0.7 * z);
            p.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
    }

    public override function addFx(): Void {
        super.addFx();
        this.oceanFx();
        this.leavesFx();
        this.fogFx();
        this.godLights();
        this.dustFx();
        var cd2: Cooldown = this.cd;
        var var23: Float = 0.1 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(318767104)) {
            var9 = true;
        } else {
            cd2._setCd(318767104, var23, false, null);
            var9 = false;
        }
        if (!var9) {
            this.dustParticlesFX(16740671, 1.0, 16033814, 0.7);
        }
    }



}
