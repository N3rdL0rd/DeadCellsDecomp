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

    public static var __clid: Int = hxbit.Serializer.registerClass(Viewport);

    public var x: Float;
    public var y: Float;
    public var realX: Float;
    public var realY: Float;
    public var oldRealX: Float;
    public var oldRealY: Float;
    public var wid: Int;
    public var hei: Int;
    public var tx: Float;
    public var ty: Float;
    public var dx: Float;
    public var dy: Float;
    public var tracked: Entity;
    public var tiltX: Float;
    public var tiltY: Float;
    public var tiltDistX: Float;
    public var tiltDistY: Float;
    public var combat: tool.FPoint;
    public var poi: tool.FPoint;
    public var horizontal: Float;
    public var vertical: Float;
    public var bAng: Float;
    public var bDist: Float;
    public var customSlowSpeed: Float;
    public var minZoom: Float;
    public var zoom: Float;
    public var newVpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
    public var debugMarks: haxe.ds.StringMap<Dynamic>;
    public var level: pr.Level;
    public var shakeX: Float;
    public var shakeY: Float;
    public var bmpFocus: HSprite;
    public var padding: Int;
    public var __uid: Int;

    public function new(lvl: pr.Level) {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        this.__uid = var8 | (++hxbit.Serializer.UID);
        this.padding = 72;
        this.shakeY = 0.0;
        this.shakeX = 0.0;
        this.newVpRect = { xMin: 0, yMin: 0, xMax: 99999, yMax: 99999 };
        this.zoom = 1.0;
        this.minZoom = 1.0;
        this.customSlowSpeed = -1.0;
        this.bDist = 0.0;
        this.bAng = 0.0;
        this.vertical = 0.0;
        this.horizontal = 0.0;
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
            var bmpFocus2: HSprite = this.bmpFocus;
            if (bmpFocus2 != null && bmpFocus2.parent != null) {
                bmpFocus2.parent.removeChild(bmpFocus2);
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
            var var29: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
            bmpFocus3.posChanged = true;
            bmpFocus3.scaleX = var29 / bmpFocus2.rawTile.width;
            var bmpFocus4: HSprite = this.bmpFocus;
            var var108: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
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
            bmpFocus4.posChanged = true;
            bmpFocus4.scaleY = var108 / bmpFocus5.rawTile.height;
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
            var var75: Float = tracked2.cx + tracked2.xr;
            this.x = this.tx = var75 * 24.0;
            var var81: Float = tracked3.cy + tracked3.yr;
            var var86: Float = tracked3.hei * 0.5;
            this.y = this.ty = var81 * 24.0 - var86;
            this.dx = this.dy = 0.0;
            this.updateRealPos();
            this.oldRealX = this.realX;
            this.oldRealY = this.realY;
            var poi2: tool.FPoint = this.poi;
            poi2.x = -1.0;
            poi2.y = -1.0;
            var combat2: tool.FPoint = this.combat;
            combat2.x = -1.0;
            combat2.y = -1.0;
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
        var var9: Float = tracked3.cx + tracked3.xr;
        this.x = this.tx = var9 * 24.0;
        var var15: Float = tracked2.cy + tracked2.yr;
        var var19: Float = tracked2.hei * 0.5;
        this.y = this.ty = var15 * 24.0 - var19;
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
        var var16: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var18: Float = var16 / (Main.ME.pixelScale * this.zoom);
        var var24: Int;
        if (var18 > 0.0) {
            var var22: Int = Std.int(var18 + 0.5);
            var24 = (var22 < var18 ? var22 + 1 : var22);
        } else {
            if (var18 < 0.0) {
                var var28: Int;
                var28 = Std.int(var18 - 0.5);
                var24 = (var28 < var18 ? var28 + 1 : var28);
            } else {
                var24 = 0;
            }
        }
        this.wid = var24;
        var var37: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var44: Float = var37 / (Main.ME.pixelScale * this.zoom);
        var var51: Int;
        if (var44 > 0.0) {
            var var48: Int = Std.int(var44 + 0.5);
            var51 = (var48 < var44 ? var48 + 1 : var48);
        } else {
            if (var44 < 0.0) {
                var var55: Int;
                var55 = Std.int(var44 - 0.5);
                var51 = (var55 < var44 ? var55 + 1 : var55);
            } else {
                var51 = 0;
            }
        }
        this.hei = var51;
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
            var poi2: tool.FPoint = this.poi;
            poi2.x = -1.0;
            poi2.y = -1.0;
            var combat2: tool.FPoint = this.combat;
            combat2.x = -1.0;
            combat2.y = -1.0;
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
            var rtSpriteSmooth2: Null<Bool> = null;
            var rtSpriteParent2: h2d.Object<Dynamic> = null;
            var hSprite: HSprite = new HSprite(Assets.gameElements, "focus", 0);
            if (rtSpriteParent2 != null) {
                rtSpriteParent2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth2 != null) {
                hSprite.smooth = rtSpriteSmooth2;
            }
            this.bmpFocus = hSprite;
        }
        {
        var bmpFocus3: HSprite = this.bmpFocus;
        var var20: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var bmpFocus2: HSprite = this.bmpFocus;
        var var30: h2d.col.IPoint;
        if (!bmpFocus2.destroyed && bmpFocus2.lib != null && bmpFocus2.groupName != null && bmpFocus2.frameData != null) {
            var frameData2: FrameData = bmpFocus2.frameData;
            bmpFocus2.rawTile.setPosition(frameData2.x, frameData2.y);
            bmpFocus2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var30 = new h2d.col.IPoint();
            if (bmpFocus2.pivot.isUsingCoord()) {
                var30.x = -Std.int(bmpFocus2.pivot.coordX + realX2);
                var30.y = -Std.int(bmpFocus2.pivot.coordY + realY2);
            } else {
                if (bmpFocus2.pivot.isUsingFactor()) {
                    var30.x = -Std.int(realWid2 * bmpFocus2.pivot.centerFactorX + realX2);
                    var30.y = -Std.int(realHei2 * bmpFocus2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bmpFocus2.rawTile.width;
            var rawTileHeight: Float = bmpFocus2.rawTile.height;
            var30 = new h2d.col.IPoint();
            if (bmpFocus2.pivot.isUsingCoord()) {
                var30.x = -Std.int(bmpFocus2.pivot.coordX);
                var30.y = -Std.int(bmpFocus2.pivot.coordY);
            } else {
                if (bmpFocus2.pivot.isUsingFactor()) {
                    var30.x = -Std.int(rawTileWidth * bmpFocus2.pivot.centerFactorX);
                    var30.y = -Std.int(rawTileHeight * bmpFocus2.pivot.centerFactorY);
                }
            }
        }
        bmpFocus2.rawTile.dx = var30.x;
        bmpFocus2.rawTile.dy = var30.y;
        bmpFocus3.posChanged = true;
        bmpFocus3.scaleX = var20 / bmpFocus2.rawTile.width;
        var bmpFocus4: HSprite = this.bmpFocus;
        }
        {
        var bmpFocus4: HSprite = this.bmpFocus;
        var var21: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bmpFocus5: HSprite = this.bmpFocus;
        var var170: h2d.col.IPoint;
        if (!bmpFocus5.destroyed && bmpFocus5.lib != null && bmpFocus5.groupName != null && bmpFocus5.frameData != null) {
            var frameData3: FrameData = bmpFocus5.frameData;
            bmpFocus5.rawTile.setPosition(frameData3.x, frameData3.y);
            bmpFocus5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var170 = new h2d.col.IPoint();
            if (bmpFocus5.pivot.isUsingCoord()) {
                var170.x = -Std.int(bmpFocus5.pivot.coordX + realX3);
                var170.y = -Std.int(bmpFocus5.pivot.coordY + realY3);
            } else {
                if (bmpFocus5.pivot.isUsingFactor()) {
                    var170.x = -Std.int(realWid3 * bmpFocus5.pivot.centerFactorX + realX3);
                    var170.y = -Std.int(realHei3 * bmpFocus5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bmpFocus5.rawTile.width;
            var rawTileHeight2: Float = bmpFocus5.rawTile.height;
            var170 = new h2d.col.IPoint();
            if (bmpFocus5.pivot.isUsingCoord()) {
                var170.x = -Std.int(bmpFocus5.pivot.coordX);
                var170.y = -Std.int(bmpFocus5.pivot.coordY);
            } else {
                if (bmpFocus5.pivot.isUsingFactor()) {
                    var170.x = -Std.int(rawTileWidth2 * bmpFocus5.pivot.centerFactorX);
                    var170.y = -Std.int(rawTileHeight2 * bmpFocus5.pivot.centerFactorY);
                }
            }
        }
        bmpFocus5.rawTile.dx = var170.x;
        bmpFocus5.rawTile.dy = var170.y;
        bmpFocus4.posChanged = true;
        bmpFocus4.scaleY = var21 / bmpFocus5.rawTile.height;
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
        var var163: Float;
        if (this.cd.fastCheck.exists(159383552)) {
            if (this.customSlowSpeed > 0.0) {
                var163 = this.customSlowSpeed;
            } else {
                var163 = 0.33;
            }
        } else {
            var163 = (this.cd.fastCheck.exists(226492416) ? 4.5 : 1.0);
        }
        var speedMul: Float = var163 * Main.ME.options.playerCameraSpeed;
        if (this.cd.fastCheck.exists(155189248)) {
            return;
        }
        if (this.tracked != null && this.tracked.destroyed) {
            this.tracked = null;
        }
        var x: Float;
        var y: Float;
        if (this.tracked != null && !ui.Console.ME.flags.exists(ui.Console.VP)) {
            var var188: Float;
            if(this.tracked.spr==null||this.tracked.spr.x==0.0){
                var tracked3: Entity;
                tracked3 = this.tracked;
                var188 = (tracked3.cx + tracked3.xr) * 24.0;
            } else {
                var188 = this.tracked.spr.x;
            }
            this.tx = var188;
            var var205: Float;
            if(this.tracked.spr==null||this.tracked.spr.y==0.0){
                var tracked4: Entity;
                tracked4 = this.tracked;
                var205 = (tracked4.cy + tracked4.yr) * 24.0 - tracked4.hei * 0.5;
            } else {
                var tracked5: Entity;
                tracked5 = this.tracked;
                var tracked2: Entity;
                tracked2 = this.tracked;
                var205 = this.tracked.spr.y + ((tracked5.cy + tracked5.yr) * 24.0 - tracked5.hei * 0.5 - (tracked2.cy + tracked2.yr) * 24.0);
            }
            this.ty = var205;
            var targetDampRate: Float = 8.0 * Main.ME.options.playerCameraSpeed;
            var poiDampRate: Float = 8.0 * Main.ME.options.poiCameraSpeed;
            var game: pr.Game = this.tracked._level.game;
            if (this.cd != null && this.cd.fastCheck.exists(717225984) || game != null && game.hasCinematic()) {
                this.horizontal *= Math.pow(0.7, this.tmod);
            } else {
                if (!Std.is(this.tracked, en.Hero)) {
                    this.horizontal = 0.0;
                } else {
                    var var29: Bool;
                    if (this.tracked.dx == 0.0) {
                        var tracked6: Entity;
                        tracked6 = this.tracked;
                        var29 = tracked6.collisionMode == CollisionMode.Ladder || tracked6.collisionMode == CollisionMode.WallGrab;
                    } else {
                        var29 = true;
                    }
                    if (var29) {
                        var tracked7: Entity;
                        tracked7 = this.tracked;
                        var var252: Float = tracked7.dx + tracked7.bdx;
                        var r: Float;
                        r = targetDampRate * ((var252 < 0.0 ? -var252 : var252) >= 0.35 ? 3.0 : 0.6);
                        var horizontal2: Float;
                        horizontal2 = this.horizontal;
                        this.horizontal = Viewport.damp(horizontal2, this.tracked.dir * 100, r, this.tmod);
                    }
                }
            }
            this.tx += this.horizontal * Main.ME.options.cameraPlayerMovementInfluence;
            if (this.tracked.affects[11].length > 0) {
                this.vertical = Viewport.damp(this.vertical, 150.0, targetDampRate * 2.0, this.tmod);
                speedMul *= 3.0;
            } else {
                if (this.tracked.affects[45].length > 0) {
                    var vertical2: Float;
                    vertical2 = this.vertical;
                    this.vertical = Viewport.damp(vertical2, -300.0 * this.tracked.getHighestAffectDurationS(45), targetDampRate * 2.0, this.tmod);
                    speedMul *= 3.0;
                } else {
                    if (this.cd != null && this.cd.fastCheck.exists(562036736) || game != null && game.hasCinematic()) {
                        this.vertical *= Math.pow(0.7, this.tmod);
                    } else {
                        var tracked8: Entity;
                        tracked8 = this.tracked;
                        if(tracked8.collisionMode==CollisionMode.Ladder||tracked8.collisionMode==CollisionMode.WallGrab){
                            var var318: Bool;
                            if (this.tracked.collisionMode == CollisionMode.WallGrab) {
                                var tracked9: Entity;
                                tracked9 = this.tracked;
                                var318 = tracked9.dy + tracked9.bdy < -0.1;
                            } else {
                                var318 = false;
                            }
                            var offset: Int;
                            offset = (var318 ? 120 : 80);
                            var trackedY100=this.tracked;                        if ((trackedY100.dy+trackedY100.bdy) < 0.0) {
                                this.vertical = Viewport.damp(this.vertical, -offset, targetDampRate, this.tmod);
                            }
                            var trackedY103=this.tracked;                        if ((trackedY103.dy+trackedY103.bdy) > 0.0) {
                                this.vertical = Viewport.damp(this.vertical, offset, targetDampRate, this.tmod);
                            }
                        } else {
                            var var337: Bool;
                            if (Std.is(this.tracked, en.hero.Richter)) {
                                var tracked10: Entity;
                                tracked10 = this.tracked;
                                var337 = tracked10.dy + tracked10.bdy > 0.5;
                            } else {
                                var337 = false;
                            }
                            if (var337) {
                                this.vertical = Viewport.damp(this.vertical, 100.0, targetDampRate, this.tmod);
                                speedMul *= 1.5;
                            } else {
                                if (!this.tracked.cd.fastCheck.exists(39845888) && this.tracked.dy >= 0.25 ){var ta=this.tracked; if(ta.dy+ta.bdy>0.0){
                                        this.vertical = Viewport.damp(this.vertical, 55.0, targetDampRate * 2.0, this.tmod);
                                    }}
                                var tracked11: Entity;
                                tracked11 = this.tracked;
                                var var50: Bool;
                                if (tracked11._level != null) {
                                    var var41: LevelMap;
                                    if (tracked11._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = tracked11._level.map;
                                    }
                                    if (var41 != null) {
                                        var var361: LevelMap;
                                        if (tracked11._level == null) {
                                            var361 = null;
                                        } else {
                                            var361 = tracked11._level.map;
                                        }
                                        var cx2: Int;
                                        cx2 = tracked11.cx;
                                        var var365: Int = tracked11.cy + 1;
                                        var var392: LevelMap;
                                        var var394: Int;
                                        var var395: Int;
                                        if(!(var361.hasColl(cx2,var365) && tracked11.yr>=(tracked11._level==null?null:tracked11._level.map).getGroundYr(tracked11.cx,tracked11.cy,tracked11.xr,tracked11.yr) && tracked11.dy==0.0)){
                                            if (!tracked11.ignoreSlopes && Math.abs(tracked11.dy) < 0.1) {
                                                if (tracked11._level == null) {
                                                    var392 = null;
                                                } else {
                                                    var392 = tracked11._level.map;
                                                }
                                                var394 = tracked11.cx;
                                                var395 = tracked11.cy;
                                                var50 = var394 >= 0 && var394 < var392.wid && var395 >= 0 && var395 < var392.hei && var392.collisions[var394 + var395 * var392.wid] & 512 != 0;
                                            } else {
                                                var50 = false;
                                            }
                                        }else var50=true;
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                                if (var50) {
                                    var verticalTarget: Float;
                                    verticalTarget = -5.0;
                                    var flag165_0:Null<Int>=null;var flag165_1:Null<Int>=null;                                var var56: Null<Int>;
                                    var56 = 1;var flag165_2:Null<Int>=null;var flag165_3:Null<Int>=null;
                                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                    infosFlagsProps = this.level.map.infos.flagsProps;
                                    var var419: Bool;
                                    if (flag165_0 != null) {
                                        var419 = infosFlagsProps.genFlags & 1 << cast(flag165_0, Int) != 0;
                                    } else {
                                        if (flag165_1 != null) {
                                            var419 = infosFlagsProps.lootFlags & 1 << cast(flag165_1, Int) != 0;
                                        } else {
                                            if (var56 != null) {
                                                var419 = infosFlagsProps.gameplayFlags & 1 << cast(var56, Int) != 0;
                                            } else {
                                                if (flag165_2 != null) {
                                                    var419 = infosFlagsProps.metaFlags & 1 << cast(flag165_2, Int) != 0;
                                                } else {
                                                    if(flag165_3!=null)var419=infosFlagsProps.visualFlags & 1 << cast(flag165_3, Int) != 0;else var419=true;
                                                }
                                            }
                                        }
                                    }
                                    if (var419) {
                                        verticalTarget += 30.0;
                                    }
                                    var flag190_0:Null<Int>=null;var flag190_1:Null<Int>=null;                                var var64: Null<Int>;
                                    var64 = 2;var flag190_2:Null<Int>=null;var flag190_3:Null<Int>=null;
                                    var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                    infosFlagsProps2 = this.level.map.infos.flagsProps;
                                    var var455: Bool;
                                    if (flag190_0 != null) {
                                        var455 = infosFlagsProps2.genFlags & 1 << cast(flag190_0, Int) != 0;
                                    } else {
                                        if (flag190_1 != null) {
                                            var455 = infosFlagsProps2.lootFlags & 1 << cast(flag190_1, Int) != 0;
                                        } else {
                                            if (var64 != null) {
                                                var455 = infosFlagsProps2.gameplayFlags & 1 << cast(var64, Int) != 0;
                                            } else {
                                                if (flag190_2 != null) {
                                                    var455 = infosFlagsProps2.metaFlags & 1 << cast(flag190_2, Int) != 0;
                                                } else {
                                                    if(flag190_3!=null)var455=infosFlagsProps2.visualFlags & 1 << cast(flag190_3, Int) != 0;else var455=true;
                                                }
                                            }
                                        }
                                    }
                                    if (var455) {
                                        verticalTarget -= 30.0;
                                    }
                                    if (this.tracked.cd.fastCheck.exists(941621248)) {
                                        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
                                            if (e.isSnapping(this.tracked)) {
                                                var q: Float;
                                                if (e.dy < 0.0) {
                                                    var var503: Float = e.dy * -1.0;
                                                    q = (var503 < 0.0 ? 0.0 : (var503 > 1.0 ? 1.0 : var503));
                                                    verticalTarget -= 80.0 * q;
                                                } else {
                                                    if (e.dy > 0.0) {
                                                        var eDy2: Float;
                                                        eDy2 = e.dy;
                                                        q = (eDy2 < 0.0 ? 0.0 : (eDy2 > 1.0 ? 1.0 : eDy2));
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
                        var var570: Float = e1Cx2 + e1.xr;
                        newPoi.x = newPoiX + (var570 * 24.0 + (cast e1 : en.mob.Boss).offsetCamX);
                        var newPoiY: Float;
                        newPoiY = newPoi.y;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var var584: Float = (e1Cy2 + e1.yr) * 24.0;
                        var var587: Float = var584 - e1.hei * 0.5;
                        var var588: en.mob.Boss;
                        var588 = (cast e1 : en.mob.Boss);
                        newPoi.y = newPoiY + (var587 + var588.offsetCamY);
                        nPois++;
                    } else {
                        if (Std.is(e1, en.mob.boss.Queen) && (cast e1 : en.mob.boss.Queen).isReady()) {
                            var tracked13: Entity;
                            tracked13 = this.tracked;
                            var var597: Float;
                            if (e1 == null) {
                                var597 = 99999.0;
                            } else {
                                var var599: Float;
                                if (e1 == null) {
                                    var599 = 99999.0;
                                } else {
                                    var halfCell=0.020833333333333332;
                                    var cx4: Float;
                                    cx4 = tracked13.cx;
                                    var var603: Float = cx4 + tracked13.xr;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var var607: Float = var603 - (e1Cx4 + e1.xr);
                                    var cy3: Float;
                                    cy3 = tracked13.cy;
                                    var var611: Float = cy3 + tracked13.yr;
                                    var var613: Float = var611 - halfCell * tracked13.hei;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var var617: Float = e1Cy4 + e1.yr;
                                    var var619: Float = var617 - halfCell * e1.hei;
                                    var deltaY=var613 - var619;var599=var607*var607+deltaY*deltaY;
                                }
                                var597 = Math.sqrt(var599);
                            }
                            var var628: Float = (var597 - 25.0) / -15.0;
                            var distRatio: Float;
                            distRatio = (var628 < 0.0 ? 0.0 : (var628 > 1.0 ? 1.0 : var628));
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var var636: Float = (e1Cx6 + e1.xr) * 24.0;
                            var var637: en.mob.Boss;
                            var637 = (cast e1 : en.mob.Boss);
                            x = var636 + var637.offsetCamX;
                            var e1Cy6: Float;
                            e1Cy6 = e1.cy;
                            var var645: Float = (e1Cy6 + e1.yr) * 24.0;
                            var var649: Float = var645 - e1.hei * 0.5;
                            var var650: en.mob.Boss;
                            var650 = (cast e1 : en.mob.Boss);
                            y = var649 + var650.offsetCamY;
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
                                var var678: Float = e1Cy8 + e1.yr;
                                newPoi.y = newPoiY3 + (var678 * 24.0 - e1.hei * 0.5);
                                nPois++;
                            } else {
                                var gameHero: en.Hero;
                                gameHero = game.hero;
                                var var87: Room;
                                if (gameHero._level == null) {
                                    var87 = null;
                                } else {
                                    var var688: LevelMap;
                                    if (gameHero._level == null) {
                                        var688 = null;
                                    } else {
                                        var688 = gameHero._level.map;
                                    }
                                    var87 = var688.getRoomAt(gameHero.cx, gameHero.cy);
                                }
                                var var701: Bool;
                                if (var87 != null && Std.is(e1, en.mob.AmazonBase)) {
                                    var gameHero2: en.Hero;
                                    gameHero2 = game.hero;
                                    var var694: Room;
                                    if (gameHero2._level == null) {
                                        var694 = null;
                                    } else {
                                        var var696: LevelMap;
                                        if (gameHero2._level == null) {
                                            var696 = null;
                                        } else {
                                            var696 = gameHero2._level.map;
                                        }
                                        var694 = var696.getRoomAt(gameHero2.cx, gameHero2.cy);
                                    }
                                    var701 = var694.rType == "Boss";
                                } else {
                                    var701 = false;
                                }
                                if (var701) {
                                    var gameHero5: en.Hero;
                                    gameHero5 = game.hero;
                                    var var704: Room;
                                    if (gameHero5._level == null) {
                                        var704 = null;
                                    } else {
                                        var var706: LevelMap;
                                        if (gameHero5._level == null) {
                                            var706 = null;
                                        } else {
                                            var706 = gameHero5._level.map;
                                        }
                                        var704 = var706.getRoomAt(gameHero5.cx, gameHero5.cy);
                                    }
                                    var m: tool.CRect;
                                    m = var704.getMarkerRect("CustomEntity", "dashMode");
                                    var heroCx: Int;
                                    heroCx = game.hero.cx;
                                    var heroCy: Int;
                                    heroCy = game.hero.cy;
                                    if (heroCx >= m.cx && m.cx + m.wid - 1 >= heroCx && heroCy >= m.cy && m.cy + m.hei - 1 >= heroCy) {
                                        var newPoiX4: Float;
                                        newPoiX4 = newPoi.x;
                                        var mCx2: Float;
                                        mCx2 = m.cx;
                                        newPoi.x = newPoiX4 + (mCx2 + m.wid / 2.0) * 24.0;
                                        var newPoiY4: Float;
                                        newPoiY4 = newPoi.y;
                                        var mCy2: Float;
                                        mCy2 = m.cy;
                                        newPoi.y = newPoiY4 + (mCy2 + m.hei / 2.0) * 24.0;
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
                                        var var764: Float = (cy5 + gameHero4.yr) * 24.0;
                                        newPoi.y = newPoiY5 + (var764 - gameHero4.hei * 0.5 - 150.0);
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
                                        var var783: en.mob.boss.DookuBeast;
                                        var783 = (cast e1 : en.mob.boss.DookuBeast);
                                        newPoi.y = newPoiY6 + var783.cameraYFocusMagmaBall;
                                        nPois++;
                                    }
                                }
                            }
                        }
                    }
                    var tracked14: Entity;
                    tracked14 = this.tracked;
                    var var789: Int;
                    if (tracked14._level == null) {
                        var789 = -1;
                    } else {
                        var var791: LevelMap;
                        if (tracked14._level == null) {
                            var791 = null;
                        } else {
                            var791 = tracked14._level.map;
                        }
                        var cx9: Int;
                        cx9 = tracked14.cx;
                        var cy6: Int;
                        cy6 = tracked14.cy;
                        var var803: Int;
                        if (cx9 >= 0 && cx9 < var791.wid && cy6 >= 0 && cy6 < var791.hei) {
                            var803 = var791.cellToRoom[cx9 + cy6 * var791.wid];
                        } else {
                            var803 = -1;
                        }
                        var789 = var803;
                    }
                    var var809: Int;
                    if (e1._level == null) {
                        var809 = -1;
                    } else {
                        var var811: LevelMap;
                        if (e1._level == null) {
                            var811 = null;
                        } else {
                            var811 = e1._level.map;
                        }
                        var e1Cx9: Int;
                        e1Cx9 = e1.cx;
                        var e1Cy9: Int;
                        e1Cy9 = e1.cy;
                        var var823: Int;
                        if (e1Cx9 >= 0 && e1Cx9 < var811.wid && e1Cy9 >= 0 && e1Cy9 < var811.hei) {
                            var823 = var811.cellToRoom[e1Cx9 + e1Cy9 * var811.wid];
                        } else {
                            var823 = -1;
                        }
                        var809 = var823;
                    }
                    if (var789 != var809) {
                        continue;
                    }
                    var is3: Bool;
                    is3 = Std.is(this.tracked, en.Hero);
                    var var866: Bool;
                    if (is3 && Std.is(e1, en.mob.boss.GardenerBoss)) {
                        var tracked16: Entity;
                        tracked16 = this.tracked;
                        var var833: Float;
                        if (e1 == null) {
                            var833 = 99999.0;
                        } else {
                            var var835: Float;
                            if (e1 == null) {
                                var835 = 99999.0;
                            } else {
                                var halfCell=0.020833333333333332;
                                var cx11: Float;
                                cx11 = tracked16.cx;
                                var var840: Float = cx11 + tracked16.xr;
                                var e1Cx11: Float;
                                e1Cx11 = e1.cx;
                                var var845: Float = var840 - (e1Cx11 + e1.xr);
                                var cy8: Float;
                                cy8 = tracked16.cy;
                                var var849: Float = cy8 + tracked16.yr;
                                var var852: Float = var849 - halfCell * tracked16.hei;
                                var e1Cy11: Float;
                                e1Cy11 = e1.cy;
                                var var856: Float = e1Cy11 + e1.yr;
                                var var859: Float = var856 - halfCell * e1.hei;
                                var deltaY=var852 - var859;var835=var845*var845+deltaY*deltaY;
                            }
                            var833 = Math.sqrt(var835);
                        }
                        var866 = var833 <= 20.0;
                    } else {
                        var866 = false;
                    }
                    var var907: Bool;
                    if (var866) {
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
                            var907 = tracked17.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked17.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                                    var907 = false;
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
                                    var907 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? tracked17.isPositionEmptyWithoutOneWay : tracked17.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var907 = false;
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
                                    var907 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        var907 = false;
                    }
                    if (var907) {
                        var newPoiX7: Float;
                        newPoiX7 = newPoi.x;
                        var e1Cx17: Float;
                        e1Cx17 = e1.cx;
                        var var1480: Float = e1Cx17 + e1.xr;
                        newPoi.x = newPoiX7 + (var1480 * 24.0 + (cast e1 : en.mob.Boss).offsetCamX);
                        var newPoiY7: Float;
                        newPoiY7 = newPoi.y;
                        var e1Cy17: Float;
                        e1Cy17 = e1.cy;
                        var var1494: Float = (e1Cy17 + e1.yr) * 24.0;
                        var var1498: Float = var1494 - e1.hei * 0.5;
                        var var1499: en.mob.Boss;
                        var1499 = (cast e1 : en.mob.Boss);
                        var var1502: Float = var1498 + var1499.offsetCamY;
                        newPoi.y = newPoiY7 + (var1502 + 150.0 + (cast e1 : en.mob.boss.GardenerBoss).extraOffsetY);
                        nPois++;
                    } else {
                        var is5: Bool;
                        is5 = Std.is(e1, en.inter.TreasureChest);
                        var var1546: Bool;
                        if (is5 && !(cast e1 : en.inter.TreasureChest).isOpen) {
                            var tracked18: Entity;
                            tracked18 = this.tracked;
                            var var1513: Float;
                            if (e1 == null) {
                                var1513 = 99999.0;
                            } else {
                                var var1515: Float;
                                if (e1 == null) {
                                    var1515 = 99999.0;
                                } else {
                                    var halfCell=0.020833333333333332;
                                    var cx15: Float;
                                    cx15 = tracked18.cx;
                                    var var1520: Float = cx15 + tracked18.xr;
                                    var e1Cx19: Float;
                                    e1Cx19 = e1.cx;
                                    var var1525: Float = var1520 - (e1Cx19 + e1.xr);
                                    var cy12: Float;
                                    cy12 = tracked18.cy;
                                    var var1529: Float = cy12 + tracked18.yr;
                                    var var1532: Float = var1529 - halfCell * tracked18.hei;
                                    var e1Cy19: Float;
                                    e1Cy19 = e1.cy;
                                    var var1536: Float = e1Cy19 + e1.yr;
                                    var var1539: Float = var1536 - halfCell * e1.hei;
                                    var deltaY=var1532 - var1539;var1515=var1525*var1525+deltaY*deltaY;
                                }
                                var1513 = Math.sqrt(var1515);
                            }
                            var1546 = var1513 <= 10.0;
                        } else {
                            var1546 = false;
                        }
                        var var1592: Bool;
                        if (var1546) {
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
                                var1592 = tracked19.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked19.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                                        var1592 = false;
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
                                        var1592 = tr1_var361;
                                    }
                                } else {
                                    var tr1_var598: Int = tr1_var95;
                                    var tr1_var599: Int = tr1_var106;
                                    var tr1_var600: Int = tr1_var115;
                                    var tr1_var601: Int = tr1_var126;
                                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? tracked19.isPositionEmptyWithoutOneWay : tracked19.isPositionEmpty);
                                    if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                        var1592 = false;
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
                                        var1592 = tr1_var626;
                                    }
                                }
                            }
                        } else {
                            var1592 = false;
                        }
                        if (var1592) {
                            var newPoiX8: Float;
                            newPoiX8 = newPoi.x;
                            var e1Cx25: Float;
                            e1Cx25 = e1.cx;
                            newPoi.x = newPoiX8 + (e1Cx25 + e1.xr) * 24.0;
                            var newPoiY8: Float;
                            newPoiY8 = newPoi.y;
                            var e1Cy25: Float;
                            e1Cy25 = e1.cy;
                            var var2204: Float = (e1Cy25 + e1.yr) * 24.0;
                            newPoi.y = newPoiY8 + (var2204 - e1.hei * 0.5 - 100.0);
                            nPois++;
                        } else {
                            var is7: Bool;
                            is7 = Std.is(e1, en.inter.CursedChest);
                            var var2249: Bool;
                            if (is7 && !(cast e1 : en.inter.CursedChest).isOpen) {
                                var tracked20: Entity;
                                tracked20 = this.tracked;
                                var var2216: Float;
                                if (e1 == null) {
                                    var2216 = 99999.0;
                                } else {
                                    var var2218: Float;
                                    if (e1 == null) {
                                        var2218 = 99999.0;
                                    } else {
                                        var halfCell=0.020833333333333332;
                                        var cx19: Float;
                                        cx19 = tracked20.cx;
                                        var var2223: Float = cx19 + tracked20.xr;
                                        var e1Cx27: Float;
                                        e1Cx27 = e1.cx;
                                        var var2228: Float = var2223 - (e1Cx27 + e1.xr);
                                        var cy16: Float;
                                        cy16 = tracked20.cy;
                                        var var2232: Float = cy16 + tracked20.yr;
                                        var var2235: Float = var2232 - halfCell * tracked20.hei;
                                        var e1Cy27: Float;
                                        e1Cy27 = e1.cy;
                                        var var2239: Float = e1Cy27 + e1.yr;
                                        var var2242: Float = var2239 - halfCell * e1.hei;
                                        var deltaY=var2235 - var2242;var2218=var2228*var2228+deltaY*deltaY;
                                    }
                                    var2216 = Math.sqrt(var2218);
                                }
                                var2249 = var2216 <= 10.0;
                            } else {
                                var2249 = false;
                            }
                            var var2295: Bool;
                            if (var2249) {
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
                                    var2295 = tracked21.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked21.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                                            var2295 = false;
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
                                            var2295 = tr2_var361;
                                        }
                                    } else {
                                        var tr2_var598: Int = tr2_var95;
                                        var tr2_var599: Int = tr2_var106;
                                        var tr2_var600: Int = tr2_var115;
                                        var tr2_var601: Int = tr2_var126;
                                        var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? tracked21.isPositionEmptyWithoutOneWay : tracked21.isPositionEmpty);
                                        if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                                            var2295 = false;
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
                                            var2295 = tr2_var626;
                                        }
                                    }
                                }
                            } else {
                                var2295 = false;
                            }
                            if (var2295) {
                                var newPoiX9: Float;
                                newPoiX9 = newPoi.x;
                                var e1Cx33: Float;
                                e1Cx33 = e1.cx;
                                newPoi.x = newPoiX9 + (e1Cx33 + e1.xr) * 24.0;
                                var newPoiY9: Float;
                                newPoiY9 = newPoi.y;
                                var e1Cy33: Float;
                                e1Cy33 = e1.cy;
                                var var2907: Float = (e1Cy33 + e1.yr) * 24.0;
                                newPoi.y = newPoiY9 + (var2907 - e1.hei * 0.5 - 100.0);
                                nPois++;
                            } else {
                                var is9: Bool;
                                is9 = Std.is(e1, en.inter.ShopBooth);
                                var var2951: Bool;
                                if (is9) {
                                    var tracked22: Entity;
                                    tracked22 = this.tracked;
                                    var var2918: Float;
                                    if (e1 == null) {
                                        var2918 = 99999.0;
                                    } else {
                                        var var2920: Float;
                                        if (e1 == null) {
                                            var2920 = 99999.0;
                                        } else {
                                            var halfCell=0.020833333333333332;
                                            var cx23: Float;
                                            cx23 = tracked22.cx;
                                            var var2925: Float = cx23 + tracked22.xr;
                                            var e1Cx35: Float;
                                            e1Cx35 = e1.cx;
                                            var var2930: Float = var2925 - (e1Cx35 + e1.xr);
                                            var cy20: Float;
                                            cy20 = tracked22.cy;
                                            var var2934: Float = cy20 + tracked22.yr;
                                            var var2937: Float = var2934 - halfCell * tracked22.hei;
                                            var e1Cy35: Float;
                                            e1Cy35 = e1.cy;
                                            var var2941: Float = e1Cy35 + e1.yr;
                                            var var2944: Float = var2941 - halfCell * e1.hei;
                                            var deltaY=var2937 - var2944;var2920=var2930*var2930+deltaY*deltaY;
                                        }
                                        var2918 = Math.sqrt(var2920);
                                    }
                                    var2951 = var2918 <= 10.0;
                                } else {
                                    var2951 = false;
                                }
                                var var2997: Bool;
                                if (var2951) {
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
                                        var2997 = tracked23.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked23.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                                                var2997 = false;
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
                                                var2997 = tr3_var361;
                                            }
                                        } else {
                                            var tr3_var598: Int = tr3_var95;
                                            var tr3_var599: Int = tr3_var106;
                                            var tr3_var600: Int = tr3_var115;
                                            var tr3_var601: Int = tr3_var126;
                                            var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? tracked23.isPositionEmptyWithoutOneWay : tracked23.isPositionEmpty);
                                            if (!(tr3_var61(tr3_var95, tr3_var106) && tr3_var61(tr3_var115, tr3_var126))) {
                                                var2997 = false;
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
                                                var2997 = tr3_var626;
                                            }
                                        }
                                    }
                                } else {
                                    var2997 = false;
                                }
                                if (var2997) {
                                    var newPoiX10: Float;
                                    newPoiX10 = newPoi.x;
                                    var e1Cx41: Float;
                                    e1Cx41 = e1.cx;
                                    newPoi.x = newPoiX10 + (e1Cx41 + e1.xr) * 24.0;
                                    var newPoiY10: Float;
                                    newPoiY10 = newPoi.y;
                                    var e1Cy41: Float;
                                    e1Cy41 = e1.cy;
                                    var var3609: Float = (e1Cy41 + e1.yr) * 24.0;
                                    newPoi.y = newPoiY10 + (var3609 - e1.hei * 0.5 - 125.0);
                                    nPois++;
                                } else {
                                    var is11: Bool;
                                    is11 = Std.is(this.tracked, en.Hero);
                                    var var3656: Bool;
                                    if (is11 && Std.is(e1, en.inter.npc.Collector)) {
                                        var tracked25: Entity;
                                        tracked25 = this.tracked;
                                        var var3623: Float;
                                        if (e1 == null) {
                                            var3623 = 99999.0;
                                        } else {
                                            var var3625: Float;
                                            if (e1 == null) {
                                                var3625 = 99999.0;
                                            } else {
                                                var halfCell=0.020833333333333332;
                                                var cx27: Float;
                                                cx27 = tracked25.cx;
                                                var var3630: Float = cx27 + tracked25.xr;
                                                var e1Cx43: Float;
                                                e1Cx43 = e1.cx;
                                                var var3635: Float = var3630 - (e1Cx43 + e1.xr);
                                                var cy24: Float;
                                                cy24 = tracked25.cy;
                                                var var3639: Float = cy24 + tracked25.yr;
                                                var var3642: Float = var3639 - halfCell * tracked25.hei;
                                                var e1Cy43: Float;
                                                e1Cy43 = e1.cy;
                                                var var3646: Float = e1Cy43 + e1.yr;
                                                var var3649: Float = var3646 - halfCell * e1.hei;
                                                var deltaY=var3642 - var3649;var3625=var3635*var3635+deltaY*deltaY;
                                            }
                                            var3623 = Math.sqrt(var3625);
                                        }
                                        var3656 = var3623 <= 10.0;
                                    } else {
                                        var3656 = false;
                                    }
                                    if (var3656) {
                                        var newPoiX11: Float;
                                        newPoiX11 = newPoi.x;
                                        var e1Cx45: Float;
                                        e1Cx45 = e1.cx;
                                        newPoi.x = newPoiX11 + (e1Cx45 + e1.xr) * 24.0;
                                        var newPoiY11: Float;
                                        newPoiY11 = newPoi.y;
                                        var e1Cy45: Float;
                                        e1Cy45 = e1.cy;
                                        var var3671: Float = (e1Cy45 + e1.yr) * 24.0;
                                        newPoi.y = newPoiY11 + (var3671 - e1.hei * 0.5 - 100.0);
                                        nPois++;
                                    } else {
                                        var is12: Bool;
                                        is12 = Std.is(e1, en.inter.npc.Blacksmith);
                                        var var3715: Bool;
                                        if (is12) {
                                            var tracked26: Entity;
                                            tracked26 = this.tracked;
                                            var var3682: Float;
                                            if (e1 == null) {
                                                var3682 = 99999.0;
                                            } else {
                                                var var3684: Float;
                                                if (e1 == null) {
                                                    var3684 = 99999.0;
                                                } else {
                                                    var halfCell=0.020833333333333332;
                                                    var cx29: Float;
                                                    cx29 = tracked26.cx;
                                                    var var3689: Float = cx29 + tracked26.xr;
                                                    var e1Cx47: Float;
                                                    e1Cx47 = e1.cx;
                                                    var var3694: Float = var3689 - (e1Cx47 + e1.xr);
                                                    var cy26: Float;
                                                    cy26 = tracked26.cy;
                                                    var var3698: Float = cy26 + tracked26.yr;
                                                    var var3701: Float = var3698 - halfCell * tracked26.hei;
                                                    var e1Cy47: Float;
                                                    e1Cy47 = e1.cy;
                                                    var var3705: Float = e1Cy47 + e1.yr;
                                                    var var3708: Float = var3705 - halfCell * e1.hei;
                                                    var deltaY=var3701 - var3708;var3684=var3694*var3694+deltaY*deltaY;
                                                }
                                                var3682 = Math.sqrt(var3684);
                                            }
                                            var3715 = var3682 <= 10.0;
                                        } else {
                                            var3715 = false;
                                        }
                                        if (var3715) {
                                            var newPoiX12: Float;
                                            newPoiX12 = newPoi.x;
                                            var e1Cx49: Float;
                                            e1Cx49 = e1.cx;
                                            newPoi.x = newPoiX12 + (e1Cx49 + e1.xr) * 24.0;
                                            var newPoiY12: Float;
                                            newPoiY12 = newPoi.y;
                                            var e1Cy49: Float;
                                            e1Cy49 = e1.cy;
                                            var var3730: Float = (e1Cy49 + e1.yr) * 24.0;
                                            newPoi.y = newPoiY12 + (var3730 - e1.hei * 0.5 - 125.0);
                                            nPois++;
                                        } else {
                                            var is13: Bool;
                                            is13 = Std.is(e1, en.FocusEntity);
                                            var var3747: Bool;
                                            if (is13) {
                                                var trackedCx: Int;
                                                trackedCx = this.tracked.cx;
                                                var var3743: Float = trackedCx - (e1.cx : Int);
                                                var3747 = (var3743 < 0.0 ? -var3743 : var3743) <= 10.0;
                                            } else {
                                                var3747 = false;
                                            }
                                            if (var3747) {
                                                var focusEntity: en.FocusEntity;
                                                focusEntity = (cast e1 : en.FocusEntity);
                                                var var3795: Bool;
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
                                                            var3795 = tracked28.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tracked28.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                                                                    var3795 = false;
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
                                                                    var3795 = tr4_var361;
                                                                }
                                                            } else {
                                                                var tr4_var598: Int = tr4_var95;
                                                                var tr4_var599: Int = tr4_var106;
                                                                var tr4_var600: Int = tr4_var115;
                                                                var tr4_var601: Int = tr4_var126;
                                                                var tr4_var61: ((Int, Int) -> Bool) = (tr4_rtFlag0 ? tracked28.isPositionEmptyWithoutOneWay : tracked28.isPositionEmpty);
                                                                if (!(tr4_var61(tr4_var95, tr4_var106) && tr4_var61(tr4_var115, tr4_var126))) {
                                                                    var3795 = false;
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
                                                                    var3795 = tr4_var626;
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        var3795 = true;
                                                    }
                                                } else {
                                                    var3795 = false;
                                                }
                                                if (var3795) {
                                                    var newPoiX13: Float;
                                                    newPoiX13 = newPoi.x;
                                                    var e1Cx56: Float;
                                                    e1Cx56 = e1.cx;
                                                    newPoi.x = newPoiX13 + (e1Cx56 + e1.xr) * 24.0;
                                                    var newPoiY13: Float;
                                                    newPoiY13 = newPoi.y;
                                                    var e1Cy55: Float;
                                                    e1Cy55 = e1.cy;
                                                    var var4404: Float = e1Cy55 + e1.yr;
                                                    newPoi.y = newPoiY13 + (var4404 * 24.0 - e1.hei * 0.5);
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
                var targetEntity:Entity=null;            var var4495: Float;
                if (targetEntity != null) {
                    var x2: Float;
                    x2 = combat3.x;
                    var y2: Float;
                    y2 = combat3.y;
                    var var4478: Float = (targetEntity.cx + targetEntity.xr) * 24.0;
                    var var4488: Float = (targetEntity.cy + targetEntity.yr) * 24.0 - targetEntity.hei * 0.5;
                    var4495 = (var4478 - x2) * (var4478 - x2) + (var4488 - y2) * (var4488 - y2);
                } else {
                    var x3: Float;
                    x3 = combat3.x;
                    var y3: Float;
                    y3 = combat3.y;
                    var tx3: Float;
                    tx3 = this.tx;
                    var ty3: Float;
                    ty3 = this.ty;
                    var4495 = (x3 - tx3) * (x3 - tx3) + (y3 - ty3) * (y3 - ty3);
                }
                if (var4495 >= maxDist * maxDist) {
                    var a: Float;
                    a = Math.atan2(this.combat.y - this.ty, this.combat.x - this.tx);
                    var combatX2: Float;
                    combatX2 = this.combat.x;
                    var var4522: Float = this.tx + Math.cos(a) * maxDist;
                    this.combat.x = Viewport.damp(combatX2, var4522, poiDampRate, this.tmod);
                    var combatY: Float;
                    combatY = this.combat.y;
                    var var4532: Float = this.ty + Math.sin(a) * maxDist;
                    this.combat.y = Viewport.damp(combatY, var4532, poiDampRate, this.tmod);
                }
            } else {
                var combat4: tool.FPoint;
                combat4 = this.combat;
                combat4.x = Viewport.damp(this.combat.x, this.tx, poiDampRate, this.tmod);
                var combat5: tool.FPoint;
                combat5 = this.combat;
                combat5.y = Viewport.damp(this.combat.y, this.ty, poiDampRate, this.tmod);
            }
            var var4553: Float = 0.4 * Main.ME.options.cameraCombatInfluence;
            var txInfluence: Float = 1.0 - var4553;
            this.tx = this.tx * txInfluence + this.combat.x * var4553;
            this.ty = this.ty * txInfluence + this.combat.y * var4553;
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
            var var4613: Float = cxmin + this.wid * 0.5 - this.padding;
            var var4622: Float = cxmax - this.wid * 0.5 + this.padding;
            var var4623: Float;
            if (tx4 < var4613) {
                var4623 = var4613;
            } else {
                if (var4622 < tx4) {
                    var4623 = var4622;
                } else {
                    var4623 = tx4;
                }
            }
            this.tx = var4623;
        }
        if (chei < this.hei) {
            this.ty = cymin + chei * 0.5;
        } else {
            var ty4: Float = this.ty;
            var var4639: Float = cymin + this.hei * 0.5 - this.padding;
            var var4648: Float = cymax - this.hei * 0.5 + this.padding;
            var var4649: Float;
            if (ty4 < var4639) {
                var4649 = var4639;
            } else {
                if (var4648 < ty4) {
                    var4649 = var4648;
                } else {
                    var4649 = ty4;
                }
            }
            this.ty = var4649;
        }
        var var4667: Bool;
        if (this.level.boss != null && this.tracked != null && this.level.boss.combatStarted() && this.level.boss.battleZone != null) {
            var levelBoss: en.mob.Boss = this.level.boss;
            var var4661: Room;
            if (levelBoss._level == null) {
                var4661 = null;
            } else {
                var var4663: LevelMap;
                if (levelBoss._level == null) {
                    var4663 = null;
                } else {
                    var4663 = levelBoss._level.map;
                }
                var4661 = var4663.getRoomAt(levelBoss.cx, levelBoss.cy);
            }
            var4667 = var4661 != null;
        } else {
            var4667 = false;
        }
        if (var4667 && !this.level.game.hasCinematic()) {
            var levelBoss2: en.mob.Boss = this.level.boss;
            var tx5: Float = this.tx;
            var var4674: Room;
            if (levelBoss2._level == null) {
                var4674 = null;
            } else {
                var var4676: LevelMap;
                if (levelBoss2._level == null) {
                    var4676 = null;
                } else {
                    var4676 = levelBoss2._level.map;
                }
                var4674 = var4676.getRoomAt(levelBoss2.cx, levelBoss2.cy);
            }
            if (tx5 < (var4674.x + this.level.boss.battleZone.cx) * 24 + this.wid * 0.5 - 100.0) {
                var levelBoss3: en.mob.Boss;
                levelBoss3 = this.level.boss;
                var var4698: Room;
                if (levelBoss3._level == null) {
                    var4698 = null;
                } else {
                    var var4700: LevelMap;
                    if (levelBoss3._level == null) {
                        var4700 = null;
                    } else {
                        var4700 = levelBoss3._level.map;
                    }
                    var4698 = var4700.getRoomAt(levelBoss3.cx, levelBoss3.cy);
                }
                this.tx = (var4698.x + this.level.boss.battleZone.cx) * 24 + this.wid * 0.5 - 100.0;
            } else {
                var levelBoss4: en.mob.Boss;
                levelBoss4 = this.level.boss;
                var tx6: Float;
                tx6 = this.tx;
                var var4723: Room;
                if (levelBoss4._level == null) {
                    var4723 = null;
                } else {
                    var var4725: LevelMap;
                    if (levelBoss4._level == null) {
                        var4725 = null;
                    } else {
                        var4725 = levelBoss4._level.map;
                    }
                    var4723 = var4725.getRoomAt(levelBoss4.cx, levelBoss4.cy);
                }
                if ((var4723.x + this.level.boss.battleZone.cx + this.level.boss.battleZone.width) * 24 - this.wid * 0.5 + 100.0 < tx6) {
                    var levelBoss5: en.mob.Boss;
                    levelBoss5 = this.level.boss;
                    var var4753: Room;
                    if (levelBoss5._level == null) {
                        var4753 = null;
                    } else {
                        var var4755: LevelMap;
                        if (levelBoss5._level == null) {
                            var4755 = null;
                        } else {
                            var4755 = levelBoss5._level.map;
                        }
                        var4753 = var4755.getRoomAt(levelBoss5.cx, levelBoss5.cy);
                    }
                    this.tx = (var4753.x + this.level.boss.battleZone.cx + this.level.boss.battleZone.width) * 24 - this.wid * 0.5 + 100.0;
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
        var var35: Float = cxmin + this.wid * 0.5;
        var var40: Float = cxmax - this.wid * 0.5;
        var var41: Float;
        if (x2 < var35) {
            var41 = var35;
        } else {
            if (var40 < x2) {
                var41 = var40;
            } else {
                var41 = x2;
            }
        }
        this.x = var41;
        var y2: Float = this.y;
        var var46: Float = cymin + this.hei * 0.5;
        var var51: Float = cymax - this.hei * 0.5;
        var var52: Float;
        if (y2 < var46) {
            var52 = var46;
        } else {
            if (var51 < y2) {
                var52 = var51;
            } else {
                var52 = y2;
            }
        }
        this.y = var52;
        this.realX = this.x + this.getOffsetX() / (Main.ME.pixelScale * this.zoom);
        this.realY = this.y + this.getOffsetY() / (Main.ME.pixelScale * this.zoom);
        var realX2: Float = this.realX;
        var var73: Float = cxmin + this.wid * 0.5;
        var var78: Float = cxmax - this.wid * 0.5;
        var var79: Float;
        if (realX2 < var73) {
            var79 = var73;
        } else {
            if (var78 < realX2) {
                var79 = var78;
            } else {
                var79 = realX2;
            }
        }
        this.realX = var79;
        var realY2: Float = this.realY;
        var var84: Float = cymin + this.hei * 0.5;
        var var89: Float = cymax - this.hei * 0.5;
        var var90: Float;
        if (realY2 < var84) {
            var90 = var84;
        } else {
            if (var89 < realY2) {
                var90 = var89;
            } else {
                var90 = realY2;
            }
        }
        this.realY = var90;
    }

    public function getCLID(): Int {
        return Viewport.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var x2: Float = this.x;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), x2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, x2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var y2: Float = this.y;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), y2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, y2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var realX2: Float = this.realX;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), realX2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, realX2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var realY2: Float = this.realY;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), realY2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, realY2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var oldRealX2: Float = this.oldRealX;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), oldRealX2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, oldRealX2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var oldRealY2: Float = this.oldRealY;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), oldRealY2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, oldRealY2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var wid2: Int = this.wid;
        if (wid2 >= 0 && wid2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out8.b);
            var pos2: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos2 + 1;
            b2[pos2] = wid2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out9.b);
            var pos3: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos3 + 1;
            b3[pos3] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), wid2);
            @:privateAccess out10.pos += 4;
        }
        var hei2: Int = this.hei;
        if (hei2 >= 0 && hei2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out11.b);
            var pos4: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos4 + 1;
            b4[pos4] = hei2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out12.b);
            var pos5: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos5 + 1;
            b5[pos5] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), hei2);
            @:privateAccess out13.pos += 4;
        }
        var tx2: Float = this.tx;
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
            (@:privateAccess out14.__expand(0));
        }
        if ((@:privateAccess out14.pos) & 3 == 0) {
            (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), tx2);
        } else {
            var bytesAlignBuffer7: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer7.setF32(0, tx2);
            ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out14.pos += 4;
        var ty2: Float = this.ty;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), ty2);
        } else {
            var bytesAlignBuffer8: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer8.setF32(0, ty2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var dx2: Float = this.dx;
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
            (@:privateAccess out16.__expand(0));
        }
        if ((@:privateAccess out16.pos) & 3 == 0) {
            (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), dx2);
        } else {
            var bytesAlignBuffer9: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer9.setF32(0, dx2);
            ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out16.pos += 4;
        var dy2: Float = this.dy;
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
            (@:privateAccess out17.__expand(0));
        }
        if ((@:privateAccess out17.pos) & 3 == 0) {
            (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), dy2);
        } else {
            var bytesAlignBuffer10: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer10.setF32(0, dy2);
            ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out17.pos += 4;
        __ctx.addKnownRef(this.tracked);
        var minZoom2: Float = this.minZoom;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), minZoom2);
        } else {
            var bytesAlignBuffer11: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer11.setF32(0, minZoom2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        __ctx.addKnownRef(this.level);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("x");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("y");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("realX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("realY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("oldRealX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("oldRealY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("wid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tracked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("minZoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("level");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.isFinal = hxbit.Serializer.isClassFinal(Viewport.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.horizontal = 0.0;
        this.vertical = 0.0;
        this.bAng = 0.0;
        this.bDist = 0.0;
        this.customSlowSpeed = -1.0;
        this.minZoom = 1.0;
        this.set_zoom(1.0);
        this.newVpRect = { xMin: 0, yMin: 0, xMax: 99999, yMax: 99999 };
        this.shakeX = 0.0;
        this.shakeY = 0.0;
        this.padding = 72;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.x = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.y = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.realX = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.realY = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.oldRealX = float5;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.oldRealY = float6;
        var input2: haxe.io.Bytes = __ctx.input;
        var var57: Int = input2.get(__ctx.inPos++);
        if (var57 == 128) {
            var57 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wid = var57;
        var input3: haxe.io.Bytes = __ctx.input;
        var var68: Int = input3.get(__ctx.inPos++);
        if (var68 == 128) {
            var68 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hei = var68;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tx = float7;
        var float8: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float8;
        var float9: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dx = float9;
        var float10: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dy = float10;
        this.tracked = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float11: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.minZoom = float11;
        this.level = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
    }
}
