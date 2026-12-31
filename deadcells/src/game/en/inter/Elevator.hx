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

    public var cbmpFront: h2d.Mask;
    public var cbmpBack: h2d.Mask;
    public var mainChainsLeft: HSpriteBatch;
    public var mainChainsRight: HSpriteBatch;
    public var bgChains: HSpriteBatch;
    public var chainOffset: Float;
    @:s public var mainShakeAmp: Float;
    @:s public var bgShakeAmp: Float;
    @:s public var speed: Float;
    public var maxSpeed: Float = 2.2;
    @:s public var acceleration: Float = 0.01;
    @:s public var moveDir: Int;
    @:s public var ty: Float;
    @:s public var cWid: Int;
    @:s public var lastCy: Int;
    @:s public var snappeds: haxe.ds.Vector<Entity>;
    @:s public var xLeft: Int;
    @:s public var xRight: Int;
    @:s public var yTop: Int;
    @:s public var yBottom: Int;
    public var oldFootY: Float;
    public var offSetLeft: Int;
    public var offSetRight: Int;
    public var canJumpThrough: Bool = true;
    public var elevatorShakeFactor: Float = 1.0;
    public var sfxElevatorStart: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/elevator.wav", hxd.res.Sound); }) : hxd.res.Sound);
    public var sfxElevatorLoop: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/elevator_loop.wav", hxd.res.Sound); }) : hxd.res.Sound);
    public var sfxElevatorStop: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/elevator_stop.wav", hxd.res.Sound); }) : hxd.res.Sound);
    @:s public var sprLayer: Int = Const.DP_FOREGROUND;
    @:s public var middleChainLayer: Int = Const.DP_ROOM_BACK;
    @:s public var sideChainLayer: Int = Const.DP_FOREGROUND;
    public var chainsIsVisible: Bool;
    public var chainsCullingBound: h2d.col.Bounds;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        super(lvl, 0, 0);
        super.setPosPixel((x + w * 0.5) * 24.0, (y + h) * 24);
        this.cy--;
        this.yr = 1.0;
        this.oldFootY = (this.cy + this.yr) * 24.0;
        var var20: Array<Entity> = ([] : Array<Entity>);
        var20[31] = cast null;
        this.snappeds = cast var20;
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
        var var89: Int = (initAtTop ? this.yTop : this.yBottom);
        this.cy = var89;
        this.lastCy = this.cy;
        this.ty = (this.cy + 1) * 24;
        super.initLife(10000.0, null);
        super.setAffectS(22, 99999.0);
        var var107: Float = (this.yBottom - this.yTop + 1) / 15.0;
        var maxSpeed2: Float = this.maxSpeed;
        var var109: Float;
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
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var ceilY: Int = var2.getCeilY(this.xLeft, this.yTop, null, null);
        for (xs in this.xLeft...this.xRight + 1) {
            var var73: LevelMap;
            if (this._level == null) {
                var73 = null;
            } else {
                var73 = this._level.map;
            }
            var ceilY2: Int;
            ceilY2 = var73.getCeilY(xs, this.yTop, null, null);
            if (ceilY2 < ceilY) {
                var var78: LevelMap;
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
        cbmpFront2.x = this.xLeft * 24;
        cbmpFront2.y = ceilY * 24;
        this._level.scroller.addChildAt(this.cbmpFront, this.middleChainLayer);
        var var106: LevelMap;
        if (this._level == null) {
            var106 = null;
        } else {
            var106 = this._level.map;
        }
        var ceilMid: Int = var106.getCeilY(this.xLeft + (this.cWid >> 1), this.yTop, null, null);
        if ((this.cWid : Int) % 2 == 0) {
            var var121: LevelMap;
            if (this._level == null) {
                var121 = null;
            } else {
                var121 = this._level.map;
            }
            var ceilY3: Int = var121.getCeilY(this.xLeft + (this.cWid >> 1) - 1, this.yTop, null, null);
            if (ceilY3 < ceilMid) {
                var var135: LevelMap;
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
        cbmpBack2.x = this.xLeft * 24;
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
            var assetsGameElements2: SpriteLib;
            assetsGameElements2 = Assets.gameElements;
            var bgChains2: HSpriteBatch;
            bgChains2 = this.bgChains;
            var rnd1: ((Int) -> Int) = null;
            var zero1: Int = 0;
            if (zero1 < 0 || !assetsGameElements2.groups.exists("largeChain") || (assetsGameElements2.groups.get("largeChain") : LibGroup).frames.length <= zero1) {
                throw "Unknown group " + "largeChain";
            }
            var var52: ((Int) -> Int);
            var52 = (rnd1 == null ? Std.random : rnd1);
            var get2: LibGroup;
            get2 = assetsGameElements2.groups.get("largeChain");
            var var53: Null<Int>;
            var53 = var52(get2.frames.length);
            if (var53 == null) {
                var53 = 0;
            }
            if (bgChains2.tile.isDisposed() && assetsGameElements2.pages.length == 1) {
                bgChains2.tile.setTexture(assetsGameElements2.pages[0].innerTex);
            }
            var e: HSpriteBE;
            e = new HSpriteBE(bgChains2, assetsGameElements2, "largeChain", var53);
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            e.updateTile();
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.0;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            e.updateTile();
            e.y = y * 24;
        }
        var cbmpBack3: h2d.Mask = this.cbmpBack;
        cbmpBack3.x = this.xLeft * 24;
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
        var var351: LevelMap;
        if (this._level == null) {
            var351 = null;
        } else {
            var351 = this._level.map;
        }
        var var357: Int = yBottom2 - var351.getCeilY(this.xLeft, this.yTop, null, null);
        var hChainLeft: Int = var357 + 2;
        for (y in 0...hChainLeft) {
            var assetsGameElements3: SpriteLib;
            assetsGameElements3 = Assets.gameElements;
            var mainChainsLeft2: HSpriteBatch;
            mainChainsLeft2 = this.mainChainsLeft;
            var rnd2: ((Int) -> Int) = null;
            var zero2: Int = 0;
            if (zero2 < 0 || !assetsGameElements3.groups.exists("largeChain") || (assetsGameElements3.groups.get("largeChain") : LibGroup).frames.length <= zero2) {
                throw "Unknown group " + "largeChain";
            }
            var var377: ((Int) -> Int);
            var377 = (rnd2 == null ? Std.random : rnd2);
            var get3: LibGroup;
            get3 = assetsGameElements3.groups.get("largeChain");
            var var385: Null<Int>;
            var385 = var377(get3.frames.length);
            if (var385 == null) {
                var385 = 0;
            }
            if (mainChainsLeft2.tile.isDisposed() && assetsGameElements3.pages.length == 1) {
                mainChainsLeft2.tile.setTexture(assetsGameElements3.pages[0].innerTex);
            }
            var e1: HSpriteBE;
            e1 = new HSpriteBE(mainChainsLeft2, assetsGameElements3, "largeChain", var385);
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            e1.updateTile();
            var e1Pivot2: SpritePivot;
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
        var var442: LevelMap;
        if (this._level == null) {
            var442 = null;
        } else {
            var442 = this._level.map;
        }
        var var449: Int = yBottom3 - var442.getCeilY(this.xRight, this.yTop, null, null);
        var hChainRight: Int = var449 + 2;
        for (y in 0...hChainRight) {
            var assetsGameElements4: SpriteLib;
            assetsGameElements4 = Assets.gameElements;
            var mainChainsRight2: HSpriteBatch;
            mainChainsRight2 = this.mainChainsRight;
            var rnd3: ((Int) -> Int) = null;
            var zero3: Int = 0;
            if (zero3 < 0 || !assetsGameElements4.groups.exists("largeChain") || (assetsGameElements4.groups.get("largeChain") : LibGroup).frames.length <= zero3) {
                throw "Unknown group " + "largeChain";
            }
            var var469: ((Int) -> Int);
            var469 = (rnd3 == null ? Std.random : rnd3);
            var get4: LibGroup;
            get4 = assetsGameElements4.groups.get("largeChain");
            var var477: Null<Int>;
            var477 = var469(get4.frames.length);
            if (var477 == null) {
                var477 = 0;
            }
            if (mainChainsRight2.tile.isDisposed() && assetsGameElements4.pages.length == 1) {
                mainChainsRight2.tile.setTexture(assetsGameElements4.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE;
            hSpriteBE = new HSpriteBE(mainChainsRight2, assetsGameElements4, "largeChain", var477);
            var pivot2: SpritePivot;
            pivot2 = hSpriteBE.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            hSpriteBE.updateTile();
            var pivot3: SpritePivot;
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
        var __dcNs: Null<Bool> = null;
        var off: Float = this.cWid * 0.5 * 24.0;
        var var5: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var7: Null<Float> = 0.5;
        var spr2: h2d.Object = this.spr;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var left: HSprite = new HSprite(Assets.common, "elevatorSide", var5);
        if (spr2 != null) {
            spr2.addChild(left);
        }
        var leftPivot: SpritePivot = left.pivot;
        leftPivot.centerFactorX = cast(var6, Float);
        leftPivot.centerFactorY = cast(var7, Float);
        leftPivot.usingFactor = true;
        leftPivot.isUndefined = false;
        if (__dcNs != null) {
            left.smooth = __dcNs;
        }
        left.x = -off;
        var var44: Int = this.cWid - 2;
        for (i in 0...var44) {
            var var45: Null<Int>;
            var45 = 0;
            var var47: Null<Float>;
            var47 = cast 0;
            var var26: Null<Float>;
            var26 = 0.5;
            var spr3: h2d.Object;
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
            var e: HSprite;
            e = new HSprite(Assets.common, "elevatorMid", var45);
            if (spr3 != null) {
                spr3.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var47, Float);
            ePivot.centerFactorY = cast(var26, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (__dcNs != null) {
                e.smooth = __dcNs;
            }
            e.x = (i + 1) * 24 - off;
        }
        var var67: Null<Int> = 0;
        var var69: Null<Float> = cast 1;
        var var71: Null<Float> = 0.5;
        var spr4: h2d.Object = this.spr;
        if (var71 == null) {
            var71 = 0.0;
        }
        if (var69 == null) {
            var69 = 0.0;
        }
        if (var67 == null) {
            var67 = 0;
        }
        var right: HSprite = new HSprite(Assets.common, "elevatorSide", var67);
        if (spr4 != null) {
            spr4.addChild(right);
        }
        var rightPivot: SpritePivot = right.pivot;
        rightPivot.centerFactorX = cast(var69, Float);
        rightPivot.centerFactorY = cast(var71, Float);
        rightPivot.usingFactor = true;
        rightPivot.isUndefined = false;
        if (__dcNs != null) {
            right.smooth = __dcNs;
        }
        right.scaleX = -1.0;
        right.x = (this.cWid - 1) * 24 - off;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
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
        super.setPosPixel((this.cx + this.xr) * 24.0, this.ty);
        this.cy--;
        this.yr = 1.0;
        this.dy = 0.0;
        this.mainShakeAmp = this.maxSpeed;
        this._level.fx.elevatorArrival(this);
        this._level.lAudio.playEventAt(this.sfxElevatorStop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        var viewport2: Viewport = this._level.viewport;
        var var54: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        var _abs54: Float = var54 < 0.0 ? -var54 : var54;
        var var19: Bool;
        if (((viewport2.wid >> 1) + 100 : Float) >= _abs54) {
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
        super.onStep();
        var var5: Bool;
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
                var var21: Bool;
                if (!((e.cy + e.yr) * 24.0 < (this.cy + this.yr) * 24.0 + 10.0) && !((this.cy + this.yr) * 24.0 + 48.0 < (e.cy + e.yr) * 24.0)) {
                    var var92: Float;
                    var92 = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                    var21 = (var92 < 0.0 ? -var92 : var92) >= (this.cWid * 0.5 + 0.35) * 24.0;
                } else {
                    var21 = true;
                }
                if (var21) {
                    continue;
                }
                var isSnapped: Bool;
                isSnapped = false;
                for (se in this.snappeds) {
                    if (se == e) {
                        isSnapped = true;
                    }
                }
                if (isSnapped) {
                    continue;
                }
                var eCd: tool.Cooldown;
                eCd = e.cd;
                eCd._setF(-1593835520, 2.0 * e.cd.baseFps, false);
                var a: tool.atk.AttackData;
                if (Std.is(e, en.Hero)) {
                    var var135: Dynamic;
                    var135 = 25;
                    var var29: LevelMap = (this._level == null ? null : this._level.map);
                    a = tool.atk.AttackUtils.createFromMob(this, var135, var29.mobDmgTier);
                } else {
                    var var140: Dynamic;
                    var140 = 500;
                    var var142: LevelMap = (this._level == null ? null : this._level.map);
                    a = tool.atk.AttackUtils.createFromHero(this, var140, var142.mobDmgTier);
                }
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var var148: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    var var167: Float;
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
	var oldY:Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
	super.postUpdate();
	var viewport:Viewport = this._level.viewport;
	var bounds:h2d.col.Bounds = this.chainsCullingBound;
	var visible:Bool;
	if (bounds == null) {
		visible = false;
	} else {
		var xMin:Float = bounds.xMin;
		var yMin:Float = bounds.yMin;
		if (!(viewport.x + (viewport.wid >> 1) + 10.0 < xMin) && !(xMin + (bounds.xMax - xMin) < viewport.x - (viewport.wid >> 1) - 10.0)) {
			if (!(viewport.y + (viewport.hei >> 1) + 10.0 < yMin) && !(yMin + (bounds.yMax - yMin) < viewport.y - (viewport.hei >> 1) - 10.0)) {
				visible = true;
			} else {
				visible = false;
			}
		} else {
			visible = false;
		}
	}
	this.set_chainsIsVisible(visible);
	if ((this.cy + this.yr) * 24.0 != this.ty) {
		var var86:Float = (this.dy + this.bdy) / 0.3;
		var fastFactor:Float = (var86 < 0.0 ? -var86 : var86);
		var spr:HSprite = this.spr;
		var var102:Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1) * fastFactor * this.elevatorShakeFactor;
		spr.rotation = var102;
	} else {
		var spr:HSprite = this.spr;
		spr.rotation = 0.0;
	}
	if (this.chainsIsVisible) {
		chainOffset = chainOffset + ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - oldY);
		while (chainOffset > 24.0) {
			chainOffset -= 24.0;
		}
		while (chainOffset < 0.0) {
			chainOffset += 24.0;
		}
		var mainChainsLeft:HSpriteBatch = this.mainChainsLeft;
		mainChainsLeft.y = chainOffset + (this.offSetLeft - 1) * 24;
		var mainChainsRight:HSpriteBatch = this.mainChainsRight;
		mainChainsRight.y = chainOffset + (this.offSetRight - 1) * 24;
		var bgChains:HSpriteBatch = this.bgChains;
		bgChains.y = -chainOffset;
		if ((this.cy + this.yr) * 24.0 != this.ty) {
			if ((this.cy + this.yr) * 24.0 < this.ty) {
				this.mainShakeAmp = 0.9;
			} else {
				this.mainShakeAmp = 0.5;
			}
			this.bgShakeAmp = 1.0;
		}
		var i:Int = 0;
		var e:h2d.SpriteBatch.BatchElement = this.mainChainsLeft.first;
		while (e != null) {
			var eNext:h2d.SpriteBatch.BatchElement = e.next;
			var mainShakeAmp2:Float = this.mainShakeAmp;
			var var20:pr.Game = pr.Game.ME;
			var ftime2:Float = var20.ftime;
			var var179:Float = Math.cos(var20.ftime * 0.3 + i * 1.4);
			var var181:Float = 14.0 + mainShakeAmp2 * var179;
			e.x = Std.int((14.0 + mainShakeAmp2 * var179 > 0.0 ? var181 + 0.5 : (var181 < 0.0 ? var181 - 0.5 : 0.0)));
			i++;
			e = eNext;
		}
		e = this.mainChainsRight.first;
		while (e != null) {
			var eNext2:h2d.SpriteBatch.BatchElement = e.next;
			var var196:Float = this.cWid * 24 - 14;
			var mainShakeAmp3:Float = this.mainShakeAmp;
			var var200:pr.Game = pr.Game.ME;
			var ftime3:Float = var200.ftime;
			var var209:Float = Math.cos(0.3 + var200.ftime * 0.3 + i * 1.3);
			var var211:Float = var196 + mainShakeAmp3 * var209;
			e.x = Std.int((var211 > 0.0 ? var211 + 0.5 : (var211 < 0.0 ? var211 - 0.5 : 0.0)));
			i++;
			e = eNext2;
		}
		var i1:Int = 0;
		var shakeSpd:Int = ((this.cy + this.yr) * 24.0 != this.ty ? 3 : 1);
		e = this.bgChains.first;
		while (e != null) {
			var eNext3:h2d.SpriteBatch.BatchElement = e.next;
			var var232:Float = this.cWid * 24 * 0.5;
			var var235:Float = this.bgShakeAmp * 3.0;
			var var237:pr.Game = pr.Game.ME;
			var ftime4:Float = var237.ftime;
			var var247:Float = Math.cos(var237.ftime * 0.2 * shakeSpd + i1 * 0.8);
			var var249:Float = var232 + var235 * var247;
			e.x = Std.int((var249 > 0.0 ? var249 + 0.5 : (var249 < 0.0 ? var249 - 0.5 : 0.0)));
			i1++;
			e = eNext3;
		}
		this.bgShakeAmp *= Math.pow(0.97, super.get_tmod());
		this.mainShakeAmp *= Math.pow(0.96, super.get_tmod());
	}
	if ((this.cy + this.yr) * 24.0 != this.ty && !this.cd._hasSetF(423624704, 0.03 * this.cd.baseFps, false)) {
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
        this.oldFootY = (this.cy + this.yr) * 24.0;
        var i: Int = 0;
        var cx: Int;
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            for (e in this._level.entities) {
                if (!Std.is(e, en.Hero) && !Std.is(e, en.Active) && !Std.is(e, en.Mob) && !Std.is(e, en.inter.ItemDrop) && !Std.is(e, en.Loot) || Std.is(e, en.mob.S_LilStaphy)) {
                    continue;
                }
                var var23: Bool;
                if (e.cx >= this.cx - this.cWid * 0.5 && e.cx < this.cx + this.cWid * 0.5) {
                    var var96: Float;
                    var96 = (e.cy + e.yr) * 24.0 - (this.cy + this.yr) * 24.0;
                    var23 = (var96 < 0.0 ? -var96 : var96) <= 2.0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    if (Std.is(e, en.Hero)) {
                        var viewport2: Viewport;
                        viewport2 = this._level.viewport;
                        viewport2.cd._setCd(226492416, 0.06 * viewport2.cd.baseFps, false, null);
                    }
                    this.snappeds[i] = e;
                    i++;
                }
            }
        }
        for (j in i...this.snappeds.length) {
            this.snappeds[j] = null;
        }
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            var accel: Float = this.acceleration * this.speed;
            var d: Int = (this.ty > (this.cy + this.yr) * 24.0 ? 1 : -1);
            if (this.moveDir == 1 && (this.cy + this.yr) * 24.0 > this.ty - 10.0 || this.moveDir == -1 && (this.cy + this.yr) * 24.0 < this.ty + 10.0) {
                this.onArrival(d);
            } else {
                this.dy += d * accel;
                this.frict = 0.98;
            }
            if (this.dy > 0.0 && (this.cy + this.yr) * 24.0 >= (this.yBottom + 1) * 24) {
                this.cy = this.yBottom;
                this.yr = 1.0;
                this.dy = 0.0;
            }
            if (this.dy < 0.0 && (this.cy + this.yr) * 24.0 <= (this.yTop + 1) * 24) {
                this.cy = this.yTop;
                this.yr = 1.0;
                this.dy = 0.0;
            }
        }
        super.fixedUpdate();
        var c: Int;
        var c1: Int;
        if (this.lastCy != this.cy) {
            for (d in 0...this.cWid) {
                cx = this.cx - Std.int(this.cWid * 0.5) + d;
                var var38: LevelMap = (this._level == null ? null : this._level.map);
                c = var38.collisions[cx + (this.lastCy + 1) * var38.wid];
                if (c & 32 != 0 && c & 1 != 0 && c & 256 != 0) {
                    c1 = c & -9;
                    var solid: Bool = false;
                    c1 = (solid ? c1 | 2 : c1 & -3);
                    c1 = (solid ? c1 | 1 : c1 & -2);
                    c1 = (solid ? c1 | 256 : c1 & -257);
                    if (solid) {
                        c1 = c1 | 32;
                        c = c1;
                    } else {
                        c1 = c1 & -33;
                        c = c1;
                    }
                }
                var var40: LevelMap = (this._level == null ? null : this._level.map);
                var40.collisions[cx + (this.lastCy + 1) * var40.wid] = c;
                (((this._level == null ? null : this._level.map)).groundYr)[(cx + this.lastCy * ((this._level == null ? null : this._level.map)).wid)] = 1.0;
            }
            this.lastCy = this.cy;
            for (e1001 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e1001.dy + e1001.bdy != 0.0 && this.dy < 0.0 && e1001.cx >= this.xLeft && e1001.cx <= this.xRight && e1001.cy == this.lastCy + 1 && (e1001.ignoreGround == null || e1001.cy >= e1001.ignoreGround.untilY)) {
                    e1001.yr = this.yr;
                    e1001.cy = this.cy;
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (Std.is(e1, en.mob.S_LilStaphy)) {
                    continue;
                }
                if (!(0.0 < this.dy) || e1.cx < this.xLeft || this.xRight < e1.cx || e1.cy != this.lastCy + 1) {
                    continue;
                }
                e1.cy = this.cy;
                e1.yr = this.yr;
            }
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
                if (Std.is(e2, en.mob.S_LilStaphy) && e2.cx >= this.xLeft && this.xRight >= e2.cx && e2.cy == this.lastCy + 1) {
                    var e2Cd: tool.Cooldown;
                    e2Cd = e2.cd;
                    var var373: Float;
                    var373 = Math.ffloor(0.4 * e2.cd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.ToolCdInst;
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
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(939524096, var373);
                            e2Cd.fastCheck.set(939524096, cdInst);
                            e2Cd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        for (d in 0...this.cWid) {
            cx = this.cx - Std.int(this.cWid * 0.5) + d;
            var var401: LevelMap = (this._level == null ? null : this._level.map);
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
            var var432: LevelMap = (this._level == null ? null : this._level.map);
            var432.collisions[cx + (this.cy + 1) * var432.wid] = c;
            (((this._level == null ? null : this._level.map)).groundYr)[(cx + this.cy * ((this._level == null ? null : this._level.map)).wid)] = this.yr;
        }
        for (e in this.snappeds) {
            if (e == null) {
                break;
            }
            e.cy = this.cy;
            e.yr = this.yr;
            var eCd: tool.Cooldown;
            eCd = e.cd;
            var var478: Float;
            var478 = Math.ffloor(0.06 * e.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst;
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
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    cdInst2 = new tool.Cooldown.ToolCdInst(941621248, var478);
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
}
