// This file has been completely decompiled.
package en.inter;

import achievements.EAchievement;
import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Elevator extends en.Interactive {
    public static var __eclids: Array<Int> = [63654, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Elevator);

    public var cbmpFront: h2d.Mask;
    public var cbmpBack: h2d.Mask;
    public var mainChainsLeft: HSpriteBatch;
    public var mainChainsRight: HSpriteBatch;
    public var bgChains: HSpriteBatch;
    public var chainOffset: Float;
    public var mainShakeAmp: Float;
    public var bgShakeAmp: Float;
    public var speed: Float;
    public var maxSpeed: Float;
    public var acceleration: Float;
    public var moveDir: Int;
    public var ty: Float;
    public var cWid: Int;
    public var lastCy: Int;
    public var snappeds: Array<Entity>;
    public var xLeft: Int;
    public var xRight: Int;
    public var yTop: Int;
    public var yBottom: Int;
    public var oldFootY: Float;
    public var offSetLeft: Int;
    public var offSetRight: Int;
    public var canJumpThrough: Bool;
    public var elevatorShakeFactor: Float;
    public var sfxElevatorStart: hxd.res.Sound;
    public var sfxElevatorLoop: hxd.res.Sound;
    public var sfxElevatorStop: hxd.res.Sound;
    public var sprLayer: Int;
    public var middleChainLayer: Int;
    public var sideChainLayer: Int;
    public var chainsIsVisible: Bool;
    public var chainsCullingBound: h2d.col.Bounds;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        var var89: Int;
        var var109: Float;
        this.sideChainLayer = Const.DP_FOREGROUND;
        this.middleChainLayer = Const.DP_ROOM_BACK;
        this.sprLayer = Const.DP_FOREGROUND;
        this.sfxElevatorStop = (cast hxd.Res.get_loader().loadCache("sfx/inter/elevator_stop.wav", hxd.res.Sound) : hxd.res.Sound);
        this.sfxElevatorLoop = (cast hxd.Res.get_loader().loadCache("sfx/inter/elevator_loop.wav", hxd.res.Sound) : hxd.res.Sound);
        this.sfxElevatorStart = (cast hxd.Res.get_loader().loadCache("sfx/inter/elevator.wav", hxd.res.Sound) : hxd.res.Sound);
        this.elevatorShakeFactor = 1.0;
        this.canJumpThrough = true;
        this.acceleration = 0.01;
        this.maxSpeed = 2.2;
        super(lvl, 0, 0);
        super.setPosPixel((x + w * 0.5) * 24.0, (y + h) * 24);
        this.cy--;
        this.yr = 1.0;
        this.oldFootY = (this.cy + this.yr) * 24.0;
        var var20: Array<Entity> = ([] : Array<Entity>);
        var20[31] = cast null;
        this.snappeds = var20;
        this.triggerability = Triggerability.Always;
        this.cWid = w;
        this.frict = 0.0;
        this.mainShakeAmp = 0.0;
        this.bgShakeAmp = 0.0;
        this.xLeft = x;
        this.xRight = x + w - 1;
        this.yTop = y;
        this.yBottom = y + h - 1;
        this.isAlwaysUpdated = true;
        this.radius = this.cWid * 0.35 * 24.0;
        this.hei = this.radius * 2.0;
        if (initAtTop) {
            var89 = this.yTop;
        } else {
            var89 = this.yBottom;
        }
        this.cy = var89;
        this.lastCy = this.cy;
        this.ty = (this.cy + 1) * 24;
        super.initLife(10000.0, null);
        super.setAffectS(22, 99999.0, 0.0, null);
        var var107: Float = (this.yBottom - this.yTop + 1) / 15.0;
        var maxSpeed2: Float = this.maxSpeed;
        if (var107 < 2.0) {
            var109 = 2.0;
        } else {
            if (maxSpeed2 < var107) {
                var109 = maxSpeed2;
            } else {
                var109 = var107;
            }
        }
        this.speed = var109;
        super.disableAllPhysics();
        this.colLayer = 0;
    }

    public function getYTop(): Int {
        return this.yTop;
    }

    public function setYTop(v: Int): Int {
        this.yTop = v;
        return v;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 0, this.sprLayer, null, null, null);
        super.set_easeSpritePos(true);
        this.renderPlatform();
        this.initChains();
    }

    public function initChains(): Void {
        var var2: LevelMap;
        var var73: LevelMap;
        var ceilY2: Int;
        var var78: LevelMap;
        var var106: LevelMap;
        var var121: LevelMap;
        var var135: LevelMap;
        var assetsGameElements2: SpriteLib;
        var bgChains2: HSpriteBatch;
        var var52: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var var53: Null<Int>;
        var tile2: h2d.Tile;
        var e: HSpriteBE;
        var ePivot: SpritePivot;
        var ePivot2: SpritePivot;
        var var351: LevelMap;
        var assetsGameElements3: SpriteLib;
        var mainChainsLeft2: HSpriteBatch;
        var var377: ((Int) -> Int);
        var groups3: haxe.ds.StringMap<LibGroup>;
        var get3: LibGroup;
        var frames3: Array<Dynamic>;
        var var385: Null<Int>;
        var tile3: h2d.Tile;
        var e1: HSpriteBE;
        var e1Pivot: SpritePivot;
        var e1Pivot2: SpritePivot;
        var var442: LevelMap;
        var assetsGameElements4: SpriteLib;
        var mainChainsRight2: HSpriteBatch;
        var var469: ((Int) -> Int);
        var groups4: haxe.ds.StringMap<LibGroup>;
        var get4: LibGroup;
        var frames4: Array<Dynamic>;
        var var477: Null<Int>;
        var tile4: h2d.Tile;
        var hSpriteBE: HSpriteBE;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var ceilY: Int = var2.getCeilY(this.xLeft, this.yTop, null, null);
        var var71: Int = this.xRight + 1;
        for (xs in this.xLeft...var71) {
            if (this._level == null) {
                var73 = null;
            } else {
                var73 = this._level.map;
            }
            ceilY2 = var73.getCeilY(xs, this.yTop, null, null);
            if (ceilY2 < ceilY) {
                if (this._level == null) {
                    var78 = null;
                } else {
                    var78 = this._level.map;
                }
                ceilY = var78.getCeilY(xs, this.yTop, null, null);
            }
        }
        var hChain: Int = this.yBottom - ceilY + 2;
        this.cbmpFront = new h2d.Mask(this.cWid * 24, (hChain - 1) * 24, null);
        var cbmpFront2: h2d.Mask = this.cbmpFront;
        cbmpFront2.posChanged = true;
        cbmpFront2.x = this.xLeft * 24;
        cbmpFront2.posChanged = true;
        cbmpFront2.y = ceilY * 24;
        this._level.scroller.addChildAt(this.cbmpFront, this.middleChainLayer);
        if (this._level == null) {
            var106 = null;
        } else {
            var106 = this._level.map;
        }
        var ceilMid: Int = var106.getCeilY(this.xLeft + (this.cWid >> 1), this.yTop, null, null);
        if ((this.cWid : Int) % 2 == 0) {
            if (this._level == null) {
                var121 = null;
            } else {
                var121 = this._level.map;
            }
            var ceilY3: Int = var121.getCeilY(this.xLeft + (this.cWid >> 1) - 1, this.yTop, null, null);
            if (ceilY3 < ceilMid) {
                if (this._level == null) {
                    var135 = null;
                } else {
                    var135 = this._level.map;
                }
                ceilMid = var135.getCeilY(this.xLeft + (this.cWid >> 1) - 1, this.yTop, null, null);
            }
        }
        var var151: Int = this.yBottom - ceilMid + 2;
        this.cbmpBack = new h2d.Mask(this.cWid * 24, (var151 - 1) * 24, null);
        var cbmpBack2: h2d.Mask = this.cbmpBack;
        cbmpBack2.posChanged = true;
        cbmpBack2.x = this.xLeft * 24;
        cbmpBack2.posChanged = true;
        cbmpBack2.y = ceilY * 24;
        this._level.scroller.addChildAt(this.cbmpBack, this.sideChainLayer);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.bgChains = new HSpriteBatch(assetsGameElements.pages[0], null);
        this.bgChains.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.bgChains, "MainBackProps");
        this.cbmpBack.addChild(this.bgChains);
        var var31: Null<Float> = 0.4;
        var var32: Null<Float> = null;
        if (var31 == null) {
            var31 = 1.0;
        }
        if (null == null) {
            var32 = 1.0 - cast(var31, Float);
        }
        var var198: Float = cast(var31, Float) * (cast 0) / 255.0;
        var var202: Float = cast(var31, Float) * (cast 0) / 255.0;
        var var206: Float = cast(var31, Float) * (cast 0) / 255.0;
        var var38: Array<Float> = [cast(var32, Float) + var198, var202, var206, 0.0, var198, cast(var32, Float) + var202, var206, 0.0, var198, var202, cast(var32, Float) + var206, 0.0, 0.0, 0.0, 0.0, 1.0];
        this.bgChains.set_colorMatrix(h3d.Matrix.L(var38));
        for (y in 0...var151) {
            assetsGameElements2 = Assets.gameElements;
            bgChains2 = this.bgChains;
            if (0 < 0 || !assetsGameElements2.groups.exists("largeChain") || (assetsGameElements2.groups.get("largeChain") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "largeChain";
            }
            var52 = (null == null ? Std.random : null);
            groups2 = assetsGameElements2.groups;
            get2 = assetsGameElements2.groups.get("largeChain");
            frames2 = get2.frames;
            var53 = var52(get2.frames.length);
            if (var53 == null) {
                var53 = 0;
            }
            tile2 = bgChains2.tile;
            if (bgChains2.tile.isDisposed() && assetsGameElements2.pages.length == 1) {
                bgChains2.tile.setTexture(assetsGameElements2.pages[0].innerTex);
            }
            e = new HSpriteBE(bgChains2, assetsGameElements2, "largeChain", var53);
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            e.updateTile();
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.0;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            e.updateTile();
            e.y = y * 24;
        }
        var cbmpBack3: h2d.Mask = this.cbmpBack;
        cbmpBack3.posChanged = true;
        cbmpBack3.x = this.xLeft * 24;
        cbmpBack3.posChanged = true;
        cbmpBack3.y = ceilMid * 24;
        var assetsGameElements5: SpriteLib = Assets.gameElements;
        if (assetsGameElements5.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.mainChainsLeft = new HSpriteBatch(assetsGameElements5.pages[0], null);
        this.cbmpFront.addChild(this.mainChainsLeft);
        this.mainChainsLeft.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.mainChainsLeft, "MainProps");
        var yBottom2: Int = this.yBottom;
        if (this._level == null) {
            var351 = null;
        } else {
            var351 = this._level.map;
        }
        var var357: Int = yBottom2 - var351.getCeilY(this.xLeft, this.yTop, null, null);
        var hChainLeft: Int = var357 + 2;
        for (y in 0...hChainLeft) {
            assetsGameElements3 = Assets.gameElements;
            mainChainsLeft2 = this.mainChainsLeft;
            if (0 < 0 || !assetsGameElements3.groups.exists("largeChain") || (assetsGameElements3.groups.get("largeChain") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "largeChain";
            }
            var377 = (null == null ? Std.random : null);
            groups3 = assetsGameElements3.groups;
            get3 = assetsGameElements3.groups.get("largeChain");
            frames3 = get3.frames;
            var385 = var377(get3.frames.length);
            if (var385 == null) {
                var385 = 0;
            }
            tile3 = mainChainsLeft2.tile;
            if (mainChainsLeft2.tile.isDisposed() && assetsGameElements3.pages.length == 1) {
                mainChainsLeft2.tile.setTexture(assetsGameElements3.pages[0].innerTex);
            }
            e1 = new HSpriteBE(mainChainsLeft2, assetsGameElements3, "largeChain", var385);
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            e1.updateTile();
            e1Pivot2 = e1.pivot;
            e1Pivot2.centerFactorX = 0.5;
            e1Pivot2.centerFactorY = 0.0;
            e1Pivot2.usingFactor = true;
            e1Pivot2.isUndefined = false;
            e1.updateTile();
            e1.y = y * 24;
        }
        var assetsGameElements6: SpriteLib = Assets.gameElements;
        if (assetsGameElements6.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.mainChainsRight = new HSpriteBatch(assetsGameElements6.pages[0], null);
        this.cbmpFront.addChild(this.mainChainsRight);
        this.mainChainsRight.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.mainChainsRight, "MainProps");
        var yBottom3: Int = this.yBottom;
        if (this._level == null) {
            var442 = null;
        } else {
            var442 = this._level.map;
        }
        var var449: Int = yBottom3 - var442.getCeilY(this.xRight, this.yTop, null, null);
        var hChainRight: Int = var449 + 2;
        for (y in 0...hChainRight) {
            assetsGameElements4 = Assets.gameElements;
            mainChainsRight2 = this.mainChainsRight;
            if (0 < 0 || !assetsGameElements4.groups.exists("largeChain") || (assetsGameElements4.groups.get("largeChain") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "largeChain";
            }
            var469 = (null == null ? Std.random : null);
            groups4 = assetsGameElements4.groups;
            get4 = assetsGameElements4.groups.get("largeChain");
            frames4 = get4.frames;
            var477 = var469(get4.frames.length);
            if (var477 == null) {
                var477 = 0;
            }
            tile4 = mainChainsRight2.tile;
            if (mainChainsRight2.tile.isDisposed() && assetsGameElements4.pages.length == 1) {
                mainChainsRight2.tile.setTexture(assetsGameElements4.pages[0].innerTex);
            }
            hSpriteBE = new HSpriteBE(mainChainsRight2, assetsGameElements4, "largeChain", var477);
            pivot2 = hSpriteBE.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            hSpriteBE.updateTile();
            pivot3 = hSpriteBE.pivot;
            pivot3.centerFactorX = 0.5;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            hSpriteBE.updateTile();
            hSpriteBE.y = y * 24;
        }
        this.offSetLeft = hChain - hChainLeft;
        this.offSetRight = hChain - hChainRight;
        this.chainsCullingBound = new h2d.col.Bounds();
        var chainsCullingBound2: h2d.col.Bounds = this.chainsCullingBound;
        var min2: Float = Math.min(this.cbmpFront.x, this.cbmpBack.x);
        chainsCullingBound2.xMax += min2 - chainsCullingBound2.xMin;
        chainsCullingBound2.xMin = min2;
        var chainsCullingBound3: h2d.col.Bounds = this.chainsCullingBound;
        var min3: Float = Math.min(this.cbmpFront.y, this.cbmpBack.y);
        chainsCullingBound3.yMax += min3 - chainsCullingBound3.yMin;
        chainsCullingBound3.yMin = min3;
        var chainsCullingBound4: h2d.col.Bounds = this.chainsCullingBound;
        var max2: Float = Math.max(this.cbmpFront.width, this.cbmpBack.width);
        chainsCullingBound4.xMax = chainsCullingBound4.xMin + max2;
        var chainsCullingBound5: h2d.col.Bounds = this.chainsCullingBound;
        var max3: Float = Math.max(this.cbmpFront.height, this.cbmpBack.height);
        chainsCullingBound5.yMax = chainsCullingBound5.yMin + max3;
        this.setChainsVisibility(false);
    }

    public function renderPlatform(): Void {
        var var45: Null<Int>;
        var var47: Null<Float>;
        var var26: Null<Float>;
        var spr3: h2d.Object<Dynamic>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var off: Float = this.cWid * 0.5 * 24.0;
        var var5: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var7: Null<Float> = 0.5;
        var spr2: h2d.Object<Dynamic> = this.spr;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var left: HSprite = new HSprite(Assets.common, "elevatorSide", var5, null);
        if (spr2 != null) {
            spr2.addChild(left);
        }
        var leftPivot: SpritePivot = left.pivot;
        leftPivot.centerFactorX = cast(var6, Float);
        leftPivot.centerFactorY = cast(var7, Float);
        leftPivot.usingFactor = true;
        leftPivot.isUndefined = false;
        if (null != null) {
            left.smooth = null;
        }
        left.posChanged = true;
        left.x = -off;
        var var44: Int = this.cWid - 2;
        for (i in 0...var44) {
            var45 = 0;
            var47 = cast 0;
            var26 = 0.5;
            spr3 = this.spr;
            if (var26 == null) {
                var26 = 0.0;
            }
            if (var47 == null) {
                var47 = 0.0;
            }
            if (var45 == null) {
                var45 = 0;
            }
            e = new HSprite(Assets.common, "elevatorMid", var45, null);
            if (spr3 != null) {
                spr3.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var47, Float);
            ePivot.centerFactorY = cast(var26, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            e.posChanged = true;
            e.x = (i + 1) * 24 - off;
        }
        var var67: Null<Int> = 0;
        var var69: Null<Float> = cast 1;
        var var71: Null<Float> = 0.5;
        var spr4: h2d.Object<Dynamic> = this.spr;
        if (var71 == null) {
            var71 = 0.0;
        }
        if (var69 == null) {
            var69 = 0.0;
        }
        if (var67 == null) {
            var67 = 0;
        }
        var right: HSprite = new HSprite(Assets.common, "elevatorSide", var67, null);
        if (spr4 != null) {
            spr4.addChild(right);
        }
        var rightPivot: SpritePivot = right.pivot;
        rightPivot.centerFactorX = cast(var69, Float);
        rightPivot.centerFactorY = cast(var71, Float);
        rightPivot.usingFactor = true;
        rightPivot.isUndefined = false;
        if (null != null) {
            right.smooth = null;
        }
        right.posChanged = true;
        right.scaleX = -1.0;
        right.posChanged = true;
        right.x = (this.cWid - 1) * 24 - off;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function dispose(): Void {
        super.dispose();
        var mainChainsLeft2: HSpriteBatch = this.mainChainsLeft;
        if (mainChainsLeft2 != null && mainChainsLeft2.parent != null) {
            mainChainsLeft2.parent.removeChild(mainChainsLeft2);
        }
        this.mainChainsLeft = null;
        var mainChainsRight2: HSpriteBatch = this.mainChainsRight;
        if (mainChainsRight2 != null && mainChainsRight2.parent != null) {
            mainChainsRight2.parent.removeChild(mainChainsRight2);
        }
        this.mainChainsRight = null;
        var bgChains2: HSpriteBatch = this.bgChains;
        if (bgChains2 != null && bgChains2.parent != null) {
            bgChains2.parent.removeChild(bgChains2);
        }
        this.bgChains = null;
        this.snappeds = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (this.isReady()) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public function isReady(): Bool {
        return (this.cy + this.yr) * 24.0 == this.ty;
    }

    public function isMoving(): Bool {
        return (this.cy + this.yr) * 24.0 != this.ty;
    }

    public function onArrival(aDir: Int): Void {
        var var19: Bool;
        super.setPosPixel((this.cx + this.xr) * 24.0, this.ty);
        this.cy--;
        this.yr = 1.0;
        this.dy = 0.0;
        this.mainShakeAmp = this.maxSpeed;
        this._level.fx.elevatorArrival(this);
        this._level.lAudio.playEventAt(this.sfxElevatorStop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        var viewport2: Viewport = this._level.viewport;
        var var54: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        if (((viewport2.wid >> 1) + 100 : Float) >= (var54 < 0.0 ? -var54 : var54)) {
            var var72: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var19 = (var72 < 0.0 ? -var72 : var72) <= ((viewport2.hei >> 1) + 100 : Float);
        } else {
            var19 = false;
        }
        if (!var19) {
            this._level.viewport.shakeS(0.1, 1.2, 0.7);
        } else {
            this._level.viewport.shakeS(0.1, 0.7, 0.6);
        }
        for (e in this.snappeds) {
            if (e == null) {
                break;
            }
            e.cy = this.cy;
            e.yr = this.yr;
        }
        this.snappeds[0] = null;
    }

    public override function onStep(): Void {
        var var5: Bool;
        var var92: Float;
        var var21: Bool;
        var isSnapped: Bool;
        var eCd: tool.Cooldown;
        var var114: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var135: Dynamic;
        var var29: LevelMap;
        var a: tool.atk.AttackData;
        var var140: Dynamic;
        var var142: LevelMap;
        var var148: Int;
        var var167: Float;
        super.onStep();
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            var var40: Float = this.dy + this.bdy;
            var5 = (var40 < 0.0 ? -var40 : var40) >= 0.3;
        } else {
            var5 = false;
        }
        if (!var5 || this.dy < 0.0) {
            return;
        }
        var entities2: Array<Entity> = cast this._level.entities;
        for (e in entities2) {
            if (e != this && !e.destroyed && (Std.is(e, en.Mob) || Std.is(e, en.Hero) || Std.is(e, en.Active)) && !e.cd.fastCheck.exists(-1593835520)) {
                if (!((e.cy + e.yr) * 24.0 < (this.cy + this.yr) * 24.0 + 10.0) && !((this.cy + this.yr) * 24.0 + 48.0 < (e.cy + e.yr) * 24.0)) {
                    var92 = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    var21 = (var92 < 0.0 ? -var92 : var92) >= (this.cWid * 0.5 + 0.35) * 24.0;
                } else {
                    var21 = true;
                }
                if (var21) {
                    continue;
                }
                isSnapped = false;
                for (se in this.snappeds) {
                    if (se == e) {
                        isSnapped = true;
                    }
                }
                if (isSnapped) {
                    continue;
                }
                eCd = e.cd;
                var114 = Math.ffloor(2.0 * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-1593835520);
                if (get2 == null || var114 >= get2.frames || !false) {
                    if (var114 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var114;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1593835520, var114);
                            eCd.fastCheck.set(-1593835520, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
                if (Std.is(e, en.Hero)) {
                    var135 = 25;
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, var135, var29.mobDmgTier);
                } else {
                    var140 = 500;
                    if (this._level == null) {
                        var142 = null;
                    } else {
                        var142 = this._level.map;
                    }
                    a = tool.atk.AttackUtils.createFromHero(this, var140, var142.mobDmgTier);
                }
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    if (e == null) {
                        var148 = this.dir;
                    } else {
                        var148 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var167 = var148 * (0.4 + Math.random() * 0.09999999999999998);
                    e.bump(var167, 0.0, null);
                    if (e.life <= 0) {
                        if (Std.is(e, en.Hero)) {
                            Achievements.setAchievement(EAchievement.FEAT_KILLYOURSELF_ELEVATOR);
                        } else {
                            if (Std.is(e, en.Mob)) {
                                Achievements.setAchievement(EAchievement.FEAT_KILLWITH_ELEVATOR);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var oldY: Float;
        var var9: Bool;
        var var111: Float;
        var e: h2d.SpriteBatch.BatchElement;
        var eNext: h2d.SpriteBatch.BatchElement;
        var mainShakeAmp2: Float;
        var var20: pr.Game;
        var ftime2: Float;
        var var179: Float;
        var var181: Float;
        var eNext2: h2d.SpriteBatch.BatchElement;
        var var196: Float;
        var mainShakeAmp3: Float;
        var var200: pr.Game;
        var ftime3: Float;
        var var209: Float;
        var var211: Float;
        var eNext3: h2d.SpriteBatch.BatchElement;
        var var232: Float;
        var var235: Float;
        var var237: pr.Game;
        var ftime4: Float;
        var var247: Float;
        var var249: Float;
        var var28: Bool;
        var var283: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var299: Bool;
        if (this.spr != null) {
            oldY = this.spr.y;
        } else {
            oldY = (this.cy + this.yr) * 24.0;
        }
        super.postUpdate();
        var viewport2: Viewport = this._level.viewport;
        var chainsCullingBound2: h2d.col.Bounds = this.chainsCullingBound;
        if (chainsCullingBound2 == null) {
            var9 = false;
        } else {
            var xMin2: Float = chainsCullingBound2.xMin;
            var yMin2: Float = chainsCullingBound2.yMin;
            if (!(viewport2.x + (viewport2.wid >> 1) + 10.0 < xMin2) && !(xMin2 + (chainsCullingBound2.xMax - chainsCullingBound2.xMin) < viewport2.x - (viewport2.wid >> 1) - 10.0)) {
                var9 = !(viewport2.y + (viewport2.hei >> 1) + 10.0 < yMin2) && !(yMin2 + (chainsCullingBound2.yMax - chainsCullingBound2.yMin) < viewport2.y - (viewport2.hei >> 1) - 10.0);
            } else {
                var9 = false;
            }
        }
        this.set_chainsIsVisible(var9);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            var var86: Float = (this.dy + this.bdy) / 0.3;
            var fastFactor: Float = (var86 < 0.0 ? -var86 : var86);
            var spr2: HSprite = this.spr;
            var var102: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1) * fastFactor * this.elevatorShakeFactor;
            spr2.posChanged = true;
            spr2.rotation = var102;
        } else {
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.rotation = 0.0;
        }
        if (this.chainsIsVisible) {
            var chainOffset2: Float = this.chainOffset;
            if (this.spr != null) {
                var111 = this.spr.y;
            } else {
                var111 = (this.cy + this.yr) * 24.0;
            }
            this.chainOffset = chainOffset2 + (var111 - oldY);
            while (this.chainOffset > 24.0) {
                this.chainOffset -= 24.0;
            }
            while (this.chainOffset < 0.0) {
                this.chainOffset += 24.0;
            }
            var mainChainsLeft2: HSpriteBatch = this.mainChainsLeft;
            mainChainsLeft2.posChanged = true;
            mainChainsLeft2.y = this.chainOffset + (this.offSetLeft - 1) * 24;
            var mainChainsRight2: HSpriteBatch = this.mainChainsRight;
            mainChainsRight2.posChanged = true;
            mainChainsRight2.y = this.chainOffset + (this.offSetRight - 1) * 24;
            var bgChains2: HSpriteBatch = this.bgChains;
            bgChains2.posChanged = true;
            bgChains2.y = -this.chainOffset;
            if ((this.cy + this.yr) * 24.0 != this.ty) {
                if ((this.cy + this.yr) * 24.0 < this.ty) {
                    this.mainShakeAmp = 0.9;
                } else {
                    this.mainShakeAmp = 0.5;
                }
                this.bgShakeAmp = 1.0;
            }
            var i: Int = 0;
            var var17: h2d.SpriteBatch.BatchElement = this.mainChainsLeft.first;
            while (var17 != null) {
                e = var17;
                eNext = e.next;
                var17 = e.next;
                mainShakeAmp2 = this.mainShakeAmp;
                var20 = pr.Game.ME;
                ftime2 = var20.ftime;
                var179 = Math.cos(var20.ftime * 0.3 + i * 1.4);
                var181 = 14.0 + mainShakeAmp2 * var179;
                e.x = Std.int((14.0 + mainShakeAmp2 * var179 > 0.0 ? var181 + 0.5 : (var181 < 0.0 ? var181 - 0.5 : 0.0)));
                i++;
            }
            var var190: h2d.SpriteBatch.BatchElement = this.mainChainsRight.first;
            while (var190 != null) {
                e = var190;
                eNext2 = e.next;
                var190 = e.next;
                var196 = this.cWid * 24 - 14;
                mainShakeAmp3 = this.mainShakeAmp;
                var200 = pr.Game.ME;
                ftime3 = var200.ftime;
                var209 = Math.cos(0.3 + var200.ftime * 0.3 + i * 1.3);
                var211 = var196 + mainShakeAmp3 * var209;
                e.x = Std.int((var211 > 0.0 ? var211 + 0.5 : (var211 < 0.0 ? var211 - 0.5 : 0.0)));
                i++;
            }
            var i1: Int = 0;
            var shakeSpd: Int = ((this.cy + this.yr) * 24.0 != this.ty ? 3 : 1);
            var var227: h2d.SpriteBatch.BatchElement = this.bgChains.first;
            while (var227 != null) {
                e = var227;
                eNext3 = e.next;
                var227 = e.next;
                var232 = this.cWid * 24 * 0.5;
                var235 = this.bgShakeAmp * 3.0;
                var237 = pr.Game.ME;
                ftime4 = var237.ftime;
                var247 = Math.cos(var237.ftime * 0.2 * shakeSpd + i1 * 0.8);
                var249 = var232 + var235 * var247;
                e.x = Std.int((var249 > 0.0 ? var249 + 0.5 : (var249 < 0.0 ? var249 - 0.5 : 0.0)));
                i1++;
            }
            this.bgShakeAmp *= Math.pow(0.97, super.get_tmod());
            this.mainShakeAmp *= Math.pow(0.96, super.get_tmod());
        }
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            var cd2: tool.Cooldown = this.cd;
            var var276: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(423624704)) {
                var28 = true;
            } else {
                var283 = Math.ffloor(var276 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 == null || var283 >= get2.frames || !false) {
                    if (var283 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var283;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(423624704, var283);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var28 = false;
            }
            var299 = !var28;
        } else {
            var299 = false;
        }
        if (var299) {
            this._level.fx.elevator(this);
        }
    }

    public function isSnapping(e: Entity): Bool {
        for (se in this.snappeds) {
            if (se == null) {
                return false;
            }
            if (se == e) {
                return true;
            }
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        var var96: Float;
        var var23: Bool;
        var viewport2: Viewport;
        var cd2: Cooldown;
        var var110: Float;
        var var28: CdInst;
        var var129: CdInst;
        var d: Int;
        var cx: Int;
        var var38: LevelMap;
        var c: Int;
        var c1: Int;
        var var40: LevelMap;
        var var278: LevelMap;
        var groundYr2: Array<Float>;
        var lastCy2: Int;
        var var282: LevelMap;
        var var286: Int;
        var e2Cd: tool.Cooldown;
        var var373: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var401: LevelMap;
        var var432: LevelMap;
        var var446: LevelMap;
        var groundYr3: Array<Float>;
        var cy2: Int;
        var var451: LevelMap;
        var var455: Int;
        var eCd: tool.Cooldown;
        var var478: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.oldFootY = (this.cy + this.yr) * 24.0;
        var i: Int = 0;
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            for (e in this._level.entities) {
                if (!Std.is(e, en.Hero) && !Std.is(e, en.Active) && !Std.is(e, en.Mob) && !Std.is(e, en.inter.ItemDrop) && !Std.is(e, en.Loot) || Std.is(e, en.mob.S_LilStaphy)) {
                    continue;
                }
                if (e.cx >= this.cx - this.cWid * 0.5 && e.cx < this.cx + this.cWid * 0.5) {
                    var96 = (e.cy + e.yr) * 24.0 - (this.cy + this.yr) * 24.0;
                    var23 = (var96 < 0.0 ? -var96 : var96) <= 2.0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    if (Std.is(e, en.Hero)) {
                        viewport2 = this._level.viewport;
                        cd2 = viewport2.cd;
                        var110 = Math.ffloor(0.06 * viewport2.cd.baseFps * 1000.0) / 1000.0;
                        var28 = cd2._getCdObject(226492416);
                        if (var28 == null || var110 >= var28.frames || !false) {
                            if (var110 <= 0.0) {
                                if (var28 != null) {
                                    cd2.cdList.remove(var28);
                                    var28.frames = 0.0;
                                    var28.cb = null;
                                    cd2.fastCheck.remove(var28.k);
                                }
                            } else {
                                cd2.fastCheck.set(226492416, true);
                                if (var28 != null) {
                                    var28.frames = var110;
                                } else {
                                    cd2.cdList.push(new CdInst(226492416, var110));
                                }
                            }
                            if (null != null) {
                                if (var110 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var129 = cd2._getCdObject(226492416);
                                    if (var129 == null) {
                                        throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                                    }
                                    var129.cb = null;
                                }
                            }
                        }
                    }
                    this.snappeds[i] = e;
                    i++;
                }
            }
        }
        var snappedsLength: Int = this.snappeds.length;
        for (j in i...snappedsLength) {
            this.snappeds[j] = null;
        }
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            var s: Float = this.acceleration * this.speed;
            d = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
            if (this.moveDir == 1 && this.ty - 10.0 < (this.cy + this.yr) * 24.0 || this.moveDir == -1 && (this.cy + this.yr) * 24.0 < this.ty + 10.0) {
                this.onArrival(d);
            } else {
                this.dy += d * s;
                this.frict = 0.98;
            }
            if (this.dy > 0.0 && (this.cy + this.yr) * 24.0 >= (this.yBottom + 1) * 24) {
                this.cy = this.yBottom;
                this.yr = 1.0;
                this.dy = 0.0;
            }
            if (this.dy < 0.0 && (this.yTop + 1) * 24 >= (this.cy + this.yr) * 24.0) {
                this.cy = this.yTop;
                this.yr = 1.0;
                this.dy = 0.0;
            }
        }
        super.fixedUpdate();
        if (this.lastCy != this.cy) {
            var cWid2: Int = this.cWid;
            for (d in 0...cWid2) {
                cx = this.cx - Std.int(this.cWid * 0.5) + d;
                if (this._level == null) {
                    var38 = null;
                } else {
                    var38 = this._level.map;
                }
                c = var38.collisions[cx + (this.lastCy + 1) * var38.wid];
                if (c & 32 != 0 && c & 1 != 0 && c & 256 != 0) {
                    c1 = c & -9;
                    c1 = (false ? c1 | 2 : c1 & -3);
                    c1 = (false ? c1 | 1 : c1 & -2);
                    c1 = (false ? c1 | 256 : c1 & -257);
                    if (false) {
                        c1 = c1 | 32;
                        c = c1;
                    } else {
                        c1 = c1 & -33;
                        c = c1;
                    }
                }
                if (this._level == null) {
                    var40 = null;
                } else {
                    var40 = this._level.map;
                }
                var40.collisions[cx + (this.lastCy + 1) * var40.wid] = c;
                if (this._level == null) {
                    var278 = null;
                } else {
                    var278 = this._level.map;
                }
                groundYr2 = var278.groundYr;
                lastCy2 = this.lastCy;
                if (this._level == null) {
                    var282 = null;
                } else {
                    var282 = this._level.map;
                }
                var286 = cx + lastCy2 * var282.wid;
                groundYr2[var286] = 1.0;
            }
            this.lastCy = this.cy;
            for (e1001 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e1001.dy + e1001.bdy != 0.0 && this.dy < 0.0 && e1001.cx >= this.xLeft && this.xRight >= e1001.cx && e1001.cy == this.lastCy + 1 && (e1001.ignoreGround == null || e1001.cy >= e1001.ignoreGround.untilY)) {
                    e1001.yr = this.yr;
                    e1001.cy = this.cy;
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (Std.is(e1, en.mob.S_LilStaphy) || !(0.0 < this.dy) || e1.cx < this.xLeft || this.xRight < e1.cx || e1.cy != this.lastCy + 1) {
                    continue;
                }
                e1.cy = this.cy;
                e1.yr = this.yr;
            }
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
                if (Std.is(e2, en.mob.S_LilStaphy) && e2.cx >= this.xLeft && this.xRight >= e2.cx && e2.cy == this.lastCy + 1) {
                    e2Cd = e2.cd;
                    var373 = Math.ffloor(0.4 * e2.cd.baseFps * 1000.0) / 1000.0;
                    get2 = e2Cd.fastCheck.get(939524096);
                    if (get2 != null && var373 < get2.frames && false) {
                        continue;
                    }
                    if (var373 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            e2Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            e2Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var373;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(939524096, var373);
                            e2Cd.fastCheck.set(939524096, cdInst);
                            e2Cd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        var cWid3: Int = this.cWid;
        for (d in 0...cWid3) {
            cx = this.cx - Std.int(this.cWid * 0.5) + d;
            if (this._level == null) {
                var401 = null;
            } else {
                var401 = this._level.map;
            }
            c = var401.collisions[cx + (this.cy + 1) * var401.wid];
            if (c & 1 == 0 || c & 8 != 0) {
                c1 = c | 2;
                c1 = (true ? c1 | 1 : c1 & -2);
                c1 = (true ? c1 | 256 : c1 & -257);
                c1 = (true ? c1 | 32 : c1 & -33);
                if (this.canJumpThrough) {
                    c1 = c1 | 8;
                    c = c1;
                } else {
                    c1 = c1 & -9;
                    c = c1;
                }
            }
            if (this._level == null) {
                var432 = null;
            } else {
                var432 = this._level.map;
            }
            var432.collisions[cx + (this.cy + 1) * var432.wid] = c;
            if (this._level == null) {
                var446 = null;
            } else {
                var446 = this._level.map;
            }
            groundYr3 = var446.groundYr;
            cy2 = this.cy;
            if (this._level == null) {
                var451 = null;
            } else {
                var451 = this._level.map;
            }
            var455 = cx + cy2 * var451.wid;
            groundYr3[var455] = this.yr;
        }
        for (e in this.snappeds) {
            if (e == null) {
                break;
            }
            e.cy = this.cy;
            e.yr = this.yr;
            eCd = e.cd;
            var478 = Math.ffloor(0.06 * e.cd.baseFps * 1000.0) / 1000.0;
            fastCheck2 = eCd.fastCheck;
            get3 = eCd.fastCheck.get(941621248);
            if (get3 != null && var478 < get3.frames && false) {
                continue;
            }
            if (var478 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    eCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    eCd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var478;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(941621248, var478);
                    eCd.fastCheck.set(941621248, cdInst2);
                    eCd.cdList.push(cdInst2);
                }
            }
        }
    }

    public function afterFixedUpdate(): Void {
        for (e in this.snappeds) {
            if (e == null) {
                break;
            }
            e.lastSprY = this.oldFootY;
        }
    }

    public function set_chainsIsVisible(value: Bool): Bool {
        if (value != this.chainsIsVisible) {
            this.chainsIsVisible = value;
            this.setChainsVisibility(this.chainsIsVisible);
        }
        return value;
    }

    public function setChainsVisibility(isVisible: Bool): Void {
        this.mainChainsLeft.set_visible(isVisible);
        this.mainChainsRight.set_visible(isVisible);
        this.bgChains.set_visible(isVisible);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Elevator.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Elevator.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out17: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out18: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out19: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var mainShakeAmp2: Float = this.mainShakeAmp;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), mainShakeAmp2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, mainShakeAmp2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var bgShakeAmp2: Float = this.bgShakeAmp;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), bgShakeAmp2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, bgShakeAmp2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var speed2: Float = this.speed;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), speed2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, speed2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var acceleration2: Float = this.acceleration;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), acceleration2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, acceleration2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var moveDir2: Int = this.moveDir;
        if (moveDir2 >= 0 && moveDir2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out6.b);
            var pos2: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos2 + 1;
            b2[pos2] = moveDir2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out7.b);
            var pos3: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos3 + 1;
            b3[pos3] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), moveDir2);
            @:privateAccess out8.pos += 4;
        }
        var ty2: Float = this.ty;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), ty2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, ty2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var cWid2: Int = this.cWid;
        if (cWid2 >= 0 && cWid2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out10.b);
            var pos4: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos4 + 1;
            b4[pos4] = cWid2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out11.b);
            var pos5: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos5 + 1;
            b5[pos5] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), cWid2);
            @:privateAccess out12.pos += 4;
        }
        var lastCy2: Int = this.lastCy;
        if (lastCy2 >= 0 && lastCy2 < 128) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out13.b);
            var pos6: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos6 + 1;
            b6[pos6] = lastCy2;
        } else {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out14.b);
            var pos7: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos7 + 1;
            b7[pos7] = 128;
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), lastCy2);
            @:privateAccess out15.pos += 4;
        }
        var snappeds2: Array<Entity> = cast this.snappeds;
        if (snappeds2 == null) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out16.b);
            var pos8: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos8 + 1;
            b8[pos8] = 0;
        } else {
            var var247: Int = snappeds2.length + 1;
            if (var247 >= 0 && var247 < 128) {
                out17 = __ctx.out;
                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                    (@:privateAccess out17.__expand(0));
                }
                b9 = (@:privateAccess out17.b);
                pos9 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos = pos9 + 1;
                b9[pos9] = var247;
            } else {
                out18 = __ctx.out;
                if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                    (@:privateAccess out18.__expand(0));
                }
                b10 = (@:privateAccess out18.b);
                pos10 = (@:privateAccess out18.pos);
                @:privateAccess out18.pos = pos10 + 1;
                b10[pos10] = 128;
                out19 = __ctx.out;
                if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                    (@:privateAccess out19.__expand(0));
                }
                (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), var247);
                @:privateAccess out19.pos += 4;
            }
            for (var14 in snappeds2) {
                __ctx.addKnownRef(var14);
            }
        }
        var xLeft2: Int = this.xLeft;
        if (xLeft2 >= 0 && xLeft2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out20.b);
            var pos11: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos11 + 1;
            b11[pos11] = xLeft2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out21.b);
            var pos12: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos12 + 1;
            b12[pos12] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), xLeft2);
            @:privateAccess out22.pos += 4;
        }
        var xRight2: Int = this.xRight;
        if (xRight2 >= 0 && xRight2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out23.b);
            var pos13: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos13 + 1;
            b13[pos13] = xRight2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out24.b);
            var pos14: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos14 + 1;
            b14[pos14] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), xRight2);
            @:privateAccess out25.pos += 4;
        }
        var yTop2: Int = this.yTop;
        if (yTop2 >= 0 && yTop2 < 128) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out26.b);
            var pos15: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos15 + 1;
            b15[pos15] = yTop2;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out27.b);
            var pos16: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos16 + 1;
            b16[pos16] = 128;
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), yTop2);
            @:privateAccess out28.pos += 4;
        }
        var yBottom2: Int = this.yBottom;
        if (yBottom2 >= 0 && yBottom2 < 128) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out29.b);
            var pos17: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos17 + 1;
            b17[pos17] = yBottom2;
        } else {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out30.b);
            var pos18: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos18 + 1;
            b18[pos18] = 128;
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                (@:privateAccess out31.__expand(0));
            }
            (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), yBottom2);
            @:privateAccess out31.pos += 4;
        }
        var sprLayer2: Int = this.sprLayer;
        if (sprLayer2 >= 0 && sprLayer2 < 128) {
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out32.b);
            var pos19: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos19 + 1;
            b19[pos19] = sprLayer2;
        } else {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out33.b);
            var pos20: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos20 + 1;
            b20[pos20] = 128;
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                (@:privateAccess out34.__expand(0));
            }
            (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), sprLayer2);
            @:privateAccess out34.pos += 4;
        }
        var middleChainLayer2: Int = this.middleChainLayer;
        if (middleChainLayer2 >= 0 && middleChainLayer2 < 128) {
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                (@:privateAccess out35.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out35.b);
            var pos21: Int = (@:privateAccess out35.pos);
            @:privateAccess out35.pos = pos21 + 1;
            b21[pos21] = middleChainLayer2;
        } else {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out36.b);
            var pos22: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos22 + 1;
            b22[pos22] = 128;
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                (@:privateAccess out37.__expand(0));
            }
            (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), middleChainLayer2);
            @:privateAccess out37.pos += 4;
        }
        var sideChainLayer2: Int = this.sideChainLayer;
        if (sideChainLayer2 >= 0 && sideChainLayer2 < 128) {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out38.b);
            var pos23: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos23 + 1;
            b23[pos23] = sideChainLayer2;
        } else {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out39.b);
            var pos24: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos24 + 1;
            b24[pos24] = 128;
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                (@:privateAccess out40.__expand(0));
            }
            (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), sideChainLayer2);
            @:privateAccess out40.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mainShakeAmp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bgShakeAmp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("acceleration");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("cWid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lastCy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("snappeds");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.fieldsNames.push("xLeft");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("xRight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("yTop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("yBottom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("sprLayer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("middleChainLayer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("sideChainLayer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Elevator.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.maxSpeed = 2.2;
        this.acceleration = 0.01;
        this.canJumpThrough = true;
        this.elevatorShakeFactor = 1.0;
        this.sfxElevatorStart = (cast hxd.Res.get_loader().loadCache("sfx/inter/elevator.wav", hxd.res.Sound) : hxd.res.Sound);
        this.sfxElevatorLoop = (cast hxd.Res.get_loader().loadCache("sfx/inter/elevator_loop.wav", hxd.res.Sound) : hxd.res.Sound);
        this.sfxElevatorStop = (cast hxd.Res.get_loader().loadCache("sfx/inter/elevator_stop.wav", hxd.res.Sound) : hxd.res.Sound);
        this.sprLayer = Const.DP_FOREGROUND;
        this.middleChainLayer = Const.DP_ROOM_BACK;
        this.sideChainLayer = Const.DP_FOREGROUND;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var16: Array<Entity>;
        var e0: Entity;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.mainShakeAmp = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bgShakeAmp = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.acceleration = float4;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var50: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var52: Int = input2.get(inPos2);
        if (var52 == 128) {
            var52 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.moveDir = var52;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float5;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var66: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var68: Int = input3.get(inPos3);
        if (var68 == 128) {
            var68 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cWid = var68;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var77: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var79: Int = input4.get(inPos4);
        if (var79 == 128) {
            var79 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastCy = var79;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var88: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var90: Int = input5.get(inPos5);
        if (var90 == 128) {
            var90 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var90 == 0) {
            var16 = null;
        } else {
            var var98: Int = var90 - 1;
            var var100: Array<Entity> = ([] : Array<Entity>);
            if (var98 > 0) {
                var100[var98 - 1] = cast null;
            }
            for (var23 in 0...var98) {
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var100[var23] = e0;
            }
            var16 = var100;
        }
        this.snappeds = var16;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var112: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var114: Int = input6.get(inPos6);
        if (var114 == 128) {
            var114 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.xLeft = var114;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var124: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var126: Int = input7.get(inPos7);
        if (var126 == 128) {
            var126 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.xRight = var126;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var136: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var138: Int = input8.get(inPos8);
        if (var138 == 128) {
            var138 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.yTop = var138;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var148: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var150: Int = input9.get(inPos9);
        if (var150 == 128) {
            var150 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.yBottom = var150;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var160: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var162: Int = input10.get(inPos10);
        if (var162 == 128) {
            var162 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.sprLayer = var162;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var172: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var174: Int = input11.get(inPos11);
        if (var174 == 128) {
            var174 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.middleChainLayer = var174;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var183: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var185: Int = input12.get(inPos12);
        if (var185 == 128) {
            var185 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.sideChainLayer = var185;
    }
}
