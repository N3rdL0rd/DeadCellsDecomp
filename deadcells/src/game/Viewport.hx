// This file has been completely decompiled.

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class Viewport extends Process implements hxbit.Serializable {
    public static var NATIVE_WIDTH: Int = 683;
    public static var NATIVE_HEIGHT: Int = 400;

    public static function damp(a: Float, b: Float, rate: Float, tmod: Float): Float {
        var dt: Float = tmod / 60.0;
        return (b - a) * (1.0 - Math.exp(-rate * dt)) + a;
    }

    @:s public var x: Float;
    @:s public var y: Float;
    @:s public var realX: Float;
    @:s public var realY: Float;
    @:s public var oldRealX: Float;
    @:s public var oldRealY: Float;
    @:s public var wid: Int;
    @:s public var hei: Int;
    @:s public var tx: Float;
    @:s public var ty: Float;
    @:s public var dx: Float;
    @:s public var dy: Float;
    @:s public var tracked: Entity;
    public var tiltX: Float;
    public var tiltY: Float;
    public var tiltDistX: Float;
    public var tiltDistY: Float;
    public var combat: tool.FPoint;
    public var poi: tool.FPoint;
    public var horizontal: Float = 0.0;
    public var vertical: Float = 0.0;
    public var bAng: Float = 0.0;
    public var bDist: Float = 0.0;
    public var customSlowSpeed: Float = -1.0;
    @:s public var minZoom: Float = 1.0;
    public var zoom(default, set): Float = 1.0;
    public var newVpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = { xMin: 0, yMin: 0, xMax: 99999, yMax: 99999 };
    public var debugMarks: haxe.ds.StringMap<Dynamic>;
    @:s public var level: pr.Level;
    public var shakeX: Float = 0.0;
    public var shakeY: Float = 0.0;
    public var bmpFocus: HSprite;
    public var padding: Int = 72;

    public function new(lvl: pr.Level) {
        this.level = lvl;
        this.x = this.y = 0.0;
        this.realX = this.realY = 0.0;
        this.dx = this.dy = 0.0;
        this.wid = this.hei = 1;
        this.tx = this.ty = 0.0;
        this.tiltX = this.tiltY = 0.0;
        this.tiltDistX = 84.0;
        this.tiltDistY = 108.0;
        super(lvl);
    }

    public function set_zoom(v: Float): Float {
        this.zoom = v;
        return v;
    }

    public function onReload(): Void {
        this.init();
        this.level.addChild(this);
    }

    public override function init(): Void {
        super.init();
        this.tiltX = this.tiltY = 0.0;
        this.tiltDistX = 84.0;
        this.tiltDistY = 108.0;
        this.combat = new tool.FPoint(-1.0, -1.0);
        this.poi = new tool.FPoint(-1.0, -1.0);
        this.onResize();
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.debugMarks != null) {
            var e: { function hasNext(): Bool; function next(): HSprite; } = this.debugMarks.iterator();
            while (e.hasNext()) {
                var e1: HSprite;
                e1 = e.next();
                if (e1 != null && e1.parent != null) {
                    e1.parent.removeChild(e1);
                }
            }
            this.debugMarks = null;
        }
        if (this.bmpFocus != null) {
            var bmpFocus: HSprite = this.bmpFocus;
            if (bmpFocus != null && bmpFocus.parent != null) {
                bmpFocus.parent.removeChild(bmpFocus);
            }
        }
        this.tracked = null;
        this.combat = null;
        this.poi = null;
    }

    public override function onResize(): Void {
        super.onResize();
        this.updateSizes();
        if (this.bmpFocus != null) {
            var bmpFocus3: HSprite = this.bmpFocus;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var bmpFocus2: HSprite = this.bmpFocus;
            var offset: h2d.col.IPoint;
            if (!bmpFocus2.destroyed && bmpFocus2.lib != null && bmpFocus2.groupName != null && bmpFocus2.frameData != null) {
                var frameData2: FrameData = bmpFocus2.frameData;
                bmpFocus2.rawTile.setPosition(frameData2.x, frameData2.y);
                bmpFocus2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                offset = new h2d.col.IPoint();
                var pivot1: libs.heaps.slib.SpritePivot = bmpFocus2.pivot;
                if (!pivot1.isUndefined && !pivot1.usingFactor) {
                    offset.x = -Std.int(bmpFocus2.pivot.coordX + realX2);
                    offset.y = -Std.int(bmpFocus2.pivot.coordY + realY2);
                } else {
                    var pivot2: libs.heaps.slib.SpritePivot = bmpFocus2.pivot;
                    if (!pivot2.isUndefined && pivot2.usingFactor) {
                        offset.x = -Std.int(realWid2 * bmpFocus2.pivot.centerFactorX + realX2);
                        offset.y = -Std.int(realHei2 * bmpFocus2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bmpFocus2.rawTile.width;
                var rawTileHeight: Float = bmpFocus2.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot3: libs.heaps.slib.SpritePivot = bmpFocus2.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    offset.x = -Std.int(bmpFocus2.pivot.coordX);
                    offset.y = -Std.int(bmpFocus2.pivot.coordY);
                } else {
                    var pivot4: libs.heaps.slib.SpritePivot = bmpFocus2.pivot;
                    if (!pivot4.isUndefined && pivot4.usingFactor) {
                        offset.x = -Std.int(rawTileWidth * bmpFocus2.pivot.centerFactorX);
                        offset.y = -Std.int(rawTileHeight * bmpFocus2.pivot.centerFactorY);
                    }
                }
            }
            bmpFocus2.rawTile.dx = offset.x;
            bmpFocus2.rawTile.dy = offset.y;
            bmpFocus3.scaleX = customStageWidth / bmpFocus2.rawTile.width;
            var bmpFocus4: HSprite = this.bmpFocus;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bmpFocus5: HSprite = this.bmpFocus;
            if (!bmpFocus5.destroyed && bmpFocus5.lib != null && bmpFocus5.groupName != null && bmpFocus5.frameData != null) {
                var frameData3: FrameData = bmpFocus5.frameData;
                bmpFocus5.rawTile.setPosition(frameData3.x, frameData3.y);
                bmpFocus5.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                offset = new h2d.col.IPoint();
                var pivot5: libs.heaps.slib.SpritePivot = bmpFocus5.pivot;
                if (!pivot5.isUndefined && !pivot5.usingFactor) {
                    offset.x = -Std.int(bmpFocus5.pivot.coordX + realX3);
                    offset.y = -Std.int(bmpFocus5.pivot.coordY + realY3);
                } else {
                    var pivot6: libs.heaps.slib.SpritePivot = bmpFocus5.pivot;
                    if (!pivot6.isUndefined && pivot6.usingFactor) {
                        offset.x = -Std.int(realWid3 * bmpFocus5.pivot.centerFactorX + realX3);
                        offset.y = -Std.int(realHei3 * bmpFocus5.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = bmpFocus5.rawTile.width;
                var rawTileHeight2: Float = bmpFocus5.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot7: libs.heaps.slib.SpritePivot = bmpFocus5.pivot;
                if (!pivot7.isUndefined && !pivot7.usingFactor) {
                    offset.x = -Std.int(bmpFocus5.pivot.coordX);
                    offset.y = -Std.int(bmpFocus5.pivot.coordY);
                } else {
                    var pivot8: libs.heaps.slib.SpritePivot = bmpFocus5.pivot;
                    if (!pivot8.isUndefined && pivot8.usingFactor) {
                        offset.x = -Std.int(rawTileWidth2 * bmpFocus5.pivot.centerFactorX);
                        offset.y = -Std.int(rawTileHeight2 * bmpFocus5.pivot.centerFactorY);
                    }
                }
            }
            bmpFocus5.rawTile.dx = offset.x;
            bmpFocus5.rawTile.dy = offset.y;
            bmpFocus4.scaleY = customStageHeight / bmpFocus5.rawTile.height;
        }
    }

    public function track(e: Entity, immediate: Null<Bool> = false): Void {
        if (this.destroyed || e == null || e.life <= 0 || e.destroyed || this.cd.fastCheck.exists(41943040) || ui.Console.ME.flags.exists("noTrack")) {
            return;
        }
        this.tracked = e;
        var cd2: Cooldown = this.cd;
        cd2._setCd(46137344, 0.2 * this.cd.baseFps, false, null);
        if (cast(immediate, Bool)) {
            var tracked2: Entity = this.tracked;
            var tracked3: Entity = this.tracked;
            var value: Float = tracked2.cx + tracked2.xr;
            this.x = this.tx = value * 24.0;
            var value2: Float = tracked3.cy + tracked3.yr;
            var value3: Float = tracked3.hei * 0.5;
            this.y = this.ty = value2 * 24.0 - value3;
            this.dx = this.dy = 0.0;
            this.updateRealPos();
            this.oldRealX = this.realX;
            this.oldRealY = this.realY;
            var poi: tool.FPoint = this.poi;
            poi.x = -1.0;
            poi.y = -1.0;
            var combat: tool.FPoint = this.combat;
            combat.x = -1.0;
            combat.y = -1.0;
            this.horizontal = 0.0;
            this.vertical = 0.0;
        }
    }

    public function stopTracking(): Void {
        this.tracked = null;
    }

    public function jumpToTarget(): Void {
        if (this.tracked == null) {
            return;
        }
        var tracked3: Entity = this.tracked;
        var tracked2: Entity = this.tracked;
        var value: Float = tracked3.cx + tracked3.xr;
        this.x = this.tx = value * 24.0;
        var value2: Float = tracked2.cy + tracked2.yr;
        var value3: Float = tracked2.hei * 0.5;
        this.y = this.ty = value2 * 24.0 - value3;
        this.dx = this.dy = 0.0;
        this.updateRealPos();
        this.oldRealX = this.realX;
        this.oldRealY = this.realY;
    }

    public function bumpAng(ang: Float, pow_: Null<Float> = 1.0): Void {
        if (!Main.ME.options.screenShakes) {
            return;
        }
        this.bAng = ang + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.bDist = cast(pow_, Float) * 15.0;
        var cd2: Cooldown = this.cd;
        cd2._setCd(20971520, 0.1 * this.cd.baseFps, false, null);
    }

    public function bumpDir(dir: Int, pow_: Null<Float> = 1.0): Void {
        if (!Main.ME.options.screenShakes) {
            return;
        }
        this.bAng = (dir == 1 ? 0.0 : 3.14) + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.bDist = cast(pow_, Float) * 15.0;
        var cd2: Cooldown = this.cd;
        cd2._setCd(20971520, 0.1 * this.cd.baseFps, false, null);
    }

    public function shakeS(xPow: Float, yPow: Float, d: Float): Void {
        if (this.destroyed || !Main.ME.options.screenShakes) {
            return;
        }
        xPow = (xPow < 0.0 ? 0.0 : (xPow > 1.0 ? 1.0 : xPow));
        var _tween: Tween;
        if (this.shakeX < xPow) {
            _tween = this.tw.create_(function(): Dynamic {
                return this.shakeX;
            }, function(_setV: Dynamic): Void {
                this.shakeX = cast(_setV, Float);
            }, xPow, 0.0, null, d * 1000.0);
        }
        yPow = (yPow < 0.0 ? 0.0 : (yPow > 1.0 ? 1.0 : yPow));
        if (this.shakeY < yPow) {
            _tween = this.tw.create_(function(): Dynamic {
                return this.shakeY;
            }, function(_setV: Dynamic): Void {
                this.shakeY = cast(_setV, Float);
            }, yPow, 0.0, null, d * 1000.0);
        }
    }

    public function shakeReversedS(xPow: Float, yPow: Float, d: Float): Void {
        if (this.destroyed || !Main.ME.options.screenShakes) {
            return;
        }
        xPow = (xPow < 0.0 ? 0.0 : (xPow > 1.0 ? 1.0 : xPow));
        var _tween: Tween;
        if (this.shakeX < xPow) {
            _tween = this.tw.create_(function(): Dynamic {
                return this.shakeX;
            }, function(_setV: Dynamic): Void {
                this.shakeX = cast(_setV, Float);
            }, cast 0, xPow, null, d * 1000.0);
        }
        yPow = (yPow < 0.0 ? 0.0 : (yPow > 1.0 ? 1.0 : yPow));
        if (this.shakeY < yPow) {
            _tween = this.tw.create_(function(): Dynamic {
                return this.shakeY;
            }, function(_setV: Dynamic): Void {
                this.shakeY = cast(_setV, Float);
            }, cast 0, yPow, null, d * 1000.0);
        }
    }

    public function cancelShake(): Void {
        this.tw.terminate_(function(): Dynamic {
            return this.shakeX;
        }, function(_setV: Dynamic): Void {
            this.shakeX = cast(_setV, Float);
        }, false);
        this.tw.terminate_(function(): Dynamic {
            return this.shakeY;
        }, function(_setV: Dynamic): Void {
            this.shakeY = cast(_setV, Float);
        }, false);
        this.shakeX = this.shakeY = 0.0;
    }

    public function zoomFromTo(from: Float, to: Float, sec: Float, ease: TType): Void {
        this.tw.terminate_(function(): Dynamic {
            return this.zoom;
        }, function(_setV: Dynamic): Void {
            this.set_zoom(cast(_setV, Float));
        }, false);
        this.set_zoom(from);
        this.updateSizes();
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.zoom;
        }, function(_setV: Dynamic): Void {
            this.set_zoom(cast(_setV, Float));
        }, null, to, null, sec * 1000.0);
        _tween.update(this.updateSizes);
    }

    public function updateSizes(): Void {
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value: Float = customStageWidth / (Main.ME.pixelScale * this.zoom);
        var wid: Int;
        if (value > 0.0) {
            var n: Int = Std.int(value + 0.5);
            wid = (n < value ? n + 1 : n);
        } else {
            if (value < 0.0) {
                var n2: Int;
                n2 = Std.int(value - 0.5);
                wid = (n2 < value ? n2 + 1 : n2);
            } else {
                wid = 0;
            }
        }
        this.wid = wid;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value2: Float = customStageHeight / (Main.ME.pixelScale * this.zoom);
        var hei: Int;
        if (value2 > 0.0) {
            var n3: Int = Std.int(value2 + 0.5);
            hei = (n3 < value2 ? n3 + 1 : n3);
        } else {
            if (value2 < 0.0) {
                var n4: Int;
                n4 = Std.int(value2 - 0.5);
                hei = (n4 < value2 ? n4 + 1 : n4);
            } else {
                hei = 0;
            }
        }
        this.hei = hei;
    }

    public function getOffsetX(): Float {
        if (ui.Console.ME.flags.exists(ui.Console.VP)) {
            return 0.0;
        }
        return this.shakeX * Math.cos(this.ftime * 2.0) * 10.0 + Math.cos(this.bAng) * this.bDist;
    }

    public function getOffsetY(): Float {
        if (ui.Console.ME.flags.exists(ui.Console.VP)) {
            return 0.0;
        }
        return this.shakeY * Math.sin(this.ftime * 1.5) * 10.0 + Math.sin(this.bAng) * this.bDist;
    }

    public function goTo(x: Float, y: Float, immediate: Null<Bool> = false): Void {
        this.tracked = null;
        this.tx = x;
        this.ty = y;
        if (cast(immediate, Bool)) {
            this.tx = x;
            this.x = x;
            this.ty = y;
            this.y = y;
            this.dx = this.dy = 0.0;
            this.updateRealPos();
            this.oldRealX = this.realX;
            this.oldRealY = this.realY;
            var poi: tool.FPoint = this.poi;
            poi.x = -1.0;
            poi.y = -1.0;
            var combat: tool.FPoint = this.combat;
            combat.x = -1.0;
            combat.y = -1.0;
            this.horizontal = 0.0;
            this.vertical = 0.0;
        }
    }

    public function getNormalizeScreenPos(ox: Float, oy: Float): tool.FPoint {
        var norm: tool.FPoint = new tool.FPoint(0.0, 0.0);
        norm.x = (ox - (this.realX - this.wid * 0.5)) / this.wid;
        norm.y = (oy - (this.realY - this.hei * 0.5)) / this.hei;
        return norm;
    }

    public function showFocus(x: Float, y: Float, alpha: Float = 1.0): Void {
        if (this.bmpFocus == null) {
            var rtSpriteSmooth: Null<Bool> = null;
            var rtSpriteParent: h2d.Object = null;
            var hSprite: HSprite = new HSprite(Assets.gameElements, "focus", 0);
            if (rtSpriteParent != null) {
                rtSpriteParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (rtSpriteSmooth != null) {
                hSprite.smooth = rtSpriteSmooth;
            }
            this.bmpFocus = hSprite;
        }
        {
        var bmpFocus3: HSprite = this.bmpFocus;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var bmpFocus2: HSprite = this.bmpFocus;
        var iPoint: h2d.col.IPoint;
        if (!bmpFocus2.destroyed && bmpFocus2.lib != null && bmpFocus2.groupName != null && bmpFocus2.frameData != null) {
            var frameData2: FrameData = bmpFocus2.frameData;
            bmpFocus2.rawTile.setPosition(frameData2.x, frameData2.y);
            bmpFocus2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            if (bmpFocus2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(bmpFocus2.pivot.coordX + realX2);
                iPoint.y = -Std.int(bmpFocus2.pivot.coordY + realY2);
            } else {
                if (bmpFocus2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * bmpFocus2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * bmpFocus2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bmpFocus2.rawTile.width;
            var rawTileHeight: Float = bmpFocus2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (bmpFocus2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(bmpFocus2.pivot.coordX);
                iPoint.y = -Std.int(bmpFocus2.pivot.coordY);
            } else {
                if (bmpFocus2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * bmpFocus2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * bmpFocus2.pivot.centerFactorY);
                }
            }
        }
        bmpFocus2.rawTile.dx = iPoint.x;
        bmpFocus2.rawTile.dy = iPoint.y;
        bmpFocus3.scaleX = customStageWidth / bmpFocus2.rawTile.width;
        var bmpFocus4: HSprite = this.bmpFocus;
        }
        {
        var bmpFocus4: HSprite = this.bmpFocus;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bmpFocus5: HSprite = this.bmpFocus;
        var iPoint2: h2d.col.IPoint;
        if (!bmpFocus5.destroyed && bmpFocus5.lib != null && bmpFocus5.groupName != null && bmpFocus5.frameData != null) {
            var frameData3: FrameData = bmpFocus5.frameData;
            bmpFocus5.rawTile.setPosition(frameData3.x, frameData3.y);
            bmpFocus5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            if (bmpFocus5.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(bmpFocus5.pivot.coordX + realX3);
                iPoint2.y = -Std.int(bmpFocus5.pivot.coordY + realY3);
            } else {
                if (bmpFocus5.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(realWid3 * bmpFocus5.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * bmpFocus5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bmpFocus5.rawTile.width;
            var rawTileHeight2: Float = bmpFocus5.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            if (bmpFocus5.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(bmpFocus5.pivot.coordX);
                iPoint2.y = -Std.int(bmpFocus5.pivot.coordY);
            } else {
                if (bmpFocus5.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(rawTileWidth2 * bmpFocus5.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * bmpFocus5.pivot.centerFactorY);
                }
            }
        }
        bmpFocus5.rawTile.dx = iPoint2.x;
        bmpFocus5.rawTile.dy = iPoint2.y;
        bmpFocus4.scaleY = customStageHeight / bmpFocus5.rawTile.height;
        }
        pr.Game.ME.root.addChildAt(this.bmpFocus, Const.ROOT_DP_CTX_UI);
        this.goTo(x, y, null);
        var cd2: Cooldown = this.cd;
        cd2._setCd(457179136, this.cd.baseFps, false, null);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.bmpFocus.alpha; }, function(_setV: Dynamic): Void { this.bmpFocus.alpha = cast(_setV, Float); }, cast 0, alpha, 200.0);
    }

    public function closeFocus(): Void {
        if (this.bmpFocus == null) {
            return;
        }
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.bmpFocus.alpha;
        }, function(_setV: Dynamic): Void {
            this.bmpFocus.alpha = cast(_setV, Float);
        }, null, 0.0, null, 200.0);
    }

    public override function update(): Void {
        super.update();
        var customSlowSpeed: Float;
        if (this.cd.fastCheck.exists(159383552)) {
            if (this.customSlowSpeed > 0.0) {
                customSlowSpeed = this.customSlowSpeed;
            } else {
                customSlowSpeed = 0.33;
            }
        } else {
            customSlowSpeed = (this.cd.fastCheck.exists(226492416) ? 4.5 : 1.0);
        }
        var speedMul: Float = customSlowSpeed * Main.ME.options.playerCameraSpeed;
        if (this.cd.fastCheck.exists(155189248)) {
            return;
        }
        if (this.tracked != null && this.tracked.destroyed) {
            this.tracked = null;
        }
        var x: Float;
        var y: Float;
        if (this.tracked != null && !ui.Console.ME.flags.exists(ui.Console.VP)) {
            var tx: Float;
            if(this.tracked.spr==null||this.tracked.spr.x==0.0){
                var tracked3: Entity;
                tracked3 = this.tracked;
                tx = (tracked3.cx + tracked3.xr) * 24.0;
            } else {
                tx = this.tracked.spr.x;
            }
            this.tx = tx;
            var ty: Float;
            if(this.tracked.spr==null||this.tracked.spr.y==0.0){
                var tracked4: Entity;
                tracked4 = this.tracked;
                ty = (tracked4.cy + tracked4.yr) * 24.0 - tracked4.hei * 0.5;
            } else {
                var tracked5: Entity;
                tracked5 = this.tracked;
                var tracked2: Entity;
                tracked2 = this.tracked;
                ty = this.tracked.spr.y + ((tracked5.cy + tracked5.yr) * 24.0 - tracked5.hei * 0.5 - (tracked2.cy + tracked2.yr) * 24.0);
            }
            this.ty = ty;
            var targetDampRate: Float = 8.0 * Main.ME.options.playerCameraSpeed;
            var poiDampRate: Float = 8.0 * Main.ME.options.poiCameraSpeed;
            var game: pr.Game = this.tracked._level.game;
            if (this.cd != null && this.cd.fastCheck.exists(717225984) || game != null && game.hasCinematic()) {
                this.horizontal *= Math.pow(0.7, this.tmod);
            } else {
                if (!Std.is(this.tracked, en.Hero)) {
                    this.horizontal = 0.0;
                } else {
                    var flag: Bool;
                    if (this.tracked.dx == 0.0) {
                        var tracked6: Entity;
                        tracked6 = this.tracked;
                        flag = tracked6.collisionMode == CollisionMode.Ladder || tracked6.collisionMode == CollisionMode.WallGrab;
                    } else {
                        flag = true;
                    }
                    if (flag) {
                        var tracked7: Entity;
                        tracked7 = this.tracked;
                        var value: Float = tracked7.dx + tracked7.bdx;
                        var r: Float;
                        r = targetDampRate * ((value < 0.0 ? -value : value) >= 0.35 ? 3.0 : 0.6);
                        var horizontal: Float;
                        horizontal = this.horizontal;
                        this.horizontal = Viewport.damp(horizontal, this.tracked.dir * 100, r, this.tmod);
                    }
                }
            }
            this.tx += this.horizontal * Main.ME.options.cameraPlayerMovementInfluence;
            if (this.tracked.affects[11].length > 0) {
                this.vertical = Viewport.damp(this.vertical, 150.0, targetDampRate * 2.0, this.tmod);
                speedMul *= 3.0;
            } else {
                if (this.tracked.affects[45].length > 0) {
                    var vertical: Float;
                    vertical = this.vertical;
                    this.vertical = Viewport.damp(vertical, -300.0 * this.tracked.getHighestAffectDurationS(45), targetDampRate * 2.0, this.tmod);
                    speedMul *= 3.0;
                } else {
                    if (this.cd != null && this.cd.fastCheck.exists(562036736) || game != null && game.hasCinematic()) {
                        this.vertical *= Math.pow(0.7, this.tmod);
                    } else {
                        var tracked8: Entity;
                        tracked8 = this.tracked;
                        if(tracked8.collisionMode==CollisionMode.Ladder||tracked8.collisionMode==CollisionMode.WallGrab){
                            var flag2: Bool;
                            if (this.tracked.collisionMode == CollisionMode.WallGrab) {
                                var tracked9: Entity;
                                tracked9 = this.tracked;
                                flag2 = tracked9.dy + tracked9.bdy < -0.1;
                            } else {
                                flag2 = false;
                            }
                            var offset: Int;
                            offset = (flag2 ? 120 : 80);
                            var trackedY100=this.tracked;                        if ((trackedY100.dy+trackedY100.bdy) < 0.0) {
                                this.vertical = Viewport.damp(this.vertical, -offset, targetDampRate, this.tmod);
                            }
                            var trackedY103=this.tracked;                        if ((trackedY103.dy+trackedY103.bdy) > 0.0) {
                                this.vertical = Viewport.damp(this.vertical, offset, targetDampRate, this.tmod);
                            }
                        } else {
                            var flag3: Bool;
                            if (Std.is(this.tracked, en.hero.Richter)) {
                                var tracked10: Entity;
                                tracked10 = this.tracked;
                                flag3 = tracked10.dy + tracked10.bdy > 0.5;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                this.vertical = Viewport.damp(this.vertical, 100.0, targetDampRate, this.tmod);
                                speedMul *= 1.5;
                            } else {
                                if (!this.tracked.cd.fastCheck.exists(39845888) && this.tracked.dy >= 0.25 ){var ta=this.tracked; if(ta.dy+ta.bdy>0.0){
                                        this.vertical = Viewport.damp(this.vertical, 55.0, targetDampRate * 2.0, this.tmod);
                                    }}
                                var tracked11: Entity;
                                tracked11 = this.tracked;
                                var flag4: Bool;
                                if (tracked11._level != null) {
                                    var levelMap: LevelMap;
                                    if (tracked11._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tracked11._level.map;
                                    }
                                    if (levelMap != null) {
                                        var levelMap2: LevelMap;
                                        if (tracked11._level == null) {
                                            levelMap2 = null;
                                        } else {
                                            levelMap2 = tracked11._level.map;
                                        }
                                        var cx2: Int;
                                        cx2 = tracked11.cx;
                                        var n: Int = tracked11.cy + 1;
                                        var levelMap3: LevelMap;
                                        var cx: Int;
                                        var cy: Int;
                                        if(!(levelMap2.hasColl(cx2,n) && tracked11.yr>=(tracked11._level==null?null:tracked11._level.map).getGroundYr(tracked11.cx,tracked11.cy,tracked11.xr,tracked11.yr) && tracked11.dy==0.0)){
                                            if (!tracked11.ignoreSlopes && Math.abs(tracked11.dy) < 0.1) {
                                                if (tracked11._level == null) {
                                                    levelMap3 = null;
                                                } else {
                                                    levelMap3 = tracked11._level.map;
                                                }
                                                cx = tracked11.cx;
                                                cy = tracked11.cy;
                                                flag4 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                                            } else {
                                                flag4 = false;
                                            }
                                        }else flag4=true;
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = false;
                                }
                                if (flag4) {
                                    var verticalTarget: Float;
                                    verticalTarget = -5.0;
                                    var flag165_0:Null<Int>=null;var flag165_1:Null<Int>=null;                                var n2: Null<Int>;
                                    n2 = 1;var flag165_2:Null<Int>=null;var flag165_3:Null<Int>=null;
                                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                    infosFlagsProps = this.level.map.infos.flagsProps;
                                    var flag5: Bool;
                                    if (flag165_0 != null) {
                                        flag5 = infosFlagsProps.genFlags & 1 << cast(flag165_0, Int) != 0;
                                    } else {
                                        if (flag165_1 != null) {
                                            flag5 = infosFlagsProps.lootFlags & 1 << cast(flag165_1, Int) != 0;
                                        } else {
                                            if (n2 != null) {
                                                flag5 = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                                            } else {
                                                if (flag165_2 != null) {
                                                    flag5 = infosFlagsProps.metaFlags & 1 << cast(flag165_2, Int) != 0;
                                                } else {
                                                    if(flag165_3!=null)flag5=infosFlagsProps.visualFlags & 1 << cast(flag165_3, Int) != 0;else flag5=true;
                                                }
                                            }
                                        }
                                    }
                                    if (flag5) {
                                        verticalTarget += 30.0;
                                    }
                                    var flag190_0:Null<Int>=null;var flag190_1:Null<Int>=null;                                var n3: Null<Int>;
                                    n3 = 2;var flag190_2:Null<Int>=null;var flag190_3:Null<Int>=null;
                                    var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                    infosFlagsProps2 = this.level.map.infos.flagsProps;
                                    var flag6: Bool;
                                    if (flag190_0 != null) {
                                        flag6 = infosFlagsProps2.genFlags & 1 << cast(flag190_0, Int) != 0;
                                    } else {
                                        if (flag190_1 != null) {
                                            flag6 = infosFlagsProps2.lootFlags & 1 << cast(flag190_1, Int) != 0;
                                        } else {
                                            if (n3 != null) {
                                                flag6 = infosFlagsProps2.gameplayFlags & 1 << cast(n3, Int) != 0;
                                            } else {
                                                if (flag190_2 != null) {
                                                    flag6 = infosFlagsProps2.metaFlags & 1 << cast(flag190_2, Int) != 0;
                                                } else {
                                                    if(flag190_3!=null)flag6=infosFlagsProps2.visualFlags & 1 << cast(flag190_3, Int) != 0;else flag6=true;
                                                }
                                            }
                                        }
                                    }
                                    if (flag6) {
                                        verticalTarget -= 30.0;
                                    }
                                    if (this.tracked.cd.fastCheck.exists(941621248)) {
                                        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
                                            if (e.isSnapping(this.tracked)) {
                                                var q: Float;
                                                if (e.dy < 0.0) {
                                                    var value2: Float = e.dy * -1.0;
                                                    q = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
                                                    verticalTarget -= 80.0 * q;
                                                } else {
                                                    if (e.dy > 0.0) {
                                                        var eDy: Float;
                                                        eDy = e.dy;
                                                        q = (eDy < 0.0 ? 0.0 : (eDy > 1.0 ? 1.0 : eDy));
                                                        verticalTarget += 80.0 * q;
                                                    }
                                                }
                                                break;
                                            }
                                        }
                                    }
                                    this.vertical = Viewport.damp(this.vertical, verticalTarget, targetDampRate, this.tmod);
                                }
                            }
                        }
                    }
                }
            }
            this.ty += this.vertical * Main.ME.options.cameraPlayerMovementInfluence;
            var tiltX2: Float = this.tiltX;
            this.tx += (tiltX2 < -1.0 ? -1.0 : (tiltX2 > 1.0 ? 1.0 : tiltX2)) * this.tiltDistX;
            var tiltY2: Float = this.tiltY;
            this.ty += (tiltY2 < -1.0 ? -1.0 : (tiltY2 > 1.0 ? 1.0 : tiltY2)) * this.tiltDistY;
            if (this.cd.fastCheck.exists(557842432)) {
                speedMul *= 1.5;
            }
            var poiStrength: Float = 1.0;
            if (this.poi.x == -1.0) {
                var poi3: tool.FPoint;
                poi3 = this.poi;
                poi3.x = this.tx;
                poi3.y = this.ty;
            } else {
                var nPois: Int;
                nPois = 0;
                var newPoi: tool.FPoint;
                newPoi = new tool.FPoint(0.0, 0.0);
                for (e1 in this.level.entities) {
                    var is2: Bool;
                    is2 = Std.is(e1, en.mob.Boss);
                    if (is2 && (cast e1 : en.mob.Boss).isReady() && !(cast e1 : en.mob.Boss).cameraTrackingDisabled) {
                        var newPoiX: Float;
                        newPoiX = newPoi.x;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var value3: Float = e1Cx2 + e1.xr;
                        newPoi.x = newPoiX + (value3 * 24.0 + (cast e1 : en.mob.Boss).offsetCamX);
                        var newPoiY: Float;
                        newPoiY = newPoi.y;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var value4: Float = (e1Cy2 + e1.yr) * 24.0;
                        var value5: Float = value4 - e1.hei * 0.5;
                        var e1_2: en.mob.Boss;
                        e1_2 = (cast e1 : en.mob.Boss);
                        newPoi.y = newPoiY + (value5 + e1_2.offsetCamY);
                        nPois++;
                    } else {
                        if (Std.is(e1, en.mob.boss.Queen) && (cast e1 : en.mob.boss.Queen).isReady()) {
                            var tracked13: Entity;
                            tracked13 = this.tracked;
                            var value6: Float;
                            if (e1 == null) {
                                value6 = 99999.0;
                            } else {
                                var value7: Float;
                                if (e1 == null) {
                                    value7 = 99999.0;
                                } else {
                                    var halfCell=0.020833333333333332;
                                    var cx4: Float;
                                    cx4 = tracked13.cx;
                                    var value8: Float = cx4 + tracked13.xr;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var value9: Float = value8 - (e1Cx4 + e1.xr);
                                    var cy3: Float;
                                    cy3 = tracked13.cy;
                                    var value10: Float = cy3 + tracked13.yr;
                                    var value11: Float = value10 - halfCell * tracked13.hei;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var value12: Float = e1Cy4 + e1.yr;
                                    var value13: Float = value12 - halfCell * e1.hei;
                                    var deltaY=value11 - value13;value7=value9*value9+deltaY*deltaY;
                                }
                                value6 = Math.sqrt(value7);
                            }
                            var value14: Float = (value6 - 25.0) / -15.0;
                            var distRatio: Float;
                            distRatio = (value14 < 0.0 ? 0.0 : (value14 > 1.0 ? 1.0 : value14));
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var value15: Float = (e1Cx6 + e1.xr) * 24.0;
                            var e1_3: en.mob.Boss;
                            e1_3 = (cast e1 : en.mob.Boss);
                            x = value15 + e1_3.offsetCamX;
                            var e1Cy6: Float;
                            e1Cy6 = e1.cy;
                            var value16: Float = (e1Cy6 + e1.yr) * 24.0;
                            var value17: Float = value16 - e1.hei * 0.5;
                            var e1_4: en.mob.Boss;
                            e1_4 = (cast e1 : en.mob.Boss);
                            y = value17 + e1_4.offsetCamY;
                            var tx2: Float;
                            tx2 = this.tx;
                            newPoi.x += tx2 + (x - tx2) * distRatio;
                            var ty2: Float;
                            ty2 = this.ty;
                            newPoi.y += ty2 + (y - ty2) * distRatio;
                            nPois++;
                        } else {
                            if (Std.is(e1, en.mob.Tick) && !(cast e1 : en.mob.Tick).hidden && !game.isTraining()) {
                                var newPoiX3: Float;
                                newPoiX3 = newPoi.x;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                newPoi.x = newPoiX3 + (e1Cx8 + e1.xr) * 24.0;
                                var newPoiY3: Float;
                                newPoiY3 = newPoi.y;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var value18: Float = e1Cy8 + e1.yr;
                                newPoi.y = newPoiY3 + (value18 * 24.0 - e1.hei * 0.5);
                                nPois++;
                            } else {
                                var gameHero: en.Hero;
                                gameHero = game.hero;
                                var roomAt: Room;
                                if (gameHero._level == null) {
                                    roomAt = null;
                                } else {
                                    var levelMap4: LevelMap;
                                    if (gameHero._level == null) {
                                        levelMap4 = null;
                                    } else {
                                        levelMap4 = gameHero._level.map;
                                    }
                                    roomAt = levelMap4.getRoomAt(gameHero.cx, gameHero.cy);
                                }
                                var flag7: Bool;
                                if (roomAt != null && Std.is(e1, en.mob.AmazonBase)) {
                                    var gameHero2: en.Hero;
                                    gameHero2 = game.hero;
                                    var roomAt2: Room;
                                    if (gameHero2._level == null) {
                                        roomAt2 = null;
                                    } else {
                                        var levelMap5: LevelMap;
                                        if (gameHero2._level == null) {
                                            levelMap5 = null;
                                        } else {
                                            levelMap5 = gameHero2._level.map;
                                        }
                                        roomAt2 = levelMap5.getRoomAt(gameHero2.cx, gameHero2.cy);
                                    }
                                    flag7 = roomAt2.rType == "Boss";
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var gameHero5: en.Hero;
                                    gameHero5 = game.hero;
                                    var roomAt3: Room;
                                    if (gameHero5._level == null) {
                                        roomAt3 = null;
                                    } else {
                                        var levelMap6: LevelMap;
                                        if (gameHero5._level == null) {
                                            levelMap6 = null;
                                        } else {
                                            levelMap6 = gameHero5._level.map;
                                        }
                                        roomAt3 = levelMap6.getRoomAt(gameHero5.cx, gameHero5.cy);
                                    }
                                    var m: tool.CRect;
                                    m = roomAt3.getMarkerRect("CustomEntity", "dashMode");
                                    var heroCx: Int;
                                    heroCx = game.hero.cx;
                                    var heroCy: Int;
                                    heroCy = game.hero.cy;
                                    if (heroCx >= m.cx && m.cx + m.wid - 1 >= heroCx && heroCy >= m.cy && m.cy + m.hei - 1 >= heroCy) {
                                        var newPoiX4: Float;
                                        newPoiX4 = newPoi.x;
                                        var mCx: Float;
                                        mCx = m.cx;
                                        newPoi.x = newPoiX4 + (mCx + m.wid / 2.0) * 24.0;
                                        var newPoiY4: Float;
                                        newPoiY4 = newPoi.y;
                                        var mCy: Float;
                                        mCy = m.cy;
                                        newPoi.y = newPoiY4 + (mCy + m.hei / 2.0) * 24.0;
                                        nPois++;
                                    } else {
                                        var gameHero7: en.Hero;
                                        gameHero7 = game.hero;
                                        var newPoiX5: Float;
                                        newPoiX5 = newPoi.x;
                                        var cx6: Float;
                                        cx6 = gameHero7.cx;
                                        newPoi.x = newPoiX5 + (cx6 + gameHero7.xr) * 24.0;
                                        var gameHero4: en.Hero;
                                        gameHero4 = game.hero;
                                        var newPoiY5: Float;
                                        newPoiY5 = newPoi.y;
                                        var cy5: Float;
                                        cy5 = gameHero4.cy;
                                        var value19: Float = (cy5 + gameHero4.yr) * 24.0;
                                        newPoi.y = newPoiY5 + (value19 - gameHero4.hei * 0.5 - 150.0);
                                        nPois++;
                                    }
                                } else {
                                    if (Std.is(e1, en.mob.boss.DookuBeast) && (cast e1 : en.mob.boss.DookuBeast).magmaBall != null) {
                                        var gameHero8: en.Hero;
                                        gameHero8 = game.hero;
                                        var newPoiX6: Float;
                                        newPoiX6 = newPoi.x;
                                        var cx8: Float;
                                        cx8 = gameHero8.cx;
                                        newPoi.x = newPoiX6 + (cx8 + gameHero8.xr) * 24.0;
                                        var newPoiY6: Float;
                                        newPoiY6 = newPoi.y;
                                        var e1_5: en.mob.boss.DookuBeast;
                                        e1_5 = (cast e1 : en.mob.boss.DookuBeast);
                                        newPoi.y = newPoiY6 + e1_5.cameraYFocusMagmaBall;
                                        nPois++;
                                    }
                                }
                            }
                        }
                    }
                    var tracked14: Entity;
                    tracked14 = this.tracked;
                    var n4: Int;
                    if (tracked14._level == null) {
                        n4 = -1;
                    } else {
                        var levelMap7: LevelMap;
                        if (tracked14._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = tracked14._level.map;
                        }
                        var cx9: Int;
                        cx9 = tracked14.cx;
                        var cy6: Int;
                        cy6 = tracked14.cy;
                        var cellToRoom: Int;
                        if (cx9 >= 0 && cx9 < levelMap7.wid && cy6 >= 0 && cy6 < levelMap7.hei) {
                            cellToRoom = levelMap7.cellToRoom[cx9 + cy6 * levelMap7.wid];
                        } else {
                            cellToRoom = -1;
                        }
                        n4 = cellToRoom;
                    }
                    var n5: Int;
                    if (e1._level == null) {
                        n5 = -1;
                    } else {
                        var levelMap8: LevelMap;
                        if (e1._level == null) {
                            levelMap8 = null;
                        } else {
                            levelMap8 = e1._level.map;
                        }
                        var e1Cx9: Int;
                        e1Cx9 = e1.cx;
                        var e1Cy9: Int;
                        e1Cy9 = e1.cy;
                        var cellToRoom2: Int;
                        if (e1Cx9 >= 0 && e1Cx9 < levelMap8.wid && e1Cy9 >= 0 && e1Cy9 < levelMap8.hei) {
                            cellToRoom2 = levelMap8.cellToRoom[e1Cx9 + e1Cy9 * levelMap8.wid];
                        } else {
                            cellToRoom2 = -1;
                        }
                        n5 = cellToRoom2;
                    }
                    if (n4 != n5) {
                        continue;
                    }
                    var is3: Bool;
                    is3 = Std.is(this.tracked, en.Hero);
                    var flag8: Bool;
                    if (is3 && Std.is(e1, en.mob.boss.GardenerBoss)) {
                        var tracked16: Entity;
                        tracked16 = this.tracked;
                        var value20: Float;
                        if (e1 == null) {
                            value20 = 99999.0;
                        } else {
                            var value21: Float;
                            if (e1 == null) {
                                value21 = 99999.0;
                            } else {
                                var halfCell=0.020833333333333332;
                                var cx11: Float;
                                cx11 = tracked16.cx;
                                var value22: Float = cx11 + tracked16.xr;
                                var e1Cx11: Float;
                                e1Cx11 = e1.cx;
                                var value23: Float = value22 - (e1Cx11 + e1.xr);
                                var cy8: Float;
                                cy8 = tracked16.cy;
                                var value24: Float = cy8 + tracked16.yr;
                                var value25: Float = value24 - halfCell * tracked16.hei;
                                var e1Cy11: Float;
                                e1Cy11 = e1.cy;
                                var value26: Float = e1Cy11 + e1.yr;
                                var value27: Float = value26 - halfCell * e1.hei;
                                var deltaY=value25 - value27;value21=value23*value23+deltaY*deltaY;
                            }
                            value20 = Math.sqrt(value21);
                        }
                        flag8 = value20 <= 20.0;
                    } else {
                        flag8 = false;
                    }
                    var tr0_var361_2: Bool;
                    if (flag8) {
                        var tracked17: Entity;
                        tracked17 = this.tracked;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = tracked17;
                        var tr0_var13: Bool;
                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                            if (tracked17._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = tracked17._level.map;
                            }
                            var tr0_eCx: Int = e1.cx;
                            var tr0_eCy: Int = e1.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            tr0_var361_2 = tracked17.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked17.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((tracked17.cx + tracked17.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((tracked17.cy + tracked17.yr) * 24.0 - tracked17.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((tracked17 : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (tracked17 : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((tracked17 : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (tracked17 : Entity)._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if ((tracked17 : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (tracked17 : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((tracked17 : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (tracked17 : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((tracked17 : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (tracked17 : Entity)._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if ((tracked17 : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (tracked17 : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    tr0_var361_2 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? tracked17.isPositionEmptyWithoutOneWay : tracked17.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
                        var newPoiX7: Float;
                        newPoiX7 = newPoi.x;
                        var e1Cx17: Float;
                        e1Cx17 = e1.cx;
                        var value28: Float = e1Cx17 + e1.xr;
                        newPoi.x = newPoiX7 + (value28 * 24.0 + (cast e1 : en.mob.Boss).offsetCamX);
                        var newPoiY7: Float;
                        newPoiY7 = newPoi.y;
                        var e1Cy17: Float;
                        e1Cy17 = e1.cy;
                        var value29: Float = (e1Cy17 + e1.yr) * 24.0;
                        var value30: Float = value29 - e1.hei * 0.5;
                        var e1_6: en.mob.Boss;
                        e1_6 = (cast e1 : en.mob.Boss);
                        var value31: Float = value30 + e1_6.offsetCamY;
                        newPoi.y = newPoiY7 + (value31 + 150.0 + (cast e1 : en.mob.boss.GardenerBoss).extraOffsetY);
                        nPois++;
                    } else {
                        var is5: Bool;
                        is5 = Std.is(e1, en.inter.TreasureChest);
                        var flag9: Bool;
                        if (is5 && !(cast e1 : en.inter.TreasureChest).isOpen) {
                            var tracked18: Entity;
                            tracked18 = this.tracked;
                            var value32: Float;
                            if (e1 == null) {
                                value32 = 99999.0;
                            } else {
                                var value33: Float;
                                if (e1 == null) {
                                    value33 = 99999.0;
                                } else {
                                    var halfCell=0.020833333333333332;
                                    var cx15: Float;
                                    cx15 = tracked18.cx;
                                    var value34: Float = cx15 + tracked18.xr;
                                    var e1Cx19: Float;
                                    e1Cx19 = e1.cx;
                                    var value35: Float = value34 - (e1Cx19 + e1.xr);
                                    var cy12: Float;
                                    cy12 = tracked18.cy;
                                    var value36: Float = cy12 + tracked18.yr;
                                    var value37: Float = value36 - halfCell * tracked18.hei;
                                    var e1Cy19: Float;
                                    e1Cy19 = e1.cy;
                                    var value38: Float = e1Cy19 + e1.yr;
                                    var value39: Float = value38 - halfCell * e1.hei;
                                    var deltaY=value37 - value39;value33=value35*value35+deltaY*deltaY;
                                }
                                value32 = Math.sqrt(value33);
                            }
                            flag9 = value32 <= 10.0;
                        } else {
                            flag9 = false;
                        }
                        var tr1_var361_2: Bool;
                        if (flag9) {
                            var tracked19: Entity;
                            tracked19 = this.tracked;
                            var tr1_var9: level.LevelMap;
                            var tr1_var129: level.LevelMap;
                            var tr1_var16: level.LevelMap;
                            var tr1_var215: level.LevelMap;
                            var tr1_var41: level.LevelTypes.SpotFlags;
                            var tr1_var231: level.LevelMap;
                            var tr1_var35: level.LevelMap;
                            var tr1_var322: level.LevelMap;
                            var tr1_var332: level.LevelTypes.SpotFlags;
                            var tr1_var354: Int;
                            var tr1_var364: level.LevelMap;
                            var tr1_var397: level.LevelMap;
                            var tr1_var451: level.LevelMap;
                            var tr1_var461: level.LevelTypes.SpotFlags;
                            var tr1_var480: level.LevelMap;
                            var tr1_var516: level.LevelMap;
                            var tr1_var573: level.LevelMap;
                            var tr1_var584: level.LevelTypes.SpotFlags;
                            var tr1_var615: Int;
                            var tr1_rtFlag0:Bool = false;
                            var tr1_rtLimit0:Null<Int> = null;
                            var tr1_rtOwner0:Entity = tracked19;
                            var tr1_var13: Bool;
                            if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                if (tracked19._level == null) {
                                    tr1_var9 = null;
                                } else {
                                    tr1_var9 = tracked19._level.map;
                                }
                                var tr1_eCx: Int = e1.cx;
                                var tr1_eCy: Int = e1.cy;
                                tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                            } else {
                                tr1_var13 = false;
                            }
                            if (tr1_var13) {
                                tr1_var361_2 = tracked19.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked19.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                            } else {
                                var tr1_var95: Int = Std.int((tracked19.cx + tracked19.xr) * 24.0 / 24.0);
                                var tr1_var106: Int = Std.int(((tracked19.cy + tracked19.yr) * 24.0 - tracked19.hei * 0.5) / 24.0);
                                var tr1_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                var tr1_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                if (tr1_rtLimit0 != null) {
                                    var tr1_var127: Int = tr1_var95;
                                    var tr1_var29: Int = tr1_var106;
                                    var tr1_var30: Int = tr1_var115;
                                    var tr1_var31: Int = tr1_var126;
                                    if ((tracked19 : Entity)._level == null) {
                                        tr1_var129 = null;
                                    } else {
                                        tr1_var129 = (tracked19 : Entity)._level.map;
                                    }
                                    var tr1_var37: Bool;
                                    if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            if ((tracked19 : Entity)._level == null) {
                                                tr1_var16 = null;
                                            } else {
                                                tr1_var16 = (tracked19 : Entity)._level.map;
                                            }
                                            if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                                if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                                    if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                        var tr1_rtIndex = tr1_var106 - 1;
                                                        tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var37 = true;
                                                    }
                                                } else {
                                                    tr1_var37 = false;
                                                }
                                            } else {
                                                tr1_var37 = false;
                                            }
                                        } else {
                                            tr1_var37 = false;
                                        }
                                    } else {
                                        tr1_var37 = true;
                                    }
                                    var tr1_var40: Bool;
                                    if (!tr1_var37) {
                                        if ((tracked19 : Entity)._level == null) {
                                            tr1_var215 = null;
                                        } else {
                                            tr1_var215 = (tracked19 : Entity)._level.map;
                                        }
                                        var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                        if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                            tr1_var40 = false;
                                        } else {
                                            tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                                            if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                        }
                                    } else {
                                        tr1_var40 = true;
                                    }
                                    var tr1_var341: Bool;
                                    if (tr1_var40) {
                                        if ((tracked19 : Entity)._level == null) {
                                            tr1_var231 = null;
                                        } else {
                                            tr1_var231 = (tracked19 : Entity)._level.map;
                                        }
                                        var tr1_var44: Bool;
                                        if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                if ((tracked19 : Entity)._level == null) {
                                                    tr1_var35 = null;
                                                } else {
                                                    tr1_var35 = (tracked19 : Entity)._level.map;
                                                }
                                                if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                                    if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                        if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                            var tr1_rtIndex = tr1_var126 - 1;
                                                            tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var44 = true;
                                                        }
                                                    } else {
                                                        tr1_var44 = false;
                                                    }
                                                } else {
                                                    tr1_var44 = false;
                                                }
                                            } else {
                                                tr1_var44 = false;
                                            }
                                        } else {
                                            tr1_var44 = true;
                                        }
                                        var tr1_var45: Bool;
                                        if (!tr1_var44) {
                                            if ((tracked19 : Entity)._level == null) {
                                                tr1_var322 = null;
                                            } else {
                                                tr1_var322 = (tracked19 : Entity)._level.map;
                                            }
                                            var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                            if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                                tr1_var45 = false;
                                            } else {
                                                tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                                                if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                            }
                                        } else {
                                            tr1_var45 = true;
                                        }
                                        tr1_var341 = !tr1_var45;
                                    } else {
                                        tr1_var341 = true;
                                    }
                                    if (tr1_var341) {
                                        tr1_var361_2 = false;
                                    } else {
                                        var tr1_var344: Int = tr1_var126 - tr1_var106;
                                        var tr1_var345: Int = tr1_var115 - tr1_var95;
                                        var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                        var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                        var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                        if (tr1_var350) {
                                            tr1_var127 = tr1_var106;
                                            tr1_var29 = tr1_var95;
                                            tr1_var30 = tr1_var126;
                                            tr1_var31 = tr1_var115;
                                        }
                                        if (tr1_var30 < tr1_var127) {
                                            var tr1_var351: Int = tr1_var127;
                                            tr1_var127 = tr1_var30;
                                            tr1_var30 = tr1_var351;
                                            var tr1_var352: Int = tr1_var29;
                                            tr1_var29 = tr1_var31;
                                            tr1_var31 = tr1_var352;
                                        }
                                        var tr1_var353: Int = tr1_var30 - tr1_var127;
                                        var tr1_var354: Int = tr1_var31 - tr1_var29;
                                        var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                        var tr1_var356: Int = Math.floor(tr1_var356T);
                                        var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                        var tr1_var49: Int = tr1_var29;
                                        var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                        var tr1_var361: Bool = true;
                                        if (tr1_var350) {
                                            for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var364 = null;
                                                } else {
                                                    tr1_var364 = tr1_rtOwner0._level.map;
                                                }
                                                var tr1_var58: Bool;
                                                if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                                    if (tr1_rtFlag0) {
                                                        if (tr1_rtOwner0._level == null) {
                                                            tr1_var397 = null;
                                                        } else {
                                                            tr1_var397 = tr1_rtOwner0._level.map;
                                                        }
                                                        if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                            if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                                if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                                    var tr1_rtIndex = tr1_var362 - 1;
                                                                    tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                                } else {
                                                                    tr1_var58 = true;
                                                                }
                                                            } else {
                                                                tr1_var58 = false;
                                                            }
                                                        } else {
                                                            tr1_var58 = false;
                                                        }
                                                    } else {
                                                        tr1_var58 = false;
                                                    }
                                                } else {
                                                    tr1_var58 = true;
                                                }
                                                var tr1_var60: Bool;
                                                if (!tr1_var58) {
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var451 = null;
                                                    } else {
                                                        tr1_var451 = tr1_rtOwner0._level.map;
                                                    }
                                                    var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                                    var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                                    if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                        tr1_var60 = false;
                                                    } else {
                                                        tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                                        if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                                    }
                                                } else {
                                                    tr1_var60 = true;
                                                }
                                                if (!tr1_var60) {
                                                    tr1_var361 = false;
                                                    break;
                                                }
                                                var tr1_var471: Int = tr1_var360 - tr1_var356;
                                                tr1_var360 = tr1_var471;
                                                if (tr1_var471 < 0) {
                                                    tr1_var49 += tr1_var50;
                                                    tr1_var360 += tr1_var353;
                                                }
                                            }
                                        } else {
                                            for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var480 = null;
                                                } else {
                                                    tr1_var480 = tr1_rtOwner0._level.map;
                                                }
                                                var tr1_var571: Bool;
                                                if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                                    if (tr1_rtFlag0) {
                                                        if (tr1_rtOwner0._level == null) {
                                                            tr1_var516 = null;
                                                        } else {
                                                            tr1_var516 = tr1_rtOwner0._level.map;
                                                        }
                                                        if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                            if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                                if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                                    var tr1_rtIndex = tr1_var49 - 1;
                                                                    tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                                } else {
                                                                    tr1_var571 = true;
                                                                }
                                                            } else {
                                                                tr1_var571 = false;
                                                            }
                                                        } else {
                                                            tr1_var571 = false;
                                                        }
                                                    } else {
                                                        tr1_var571 = false;
                                                    }
                                                } else {
                                                    tr1_var571 = true;
                                                }
                                                var tr1_var581: Bool;
                                                if (!tr1_var571) {
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var573 = null;
                                                    } else {
                                                        tr1_var573 = tr1_rtOwner0._level.map;
                                                    }
                                                    var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                                    var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                                    if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                        tr1_var581 = false;
                                                    } else {
                                                        tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                                        if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                                    }
                                                } else {
                                                    tr1_var581 = true;
                                                }
                                                if (!tr1_var581) {
                                                    tr1_var361 = false;
                                                    break;
                                                }
                                                var tr1_var594: Int = tr1_var360 - tr1_var356;
                                                tr1_var360 = tr1_var594;
                                                if (tr1_var594 < 0) {
                                                    tr1_var49 += tr1_var50;
                                                    tr1_var360 += tr1_var353;
                                                }
                                            }
                                        }
                                        tr1_var361_2 = tr1_var361;
                                    }
                                } else {
                                    var tr1_var598: Int = tr1_var95;
                                    var tr1_var599: Int = tr1_var106;
                                    var tr1_var600: Int = tr1_var115;
                                    var tr1_var601: Int = tr1_var126;
                                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? tracked19.isPositionEmptyWithoutOneWay : tracked19.isPositionEmpty);
                                    if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                        tr1_var361_2 = false;
                                    } else {
                                        var tr1_var605: Int = tr1_var126 - tr1_var106;
                                        var tr1_var606: Int = tr1_var115 - tr1_var95;
                                        var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                        var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                        var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                        if (tr1_var611) {
                                            tr1_var598 = tr1_var106;
                                            tr1_var599 = tr1_var95;
                                            tr1_var600 = tr1_var126;
                                            tr1_var601 = tr1_var115;
                                        }
                                        if (tr1_var600 < tr1_var598) {
                                            var tr1_var612: Int = tr1_var598;
                                            tr1_var598 = tr1_var600;
                                            tr1_var600 = tr1_var612;
                                            var tr1_var613: Int = tr1_var599;
                                            tr1_var599 = tr1_var601;
                                            tr1_var601 = tr1_var613;
                                        }
                                        var tr1_var614: Int = tr1_var600 - tr1_var598;
                                        var tr1_var615: Int = tr1_var601 - tr1_var599;
                                        var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                        var tr1_var619: Int = Math.floor(tr1_var619T);
                                        var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                        var tr1_var624: Int = tr1_var599;
                                        var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                        var tr1_var626: Bool = true;
                                        if (tr1_var611) {
                                            for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                                if (!tr1_var61(tr1_var624, tr1_var630)) {
                                                    tr1_var626 = false;
                                                    break;
                                                }
                                                var tr1_var633: Int = tr1_var623 - tr1_var619;
                                                tr1_var623 = tr1_var633;
                                                if (tr1_var633 < 0) {
                                                    tr1_var624 += tr1_var625;
                                                    tr1_var623 += tr1_var614;
                                                }
                                            }
                                        } else {
                                            for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                                if (!tr1_var61(tr1_var640, tr1_var624)) {
                                                    tr1_var626 = false;
                                                    break;
                                                }
                                                var tr1_var643: Int = tr1_var623 - tr1_var619;
                                                tr1_var623 = tr1_var643;
                                                if (tr1_var643 < 0) {
                                                    tr1_var624 += tr1_var625;
                                                    tr1_var623 += tr1_var614;
                                                }
                                            }
                                        }
                                        tr1_var361_2 = tr1_var626;
                                    }
                                }
                            }
                        } else {
                            tr1_var361_2 = false;
                        }
                        if (tr1_var361_2) {
                            var newPoiX8: Float;
                            newPoiX8 = newPoi.x;
                            var e1Cx25: Float;
                            e1Cx25 = e1.cx;
                            newPoi.x = newPoiX8 + (e1Cx25 + e1.xr) * 24.0;
                            var newPoiY8: Float;
                            newPoiY8 = newPoi.y;
                            var e1Cy25: Float;
                            e1Cy25 = e1.cy;
                            var value40: Float = (e1Cy25 + e1.yr) * 24.0;
                            newPoi.y = newPoiY8 + (value40 - e1.hei * 0.5 - 100.0);
                            nPois++;
                        } else {
                            var is7: Bool;
                            is7 = Std.is(e1, en.inter.CursedChest);
                            var flag10: Bool;
                            if (is7 && !(cast e1 : en.inter.CursedChest).isOpen) {
                                var tracked20: Entity;
                                tracked20 = this.tracked;
                                var value41: Float;
                                if (e1 == null) {
                                    value41 = 99999.0;
                                } else {
                                    var value42: Float;
                                    if (e1 == null) {
                                        value42 = 99999.0;
                                    } else {
                                        var halfCell=0.020833333333333332;
                                        var cx19: Float;
                                        cx19 = tracked20.cx;
                                        var value43: Float = cx19 + tracked20.xr;
                                        var e1Cx27: Float;
                                        e1Cx27 = e1.cx;
                                        var value44: Float = value43 - (e1Cx27 + e1.xr);
                                        var cy16: Float;
                                        cy16 = tracked20.cy;
                                        var value45: Float = cy16 + tracked20.yr;
                                        var value46: Float = value45 - halfCell * tracked20.hei;
                                        var e1Cy27: Float;
                                        e1Cy27 = e1.cy;
                                        var value47: Float = e1Cy27 + e1.yr;
                                        var value48: Float = value47 - halfCell * e1.hei;
                                        var deltaY=value46 - value48;value42=value44*value44+deltaY*deltaY;
                                    }
                                    value41 = Math.sqrt(value42);
                                }
                                flag10 = value41 <= 10.0;
                            } else {
                                flag10 = false;
                            }
                            var tr2_var361_2: Bool;
                            if (flag10) {
                                var tracked21: Entity;
                                tracked21 = this.tracked;
                                var tr2_var9: level.LevelMap;
                                var tr2_var129: level.LevelMap;
                                var tr2_var16: level.LevelMap;
                                var tr2_var215: level.LevelMap;
                                var tr2_var41: level.LevelTypes.SpotFlags;
                                var tr2_var231: level.LevelMap;
                                var tr2_var35: level.LevelMap;
                                var tr2_var322: level.LevelMap;
                                var tr2_var332: level.LevelTypes.SpotFlags;
                                var tr2_var354: Int;
                                var tr2_var364: level.LevelMap;
                                var tr2_var397: level.LevelMap;
                                var tr2_var451: level.LevelMap;
                                var tr2_var461: level.LevelTypes.SpotFlags;
                                var tr2_var480: level.LevelMap;
                                var tr2_var516: level.LevelMap;
                                var tr2_var573: level.LevelMap;
                                var tr2_var584: level.LevelTypes.SpotFlags;
                                var tr2_var615: Int;
                                var tr2_rtFlag0:Bool = false;
                                var tr2_rtLimit0:Null<Int> = null;
                                var tr2_rtOwner0:Entity = tracked21;
                                var tr2_var13: Bool;
                                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                    if (tracked21._level == null) {
                                        tr2_var9 = null;
                                    } else {
                                        tr2_var9 = tracked21._level.map;
                                    }
                                    var tr2_eCx: Int = e1.cx;
                                    var tr2_eCy: Int = e1.cy;
                                    tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
                                } else {
                                    tr2_var13 = false;
                                }
                                if (tr2_var13) {
                                    tr2_var361_2 = tracked21.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked21.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                                } else {
                                    var tr2_var95: Int = Std.int((tracked21.cx + tracked21.xr) * 24.0 / 24.0);
                                    var tr2_var106: Int = Std.int(((tracked21.cy + tracked21.yr) * 24.0 - tracked21.hei * 0.5) / 24.0);
                                    var tr2_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                    var tr2_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                    if (tr2_rtLimit0 != null) {
                                        var tr2_var127: Int = tr2_var95;
                                        var tr2_var29: Int = tr2_var106;
                                        var tr2_var30: Int = tr2_var115;
                                        var tr2_var31: Int = tr2_var126;
                                        if ((tracked21 : Entity)._level == null) {
                                            tr2_var129 = null;
                                        } else {
                                            tr2_var129 = (tracked21 : Entity)._level.map;
                                        }
                                        var tr2_var37: Bool;
                                        if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                                            if (tr2_rtFlag0) {
                                                if ((tracked21 : Entity)._level == null) {
                                                    tr2_var16 = null;
                                                } else {
                                                    tr2_var16 = (tracked21 : Entity)._level.map;
                                                }
                                                if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                                                    if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                                        if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                                            var tr2_rtIndex = tr2_var106 - 1;
                                                            tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
                                                        } else {
                                                            tr2_var37 = true;
                                                        }
                                                    } else {
                                                        tr2_var37 = false;
                                                    }
                                                } else {
                                                    tr2_var37 = false;
                                                }
                                            } else {
                                                tr2_var37 = false;
                                            }
                                        } else {
                                            tr2_var37 = true;
                                        }
                                        var tr2_var40: Bool;
                                        if (!tr2_var37) {
                                            if ((tracked21 : Entity)._level == null) {
                                                tr2_var215 = null;
                                            } else {
                                                tr2_var215 = (tracked21 : Entity)._level.map;
                                            }
                                            var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                                            var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                                            if (tr2_var220 >= tr2_var215.fastSpots.length) {
                                                tr2_var40 = false;
                                            } else {
                                                tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                                                if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                                            }
                                        } else {
                                            tr2_var40 = true;
                                        }
                                        var tr2_var341: Bool;
                                        if (tr2_var40) {
                                            if ((tracked21 : Entity)._level == null) {
                                                tr2_var231 = null;
                                            } else {
                                                tr2_var231 = (tracked21 : Entity)._level.map;
                                            }
                                            var tr2_var44: Bool;
                                            if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                                                if (tr2_rtFlag0) {
                                                    if ((tracked21 : Entity)._level == null) {
                                                        tr2_var35 = null;
                                                    } else {
                                                        tr2_var35 = (tracked21 : Entity)._level.map;
                                                    }
                                                    if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                                        if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                                            if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                                                var tr2_rtIndex = tr2_var126 - 1;
                                                                tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
                                                            } else {
                                                                tr2_var44 = true;
                                                            }
                                                        } else {
                                                            tr2_var44 = false;
                                                        }
                                                    } else {
                                                        tr2_var44 = false;
                                                    }
                                                } else {
                                                    tr2_var44 = false;
                                                }
                                            } else {
                                                tr2_var44 = true;
                                            }
                                            var tr2_var45: Bool;
                                            if (!tr2_var44) {
                                                if ((tracked21 : Entity)._level == null) {
                                                    tr2_var322 = null;
                                                } else {
                                                    tr2_var322 = (tracked21 : Entity)._level.map;
                                                }
                                                var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                                                var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                                                if (tr2_var327 >= tr2_var322.fastSpots.length) {
                                                    tr2_var45 = false;
                                                } else {
                                                    tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                                                    if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                                                }
                                            } else {
                                                tr2_var45 = true;
                                            }
                                            tr2_var341 = !tr2_var45;
                                        } else {
                                            tr2_var341 = true;
                                        }
                                        if (tr2_var341) {
                                            tr2_var361_2 = false;
                                        } else {
                                            var tr2_var344: Int = tr2_var126 - tr2_var106;
                                            var tr2_var345: Int = tr2_var115 - tr2_var95;
                                            var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                                            var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                                            var tr2_var350: Bool = tr2_var347 > tr2_var349;
                                            if (tr2_var350) {
                                                tr2_var127 = tr2_var106;
                                                tr2_var29 = tr2_var95;
                                                tr2_var30 = tr2_var126;
                                                tr2_var31 = tr2_var115;
                                            }
                                            if (tr2_var30 < tr2_var127) {
                                                var tr2_var351: Int = tr2_var127;
                                                tr2_var127 = tr2_var30;
                                                tr2_var30 = tr2_var351;
                                                var tr2_var352: Int = tr2_var29;
                                                tr2_var29 = tr2_var31;
                                                tr2_var31 = tr2_var352;
                                            }
                                            var tr2_var353: Int = tr2_var30 - tr2_var127;
                                            var tr2_var354: Int = tr2_var31 - tr2_var29;
                                            var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                                            var tr2_var356: Int = Math.floor(tr2_var356T);
                                            var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                                            var tr2_var49: Int = tr2_var29;
                                            var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                                            var tr2_var361: Bool = true;
                                            if (tr2_var350) {
                                                for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                                                    if (tr2_rtOwner0._level == null) {
                                                        tr2_var364 = null;
                                                    } else {
                                                        tr2_var364 = tr2_rtOwner0._level.map;
                                                    }
                                                    var tr2_var58: Bool;
                                                    if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                                        if (tr2_rtFlag0) {
                                                            if (tr2_rtOwner0._level == null) {
                                                                tr2_var397 = null;
                                                            } else {
                                                                tr2_var397 = tr2_rtOwner0._level.map;
                                                            }
                                                            if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                                                if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                                                    if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                                        var tr2_rtIndex = tr2_var362 - 1;
                                                                        tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
                                                                    } else {
                                                                        tr2_var58 = true;
                                                                    }
                                                                } else {
                                                                    tr2_var58 = false;
                                                                }
                                                            } else {
                                                                tr2_var58 = false;
                                                            }
                                                        } else {
                                                            tr2_var58 = false;
                                                        }
                                                    } else {
                                                        tr2_var58 = true;
                                                    }
                                                    var tr2_var60: Bool;
                                                    if (!tr2_var58) {
                                                        if (tr2_rtOwner0._level == null) {
                                                            tr2_var451 = null;
                                                        } else {
                                                            tr2_var451 = tr2_rtOwner0._level.map;
                                                        }
                                                        var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                                        var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                                        if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                                            tr2_var60 = false;
                                                        } else {
                                                            tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                                            if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                                        }
                                                    } else {
                                                        tr2_var60 = true;
                                                    }
                                                    if (!tr2_var60) {
                                                        tr2_var361 = false;
                                                        break;
                                                    }
                                                    var tr2_var471: Int = tr2_var360 - tr2_var356;
                                                    tr2_var360 = tr2_var471;
                                                    if (tr2_var471 < 0) {
                                                        tr2_var49 += tr2_var50;
                                                        tr2_var360 += tr2_var353;
                                                    }
                                                }
                                            } else {
                                                for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                                                    if (tr2_rtOwner0._level == null) {
                                                        tr2_var480 = null;
                                                    } else {
                                                        tr2_var480 = tr2_rtOwner0._level.map;
                                                    }
                                                    var tr2_var571: Bool;
                                                    if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                                        if (tr2_rtFlag0) {
                                                            if (tr2_rtOwner0._level == null) {
                                                                tr2_var516 = null;
                                                            } else {
                                                                tr2_var516 = tr2_rtOwner0._level.map;
                                                            }
                                                            if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                                                if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                                                    if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                                        var tr2_rtIndex = tr2_var49 - 1;
                                                                        tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
                                                                    } else {
                                                                        tr2_var571 = true;
                                                                    }
                                                                } else {
                                                                    tr2_var571 = false;
                                                                }
                                                            } else {
                                                                tr2_var571 = false;
                                                            }
                                                        } else {
                                                            tr2_var571 = false;
                                                        }
                                                    } else {
                                                        tr2_var571 = true;
                                                    }
                                                    var tr2_var581: Bool;
                                                    if (!tr2_var571) {
                                                        if (tr2_rtOwner0._level == null) {
                                                            tr2_var573 = null;
                                                        } else {
                                                            tr2_var573 = tr2_rtOwner0._level.map;
                                                        }
                                                        var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                                        var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                                        if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                                            tr2_var581 = false;
                                                        } else {
                                                            tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                                            if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                                        }
                                                    } else {
                                                        tr2_var581 = true;
                                                    }
                                                    if (!tr2_var581) {
                                                        tr2_var361 = false;
                                                        break;
                                                    }
                                                    var tr2_var594: Int = tr2_var360 - tr2_var356;
                                                    tr2_var360 = tr2_var594;
                                                    if (tr2_var594 < 0) {
                                                        tr2_var49 += tr2_var50;
                                                        tr2_var360 += tr2_var353;
                                                    }
                                                }
                                            }
                                            tr2_var361_2 = tr2_var361;
                                        }
                                    } else {
                                        var tr2_var598: Int = tr2_var95;
                                        var tr2_var599: Int = tr2_var106;
                                        var tr2_var600: Int = tr2_var115;
                                        var tr2_var601: Int = tr2_var126;
                                        var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? tracked21.isPositionEmptyWithoutOneWay : tracked21.isPositionEmpty);
                                        if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                                            tr2_var361_2 = false;
                                        } else {
                                            var tr2_var605: Int = tr2_var126 - tr2_var106;
                                            var tr2_var606: Int = tr2_var115 - tr2_var95;
                                            var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                                            var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                                            var tr2_var611: Bool = tr2_var608 > tr2_var610;
                                            if (tr2_var611) {
                                                tr2_var598 = tr2_var106;
                                                tr2_var599 = tr2_var95;
                                                tr2_var600 = tr2_var126;
                                                tr2_var601 = tr2_var115;
                                            }
                                            if (tr2_var600 < tr2_var598) {
                                                var tr2_var612: Int = tr2_var598;
                                                tr2_var598 = tr2_var600;
                                                tr2_var600 = tr2_var612;
                                                var tr2_var613: Int = tr2_var599;
                                                tr2_var599 = tr2_var601;
                                                tr2_var601 = tr2_var613;
                                            }
                                            var tr2_var614: Int = tr2_var600 - tr2_var598;
                                            var tr2_var615: Int = tr2_var601 - tr2_var599;
                                            var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                                            var tr2_var619: Int = Math.floor(tr2_var619T);
                                            var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                                            var tr2_var624: Int = tr2_var599;
                                            var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                                            var tr2_var626: Bool = true;
                                            if (tr2_var611) {
                                                for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                                                    if (!tr2_var61(tr2_var624, tr2_var630)) {
                                                        tr2_var626 = false;
                                                        break;
                                                    }
                                                    var tr2_var633: Int = tr2_var623 - tr2_var619;
                                                    tr2_var623 = tr2_var633;
                                                    if (tr2_var633 < 0) {
                                                        tr2_var624 += tr2_var625;
                                                        tr2_var623 += tr2_var614;
                                                    }
                                                }
                                            } else {
                                                for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                                                    if (!tr2_var61(tr2_var640, tr2_var624)) {
                                                        tr2_var626 = false;
                                                        break;
                                                    }
                                                    var tr2_var643: Int = tr2_var623 - tr2_var619;
                                                    tr2_var623 = tr2_var643;
                                                    if (tr2_var643 < 0) {
                                                        tr2_var624 += tr2_var625;
                                                        tr2_var623 += tr2_var614;
                                                    }
                                                }
                                            }
                                            tr2_var361_2 = tr2_var626;
                                        }
                                    }
                                }
                            } else {
                                tr2_var361_2 = false;
                            }
                            if (tr2_var361_2) {
                                var newPoiX9: Float;
                                newPoiX9 = newPoi.x;
                                var e1Cx33: Float;
                                e1Cx33 = e1.cx;
                                newPoi.x = newPoiX9 + (e1Cx33 + e1.xr) * 24.0;
                                var newPoiY9: Float;
                                newPoiY9 = newPoi.y;
                                var e1Cy33: Float;
                                e1Cy33 = e1.cy;
                                var value49: Float = (e1Cy33 + e1.yr) * 24.0;
                                newPoi.y = newPoiY9 + (value49 - e1.hei * 0.5 - 100.0);
                                nPois++;
                            } else {
                                var is9: Bool;
                                is9 = Std.is(e1, en.inter.ShopBooth);
                                var flag11: Bool;
                                if (is9) {
                                    var tracked22: Entity;
                                    tracked22 = this.tracked;
                                    var value50: Float;
                                    if (e1 == null) {
                                        value50 = 99999.0;
                                    } else {
                                        var value51: Float;
                                        if (e1 == null) {
                                            value51 = 99999.0;
                                        } else {
                                            var halfCell=0.020833333333333332;
                                            var cx23: Float;
                                            cx23 = tracked22.cx;
                                            var value52: Float = cx23 + tracked22.xr;
                                            var e1Cx35: Float;
                                            e1Cx35 = e1.cx;
                                            var value53: Float = value52 - (e1Cx35 + e1.xr);
                                            var cy20: Float;
                                            cy20 = tracked22.cy;
                                            var value54: Float = cy20 + tracked22.yr;
                                            var value55: Float = value54 - halfCell * tracked22.hei;
                                            var e1Cy35: Float;
                                            e1Cy35 = e1.cy;
                                            var value56: Float = e1Cy35 + e1.yr;
                                            var value57: Float = value56 - halfCell * e1.hei;
                                            var deltaY=value55 - value57;value51=value53*value53+deltaY*deltaY;
                                        }
                                        value50 = Math.sqrt(value51);
                                    }
                                    flag11 = value50 <= 10.0;
                                } else {
                                    flag11 = false;
                                }
                                var tr3_var361_2: Bool;
                                if (flag11) {
                                    var tracked23: Entity;
                                    tracked23 = this.tracked;
                                    var tr3_var9: level.LevelMap;
                                    var tr3_var129: level.LevelMap;
                                    var tr3_var16: level.LevelMap;
                                    var tr3_var215: level.LevelMap;
                                    var tr3_var41: level.LevelTypes.SpotFlags;
                                    var tr3_var231: level.LevelMap;
                                    var tr3_var35: level.LevelMap;
                                    var tr3_var322: level.LevelMap;
                                    var tr3_var332: level.LevelTypes.SpotFlags;
                                    var tr3_var354: Int;
                                    var tr3_var364: level.LevelMap;
                                    var tr3_var397: level.LevelMap;
                                    var tr3_var451: level.LevelMap;
                                    var tr3_var461: level.LevelTypes.SpotFlags;
                                    var tr3_var480: level.LevelMap;
                                    var tr3_var516: level.LevelMap;
                                    var tr3_var573: level.LevelMap;
                                    var tr3_var584: level.LevelTypes.SpotFlags;
                                    var tr3_var615: Int;
                                    var tr3_rtFlag0:Bool = false;
                                    var tr3_rtLimit0:Null<Int> = null;
                                    var tr3_rtOwner0:Entity = tracked23;
                                    var tr3_var13: Bool;
                                    if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                        if (tracked23._level == null) {
                                            tr3_var9 = null;
                                        } else {
                                            tr3_var9 = tracked23._level.map;
                                        }
                                        var tr3_eCx: Int = e1.cx;
                                        var tr3_eCy: Int = e1.cy;
                                        tr3_var13 = tr3_var9.hasColl(tr3_eCx, tr3_eCy);
                                    } else {
                                        tr3_var13 = false;
                                    }
                                    if (tr3_var13) {
                                        tr3_var361_2 = tracked23.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked23.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                                    } else {
                                        var tr3_var95: Int = Std.int((tracked23.cx + tracked23.xr) * 24.0 / 24.0);
                                        var tr3_var106: Int = Std.int(((tracked23.cy + tracked23.yr) * 24.0 - tracked23.hei * 0.5) / 24.0);
                                        var tr3_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                        var tr3_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                        if (tr3_rtLimit0 != null) {
                                            var tr3_var127: Int = tr3_var95;
                                            var tr3_var29: Int = tr3_var106;
                                            var tr3_var30: Int = tr3_var115;
                                            var tr3_var31: Int = tr3_var126;
                                            if ((tracked23 : Entity)._level == null) {
                                                tr3_var129 = null;
                                            } else {
                                                tr3_var129 = (tracked23 : Entity)._level.map;
                                            }
                                            var tr3_var37: Bool;
                                            if (!(tr3_var95 >= 0 && tr3_var95 < tr3_var129.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var129.hei) || tr3_var129.hasColl(tr3_var95, tr3_var106) && tr3_var129.collisions[tr3_var95 + tr3_var106 * tr3_var129.wid] & 4 == 0) {
                                                if (tr3_rtFlag0) {
                                                    if ((tracked23 : Entity)._level == null) {
                                                        tr3_var16 = null;
                                                    } else {
                                                        tr3_var16 = (tracked23 : Entity)._level.map;
                                                    }
                                                    if (tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_var106 >= 0 && tr3_var106 < tr3_var16.hei) {
                                                        if (tr3_var16.collisions[tr3_var95 + tr3_var106 * tr3_var16.wid] & 8 != 0) {
                                                            if (tr3_var16.hasColl(tr3_var95, tr3_var106 + 1)) {
                                                                var tr3_rtIndex = tr3_var106 - 1;
                                                                tr3_var37 = tr3_var95 >= 0 && tr3_var95 < tr3_var16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var16.hei && tr3_var16.collisions[tr3_var95 + (tr3_rtIndex) * tr3_var16.wid] & 512 != 0;
                                                            } else {
                                                                tr3_var37 = true;
                                                            }
                                                        } else {
                                                            tr3_var37 = false;
                                                        }
                                                    } else {
                                                        tr3_var37 = false;
                                                    }
                                                } else {
                                                    tr3_var37 = false;
                                                }
                                            } else {
                                                tr3_var37 = true;
                                            }
                                            var tr3_var40: Bool;
                                            if (!tr3_var37) {
                                                if ((tracked23 : Entity)._level == null) {
                                                    tr3_var215 = null;
                                                } else {
                                                    tr3_var215 = (tracked23 : Entity)._level.map;
                                                }
                                                var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                                                var tr3_var220: Int = tr3_var95 + tr3_var106 * tr3_var215.wid;
                                                if (tr3_var220 >= tr3_var215.fastSpots.length) {
                                                    tr3_var40 = false;
                                                } else {
                                                    tr3_var41 = tr3_var215.fastSpots[tr3_var220];
                                                    if (tr3_var41 != null && (tr3_var217 > 31 ? tr3_var41.high : tr3_var41.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                                                }
                                            } else {
                                                tr3_var40 = true;
                                            }
                                            var tr3_var341: Bool;
                                            if (tr3_var40) {
                                                if ((tracked23 : Entity)._level == null) {
                                                    tr3_var231 = null;
                                                } else {
                                                    tr3_var231 = (tracked23 : Entity)._level.map;
                                                }
                                                var tr3_var44: Bool;
                                                if (!(tr3_var115 >= 0 && tr3_var115 < tr3_var231.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var231.hei) || tr3_var231.hasColl(tr3_var115, tr3_var126) && tr3_var231.collisions[tr3_var115 + tr3_var126 * tr3_var231.wid] & 4 == 0) {
                                                    if (tr3_rtFlag0) {
                                                        if ((tracked23 : Entity)._level == null) {
                                                            tr3_var35 = null;
                                                        } else {
                                                            tr3_var35 = (tracked23 : Entity)._level.map;
                                                        }
                                                        if (tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_var126 >= 0 && tr3_var126 < tr3_var35.hei) {
                                                            if (tr3_var35.collisions[tr3_var115 + tr3_var126 * tr3_var35.wid] & 8 != 0) {
                                                                if (tr3_var35.hasColl(tr3_var115, tr3_var126 + 1)) {
                                                                    var tr3_rtIndex = tr3_var126 - 1;
                                                                    tr3_var44 = tr3_var115 >= 0 && tr3_var115 < tr3_var35.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var35.hei && tr3_var35.collisions[tr3_var115 + (tr3_rtIndex) * tr3_var35.wid] & 512 != 0;
                                                                } else {
                                                                    tr3_var44 = true;
                                                                }
                                                            } else {
                                                                tr3_var44 = false;
                                                            }
                                                        } else {
                                                            tr3_var44 = false;
                                                        }
                                                    } else {
                                                        tr3_var44 = false;
                                                    }
                                                } else {
                                                    tr3_var44 = true;
                                                }
                                                var tr3_var45: Bool;
                                                if (!tr3_var44) {
                                                    if ((tracked23 : Entity)._level == null) {
                                                        tr3_var322 = null;
                                                    } else {
                                                        tr3_var322 = (tracked23 : Entity)._level.map;
                                                    }
                                                    var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                                                    var tr3_var327: Int = tr3_var115 + tr3_var126 * tr3_var322.wid;
                                                    if (tr3_var327 >= tr3_var322.fastSpots.length) {
                                                        tr3_var45 = false;
                                                    } else {
                                                        tr3_var332 = tr3_var322.fastSpots[tr3_var327];
                                                        if (tr3_var332 != null && (tr3_var324 > 31 ? tr3_var332.high : tr3_var332.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
                                                    }
                                                } else {
                                                    tr3_var45 = true;
                                                }
                                                tr3_var341 = !tr3_var45;
                                            } else {
                                                tr3_var341 = true;
                                            }
                                            if (tr3_var341) {
                                                tr3_var361_2 = false;
                                            } else {
                                                var tr3_var344: Int = tr3_var126 - tr3_var106;
                                                var tr3_var345: Int = tr3_var115 - tr3_var95;
                                                var tr3_var347: Int = (tr3_var344 < 0 ? -tr3_var344 : tr3_var344);
                                                var tr3_var349: Int = (tr3_var345 < 0 ? -tr3_var345 : tr3_var345);
                                                var tr3_var350: Bool = tr3_var347 > tr3_var349;
                                                if (tr3_var350) {
                                                    tr3_var127 = tr3_var106;
                                                    tr3_var29 = tr3_var95;
                                                    tr3_var30 = tr3_var126;
                                                    tr3_var31 = tr3_var115;
                                                }
                                                if (tr3_var30 < tr3_var127) {
                                                    var tr3_var351: Int = tr3_var127;
                                                    tr3_var127 = tr3_var30;
                                                    tr3_var30 = tr3_var351;
                                                    var tr3_var352: Int = tr3_var29;
                                                    tr3_var29 = tr3_var31;
                                                    tr3_var31 = tr3_var352;
                                                }
                                                var tr3_var353: Int = tr3_var30 - tr3_var127;
                                                var tr3_var354: Int = tr3_var31 - tr3_var29;
                                                var tr3_var356T: Int = (tr3_var354 < 0 ? -tr3_var354 : tr3_var354);
                                                var tr3_var356: Int = Math.floor(tr3_var356T);
                                                var tr3_var360: Int = Math.floor(tr3_var353 / 2.0);
                                                var tr3_var49: Int = tr3_var29;
                                                var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                                                var tr3_var361: Bool = true;
                                                if (tr3_var350) {
                                                    for (tr3_var362 in tr3_var127...(tr3_var30 + 1)) {
                                                        if (tr3_rtOwner0._level == null) {
                                                            tr3_var364 = null;
                                                        } else {
                                                            tr3_var364 = tr3_rtOwner0._level.map;
                                                        }
                                                        var tr3_var58: Bool;
                                                        if (!(tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei) || (tr3_var49 >= 0 && tr3_var49 < tr3_var364.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var364.hei ? tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 1 != 0 : true) && tr3_var364.collisions[tr3_var49 + tr3_var362 * tr3_var364.wid] & 4 == 0) {
                                                            if (tr3_rtFlag0) {
                                                                if (tr3_rtOwner0._level == null) {
                                                                    tr3_var397 = null;
                                                                } else {
                                                                    tr3_var397 = tr3_rtOwner0._level.map;
                                                                }
                                                                if (tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_var362 >= 0 && tr3_var362 < tr3_var397.hei) {
                                                                    if (tr3_var397.collisions[tr3_var49 + tr3_var362 * tr3_var397.wid] & 8 != 0) {
                                                                        if (tr3_var397.hasColl(tr3_var49, tr3_var362 + 1)) {
                                                                            var tr3_rtIndex = tr3_var362 - 1;
                                                                            tr3_var58 = tr3_var49 >= 0 && tr3_var49 < tr3_var397.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var397.hei && tr3_var397.collisions[tr3_var49 + (tr3_rtIndex) * tr3_var397.wid] & 512 != 0;
                                                                        } else {
                                                                            tr3_var58 = true;
                                                                        }
                                                                    } else {
                                                                        tr3_var58 = false;
                                                                    }
                                                                } else {
                                                                    tr3_var58 = false;
                                                                }
                                                            } else {
                                                                tr3_var58 = false;
                                                            }
                                                        } else {
                                                            tr3_var58 = true;
                                                        }
                                                        var tr3_var60: Bool;
                                                        if (!tr3_var58) {
                                                            if (tr3_rtOwner0._level == null) {
                                                                tr3_var451 = null;
                                                            } else {
                                                                tr3_var451 = tr3_rtOwner0._level.map;
                                                            }
                                                            var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                                            var tr3_var456: Int = tr3_var49 + tr3_var362 * tr3_var451.wid;
                                                            if (tr3_var456 >= tr3_var451.fastSpots.length) {
                                                                tr3_var60 = false;
                                                            } else {
                                                                tr3_var461 = tr3_var451.fastSpots[tr3_var456];
                                                                if (tr3_var461 != null && (tr3_var453 > 31 ? tr3_var461.high : tr3_var461.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                                            }
                                                        } else {
                                                            tr3_var60 = true;
                                                        }
                                                        if (!tr3_var60) {
                                                            tr3_var361 = false;
                                                            break;
                                                        }
                                                        var tr3_var471: Int = tr3_var360 - tr3_var356;
                                                        tr3_var360 = tr3_var471;
                                                        if (tr3_var471 < 0) {
                                                            tr3_var49 += tr3_var50;
                                                            tr3_var360 += tr3_var353;
                                                        }
                                                    }
                                                } else {
                                                    for (tr3_var478 in tr3_var127...(tr3_var30 + 1)) {
                                                        if (tr3_rtOwner0._level == null) {
                                                            tr3_var480 = null;
                                                        } else {
                                                            tr3_var480 = tr3_rtOwner0._level.map;
                                                        }
                                                        var tr3_var571: Bool;
                                                        if (!(tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei) || (tr3_var478 >= 0 && tr3_var478 < tr3_var480.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var480.hei ? tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 1 != 0 : true) && tr3_var480.collisions[tr3_var478 + tr3_var49 * tr3_var480.wid] & 4 == 0) {
                                                            if (tr3_rtFlag0) {
                                                                if (tr3_rtOwner0._level == null) {
                                                                    tr3_var516 = null;
                                                                } else {
                                                                    tr3_var516 = tr3_rtOwner0._level.map;
                                                                }
                                                                if (tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_var49 >= 0 && tr3_var49 < tr3_var516.hei) {
                                                                    if (tr3_var516.collisions[tr3_var478 + tr3_var49 * tr3_var516.wid] & 8 != 0) {
                                                                        if (tr3_var516.hasColl(tr3_var478, tr3_var49 + 1)) {
                                                                            var tr3_rtIndex = tr3_var49 - 1;
                                                                            tr3_var571 = tr3_var478 >= 0 && tr3_var478 < tr3_var516.wid && tr3_rtIndex >= 0 && tr3_rtIndex < tr3_var516.hei && tr3_var516.collisions[tr3_var478 + (tr3_rtIndex) * tr3_var516.wid] & 512 != 0;
                                                                        } else {
                                                                            tr3_var571 = true;
                                                                        }
                                                                    } else {
                                                                        tr3_var571 = false;
                                                                    }
                                                                } else {
                                                                    tr3_var571 = false;
                                                                }
                                                            } else {
                                                                tr3_var571 = false;
                                                            }
                                                        } else {
                                                            tr3_var571 = true;
                                                        }
                                                        var tr3_var581: Bool;
                                                        if (!tr3_var571) {
                                                            if (tr3_rtOwner0._level == null) {
                                                                tr3_var573 = null;
                                                            } else {
                                                                tr3_var573 = tr3_rtOwner0._level.map;
                                                            }
                                                            var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                                            var tr3_var578: Int = tr3_var478 + tr3_var49 * tr3_var573.wid;
                                                            if (tr3_var578 >= tr3_var573.fastSpots.length) {
                                                                tr3_var581 = false;
                                                            } else {
                                                                tr3_var584 = tr3_var573.fastSpots[tr3_var578];
                                                                if (tr3_var584 != null && (tr3_var575 > 31 ? tr3_var584.high : tr3_var584.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                                            }
                                                        } else {
                                                            tr3_var581 = true;
                                                        }
                                                        if (!tr3_var581) {
                                                            tr3_var361 = false;
                                                            break;
                                                        }
                                                        var tr3_var594: Int = tr3_var360 - tr3_var356;
                                                        tr3_var360 = tr3_var594;
                                                        if (tr3_var594 < 0) {
                                                            tr3_var49 += tr3_var50;
                                                            tr3_var360 += tr3_var353;
                                                        }
                                                    }
                                                }
                                                tr3_var361_2 = tr3_var361;
                                            }
                                        } else {
                                            var tr3_var598: Int = tr3_var95;
                                            var tr3_var599: Int = tr3_var106;
                                            var tr3_var600: Int = tr3_var115;
                                            var tr3_var601: Int = tr3_var126;
                                            var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? tracked23.isPositionEmptyWithoutOneWay : tracked23.isPositionEmpty);
                                            if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                                                tr3_var361_2 = false;
                                            } else {
                                                var tr3_var605: Int = tr3_var126 - tr3_var106;
                                                var tr3_var606: Int = tr3_var115 - tr3_var95;
                                                var tr3_var608: Int = (tr3_var605 < 0 ? -tr3_var605 : tr3_var605);
                                                var tr3_var610: Int = (tr3_var606 < 0 ? -tr3_var606 : tr3_var606);
                                                var tr3_var611: Bool = tr3_var608 > tr3_var610;
                                                if (tr3_var611) {
                                                    tr3_var598 = tr3_var106;
                                                    tr3_var599 = tr3_var95;
                                                    tr3_var600 = tr3_var126;
                                                    tr3_var601 = tr3_var115;
                                                }
                                                if (tr3_var600 < tr3_var598) {
                                                    var tr3_var612: Int = tr3_var598;
                                                    tr3_var598 = tr3_var600;
                                                    tr3_var600 = tr3_var612;
                                                    var tr3_var613: Int = tr3_var599;
                                                    tr3_var599 = tr3_var601;
                                                    tr3_var601 = tr3_var613;
                                                }
                                                var tr3_var614: Int = tr3_var600 - tr3_var598;
                                                var tr3_var615: Int = tr3_var601 - tr3_var599;
                                                var tr3_var619T: Int = (tr3_var615 < 0 ? -tr3_var615 : tr3_var615);
                                                var tr3_var619: Int = Math.floor(tr3_var619T);
                                                var tr3_var623: Int = Math.floor(tr3_var614 / 2.0);
                                                var tr3_var624: Int = tr3_var599;
                                                var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                                                var tr3_var626: Bool = true;
                                                if (tr3_var611) {
                                                    for (tr3_var630 in tr3_var598...(tr3_var600 + 1)) {
                                                        if (!tr3_var61(tr3_var624, tr3_var630)) {
                                                            tr3_var626 = false;
                                                            break;
                                                        }
                                                        var tr3_var633: Int = tr3_var623 - tr3_var619;
                                                        tr3_var623 = tr3_var633;
                                                        if (tr3_var633 < 0) {
                                                            tr3_var624 += tr3_var625;
                                                            tr3_var623 += tr3_var614;
                                                        }
                                                    }
                                                } else {
                                                    for (tr3_var640 in tr3_var598...(tr3_var600 + 1)) {
                                                        if (!tr3_var61(tr3_var640, tr3_var624)) {
                                                            tr3_var626 = false;
                                                            break;
                                                        }
                                                        var tr3_var643: Int = tr3_var623 - tr3_var619;
                                                        tr3_var623 = tr3_var643;
                                                        if (tr3_var643 < 0) {
                                                            tr3_var624 += tr3_var625;
                                                            tr3_var623 += tr3_var614;
                                                        }
                                                    }
                                                }
                                                tr3_var361_2 = tr3_var626;
                                            }
                                        }
                                    }
                                } else {
                                    tr3_var361_2 = false;
                                }
                                if (tr3_var361_2) {
                                    var newPoiX10: Float;
                                    newPoiX10 = newPoi.x;
                                    var e1Cx41: Float;
                                    e1Cx41 = e1.cx;
                                    newPoi.x = newPoiX10 + (e1Cx41 + e1.xr) * 24.0;
                                    var newPoiY10: Float;
                                    newPoiY10 = newPoi.y;
                                    var e1Cy41: Float;
                                    e1Cy41 = e1.cy;
                                    var value58: Float = (e1Cy41 + e1.yr) * 24.0;
                                    newPoi.y = newPoiY10 + (value58 - e1.hei * 0.5 - 125.0);
                                    nPois++;
                                } else {
                                    var is11: Bool;
                                    is11 = Std.is(this.tracked, en.Hero);
                                    var flag12: Bool;
                                    if (is11 && Std.is(e1, en.inter.npc.Collector)) {
                                        var tracked25: Entity;
                                        tracked25 = this.tracked;
                                        var value59: Float;
                                        if (e1 == null) {
                                            value59 = 99999.0;
                                        } else {
                                            var value60: Float;
                                            if (e1 == null) {
                                                value60 = 99999.0;
                                            } else {
                                                var halfCell=0.020833333333333332;
                                                var cx27: Float;
                                                cx27 = tracked25.cx;
                                                var value61: Float = cx27 + tracked25.xr;
                                                var e1Cx43: Float;
                                                e1Cx43 = e1.cx;
                                                var value62: Float = value61 - (e1Cx43 + e1.xr);
                                                var cy24: Float;
                                                cy24 = tracked25.cy;
                                                var value63: Float = cy24 + tracked25.yr;
                                                var value64: Float = value63 - halfCell * tracked25.hei;
                                                var e1Cy43: Float;
                                                e1Cy43 = e1.cy;
                                                var value65: Float = e1Cy43 + e1.yr;
                                                var value66: Float = value65 - halfCell * e1.hei;
                                                var deltaY=value64 - value66;value60=value62*value62+deltaY*deltaY;
                                            }
                                            value59 = Math.sqrt(value60);
                                        }
                                        flag12 = value59 <= 10.0;
                                    } else {
                                        flag12 = false;
                                    }
                                    if (flag12) {
                                        var newPoiX11: Float;
                                        newPoiX11 = newPoi.x;
                                        var e1Cx45: Float;
                                        e1Cx45 = e1.cx;
                                        newPoi.x = newPoiX11 + (e1Cx45 + e1.xr) * 24.0;
                                        var newPoiY11: Float;
                                        newPoiY11 = newPoi.y;
                                        var e1Cy45: Float;
                                        e1Cy45 = e1.cy;
                                        var value67: Float = (e1Cy45 + e1.yr) * 24.0;
                                        newPoi.y = newPoiY11 + (value67 - e1.hei * 0.5 - 100.0);
                                        nPois++;
                                    } else {
                                        var is12: Bool;
                                        is12 = Std.is(e1, en.inter.npc.Blacksmith);
                                        var flag13: Bool;
                                        if (is12) {
                                            var tracked26: Entity;
                                            tracked26 = this.tracked;
                                            var value68: Float;
                                            if (e1 == null) {
                                                value68 = 99999.0;
                                            } else {
                                                var value69: Float;
                                                if (e1 == null) {
                                                    value69 = 99999.0;
                                                } else {
                                                    var halfCell=0.020833333333333332;
                                                    var cx29: Float;
                                                    cx29 = tracked26.cx;
                                                    var value70: Float = cx29 + tracked26.xr;
                                                    var e1Cx47: Float;
                                                    e1Cx47 = e1.cx;
                                                    var value71: Float = value70 - (e1Cx47 + e1.xr);
                                                    var cy26: Float;
                                                    cy26 = tracked26.cy;
                                                    var value72: Float = cy26 + tracked26.yr;
                                                    var value73: Float = value72 - halfCell * tracked26.hei;
                                                    var e1Cy47: Float;
                                                    e1Cy47 = e1.cy;
                                                    var value74: Float = e1Cy47 + e1.yr;
                                                    var value75: Float = value74 - halfCell * e1.hei;
                                                    var deltaY=value73 - value75;value69=value71*value71+deltaY*deltaY;
                                                }
                                                value68 = Math.sqrt(value69);
                                            }
                                            flag13 = value68 <= 10.0;
                                        } else {
                                            flag13 = false;
                                        }
                                        if (flag13) {
                                            var newPoiX12: Float;
                                            newPoiX12 = newPoi.x;
                                            var e1Cx49: Float;
                                            e1Cx49 = e1.cx;
                                            newPoi.x = newPoiX12 + (e1Cx49 + e1.xr) * 24.0;
                                            var newPoiY12: Float;
                                            newPoiY12 = newPoi.y;
                                            var e1Cy49: Float;
                                            e1Cy49 = e1.cy;
                                            var value76: Float = (e1Cy49 + e1.yr) * 24.0;
                                            newPoi.y = newPoiY12 + (value76 - e1.hei * 0.5 - 125.0);
                                            nPois++;
                                        } else {
                                            var is13: Bool;
                                            is13 = Std.is(e1, en.FocusEntity);
                                            var flag14: Bool;
                                            if (is13) {
                                                var trackedCx: Int;
                                                trackedCx = this.tracked.cx;
                                                var value77: Float = trackedCx - (e1.cx : Int);
                                                flag14 = (value77 < 0.0 ? -value77 : value77) <= 10.0;
                                            } else {
                                                flag14 = false;
                                            }
                                            if (flag14) {
                                                var focusEntity: en.FocusEntity;
                                                focusEntity = (cast e1 : en.FocusEntity);
                                                var tr4_var361_2: Bool;
                                                if (focusEntity.isActive) {
                                                    if (!focusEntity.focusThroughCollision) {
                                                        var tracked28: Entity;
                                                        tracked28 = this.tracked;
                                                        var tr4_var9: level.LevelMap;
                                                        var tr4_var129: level.LevelMap;
                                                        var tr4_var16: level.LevelMap;
                                                        var tr4_var215: level.LevelMap;
                                                        var tr4_var41: level.LevelTypes.SpotFlags;
                                                        var tr4_var231: level.LevelMap;
                                                        var tr4_var35: level.LevelMap;
                                                        var tr4_var322: level.LevelMap;
                                                        var tr4_var332: level.LevelTypes.SpotFlags;
                                                        var tr4_var354: Int;
                                                        var tr4_var364: level.LevelMap;
                                                        var tr4_var397: level.LevelMap;
                                                        var tr4_var451: level.LevelMap;
                                                        var tr4_var461: level.LevelTypes.SpotFlags;
                                                        var tr4_var480: level.LevelMap;
                                                        var tr4_var516: level.LevelMap;
                                                        var tr4_var573: level.LevelMap;
                                                        var tr4_var584: level.LevelTypes.SpotFlags;
                                                        var tr4_var615: Int;
                                                        var tr4_rtFlag0:Bool = false;
                                                        var tr4_rtLimit0:Null<Int> = null;
                                                        var tr4_rtOwner0:Entity = tracked28;
                                                        var tr4_var13: Bool;
                                                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                                            if (tracked28._level == null) {
                                                                tr4_var9 = null;
                                                            } else {
                                                                tr4_var9 = tracked28._level.map;
                                                            }
                                                            var tr4_eCx: Int = e1.cx;
                                                            var tr4_eCy: Int = e1.cy;
                                                            tr4_var13 = tr4_var9.hasColl(tr4_eCx, tr4_eCy);
                                                        } else {
                                                            tr4_var13 = false;
                                                        }
                                                        if (tr4_var13) {
                                                            tr4_var361_2 = tracked28.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked28.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                                                        } else {
                                                            var tr4_var95: Int = Std.int((tracked28.cx + tracked28.xr) * 24.0 / 24.0);
                                                            var tr4_var106: Int = Std.int(((tracked28.cy + tracked28.yr) * 24.0 - tracked28.hei * 0.5) / 24.0);
                                                            var tr4_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                                            var tr4_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                                            if (tr4_rtLimit0 != null) {
                                                                var tr4_var127: Int = tr4_var95;
                                                                var tr4_var29: Int = tr4_var106;
                                                                var tr4_var30: Int = tr4_var115;
                                                                var tr4_var31: Int = tr4_var126;
                                                                if ((tracked28 : Entity)._level == null) {
                                                                    tr4_var129 = null;
                                                                } else {
                                                                    tr4_var129 = (tracked28 : Entity)._level.map;
                                                                }
                                                                var tr4_var37: Bool;
                                                                if (!(tr4_var95 >= 0 && tr4_var95 < tr4_var129.wid && tr4_var106 >= 0 && tr4_var106 < tr4_var129.hei) || tr4_var129.hasColl(tr4_var95, tr4_var106) && tr4_var129.collisions[tr4_var95 + tr4_var106 * tr4_var129.wid] & 4 == 0) {
                                                                    if (tr4_rtFlag0) {
                                                                        if ((tracked28 : Entity)._level == null) {
                                                                            tr4_var16 = null;
                                                                        } else {
                                                                            tr4_var16 = (tracked28 : Entity)._level.map;
                                                                        }
                                                                        if (tr4_var95 >= 0 && tr4_var95 < tr4_var16.wid && tr4_var106 >= 0 && tr4_var106 < tr4_var16.hei) {
                                                                            if (tr4_var16.collisions[tr4_var95 + tr4_var106 * tr4_var16.wid] & 8 != 0) {
                                                                                if (tr4_var16.hasColl(tr4_var95, tr4_var106 + 1)) {
                                                                                    var tr4_rtIndex = tr4_var106 - 1;
                                                                                    tr4_var37 = tr4_var95 >= 0 && tr4_var95 < tr4_var16.wid && tr4_rtIndex >= 0 && tr4_rtIndex < tr4_var16.hei && tr4_var16.collisions[tr4_var95 + (tr4_rtIndex) * tr4_var16.wid] & 512 != 0;
                                                                                } else {
                                                                                    tr4_var37 = true;
                                                                                }
                                                                            } else {
                                                                                tr4_var37 = false;
                                                                            }
                                                                        } else {
                                                                            tr4_var37 = false;
                                                                        }
                                                                    } else {
                                                                        tr4_var37 = false;
                                                                    }
                                                                } else {
                                                                    tr4_var37 = true;
                                                                }
                                                                var tr4_var40: Bool;
                                                                if (!tr4_var37) {
                                                                    if ((tracked28 : Entity)._level == null) {
                                                                        tr4_var215 = null;
                                                                    } else {
                                                                        tr4_var215 = (tracked28 : Entity)._level.map;
                                                                    }
                                                                    var tr4_var217: Int = cast(tr4_rtLimit0, Int);
                                                                    var tr4_var220: Int = tr4_var95 + tr4_var106 * tr4_var215.wid;
                                                                    if (tr4_var220 >= tr4_var215.fastSpots.length) {
                                                                        tr4_var40 = false;
                                                                    } else {
                                                                        tr4_var41 = tr4_var215.fastSpots[tr4_var220];
                                                                        if (tr4_var41 != null && (tr4_var217 > 31 ? tr4_var41.high : tr4_var41.low) & 1 << tr4_var217 != 0) { tr4_var40 = true; } else { tr4_var40 = false; }
                                                                    }
                                                                } else {
                                                                    tr4_var40 = true;
                                                                }
                                                                var tr4_var341: Bool;
                                                                if (tr4_var40) {
                                                                    if ((tracked28 : Entity)._level == null) {
                                                                        tr4_var231 = null;
                                                                    } else {
                                                                        tr4_var231 = (tracked28 : Entity)._level.map;
                                                                    }
                                                                    var tr4_var44: Bool;
                                                                    if (!(tr4_var115 >= 0 && tr4_var115 < tr4_var231.wid && tr4_var126 >= 0 && tr4_var126 < tr4_var231.hei) || tr4_var231.hasColl(tr4_var115, tr4_var126) && tr4_var231.collisions[tr4_var115 + tr4_var126 * tr4_var231.wid] & 4 == 0) {
                                                                        if (tr4_rtFlag0) {
                                                                            if ((tracked28 : Entity)._level == null) {
                                                                                tr4_var35 = null;
                                                                            } else {
                                                                                tr4_var35 = (tracked28 : Entity)._level.map;
                                                                            }
                                                                            if (tr4_var115 >= 0 && tr4_var115 < tr4_var35.wid && tr4_var126 >= 0 && tr4_var126 < tr4_var35.hei) {
                                                                                if (tr4_var35.collisions[tr4_var115 + tr4_var126 * tr4_var35.wid] & 8 != 0) {
                                                                                    if (tr4_var35.hasColl(tr4_var115, tr4_var126 + 1)) {
                                                                                        var tr4_rtIndex = tr4_var126 - 1;
                                                                                        tr4_var44 = tr4_var115 >= 0 && tr4_var115 < tr4_var35.wid && tr4_rtIndex >= 0 && tr4_rtIndex < tr4_var35.hei && tr4_var35.collisions[tr4_var115 + (tr4_rtIndex) * tr4_var35.wid] & 512 != 0;
                                                                                    } else {
                                                                                        tr4_var44 = true;
                                                                                    }
                                                                                } else {
                                                                                    tr4_var44 = false;
                                                                                }
                                                                            } else {
                                                                                tr4_var44 = false;
                                                                            }
                                                                        } else {
                                                                            tr4_var44 = false;
                                                                        }
                                                                    } else {
                                                                        tr4_var44 = true;
                                                                    }
                                                                    var tr4_var45: Bool;
                                                                    if (!tr4_var44) {
                                                                        if ((tracked28 : Entity)._level == null) {
                                                                            tr4_var322 = null;
                                                                        } else {
                                                                            tr4_var322 = (tracked28 : Entity)._level.map;
                                                                        }
                                                                        var tr4_var324: Int = cast(tr4_rtLimit0, Int);
                                                                        var tr4_var327: Int = tr4_var115 + tr4_var126 * tr4_var322.wid;
                                                                        if (tr4_var327 >= tr4_var322.fastSpots.length) {
                                                                            tr4_var45 = false;
                                                                        } else {
                                                                            tr4_var332 = tr4_var322.fastSpots[tr4_var327];
                                                                            if (tr4_var332 != null && (tr4_var324 > 31 ? tr4_var332.high : tr4_var332.low) & 1 << tr4_var324 != 0) { tr4_var45 = true; } else { tr4_var45 = false; }
                                                                        }
                                                                    } else {
                                                                        tr4_var45 = true;
                                                                    }
                                                                    tr4_var341 = !tr4_var45;
                                                                } else {
                                                                    tr4_var341 = true;
                                                                }
                                                                if (tr4_var341) {
                                                                    tr4_var361_2 = false;
                                                                } else {
                                                                    var tr4_var344: Int = tr4_var126 - tr4_var106;
                                                                    var tr4_var345: Int = tr4_var115 - tr4_var95;
                                                                    var tr4_var347: Int = (tr4_var344 < 0 ? -tr4_var344 : tr4_var344);
                                                                    var tr4_var349: Int = (tr4_var345 < 0 ? -tr4_var345 : tr4_var345);
                                                                    var tr4_var350: Bool = tr4_var347 > tr4_var349;
                                                                    if (tr4_var350) {
                                                                        tr4_var127 = tr4_var106;
                                                                        tr4_var29 = tr4_var95;
                                                                        tr4_var30 = tr4_var126;
                                                                        tr4_var31 = tr4_var115;
                                                                    }
                                                                    if (tr4_var30 < tr4_var127) {
                                                                        var tr4_var351: Int = tr4_var127;
                                                                        tr4_var127 = tr4_var30;
                                                                        tr4_var30 = tr4_var351;
                                                                        var tr4_var352: Int = tr4_var29;
                                                                        tr4_var29 = tr4_var31;
                                                                        tr4_var31 = tr4_var352;
                                                                    }
                                                                    var tr4_var353: Int = tr4_var30 - tr4_var127;
                                                                    var tr4_var354: Int = tr4_var31 - tr4_var29;
                                                                    var tr4_var356T: Int = (tr4_var354 < 0 ? -tr4_var354 : tr4_var354);
                                                                    var tr4_var356: Int = Math.floor(tr4_var356T);
                                                                    var tr4_var360: Int = Math.floor(tr4_var353 / 2.0);
                                                                    var tr4_var49: Int = tr4_var29;
                                                                    var tr4_var50: Int = (tr4_var29 < tr4_var31 ? 1 : -1);
                                                                    var tr4_var361: Bool = true;
                                                                    if (tr4_var350) {
                                                                        for (tr4_var362 in tr4_var127...(tr4_var30 + 1)) {
                                                                            if (tr4_rtOwner0._level == null) {
                                                                                tr4_var364 = null;
                                                                            } else {
                                                                                tr4_var364 = tr4_rtOwner0._level.map;
                                                                            }
                                                                            var tr4_var58: Bool;
                                                                            if (!(tr4_var49 >= 0 && tr4_var49 < tr4_var364.wid && tr4_var362 >= 0 && tr4_var362 < tr4_var364.hei) || (tr4_var49 >= 0 && tr4_var49 < tr4_var364.wid && tr4_var362 >= 0 && tr4_var362 < tr4_var364.hei ? tr4_var364.collisions[tr4_var49 + tr4_var362 * tr4_var364.wid] & 1 != 0 : true) && tr4_var364.collisions[tr4_var49 + tr4_var362 * tr4_var364.wid] & 4 == 0) {
                                                                                if (tr4_rtFlag0) {
                                                                                    if (tr4_rtOwner0._level == null) {
                                                                                        tr4_var397 = null;
                                                                                    } else {
                                                                                        tr4_var397 = tr4_rtOwner0._level.map;
                                                                                    }
                                                                                    if (tr4_var49 >= 0 && tr4_var49 < tr4_var397.wid && tr4_var362 >= 0 && tr4_var362 < tr4_var397.hei) {
                                                                                        if (tr4_var397.collisions[tr4_var49 + tr4_var362 * tr4_var397.wid] & 8 != 0) {
                                                                                            if (tr4_var397.hasColl(tr4_var49, tr4_var362 + 1)) {
                                                                                                var tr4_rtIndex = tr4_var362 - 1;
                                                                                                tr4_var58 = tr4_var49 >= 0 && tr4_var49 < tr4_var397.wid && tr4_rtIndex >= 0 && tr4_rtIndex < tr4_var397.hei && tr4_var397.collisions[tr4_var49 + (tr4_rtIndex) * tr4_var397.wid] & 512 != 0;
                                                                                            } else {
                                                                                                tr4_var58 = true;
                                                                                            }
                                                                                        } else {
                                                                                            tr4_var58 = false;
                                                                                        }
                                                                                    } else {
                                                                                        tr4_var58 = false;
                                                                                    }
                                                                                } else {
                                                                                    tr4_var58 = false;
                                                                                }
                                                                            } else {
                                                                                tr4_var58 = true;
                                                                            }
                                                                            var tr4_var60: Bool;
                                                                            if (!tr4_var58) {
                                                                                if (tr4_rtOwner0._level == null) {
                                                                                    tr4_var451 = null;
                                                                                } else {
                                                                                    tr4_var451 = tr4_rtOwner0._level.map;
                                                                                }
                                                                                var tr4_var453: Int = cast(tr4_rtLimit0, Int);
                                                                                var tr4_var456: Int = tr4_var49 + tr4_var362 * tr4_var451.wid;
                                                                                if (tr4_var456 >= tr4_var451.fastSpots.length) {
                                                                                    tr4_var60 = false;
                                                                                } else {
                                                                                    tr4_var461 = tr4_var451.fastSpots[tr4_var456];
                                                                                    if (tr4_var461 != null && (tr4_var453 > 31 ? tr4_var461.high : tr4_var461.low) & 1 << tr4_var453 != 0) { tr4_var60 = true; } else { tr4_var60 = false; }
                                                                                }
                                                                            } else {
                                                                                tr4_var60 = true;
                                                                            }
                                                                            if (!tr4_var60) {
                                                                                tr4_var361 = false;
                                                                                break;
                                                                            }
                                                                            var tr4_var471: Int = tr4_var360 - tr4_var356;
                                                                            tr4_var360 = tr4_var471;
                                                                            if (tr4_var471 < 0) {
                                                                                tr4_var49 += tr4_var50;
                                                                                tr4_var360 += tr4_var353;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        for (tr4_var478 in tr4_var127...(tr4_var30 + 1)) {
                                                                            if (tr4_rtOwner0._level == null) {
                                                                                tr4_var480 = null;
                                                                            } else {
                                                                                tr4_var480 = tr4_rtOwner0._level.map;
                                                                            }
                                                                            var tr4_var571: Bool;
                                                                            if (!(tr4_var478 >= 0 && tr4_var478 < tr4_var480.wid && tr4_var49 >= 0 && tr4_var49 < tr4_var480.hei) || (tr4_var478 >= 0 && tr4_var478 < tr4_var480.wid && tr4_var49 >= 0 && tr4_var49 < tr4_var480.hei ? tr4_var480.collisions[tr4_var478 + tr4_var49 * tr4_var480.wid] & 1 != 0 : true) && tr4_var480.collisions[tr4_var478 + tr4_var49 * tr4_var480.wid] & 4 == 0) {
                                                                                if (tr4_rtFlag0) {
                                                                                    if (tr4_rtOwner0._level == null) {
                                                                                        tr4_var516 = null;
                                                                                    } else {
                                                                                        tr4_var516 = tr4_rtOwner0._level.map;
                                                                                    }
                                                                                    if (tr4_var478 >= 0 && tr4_var478 < tr4_var516.wid && tr4_var49 >= 0 && tr4_var49 < tr4_var516.hei) {
                                                                                        if (tr4_var516.collisions[tr4_var478 + tr4_var49 * tr4_var516.wid] & 8 != 0) {
                                                                                            if (tr4_var516.hasColl(tr4_var478, tr4_var49 + 1)) {
                                                                                                var tr4_rtIndex = tr4_var49 - 1;
                                                                                                tr4_var571 = tr4_var478 >= 0 && tr4_var478 < tr4_var516.wid && tr4_rtIndex >= 0 && tr4_rtIndex < tr4_var516.hei && tr4_var516.collisions[tr4_var478 + (tr4_rtIndex) * tr4_var516.wid] & 512 != 0;
                                                                                            } else {
                                                                                                tr4_var571 = true;
                                                                                            }
                                                                                        } else {
                                                                                            tr4_var571 = false;
                                                                                        }
                                                                                    } else {
                                                                                        tr4_var571 = false;
                                                                                    }
                                                                                } else {
                                                                                    tr4_var571 = false;
                                                                                }
                                                                            } else {
                                                                                tr4_var571 = true;
                                                                            }
                                                                            var tr4_var581: Bool;
                                                                            if (!tr4_var571) {
                                                                                if (tr4_rtOwner0._level == null) {
                                                                                    tr4_var573 = null;
                                                                                } else {
                                                                                    tr4_var573 = tr4_rtOwner0._level.map;
                                                                                }
                                                                                var tr4_var575: Int = cast(tr4_rtLimit0, Int);
                                                                                var tr4_var578: Int = tr4_var478 + tr4_var49 * tr4_var573.wid;
                                                                                if (tr4_var578 >= tr4_var573.fastSpots.length) {
                                                                                    tr4_var581 = false;
                                                                                } else {
                                                                                    tr4_var584 = tr4_var573.fastSpots[tr4_var578];
                                                                                    if (tr4_var584 != null && (tr4_var575 > 31 ? tr4_var584.high : tr4_var584.low) & 1 << tr4_var575 != 0) { tr4_var581 = true; } else { tr4_var581 = false; }
                                                                                }
                                                                            } else {
                                                                                tr4_var581 = true;
                                                                            }
                                                                            if (!tr4_var581) {
                                                                                tr4_var361 = false;
                                                                                break;
                                                                            }
                                                                            var tr4_var594: Int = tr4_var360 - tr4_var356;
                                                                            tr4_var360 = tr4_var594;
                                                                            if (tr4_var594 < 0) {
                                                                                tr4_var49 += tr4_var50;
                                                                                tr4_var360 += tr4_var353;
                                                                            }
                                                                        }
                                                                    }
                                                                    tr4_var361_2 = tr4_var361;
                                                                }
                                                            } else {
                                                                var tr4_var598: Int = tr4_var95;
                                                                var tr4_var599: Int = tr4_var106;
                                                                var tr4_var600: Int = tr4_var115;
                                                                var tr4_var601: Int = tr4_var126;
                                                                var tr4_var61: ((Int, Int) -> Bool) = (tr4_rtFlag0 ? tracked28.isPositionEmptyWithoutOneWay : tracked28.isPositionEmpty);
                                                                if (!(tr4_var61(tr4_var95, tr4_var106) && tr4_var61(tr4_var115, tr4_var126))) {
                                                                    tr4_var361_2 = false;
                                                                } else {
                                                                    var tr4_var605: Int = tr4_var126 - tr4_var106;
                                                                    var tr4_var606: Int = tr4_var115 - tr4_var95;
                                                                    var tr4_var608: Int = (tr4_var605 < 0 ? -tr4_var605 : tr4_var605);
                                                                    var tr4_var610: Int = (tr4_var606 < 0 ? -tr4_var606 : tr4_var606);
                                                                    var tr4_var611: Bool = tr4_var608 > tr4_var610;
                                                                    if (tr4_var611) {
                                                                        tr4_var598 = tr4_var106;
                                                                        tr4_var599 = tr4_var95;
                                                                        tr4_var600 = tr4_var126;
                                                                        tr4_var601 = tr4_var115;
                                                                    }
                                                                    if (tr4_var600 < tr4_var598) {
                                                                        var tr4_var612: Int = tr4_var598;
                                                                        tr4_var598 = tr4_var600;
                                                                        tr4_var600 = tr4_var612;
                                                                        var tr4_var613: Int = tr4_var599;
                                                                        tr4_var599 = tr4_var601;
                                                                        tr4_var601 = tr4_var613;
                                                                    }
                                                                    var tr4_var614: Int = tr4_var600 - tr4_var598;
                                                                    var tr4_var615: Int = tr4_var601 - tr4_var599;
                                                                    var tr4_var619T: Int = (tr4_var615 < 0 ? -tr4_var615 : tr4_var615);
                                                                    var tr4_var619: Int = Math.floor(tr4_var619T);
                                                                    var tr4_var623: Int = Math.floor(tr4_var614 / 2.0);
                                                                    var tr4_var624: Int = tr4_var599;
                                                                    var tr4_var625: Int = (tr4_var599 < tr4_var601 ? 1 : -1);
                                                                    var tr4_var626: Bool = true;
                                                                    if (tr4_var611) {
                                                                        for (tr4_var630 in tr4_var598...(tr4_var600 + 1)) {
                                                                            if (!tr4_var61(tr4_var624, tr4_var630)) {
                                                                                tr4_var626 = false;
                                                                                break;
                                                                            }
                                                                            var tr4_var633: Int = tr4_var623 - tr4_var619;
                                                                            tr4_var623 = tr4_var633;
                                                                            if (tr4_var633 < 0) {
                                                                                tr4_var624 += tr4_var625;
                                                                                tr4_var623 += tr4_var614;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        for (tr4_var640 in tr4_var598...(tr4_var600 + 1)) {
                                                                            if (!tr4_var61(tr4_var640, tr4_var624)) {
                                                                                tr4_var626 = false;
                                                                                break;
                                                                            }
                                                                            var tr4_var643: Int = tr4_var623 - tr4_var619;
                                                                            tr4_var623 = tr4_var643;
                                                                            if (tr4_var643 < 0) {
                                                                                tr4_var624 += tr4_var625;
                                                                                tr4_var623 += tr4_var614;
                                                                            }
                                                                        }
                                                                    }
                                                                    tr4_var361_2 = tr4_var626;
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        tr4_var361_2 = true;
                                                    }
                                                } else {
                                                    tr4_var361_2 = false;
                                                }
                                                if (tr4_var361_2) {
                                                    var newPoiX13: Float;
                                                    newPoiX13 = newPoi.x;
                                                    var e1Cx56: Float;
                                                    e1Cx56 = e1.cx;
                                                    newPoi.x = newPoiX13 + (e1Cx56 + e1.xr) * 24.0;
                                                    var newPoiY13: Float;
                                                    newPoiY13 = newPoi.y;
                                                    var e1Cy55: Float;
                                                    e1Cy55 = e1.cy;
                                                    var value78: Float = e1Cy55 + e1.yr;
                                                    newPoi.y = newPoiY13 + (value78 * 24.0 - e1.hei * 0.5);
                                                    nPois++;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                if (nPois > 0) {
                    newPoi.x /= nPois;
                    newPoi.y /= nPois;
                } else {
                    newPoi.x = this.tx;
                    newPoi.y = this.ty;
                    poiDampRate = targetDampRate;
                }
                var poi2: tool.FPoint;
                poi2 = this.poi;
                poi2.x = Viewport.damp(this.poi.x, newPoi.x, poiDampRate, this.tmod);
                var poi4: tool.FPoint;
                poi4 = this.poi;
                poi4.y = Viewport.damp(this.poi.y, newPoi.y, poiDampRate, this.tmod);
            }
            this.tx = this.tx * (1.0 - 0.5 * poiStrength) + this.poi.x * 0.5;
            this.ty = this.ty * (1.0 - 0.5 * poiStrength) + this.poi.y * 0.5;
            var combatX: Float = this.combat.x;
            if (combatX == -1.0 || this.cd.fastCheck.exists(46137344)) {
                var combat2: tool.FPoint;
                combat2 = this.combat;
                combat2.x = this.tx;
                combat2.y = this.ty;
            }
            if (Std.is(this.tracked, en.Hero) && (cast this.tracked : en.Hero).inCombat()) {
                var maxDist: Int;
                maxDist = 140;
                var combat3: tool.FPoint;
                combat3 = this.combat;
                var targetEntity:Entity=null;            var value79: Float;
                if (targetEntity != null) {
                    var x2: Float;
                    x2 = combat3.x;
                    var y2: Float;
                    y2 = combat3.y;
                    var value80: Float = (targetEntity.cx + targetEntity.xr) * 24.0;
                    var value81: Float = (targetEntity.cy + targetEntity.yr) * 24.0 - targetEntity.hei * 0.5;
                    value79 = (value80 - x2) * (value80 - x2) + (value81 - y2) * (value81 - y2);
                } else {
                    var x3: Float;
                    x3 = combat3.x;
                    var y3: Float;
                    y3 = combat3.y;
                    var tx3: Float;
                    tx3 = this.tx;
                    var ty3: Float;
                    ty3 = this.ty;
                    value79 = (x3 - tx3) * (x3 - tx3) + (y3 - ty3) * (y3 - ty3);
                }
                if (value79 >= maxDist * maxDist) {
                    var a: Float;
                    a = Math.atan2(this.combat.y - this.ty, this.combat.x - this.tx);
                    var combatX2: Float;
                    combatX2 = this.combat.x;
                    var value82: Float = this.tx + Math.cos(a) * maxDist;
                    this.combat.x = Viewport.damp(combatX2, value82, poiDampRate, this.tmod);
                    var combatY: Float;
                    combatY = this.combat.y;
                    var value83: Float = this.ty + Math.sin(a) * maxDist;
                    this.combat.y = Viewport.damp(combatY, value83, poiDampRate, this.tmod);
                }
            } else {
                var combat4: tool.FPoint;
                combat4 = this.combat;
                combat4.x = Viewport.damp(this.combat.x, this.tx, poiDampRate, this.tmod);
                var combat5: tool.FPoint;
                combat5 = this.combat;
                combat5.y = Viewport.damp(this.combat.y, this.ty, poiDampRate, this.tmod);
            }
            var value84: Float = 0.4 * Main.ME.options.cameraCombatInfluence;
            var txInfluence: Float = 1.0 - value84;
            this.tx = this.tx * txInfluence + this.combat.x * value84;
            this.ty = this.ty * txInfluence + this.combat.y * value84;
        }
        var vpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.level.map.viewportRect;
        var dynVpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.level.map.dynamicViewportRect;
        var vpRectXMin: Int = vpRect.xMin;
        var dynVpRectXMin: Int = dynVpRect.xMin;
        var newVpRect2: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        newVpRect2.xMin=(vpRectXMin < dynVpRectXMin?dynVpRectXMin:vpRectXMin);
        var vpRectYMin: Int = vpRect.yMin;
        var dynVpRectYMin: Int = dynVpRect.yMin;
        var newVpRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        newVpRect3.yMin=(vpRectYMin < dynVpRectYMin?dynVpRectYMin:vpRectYMin);
        var vpRectXMax: Int = vpRect.xMax;
        var dynVpRectXMax: Int = dynVpRect.xMax;
        var newVpRect4: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        newVpRect4.xMax=(dynVpRectXMax < vpRectXMax?dynVpRectXMax:vpRectXMax);
        var vpRectYMax: Int = vpRect.yMax;
        var dynVpRectYMax: Int = dynVpRect.yMax;
        var newVpRect5: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        newVpRect5.yMax=(dynVpRectYMax < vpRectYMax?dynVpRectYMax:vpRectYMax);
        var cxmin: Int = this.newVpRect.xMin * 24;
        var cymin: Int = this.newVpRect.yMin * 24;
        var cxmax: Int = this.newVpRect.xMax * 24;
        var cymax: Int = this.newVpRect.yMax * 24;
        var cwid: Int = cxmax - cxmin;
        var chei: Int = cymax - cymin;
        if (cwid < this.wid) {
            this.tx = cxmin + cwid * 0.5;
        } else {
            var tx4: Float = this.tx;
            var value85: Float = cxmin + this.wid * 0.5 - this.padding;
            var value86: Float = cxmax - this.wid * 0.5 + this.padding;
            var value87: Float;
            if (tx4 < value85) {
                value87 = value85;
            } else {
                if (value86 < tx4) {
                    value87 = value86;
                } else {
                    value87 = tx4;
                }
            }
            this.tx = value87;
        }
        if (chei < this.hei) {
            this.ty = cymin + chei * 0.5;
        } else {
            var ty4: Float = this.ty;
            var value88: Float = cymin + this.hei * 0.5 - this.padding;
            var value89: Float = cymax - this.hei * 0.5 + this.padding;
            var value90: Float;
            if (ty4 < value88) {
                value90 = value88;
            } else {
                if (value89 < ty4) {
                    value90 = value89;
                } else {
                    value90 = ty4;
                }
            }
            this.ty = value90;
        }
        var flag15: Bool;
        if (this.level.boss != null && this.tracked != null && this.level.boss.combatStarted() && this.level.boss.battleZone != null) {
            var levelBoss: en.mob.Boss = this.level.boss;
            var roomAt4: Room;
            if (levelBoss._level == null) {
                roomAt4 = null;
            } else {
                var levelMap9: LevelMap;
                if (levelBoss._level == null) {
                    levelMap9 = null;
                } else {
                    levelMap9 = levelBoss._level.map;
                }
                roomAt4 = levelMap9.getRoomAt(levelBoss.cx, levelBoss.cy);
            }
            flag15 = roomAt4 != null;
        } else {
            flag15 = false;
        }
        if (flag15 && !this.level.game.hasCinematic()) {
            var levelBoss2: en.mob.Boss = this.level.boss;
            var tx5: Float = this.tx;
            var roomAt5: Room;
            if (levelBoss2._level == null) {
                roomAt5 = null;
            } else {
                var levelMap10: LevelMap;
                if (levelBoss2._level == null) {
                    levelMap10 = null;
                } else {
                    levelMap10 = levelBoss2._level.map;
                }
                roomAt5 = levelMap10.getRoomAt(levelBoss2.cx, levelBoss2.cy);
            }
            if (tx5 < (roomAt5.x + this.level.boss.battleZone.cx) * 24 + this.wid * 0.5 - 100.0) {
                var levelBoss3: en.mob.Boss;
                levelBoss3 = this.level.boss;
                var roomAt6: Room;
                if (levelBoss3._level == null) {
                    roomAt6 = null;
                } else {
                    var levelMap11: LevelMap;
                    if (levelBoss3._level == null) {
                        levelMap11 = null;
                    } else {
                        levelMap11 = levelBoss3._level.map;
                    }
                    roomAt6 = levelMap11.getRoomAt(levelBoss3.cx, levelBoss3.cy);
                }
                this.tx = (roomAt6.x + this.level.boss.battleZone.cx) * 24 + this.wid * 0.5 - 100.0;
            } else {
                var levelBoss4: en.mob.Boss;
                levelBoss4 = this.level.boss;
                var tx6: Float;
                tx6 = this.tx;
                var roomAt7: Room;
                if (levelBoss4._level == null) {
                    roomAt7 = null;
                } else {
                    var levelMap12: LevelMap;
                    if (levelBoss4._level == null) {
                        levelMap12 = null;
                    } else {
                        levelMap12 = levelBoss4._level.map;
                    }
                    roomAt7 = levelMap12.getRoomAt(levelBoss4.cx, levelBoss4.cy);
                }
                if ((roomAt7.x + this.level.boss.battleZone.cx + this.level.boss.battleZone.width) * 24 - this.wid * 0.5 + 100.0 < tx6) {
                    var levelBoss5: en.mob.Boss;
                    levelBoss5 = this.level.boss;
                    var roomAt8: Room;
                    if (levelBoss5._level == null) {
                        roomAt8 = null;
                    } else {
                        var levelMap13: LevelMap;
                        if (levelBoss5._level == null) {
                            levelMap13 = null;
                        } else {
                            levelMap13 = levelBoss5._level.map;
                        }
                        roomAt8 = levelMap13.getRoomAt(levelBoss5.cx, levelBoss5.cy);
                    }
                    this.tx = (roomAt8.x + this.level.boss.battleZone.cx + this.level.boss.battleZone.width) * 24 - this.wid * 0.5 + 100.0;
                }
            }
        }
        var nx: Float = Viewport.damp(this.x, this.tx, 4.0 * speedMul, this.tmod);
        var ny: Float = Viewport.damp(this.y, this.ty, 4.0 * speedMul, this.tmod);
        var tx7: Float = this.tx;
        var ty5: Float = this.ty;
        var d: Float = Math.sqrt((nx - tx7) * (nx - tx7) + (ny - ty5) * (ny - ty5));
        if (d > 1.0) {
            this.x = nx;
            this.y = ny;
        }
        if (!this.cd.fastCheck.exists(20971520)) {
            this.bDist *= Math.pow(0.7, this.tmod);
        }
        this.updateRealPos();
        if (!this.cd.fastCheck.exists(557842432)) {
            this.tiltX *= Math.pow(0.97, this.tmod);
            this.tiltY *= Math.pow(0.97, this.tmod);
        }
    }

    public function updateRealPos(): Void {
        this.oldRealX = this.realX;
        this.oldRealY = this.realY;
        var cxmin: Int = this.newVpRect.xMin * 24;
        var cymin: Int = this.newVpRect.yMin * 24;
        var cxmax: Int = this.newVpRect.xMax * 24;
        var cymax: Int = this.newVpRect.yMax * 24;
        var cwid: Int = cxmax - cxmin;
        var chei: Int = cymax - cymin;
        var x2: Float = this.x;
        var value: Float = cxmin + this.wid * 0.5;
        var value2: Float = cxmax - this.wid * 0.5;
        var value3: Float;
        if (x2 < value) {
            value3 = value;
        } else {
            if (value2 < x2) {
                value3 = value2;
            } else {
                value3 = x2;
            }
        }
        this.x = value3;
        var y2: Float = this.y;
        var value4: Float = cymin + this.hei * 0.5;
        var value5: Float = cymax - this.hei * 0.5;
        var value6: Float;
        if (y2 < value4) {
            value6 = value4;
        } else {
            if (value5 < y2) {
                value6 = value5;
            } else {
                value6 = y2;
            }
        }
        this.y = value6;
        this.realX = this.x + this.getOffsetX() / (Main.ME.pixelScale * this.zoom);
        this.realY = this.y + this.getOffsetY() / (Main.ME.pixelScale * this.zoom);
        var realX2: Float = this.realX;
        var value7: Float = cxmin + this.wid * 0.5;
        var value8: Float = cxmax - this.wid * 0.5;
        var value9: Float;
        if (realX2 < value7) {
            value9 = value7;
        } else {
            if (value8 < realX2) {
                value9 = value8;
            } else {
                value9 = realX2;
            }
        }
        this.realX = value9;
        var realY2: Float = this.realY;
        var value10: Float = cymin + this.hei * 0.5;
        var value11: Float = cymax - this.hei * 0.5;
        var value12: Float;
        if (realY2 < value10) {
            value12 = value10;
        } else {
            if (value11 < realY2) {
                value12 = value11;
            } else {
                value12 = realY2;
            }
        }
        this.realY = value12;
    }
}
