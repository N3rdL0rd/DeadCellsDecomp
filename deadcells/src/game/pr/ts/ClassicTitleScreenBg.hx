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
    public var crowWrapper: h2d.Object;

    public function new(wrapper: h2d.Object, titleLib: SpriteLib) {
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
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.3;
        var centerFactorY: Null<Float> = 0.5;
        var rpFiltere: Null<Bool> = null;
        var wrapper2: h2d.Object = this.wrapper;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var e: HSprite = new HSprite(this.titleLib, "titleLeaves", n2, null);
        if (wrapper2 != null) {
            wrapper2.addChild(e);
        }
        var ePivot3: SpritePivot = e.pivot;
        ePivot3.centerFactorX = cast(centerFactorX, Float);
        ePivot3.centerFactorY = cast(centerFactorY, Float);
        ePivot3.usingFactor = true;
        ePivot3.isUndefined = false;
        if (rpFiltere != null) {
            e.smooth = rpFiltere;
        }
        this.leaves.push({ e: e, x: (545 : Float), y: (251 : Float) });
        var n3: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.3;
        var centerFactorY2: Null<Float> = 0.5;
        var rpFiltere1: Null<Bool> = null;
        var wrapper3: h2d.Object = this.wrapper;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var e1: HSprite = new HSprite(this.titleLib, "titleLeaves", n3, null);
        if (wrapper3 != null) {
            wrapper3.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(centerFactorX2, Float);
        e1Pivot.centerFactorY = cast(centerFactorY2, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (rpFiltere1 != null) {
            e1.smooth = rpFiltere1;
        }
        this.leaves.push({ e: e1, x: (545 : Float), y: (251 : Float) });
        this.birds = ([] : Array<{ var e: HSprite; var ox: Float; var oy: Float; var x: Float; var y: Float; }>);
        var makeBird: ((String, Int) -> HSprite) = function(id: String, c: Int): HSprite {
        var arg0Wrapper: h2d.Object = this.wrapper;
        var rpFiltere: Null<Bool> = null;
        var e: HSprite = new HSprite(Assets.gameElements, id, 0, null);
        if (arg0Wrapper != null) {
            arg0Wrapper.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (rpFiltere != null) {
            e.smooth = rpFiltere;
        }
        e.get_anim().play(id, 99999, null);
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 0.5;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        e.get_anim().unsync();
        var anim: AnimManager = e.get_anim();
        var speed: Float = 0.15 + Math.random() * 0.05000000000000002;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
        }
        var eColor: h3d.Vector = e.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n3: Int = Std.int(cast(value, Float) * 255.0) << 24 | c;
        eColor.x = (n3 >> 16 & 255) / 255.0;
        eColor.y = (n3 >> 8 & 255) / 255.0;
        eColor.z = (n3 & 255) / 255.0;
        eColor.w = (n3 >>> 24) / 255.0;
        return e;
    };
        this.birds.push({ e: makeBird("smallBird", 8988716), x: (726 : Float), y: (312 : Float), ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push({ e: makeBird("smallBird", 8988716), x: (726 : Float), y: (312 : Float), ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push({ e: makeBird("smallBird", 8988716), x: (726 : Float), y: (312 : Float), ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push({ e: makeBird("smallBird", 8988716), x: (726 : Float), y: (312 : Float), ox: Math.random() * 10.0 * (Std.random(2) * 2 - 1), oy: Math.random() * 10.0 * (Std.random(2) * 2 - 1) });
        this.birds.push({ e: makeBird("bird", 4860736), x: (382 : Float), y: (258 : Float), ox: -5.0 + Math.random() * 18.0, oy: -10.0 + Math.random() * 20.0 });
        this.birds.push({ e: makeBird("bird", 4860736), x: (382 : Float), y: (258 : Float), ox: -5.0 + Math.random() * 18.0, oy: -10.0 + Math.random() * 20.0 });
        this.birds.push({ e: makeBird("bird", 4860736), x: (382 : Float), y: (258 : Float), ox: -5.0 + Math.random() * 18.0, oy: -10.0 + Math.random() * 20.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        e = makeBird("smallBird", 15106127);
        e.scaleX *= 0.75;
        e.scaleY *= 0.75;
        this.birds.push({ e: e, x: (545 : Float), y: (67 : Float), ox: -10.0 + Math.random() * 20.0, oy: -7.0 + Math.random() * 14.0 });
        this.crowWrapper = new h2d.Object(this.wrapper);
        var rpFilterhSprite: Null<Bool> = null;
        var wrapper4: h2d.Object = this.wrapper;
        var hSprite: HSprite = new HSprite(this.titleLib, "titleBoat", 0, null);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rpFilterhSprite != null) {
            hSprite.smooth = rpFilterhSprite;
        }
        this.boat = hSprite;
        var boatPivot: SpritePivot = this.boat.pivot;
        boatPivot.centerFactorX = 0.5;
        boatPivot.centerFactorY = 1.0;
        boatPivot.usingFactor = true;
        boatPivot.isUndefined = false;
        var rpFilterhSprite2: Null<Bool> = null;
        var wrapper5: h2d.Object = this.wrapper;
        var hSprite2: HSprite = new HSprite(this.titleLib, "titleBoat", 0, null);
        if (wrapper5 != null) {
            wrapper5.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rpFilterhSprite2 != null) {
            hSprite2.smooth = rpFilterhSprite2;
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
            var titleLib: SpriteLib = this.titleLib;
            var rpRandom: (Int -> Int) = null;
            var wrapper6: h2d.Object = this.wrapper;
            var rpFrame = 0;
            if (rpFrame < 0 || !titleLib.groups.exists("titleFrontGrass") || (titleLib.groups.get("titleFrontGrass") : LibGroup).frames.length <= rpFrame) {
                throw "Unknown group " + "titleFrontGrass";
            }
            var n4: Null<Int> = (rpRandom == null ? Std.random : rpRandom)((titleLib.groups.get("titleFrontGrass") : LibGroup).frames.length);
            var rpFiltere: Null<Bool> = null;
            if (n4 == null) {
                n4 = 0;
            }
            e = new HSprite(titleLib, "titleFrontGrass", n4, null);
            if (wrapper6 != null) {
                wrapper6.addChild(e);
            }
            var ePivot4: SpritePivot = e.pivot;
            ePivot4.centerFactorX = 0.0;
            ePivot4.centerFactorY = 0.0;
            ePivot4.usingFactor = true;
            ePivot4.isUndefined = false;
            if (rpFiltere != null) {
                e.smooth = rpFiltere;
            }
            var ePivot5: SpritePivot = e.pivot;
            ePivot5.centerFactorX = 0.5;
            ePivot5.centerFactorY = 0.5;
            ePivot5.usingFactor = true;
            ePivot5.isUndefined = false;
            e.alpha = 0.75 + Math.random() * 0.15000000000000002;
            this.grass.push({ e: e, ox: Math.random() * 25.0 * (Std.random(2) * 2 - 1) + 400 * i / n, oy: -16.0 + Math.random() * 4.0 + 26 * i / n, s: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1), r: Math.random() * 0.3 * (Std.random(2) * 2 - 1), dr: 0.04 + Math.random() * 0.07999999999999999, alpha: e.alpha });
        }
    }

    public override function updateTitleScreen(): Void {
        super.updateTitleScreen();
        if (!this.cd.fastCheck.exists(264241152)) {
            var cd2:Cooldown=this.cd;var cd3:Cooldown=this.cd;
            cd2._setCd(264241152, (8.0 + Math.random() * 7.0) * cd3.baseFps, false, null);
            if(Std.random(100)<33){
                var bg2: HSprite = this.bg;
                var iPoint: h2d.col.IPoint;
                if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                    var frameData2: FrameData = bg2.frameData;
                    bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                    bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float = frameData2.realX;
                    var realY2: Float = frameData2.realY;
                    var realWid2: Float = frameData2.realWid;
                    var realHei2: Float = frameData2.realHei;
                    iPoint = new h2d.col.IPoint();
                    var rpPivot = bg2.pivot;
                    if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                        iPoint.x = -Std.int(bg2.pivot.coordX + realX2);
                        iPoint.y = -Std.int(bg2.pivot.coordY + realY2);
                    } else {
                        var rpPivot2 = bg2.pivot;
                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                            iPoint.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                            iPoint.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float = bg2.rawTile.width;
                    var rawTileHeight: Float = bg2.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var rpPivot3 = bg2.pivot;
                    if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                        iPoint.x = -Std.int(bg2.pivot.coordX);
                        iPoint.y = -Std.int(bg2.pivot.coordY);
                    } else {
                        var rpPivot4 = bg2.pivot;
                        if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                            iPoint.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                            iPoint.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                        }
                    }
                }
                bg2.rawTile.dx = iPoint.x;
                bg2.rawTile.dy = iPoint.y;
                var x:Float = bg2.rawTile.width;
                var bg3: HSprite = this.bg;
                var iPoint2: h2d.col.IPoint;
                if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                    var frameData3: FrameData = bg3.frameData;
                    bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                    bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                    var realX3: Float = frameData3.realX;
                    var realY3: Float = frameData3.realY;
                    var realWid3: Float = frameData3.realWid;
                    var realHei3: Float = frameData3.realHei;
                    iPoint2 = new h2d.col.IPoint();
                    var rpPivot5 = bg3.pivot;
                    if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                        iPoint2.x = -Std.int(bg3.pivot.coordX + realX3);
                        iPoint2.y = -Std.int(bg3.pivot.coordY + realY3);
                    } else {
                        var rpPivot6 = bg3.pivot;
                        if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                            iPoint2.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                            iPoint2.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    var rawTileWidth2: Float = bg3.rawTile.width;
                    var rawTileHeight2: Float = bg3.rawTile.height;
                    iPoint2 = new h2d.col.IPoint();
                    var rpPivot7 = bg3.pivot;
                    if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                        iPoint2.x = -Std.int(bg3.pivot.coordX);
                        iPoint2.y = -Std.int(bg3.pivot.coordY);
                    } else {
                        var rpPivot8 = bg3.pivot;
                        if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                            iPoint2.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                            iPoint2.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                        }
                    }
                }
                bg3.rawTile.dx = iPoint2.x;
                bg3.rawTile.dy = iPoint2.y;
                var y = bg3.rawTile.height * (0.75 + ((Math.random() * 0.15000000000000002) : Float));
                for(_ in 0...(4+Std.random(5))) {
                    this.delayer.addS(null, this.addCrow.bind(1380379, x + Math.random() * 50.0, y + Math.random() * 100.0 * (Std.random(2) * 2 - 1), -1, 0.2, Math.random() * 0.1, false), Math.random()*0.3);
                }
            } else {
                var x = 256.0 + Math.random() * 294.0;
                var y = 366.0 + Math.random() * 34.0;
                var value = Std.random(2) * 2 - 1;
                var vy: Float = 0.2 + Math.random() * 0.3;
                for(_ in 0...(4+Std.random(5))) {
                    this.delayer.addS(null, this.addCrow.bind(5446174, x + Math.random() * 50.0 * (Std.random(2) * 2 - 1), y + Math.random() * 30.0 * (Std.random(2) * 2 - 1), value, vy, 0.4, true), Math.random()*0.3);
                }
            }
        }
        var boat2: HSprite = this.boat;
        var x2: Float = 429.0 + 5.0 * Math.cos(this.ftime * 0.007);
        boat2.x = x2;
        var boat3: HSprite = this.boat;
        boat3.y = 431.0;
        var boat4: HSprite = this.boat;
        var rotation: Float = 0.03 * Math.cos(1.5 + this.ftime * 0.023);
        boat4.rotation = rotation;
        var boat5: HSprite = this.boat;
        var scaleX: Float = 1.0 + 0.16 * Math.cos(this.ftime * 0.01);
        boat5.scaleX = scaleX;
        var reflection2: HSprite = this.reflection;
        reflection2.x = this.boat.x;
        reflection2.y = this.boat.y;
        var reflection3: HSprite = this.reflection;
        reflection3.rotation = this.boat.rotation;
        var reflection4: HSprite = this.reflection;
        reflection4.scaleX = this.boat.scaleX;
        var reflection5: HSprite = this.reflection;
        reflection5.scaleY = -this.boat.scaleY * 0.7;
        this.reflection.alpha = 0.18;
        var i1: Int = 0;
        for (e in this.grass) {
            var value2: Float = 6.28 * i1 / this.grass.length;
            var eE: HSprite = e.e;
            var eR: Float = e.r;
            var eDr: Float = e.dr;
            var value3: Float = eR + eDr * ((Math.cos(value2 + this.ftime * 0.04)) : Float);
            var expr158:Float = value3 + 0.1 * (Math.sin(value2 + this.ftime * 0.01));
            eE.rotation = expr158;
            var eE2: HSprite = e.e;
            var eS: Float = e.s;
            var expr163:Float = eS * (1.0 + 0.03 * (Math.cos(i1 * 0.3 + value2 + this.ftime * 0.1)));
            eE2.scaleX = expr163;
            var eE3: HSprite = e.e;
            var eS2: Float = e.s;
            var eS2_2: Float = (eS2 < 0.0 ? -eS2 : eS2);
            var expr169:Float = eS2_2 * (1.0 + 0.015 * (Math.sin(i1 * 0.3 + value2 + this.ftime * 0.12)));
            eE3.scaleY = expr169;
            var eE4: HSprite = e.e;
            var eOx: Float = e.ox;
            var expr174:Float = eOx + 0.66 * (Math.cos(value2 + this.ftime * 0.1 + i1 * 0.2));
            eE4.x = expr174;
            var eE5: HSprite = e.e;
            var bg4: HSprite = this.bg;
            var iPoint3: h2d.col.IPoint;
            if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
                var frameData4: FrameData = bg4.frameData;
                bg4.rawTile.setPosition(frameData4.x, frameData4.y);
                bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float = frameData4.realX;
                var realY4: Float = frameData4.realY;
                var realWid4: Float = frameData4.realWid;
                var realHei4: Float = frameData4.realHei;
                iPoint3 = new h2d.col.IPoint();
                var rpPivot9 = bg4.pivot;
                if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                    iPoint3.x = -Std.int(bg4.pivot.coordX + realX4);
                    iPoint3.y = -Std.int(bg4.pivot.coordY + realY4);
                } else {
                    var rpPivot10 = bg4.pivot;
                    if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                        iPoint3.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                        iPoint3.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float = bg4.rawTile.width;
                var rawTileHeight3: Float = bg4.rawTile.height;
                iPoint3 = new h2d.col.IPoint();
                var rpPivot11 = bg4.pivot;
                if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                    iPoint3.x = -Std.int(bg4.pivot.coordX);
                    iPoint3.y = -Std.int(bg4.pivot.coordY);
                } else {
                    var rpPivot12 = bg4.pivot;
                    if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                        iPoint3.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                        iPoint3.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                    }
                }
            }
            var rawTile2: h2d.Tile = bg4.rawTile;
            rawTile2.dx = iPoint3.x;
            var rawTile3: h2d.Tile = bg4.rawTile;
            rawTile3.dy = iPoint3.y;
            eE5.y = bg4.rawTile.height + e.oy;
            i1++;
        }
        var i = 0;
        for (b in this.birds) {
            var off: Int = i * 2;
            var bE: HSprite = b.e;
            var value4: Float = b.x + b.ox;
            var expr230:Float = value4 + 8.0 * (Math.cos(off + this.ftime * 0.016));
            bE.x = expr230;
            var bE2: HSprite = b.e;
            var value5: Float = b.y + b.oy;
            var expr235:Float = value5 + (2 + i) * (Math.sin(off + this.ftime * 0.009));
            bE2.y = expr235;
            i++;
        }
        var i2: Int = 0;
        for (l in this.leaves) {
            var value6: Float = ((i2 * 2 + 0.5 + 0.5 * Math.cos(this.ftime * 0.02)) : Float) + Math.random() * 0.2;
            l.e.alpha = 0.8;
            var lE: HSprite = l.e;
            var lX: Float = l.x;
            var expr247:Float = lX + 0.5 * (Math.cos(value6 + this.ftime * 0.052));
            lE.x = expr247;
            var lE2: HSprite = l.e;
            var lY: Float = l.y;
            var expr252:Float = lY + 0.3 * (Math.sin(value6 + this.ftime * 0.041));
            lE2.y = expr252;
            var lE3: HSprite = l.e;
            var expr256:Float = 0.015 * (Math.cos(value6 + this.ftime * 0.03));
            lE3.rotation = expr256;
            var lE4: HSprite = l.e;
            var expr260:Float = -(1.0 + 0.01 * (Math.cos(value6 + this.ftime * 0.065)));
            lE4.scaleX = expr260;
            var lE5: HSprite = l.e;
            var expr264:Float = 1.0 + 0.015 * (Math.sin(value6 + this.ftime * 0.052));
            lE5.scaleY = expr264;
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
        var spdMul: Float = (progressive ? 0.35 : 1.0);
        var spd: Float = 0.5 + 0.5 * (1.0 - z);
        var crowWrapper: h2d.Object = this.crowWrapper;
        var __dcNs: Null<Bool> = null;
        var e: HSprite = new HSprite(Assets.gameElements, "critterCrowFly", 0, null);
        if (crowWrapper != null) {
            crowWrapper.addChild(e);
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
        var animSpeed: Float = 0.35 + Math.random() * 0.15000000000000002;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = animSpeed;
        }
        e.get_anim().unsync();
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 0.5;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        var eColor: h3d.Vector = e.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | col;
        eColor.x = (n >> 16 & 255) / 255.0;
        eColor.y = (n >> 8 & 255) / 255.0;
        eColor.z = (n & 255) / 255.0;
        eColor.w = (n >>> 24) / 255.0;
        var scaleX: Float = (0.5 + Math.random() * 0.19999999999999996) * (1.0 - z);
        e.scaleX = scaleX;
        e.scaleY = scaleX;
        e.alpha = 0.0;
        e.scaleX *= dir;
        e.x = x;
        e.y = y;
        var dx: Float = dir * (5.0 + (Math.random() * 2.0)) * spd;
        var dy: Float = -(dx < 0.0 ? -dx : dx) * vy * (0.9 + Math.random() * 0.20000000000000007) * spd;
        super.createChildProcess(function(e_p: Process): Void {
        var iPoint: h2d.col.IPoint;
        var flag: Bool;
        var sprite: HSprite = e;
        sprite.alpha = sprite.alpha + ((1.0 - e.alpha) * 0.04) * this.tmod;
        var sprite2: HSprite = e;
        var moved2568: Float = (sprite2.x + spdMul * dx * (0.9 + 0.1 * Math.cos(this.ftime * 0.03)) * this.tmod);
        sprite2.x = moved2568;
        var sprite3: HSprite = e;
        var moved2735: Float = (sprite3.y + spdMul * dy * (0.9 + 0.1 * Math.cos(this.ftime * 0.03)) * this.tmod);
        sprite3.y = moved2735;
        var sprite4: HSprite = e;
        var moved2902: Float = (sprite4.y + 0.5 * Math.cos(this.ftime * 0.2) * this.tmod);
        sprite4.y = moved2902;
                spdMul += (1.0 - spdMul) * 0.025 * this.tmod;
        if (!(-20.0 >= e.x)) {
            var x3: Float = e.x;
            var bg2: HSprite = this.bg;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData: FrameData = bg2.frameData;
                bg2.rawTile.setPosition(frameData.x, frameData.y);
                bg2.rawTile.setSize(frameData.wid, frameData.hei);
                var realX2: Float = frameData.realX;
                var realY2: Float = frameData.realY;
                var realWid: Float = frameData.realWid;
                var realHei: Float = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var owner3817 = bg2.pivot;
                if (!owner3817.isUndefined && !owner3817.usingFactor) {
                    iPoint.x = -Std.int(bg2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var owner4142 = bg2.pivot;
                    if (!owner4142.isUndefined && owner4142.usingFactor) {
                        iPoint.x = -Std.int(realWid * bg2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bg2.rawTile.width;
                var rawTileHeight: Float = bg2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var owner4720 = bg2.pivot;
                if (!owner4720.isUndefined && !owner4720.usingFactor) {
                    iPoint.x = -Std.int(bg2.pivot.coordX);
                    iPoint.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var pv1 = bg2.pivot;
                    if (!pv1.isUndefined && pv1.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = iPoint.x;
            bg2.rawTile.dy = iPoint.y;
            flag = x3 >= bg2.rawTile.width + 20.0;
        } else {
            flag = true;
        }
        if (flag) {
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
            var value: Float = 470.0 + Math.random() * 140.0;
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", (null : ((Int) -> Int)), null)), value, 431.0 + (1.0 - z) * 66.0, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
            var pT: h2d.Tile = p.t;
            var width2: Int = pT.width;
            pT.dx = -Std.int(0.8 * pT.width);
            var height2: Int = pT.height;
            pT.dy = -Std.int(pT.height);
            p.animXr = 0.8;
            p.animYr = 1.0;
            p.colorize(16575687);
            p.setFadeS((0.7 + Math.random() * 0.20000000000000007) * (1.0 - z * 0.5), 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
            p.dx = (-2.0 + Math.random() * 2.5) * (1.0 - z);
            var dy: Float = (1.0 - z) * (0.2 + Math.random() * 0.14999999999999997);
            p.dy = dy;
            var scaleX: Float = (1.0 - z * 0.9) * (6.0 + Math.random() * 5.0);
            p.scaleX = scaleX;
            var pScaleX: Float = p.scaleX;
            p.scaleX *= Std.random(2) * 2 - 1;
            p.scaleY = 1.5 + Math.random() * 0.5;
            p.scaleMul = 0.96 + Math.random() * 0.015000000000000013;
            p.frictX = p.frictY = 0.98;
            p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
            var value2: Float = Math.random() * 0.5;
            p.set_delayS(value2);
        }
        i = 0;
        while (i < 9) {
            i++;
            var value3: Float = (Std.random(2) == 0 ? Math.random() * 0.6 : 0.8 + Math.random() * 0.19999999999999996);
            z = Math.random();
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", (null : ((Int) -> Int)), null)), value3 * 800.0, 431.0 + (1.0 - z) * 66.0, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
            var pT2: h2d.Tile = p.t;
            var width3: Int = pT2.width;
            pT2.dx = -Std.int(0.8 * pT2.width);
            var height3: Int = pT2.height;
            pT2.dy = -Std.int(pT2.height);
            p.animXr = 0.8;
            p.animYr = 1.0;
            p.colorize(16239982);
            var value4: Float = (0.7 + Math.random() * 0.20000000000000007) * (1.0 - z * 0.75);
            var value5: Float = value4 * Math.sin(3.14 * value3);
            p.setFadeS(value5, 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
            p.dx = (-2.0 + Math.random() * 2.5) * (1.0 - z);
            var dy2: Float = (1.0 - z) * (0.2 + Math.random() * 0.14999999999999997);
            p.dy = dy2;
            var scaleX2: Float = (1.0 - z * 0.9) * (4.0 + Math.random() * 5.0);
            p.scaleX = scaleX2;
            var pScaleX2: Float = p.scaleX;
            p.scaleX *= Std.random(2) * 2 - 1;
            p.scaleY = 1.0 + Math.random() * 0.5;
            p.scaleMul = 0.96 + Math.random() * 0.015000000000000013;
            p.frictX = p.frictY = 0.98;
            p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
            var value6: Float = Math.random() * 0.5;
            p.set_delayS(value6);
        }
        var value7: Float = 260.0 + Math.random() * 476.0;
        var random2: Float = Math.random();
        p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", (null : ((Int) -> Int)), null)), value7, 431.0 + random2, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        var pT3: h2d.Tile = p.t;
        pT3.dx = -Std.int(0.8 * pT3.width);
        pT3.dy = -Std.int(0.5 * pT3.height);
        p.animXr = 0.8;
        p.animYr = 0.5;
        p.colorize(16640407);
        p.setFadeS(0.4 + Math.random() * 0.29999999999999993, 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
        p.dx = -0.1 + Math.random() * 0.35;
        p.dy = Math.random() * 0.05;
        p.scaleX = 3.0 + Math.random() * 3.0;
        p.scaleX *= Std.random(2) * 2 - 1;
        p.scaleY = 1.0 + Math.random() * 0.5;
        p.scaleMul = 0.98 + Math.random() * 0.015000000000000013;
        p.frictX = p.frictY = 0.98;
        p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
        var value8: Float = Math.random() * 0.5 * p.fps;
        var value9: Float = (value8 < 0.0 ? 0.0 : value8);
        p.visible = !p.killed && value9 <= 0.0;
        p.delayF = value9;
        var value10: Float = 260.0 + Math.random() * 476.0;
        var random3: Float = Math.random();
        p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxFlatWave", (null : ((Int) -> Int)), null)), value10, 431.0 + random3, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        var pT4: h2d.Tile = p.t;
        pT4.dx = -Std.int(0.8 * pT4.width);
        pT4.dy = -Std.int(0.5 * pT4.height);
        p.animXr = 0.8;
        p.animYr = 0.5;
        p.colorize(16640407);
        p.setFadeS(0.4 + Math.random() * 0.29999999999999993, 0.5 + Math.random() * 0.19999999999999996, 0.4 + Math.random() * 0.29999999999999993);
        p.dx = -0.1 + Math.random() * 0.35;
        p.dy = Math.random() * 0.05;
        p.scaleX = 3.0 + Math.random() * 3.0;
        p.scaleX *= Std.random(2) * 2 - 1;
        p.scaleY = 1.0 + Math.random() * 0.5;
        p.scaleMul = 0.98 + Math.random() * 0.015000000000000013;
        p.frictX = p.frictY = 0.98;
        p.set_lifeS(0.7 + Math.random() * 0.30000000000000004);
        var value11: Float = Math.random() * 0.5 * p.fps;
        var value12: Float = (value11 < 0.0 ? 0.0 : value11);
        p.visible = !p.killed && value12 <= 0.0;
        p.delayF = value12;
    }

    public function leavesFx(): Void {
        if (this.cd.fastCheck.exists(327155712)) {
            return;
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(327155712, ({ var cdFps: Cooldown = this.cd; var sec: Float = 0.3 + Math.random() * 0.3; sec * cdFps.baseFps; }), false, null);
        var value: Float = 613.0 + Math.random() * 40.0;
        var value2: Float = 249.0 + Math.random() * 7.0;
        var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxPixelWhite", (null : ((Int) -> Int)), null)), value, value2, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        var animXr: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var animYr: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(animXr * pT.width);
        pT.dy = -Std.int(animYr * pT.height);
        p.animXr = animXr;
        p.animYr = animYr;
        p.setFadeS(0.7, 0.2 + Math.random() * 0.2, 0.5 + Math.random() * 0.19999999999999996);
        {
            var rtRgbMix: Float = 1.0;
            var rFrom: Float = (((16777215 : UInt) >>> 16) : UInt);
            var rMix: Float = rFrom + ((((12418906 : UInt) >>> 16) : UInt) - rFrom) * rtRgbMix;
            p.r = Std.int((rMix > 0.0 ? rMix + 0.5 : (rMix < 0.0 ? rMix - 0.5 : 0.0))) / 255.0;
            var gFrom: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var gMix: Float = gFrom + ((((12418906 : UInt) >>> 8 & 255) : UInt) - gFrom) * rtRgbMix;
            p.g = Std.int((gMix > 0.0 ? gMix + 0.5 : (gMix < 0.0 ? gMix - 0.5 : 0.0))) / 255.0;
            var bFrom: Float = (((16777215 : UInt) & 255) : UInt);
            var bMix: Float = bFrom + ((((12418906 : UInt) & 255) : UInt) - bFrom) * rtRgbMix;
            p.b = Std.int((bMix > 0.0 ? bMix + 0.5 : (bMix < 0.0 ? bMix - 0.5 : 0.0))) / 255.0;
        }
        p.gx = -(Math.random() * 0.02);
        p.gy = 0.01 + Math.random() * 0.004999999999999999;
        p.frictX = p.frictY = 0.94 + (Math.random() * 0.020000000000000018);
        p.dr = (0.03 + Math.random() * 0.05) * (Std.random(2) * 2 - 1);
        p.set_lifeS(1.0 + Math.random());
        var value3: Float = Math.random() * 0.5 * p.fps;
        var value4: Float = (value3 < 0.0 ? 0.0 : value3);
        p.visible = !p.killed && value4 <= 0.0;
        p.delayF = value4;
        var value5: Float = 613.0 + Math.random() * 10.0;
        var value6: Float = 222.0 + Math.random() * 3.0;
        p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxPixelWhite", (null : ((Int) -> Int)), null)), value5, value6, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        p.rotation = Math.random() * 6.28;
        var animXr2: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var animYr2: Float = 3.0 * (-1.0 + Math.random() * 2.0);
        var pT2: h2d.Tile = p.t;
        pT2.dx = -Std.int(animXr2 * pT2.width);
        pT2.dy = -Std.int(animYr2 * pT2.height);
        p.animXr = animXr2;
        p.animYr = animYr2;
        p.setFadeS(0.4, 0.2 + Math.random() * 0.2, 0.5 + Math.random() * 0.19999999999999996);
        {
            var rtRgbMix: Float = 1.0;
            var rFrom: Float = (((16777215 : UInt) >>> 16) : UInt);
            var rMix: Float = rFrom + ((((13143908 : UInt) >>> 16) : UInt) - rFrom) * rtRgbMix;
            p.r = Std.int((rMix > 0.0 ? rMix + 0.5 : (rMix < 0.0 ? rMix - 0.5 : 0.0))) / 255.0;
            var gFrom: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var gMix: Float = gFrom + ((((13143908 : UInt) >>> 8 & 255) : UInt) - gFrom) * rtRgbMix;
            p.g = Std.int((gMix > 0.0 ? gMix + 0.5 : (gMix < 0.0 ? gMix - 0.5 : 0.0))) / 255.0;
            var bFrom: Float = (((16777215 : UInt) & 255) : UInt);
            var bMix: Float = bFrom + ((((13143908 : UInt) & 255) : UInt) - bFrom) * rtRgbMix;
            p.b = Std.int((bMix > 0.0 ? bMix + 0.5 : (bMix < 0.0 ? bMix - 0.5 : 0.0))) / 255.0;
        }
        p.gx = -(Math.random() * 0.01);
        p.gy = 0.005 + Math.random() * 0.003;
        p.frictX = p.frictY = 0.94 + Math.random() * 0.020000000000000018;
        p.dr = (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
        p.set_lifeS(1.0 + Math.random());
        var value7: Float = Math.random() * 0.5 * p.fps;
        var value8: Float = (value7 < 0.0 ? 0.0 : value7);
        p.visible = !p.killed && value8 <= 0.0;
        p.delayF = value8;
    }

    public function fogFx(): Void {
        var value: Float = 233.0 + Math.random() * 546.0;
        var value2: Float = 417.0 + Math.random() * 33.0 * (Std.random(2) * 2 - 1);
        var p: HParticle = this.pool.alloc(this.fxSbAdd, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxBlurrySmoke", (null : ((Int) -> Int)), null)), value, value2, false, null, null);
        var rtRgbMix: Float = 1.0;
        var value3: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value4: Float = value3 + (((11557905 >>> 16) : UInt) - value3) * rtRgbMix;
        p.r = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
        var value5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value6: Float = value5 + (((11557905 >>> 8 & 255) : UInt) - value5) * rtRgbMix;
        p.g = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        var value7: Float = (((16777215 : UInt) & 255) : UInt);
        var value8: Float = value7 + (((11557905 & 255) : UInt) - value7) * rtRgbMix;
        p.b = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(0.05 + Math.random() * 0.09999999999999999, 0.6, 2.0);
        var value9: Float = Math.random() * 1.5;
        p.scaleX = p.scaleY = 2.5 + value9;
        p.dx = 0.1 + Math.random() * 0.19999999999999998;
        p.dy = -(0.02 + Math.random() * 0.18000000000000002);
        p.rotation = Math.random() * 6.28;
        p.dr = Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(1.0 + Math.random());
    }

    public function godLights(): Void {
        var value: Float = Math.random() * 17.0;
        var bg2: HSprite = this.bg;
        var iPoint: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData.x, frameData.y);
            bg2.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: SpritePivot = bg2.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(bg2.pivot.coordX + realX2);
                iPoint.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = bg2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * bg2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: SpritePivot = bg2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(bg2.pivot.coordX);
                iPoint.y = -Std.int(bg2.pivot.coordY);
            } else {
                var pivot4: SpritePivot = bg2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = iPoint.x;
        bg2.rawTile.dy = iPoint.y;
        var value2: Float = value + bg2.rawTile.width;
        var value3: Float = -67.0 + Math.random() * 234.0;
        var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxWhiteRay", (null : ((Int) -> Int)), null)), value2, value3, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        p.setFadeS(0.2 + Math.random() * 0.04999999999999999, 0.6, 0.6);
        p.scaleX = 15.0 + Math.random() * 25.0;
        p.scaleY = 4.0 + Math.random() * 2.0;
        p.scaleMul = 0.97 + Math.random() * 0.040000000000000036;
        p.rotation = 3.14 - 0.35 * (0.8 + Math.random() * 0.3999999999999999);
        {
            var rtRgbMix: Float = 1.0;
            var rFrom: Float = (((16777215 : UInt) >>> 16) : UInt);
            var rMix: Float = rFrom + ((((15118660 : UInt) >>> 16) : UInt) - rFrom) * rtRgbMix;
            p.r = Std.int((rMix > 0.0 ? rMix + 0.5 : (rMix < 0.0 ? rMix - 0.5 : 0.0))) / 255.0;
            var gFrom: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var gMix: Float = gFrom + ((((15118660 : UInt) >>> 8 & 255) : UInt) - gFrom) * rtRgbMix;
            p.g = Std.int((gMix > 0.0 ? gMix + 0.5 : (gMix < 0.0 ? gMix - 0.5 : 0.0))) / 255.0;
            var bFrom: Float = (((16777215 : UInt) & 255) : UInt);
            var bMix: Float = bFrom + ((((15118660 : UInt) & 255) : UInt) - bFrom) * rtRgbMix;
            p.b = Std.int((bMix > 0.0 ? bMix + 0.5 : (bMix < 0.0 ? bMix - 0.5 : 0.0))) / 255.0;
        }
        p.set_lifeS(0.6 + Math.random() * 0.4);
    }

    public function dustFx(): Void {
        {
            var i: Int = 0;
            while (i < 3) {
                i++;
            var z: Float = Math.random() * 0.9;
            var iz: Float = 1.0 - z;
            var bg2: HSprite = this.bg;
            var iPoint: h2d.col.IPoint;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData2: FrameData = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                iPoint = new h2d.col.IPoint();
                var owner741 = bg2.pivot;
                if (!owner741.isUndefined && !owner741.usingFactor) {
                    iPoint.x = -Std.int(bg2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var owner1060 = bg2.pivot;
                    if (!owner1060.isUndefined && owner1060.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bg2.rawTile.width;
                var rawTileHeight: Float = bg2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var pv1 = bg2.pivot;
                if (!pv1.isUndefined && !pv1.usingFactor) {
                    iPoint.x = -Std.int(bg2.pivot.coordX);
                    iPoint.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var pv2 = bg2.pivot;
                    if (!pv2.isUndefined && pv2.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = iPoint.x;
            bg2.rawTile.dy = iPoint.y;
            var rawTileWidth2: Float = bg2.rawTile.width;
            var value: Float = Math.random() * rawTileWidth2;
            var bg3: HSprite = this.bg;
            var iPoint2: h2d.col.IPoint;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData3: FrameData = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                iPoint2 = new h2d.col.IPoint();
                var owner2875 = bg3.pivot;
                if (!owner2875.isUndefined && !owner2875.usingFactor) {
                    iPoint2.x = -Std.int(bg3.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    var owner3293 = bg3.pivot;
                    if (!owner3293.isUndefined && owner3293.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth3: Float = bg3.rawTile.width;
                var rawTileHeight2: Float = bg3.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var pv3 = bg3.pivot;
                if (!pv3.isUndefined && !pv3.usingFactor) {
                    iPoint2.x = -Std.int(bg3.pivot.coordX);
                    iPoint2.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var pv4 = bg3.pivot;
                    if (!pv4.isUndefined && pv4.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = iPoint2.x;
            bg3.rawTile.dy = iPoint2.y;
            var rawTileHeight3: Float = bg3.rawTile.height;
            var value2: Float = 0.6 + Math.random() * 0.35;
            var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", (null : ((Int) -> Int)), null)), value, rawTileHeight3 * value2, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
            p.colorize(9849115);
            var value3: Float = 0.05 + Math.random() * 0.09999999999999999;
            p.scaleX = p.scaleY = value3 * iz;
            p.rotation = Math.random() * 6.28;
            var value4: Float = (0.8 + Math.random() * 0.09999999999999998) * iz;
            p.setFadeS(value4, 1.0, 1.0);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.dx = -(0.3 + Math.random() * 0.7) * iz;
            var dy: Float = (-0.15 + Math.random() * 0.25) * iz;
            p.dy = dy;
            p.gy = Math.random() * 0.005;
            p.set_lifeS(1.2 + Math.random() * 0.30000000000000004);
        }
        }
    }

    public function dustParticlesFX(bigDustColor: Int, bigDustAlpha: Float, smallDustColor: Int, smallDustAlpha: Float): Void {
        var padding: Int;
        var z: Float;
        var p: HParticle;
        if (bigDustAlpha > 0.0) {
            padding = 100;
            z = 0.5 + Math.random() * 0.5;
            var value: Float = -padding;
            var bg2: HSprite = this.bg;
            var iPoint: h2d.col.IPoint;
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
                iPoint = new h2d.col.IPoint();
                var rtDustPivot = bg2.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint.x = -Std.int(bg2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var rtDustPivot = bg2.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = bg2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = bg2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rtDustPivot = bg2.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint.x = -Std.int(bg2.pivot.coordX);
                    iPoint.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var rtDustPivot = bg2.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = iPoint.x;
            bg2.rawTile.dy = iPoint.y;
            var value2: Float = (bg2.rawTile.width:Float) + padding;
            var value3: Float = value + Math.random() * (value2 - value);
            var value4: Float = -padding;
            var bg3: HSprite = this.bg;
            var iPoint2: h2d.col.IPoint;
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
                iPoint2 = new h2d.col.IPoint();
                var rtDustPivot = bg3.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint2.x = -Std.int(bg3.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    var rtDustPivot = bg3.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = bg3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = bg3.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rtDustPivot = bg3.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint2.x = -Std.int(bg3.pivot.coordX);
                    iPoint2.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var rtDustPivot = bg3.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = iPoint2.x;
            bg3.rawTile.dy = iPoint2.y;
            var value5: Float = (bg3.rawTile.height:Float) + padding;
            var value6: Float = value4 + Math.random() * (value5 - value4);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("dustLensFG", (null:Int->Int), null)), value3, value6, (null:{var __alloc:Int;}), null);
            var rtMix = 1.0;
            var rtWhitevar234 = 16777215;
            var value7: Float = (rtWhitevar234 >>> 16 : UInt);
            var value8: Float = value7 + ((((bigDustColor >>> 16 : UInt))) - value7) * rtMix;
            p.r = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar255 = 16777215;
            var value9: Float = (rtWhitevar255 >>> 8 & 255 : UInt);
            var value10: Float = value9 + ((((bigDustColor >>> 8 & 255 : UInt))) - value9) * rtMix;
            p.g = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar274 = 16777215;
            var value11: Float = (rtWhitevar274 & 255 : UInt);
            var value12: Float = value11 + (((bigDustColor & 255 : UInt)) - value11) * rtMix;
            p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.5 + Math.random() * 0.25) * (0.2 + 0.8 * (1.0 - z)) * bigDustAlpha, 0.9, 1.0);
            p.scaleX = p.scaleY = 0.2 + z * (0.4 + Math.random() * 0.19999999999999996);
            p.dx = (-0.02 + Math.random() * 0.22) * (0.3 + 0.7 * z);
            p.dy = (0.06 + Math.random() * 0.24) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
        if (smallDustAlpha > 0.0) {
            padding = 100;
            z = Math.random() * 0.9;
            var value13: Float = -padding;
            var bg4: HSprite = this.bg;
            var iPoint3: h2d.col.IPoint;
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
                iPoint3 = new h2d.col.IPoint();
                var rtDustPivot = bg4.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint3.x = -Std.int(bg4.pivot.coordX + realX4);
                    iPoint3.y = -Std.int(bg4.pivot.coordY + realY4);
                } else {
                    var rtDustPivot = bg4.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint3.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                        iPoint3.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float;
                rawTileWidth3 = bg4.rawTile.width;
                var rawTileHeight3: Float;
                rawTileHeight3 = bg4.rawTile.height;
                iPoint3 = new h2d.col.IPoint();
                var rtDustPivot = bg4.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint3.x = -Std.int(bg4.pivot.coordX);
                    iPoint3.y = -Std.int(bg4.pivot.coordY);
                } else {
                    var rtDustPivot = bg4.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint3.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                        iPoint3.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                    }
                }
            }
            bg4.rawTile.dx = iPoint3.x;
            bg4.rawTile.dy = iPoint3.y;
            var value14: Float = (bg4.rawTile.width:Float) + padding;
            var value15: Float = value13 + Math.random() * (value14 - value13);
            var value16: Float = -padding;
            var bg5: HSprite = this.bg;
            var iPoint4: h2d.col.IPoint;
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
                iPoint4 = new h2d.col.IPoint();
                var rtDustPivot = bg5.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint4.x = -Std.int(bg5.pivot.coordX + realX5);
                    iPoint4.y = -Std.int(bg5.pivot.coordY + realY5);
                } else {
                    var rtDustPivot = bg5.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint4.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                        iPoint4.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                var rawTileWidth4: Float;
                rawTileWidth4 = bg5.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = bg5.rawTile.height;
                iPoint4 = new h2d.col.IPoint();
                var rtDustPivot = bg5.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    iPoint4.x = -Std.int(bg5.pivot.coordX);
                    iPoint4.y = -Std.int(bg5.pivot.coordY);
                } else {
                    var rtDustPivot = bg5.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        iPoint4.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                        iPoint4.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                    }
                }
            }
            bg5.rawTile.dx = iPoint4.x;
            bg5.rawTile.dy = iPoint4.y;
            var value17: Float = (bg5.rawTile.height:Float) + padding;
            var value18: Float = value16 + Math.random() * (value17 - value16);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", (null:Int->Int), null)), value15, value18, (null:{var __alloc:Int;}), null);
            var rtMix = 1.0;
            var rtWhitevar557 = 16777215;
            var value19: Float = (rtWhitevar557 >>> 16 : UInt);
            var value20: Float = value19 + ((((smallDustColor >>> 16 : UInt))) - value19) * rtMix;
            p.r = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar578 = 16777215;
            var value21: Float = (rtWhitevar578 >>> 8 & 255 : UInt);
            var value22: Float = value21 + ((((smallDustColor >>> 8 & 255 : UInt))) - value21) * rtMix;
            p.g = Std.int((value22 > 0.0 ? value22 + 0.5 : (value22 < 0.0 ? value22 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar599 = 16777215;
            var value23: Float = (rtWhitevar599 & 255 : UInt);
            var value24: Float = value23 + (((smallDustColor & 255 : UInt)) - value23) * rtMix;
            p.b = Std.int((value24 > 0.0 ? value24 + 0.5 : (value24 < 0.0 ? value24 - 0.5 : 0.0))) / 255.0;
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
        var value: Float = 0.1 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(318767104)) {
            flag = true;
        } else {
            cd2._setCd(318767104, value, false, null);
            flag = false;
        }
        if (!flag) {
            this.dustParticlesFX(16740671, 1.0, 16033814, 0.7);
        }
    }
}
