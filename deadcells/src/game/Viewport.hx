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
        var var11: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var11;
        this.__uid = var8 | var11;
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
            var var29: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var29 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var29 = hxd.Window.getInstance().get_width();
            }
            var bmpFocus2: HSprite = this.bmpFocus;
            var var18: h2d.col.IPoint;
            if (!bmpFocus2.destroyed && bmpFocus2.lib != null && bmpFocus2.groupName != null && bmpFocus2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = bmpFocus2.frameData;
                bmpFocus2.rawTile.setPosition(frameData2.x, frameData2.y);
                bmpFocus2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var18 = new h2d.col.IPoint();
                if (!bmpFocus2.pivot.isUndefined && !bmpFocus2.pivot.usingFactor) {
                    var18.x = -Std.int(bmpFocus2.pivot.coordX + realX2);
                    var18.y = -Std.int(bmpFocus2.pivot.coordY + realY2);
                } else {
                    if (!bmpFocus2.pivot.isUndefined && bmpFocus2.pivot.usingFactor) {
                        var18.x = -Std.int(realWid2 * bmpFocus2.pivot.centerFactorX + realX2);
                        var18.y = -Std.int(realHei2 * bmpFocus2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = bmpFocus2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = bmpFocus2.rawTile.height;
                var18 = new h2d.col.IPoint();
                if (!bmpFocus2.pivot.isUndefined && !bmpFocus2.pivot.usingFactor) {
                    var18.x = -Std.int(bmpFocus2.pivot.coordX);
                    var18.y = -Std.int(bmpFocus2.pivot.coordY);
                } else {
                    if (!bmpFocus2.pivot.isUndefined && bmpFocus2.pivot.usingFactor) {
                        var18.x = -Std.int(rawTileWidth * bmpFocus2.pivot.centerFactorX);
                        var18.y = -Std.int(rawTileHeight * bmpFocus2.pivot.centerFactorY);
                    }
                }
            }
            bmpFocus2.rawTile.dx = var18.x;
            bmpFocus2.rawTile.dy = var18.y;
            bmpFocus3.posChanged = true;
            bmpFocus3.scaleX = var29 / bmpFocus2.rawTile.width;
            var bmpFocus4: HSprite = this.bmpFocus;
            var var108: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var108 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var108 = hxd.Window.getInstance().get_height();
            }
            var bmpFocus5: HSprite = this.bmpFocus;
            var var130: h2d.col.IPoint;
            if (!bmpFocus5.destroyed && bmpFocus5.lib != null && bmpFocus5.groupName != null && bmpFocus5.frameData != null) {
                var frameData3: FrameData;
                frameData3 = bmpFocus5.frameData;
                bmpFocus5.rawTile.setPosition(frameData3.x, frameData3.y);
                bmpFocus5.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var130 = new h2d.col.IPoint();
                if (!bmpFocus5.pivot.isUndefined && !bmpFocus5.pivot.usingFactor) {
                    var130.x = -Std.int(bmpFocus5.pivot.coordX + realX3);
                    var130.y = -Std.int(bmpFocus5.pivot.coordY + realY3);
                } else {
                    if (!bmpFocus5.pivot.isUndefined && bmpFocus5.pivot.usingFactor) {
                        var130.x = -Std.int(realWid3 * bmpFocus5.pivot.centerFactorX + realX3);
                        var130.y = -Std.int(realHei3 * bmpFocus5.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = bmpFocus5.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = bmpFocus5.rawTile.height;
                var130 = new h2d.col.IPoint();
                if (!bmpFocus5.pivot.isUndefined && !bmpFocus5.pivot.usingFactor) {
                    var130.x = -Std.int(bmpFocus5.pivot.coordX);
                    var130.y = -Std.int(bmpFocus5.pivot.coordY);
                } else {
                    if (!bmpFocus5.pivot.isUndefined && bmpFocus5.pivot.usingFactor) {
                        var130.x = -Std.int(rawTileWidth2 * bmpFocus5.pivot.centerFactorX);
                        var130.y = -Std.int(rawTileHeight2 * bmpFocus5.pivot.centerFactorY);
                    }
                }
            }
            bmpFocus5.rawTile.dx = var130.x;
            bmpFocus5.rawTile.dy = var130.y;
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
        var var39: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var var20: CdInst = cd2._getCdObject(46137344);
        if (var20 != null && var39 < var20.frames && false) {
        } else {
            if (var39 <= 0.0) {
                if (var20 != null) {
                    cd2.cdList.remove(var20);
                    var20.frames = 0.0;
                    var20.cb = null;
                    cd2.fastCheck.remove(var20.k);
                }
            } else {
                cd2.fastCheck.set(46137344, true);
                if (var20 != null) {
                    var20.frames = var39;
                } else {
                    cd2.cdList.push(new CdInst(46137344, var39));
                }
            }
            if (null != null) {
                if (var39 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var58: CdInst;
                    var58 = cd2._getCdObject(46137344);
                    if (var58 == null) {
                        throw 'cannot bind onComplete(${46137344}): cooldown ${46137344} isn\'t running';
                    }
                    var58.cb = null;
                }
            }
        }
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
        var var44: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var var17: CdInst = cd2._getCdObject(20971520);
        if (var17 != null && var44 < var17.frames && false) {
        } else {
            if (var44 <= 0.0) {
                if (var17 != null) {
                    cd2.cdList.remove(var17);
                    var17.frames = 0.0;
                    var17.cb = null;
                    cd2.fastCheck.remove(var17.k);
                }
            } else {
                cd2.fastCheck.set(20971520, true);
                if (var17 != null) {
                    var17.frames = var44;
                } else {
                    cd2.cdList.push(new CdInst(20971520, var44));
                }
            }
            if (null != null) {
                if (var44 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var62: CdInst;
                    var62 = cd2._getCdObject(20971520);
                    if (var62 == null) {
                        throw 'cannot bind onComplete(${20971520}): cooldown ${20971520} isn\'t running';
                    }
                    var62.cb = null;
                }
            }
        }
    }

    public function bumpDir(dir: Int, pow_: Null<Float> = 1.0): Void {
        if (!Main.ME.options.screenShakes) {
            return;
        }
        this.bAng = (dir == 1 ? 0.0 : 3.14) + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.bDist = cast(pow_, Float) * 15.0;
        var cd2: Cooldown = this.cd;
        var var46: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var var17: CdInst = cd2._getCdObject(20971520);
        if (var17 != null && var46 < var17.frames && false) {
        } else {
            if (var46 <= 0.0) {
                if (var17 != null) {
                    cd2.cdList.remove(var17);
                    var17.frames = 0.0;
                    var17.cb = null;
                    cd2.fastCheck.remove(var17.k);
                }
            } else {
                cd2.fastCheck.set(20971520, true);
                if (var17 != null) {
                    var17.frames = var46;
                } else {
                    cd2.cdList.push(new CdInst(20971520, var46));
                }
            }
            if (null != null) {
                if (var46 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var64: CdInst;
                    var64 = cd2._getCdObject(20971520);
                    if (var64 == null) {
                        throw 'cannot bind onComplete(${20971520}): cooldown ${20971520} isn\'t running';
                    }
                    var64.cb = null;
                }
            }
        }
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
        var var16: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var16 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var16 = hxd.Window.getInstance().get_width();
        }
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
        var var37: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var37 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var37 = hxd.Window.getInstance().get_height();
        }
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
            var hSprite: HSprite = new HSprite(Assets.gameElements, "focus", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.bmpFocus = hSprite;
        }
        var bmpFocus3: HSprite = this.bmpFocus;
        var var20: Int = Process.CUSTOM_STAGE_WIDTH;
        if (var20 > 0) {
            var20 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var20 = hxd.Window.getInstance().get_width();
        }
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
            if (!bmpFocus2.pivot.isUndefined && !bmpFocus2.pivot.usingFactor) {
                var30.x = -Std.int(bmpFocus2.pivot.coordX + realX2);
                var30.y = -Std.int(bmpFocus2.pivot.coordY + realY2);
            } else {
                if (!bmpFocus2.pivot.isUndefined && bmpFocus2.pivot.usingFactor) {
                    var30.x = -Std.int(realWid2 * bmpFocus2.pivot.centerFactorX + realX2);
                    var30.y = -Std.int(realHei2 * bmpFocus2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bmpFocus2.rawTile.width;
            var rawTileHeight: Float = bmpFocus2.rawTile.height;
            var30 = new h2d.col.IPoint();
            if (!bmpFocus2.pivot.isUndefined && !bmpFocus2.pivot.usingFactor) {
                var30.x = -Std.int(bmpFocus2.pivot.coordX);
                var30.y = -Std.int(bmpFocus2.pivot.coordY);
            } else {
                if (!bmpFocus2.pivot.isUndefined && bmpFocus2.pivot.usingFactor) {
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
        var20 = Process.CUSTOM_STAGE_HEIGHT;
        if (var20 > 0) {
            var20 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var20 = hxd.Window.getInstance().get_height();
        }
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
            if (!bmpFocus5.pivot.isUndefined && !bmpFocus5.pivot.usingFactor) {
                var170.x = -Std.int(bmpFocus5.pivot.coordX + realX3);
                var170.y = -Std.int(bmpFocus5.pivot.coordY + realY3);
            } else {
                if (!bmpFocus5.pivot.isUndefined && bmpFocus5.pivot.usingFactor) {
                    var170.x = -Std.int(realWid3 * bmpFocus5.pivot.centerFactorX + realX3);
                    var170.y = -Std.int(realHei3 * bmpFocus5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bmpFocus5.rawTile.width;
            var rawTileHeight2: Float = bmpFocus5.rawTile.height;
            var170 = new h2d.col.IPoint();
            if (!bmpFocus5.pivot.isUndefined && !bmpFocus5.pivot.usingFactor) {
                var170.x = -Std.int(bmpFocus5.pivot.coordX);
                var170.y = -Std.int(bmpFocus5.pivot.coordY);
            } else {
                if (!bmpFocus5.pivot.isUndefined && bmpFocus5.pivot.usingFactor) {
                    var170.x = -Std.int(rawTileWidth2 * bmpFocus5.pivot.centerFactorX);
                    var170.y = -Std.int(rawTileHeight2 * bmpFocus5.pivot.centerFactorY);
                }
            }
        }
        bmpFocus5.rawTile.dx = var170.x;
        bmpFocus5.rawTile.dy = var170.y;
        bmpFocus4.posChanged = true;
        bmpFocus4.scaleY = var20 / bmpFocus5.rawTile.height;
        pr.Game.ME.root.addChildAt(this.bmpFocus, Const.ROOT_DP_CTX_UI);
        this.goTo(x, y, null);
        var cd2: Cooldown = this.cd;
        var var250: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var var43: CdInst = cd2._getCdObject(457179136);
        if (var43 != null && var250 < var43.frames && false) {
        } else {
            if (var250 <= 0.0) {
                if (var43 != null) {
                    cd2.cdList.remove(var43);
                    var43.frames = 0.0;
                    var43.cb = null;
                    cd2.fastCheck.remove(var43.k);
                }
            } else {
                cd2.fastCheck.set(457179136, true);
                if (var43 != null) {
                    var43.frames = var250;
                } else {
                    cd2.cdList.push(new CdInst(457179136, var250));
                }
            }
            if (null != null) {
                if (var250 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var262: CdInst;
                    var262 = cd2._getCdObject(457179136);
                    if (var262 == null) {
                        throw 'cannot bind onComplete(${457179136}): cooldown ${457179136} isn\'t running';
                    }
                    var262.cb = null;
                }
            }
        }
        var tw2: Tweenie = this.tw;
        var var53: (Void -> Dynamic) = () -> this.bmpFocus.alpha;
        var var54: (Void -> Float);
        if (var53 == null) {
            var54 = null;
        } else {
            var54 = () -> cast(var53(), Float);
        }
        var var55: ((Dynamic) -> Void) = (_setV) -> this.bmpFocus.alpha = cast(_setV, Float);
        var var56: ((Float) -> Void);
        var56 = var55;
        var _tween: Tween = Tweenie.inlineL357(tw2, var54, var56, cast 0, alpha, 200.0);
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
            if (this.tracked.spr != null && this.tracked.spr.x != 0.0) {
                var188 = this.tracked.spr.x;
            } else {
                var tracked3: Entity;
                tracked3 = this.tracked;
                var188 = (tracked3.cx + tracked3.xr) * 24.0;
            }
            this.tx = var188;
            var var205: Float;
            if (this.tracked.spr != null && this.tracked.spr.y != 0.0) {
                var tracked5: Entity;
                tracked5 = this.tracked;
                var tracked2: Entity;
                tracked2 = this.tracked;
                var205 = this.tracked.spr.y + ((tracked5.cy + tracked5.yr) * 24.0 - tracked5.hei * 0.5 - (tracked2.cy + tracked2.yr) * 24.0);
            } else {
                var tracked4: Entity;
                tracked4 = this.tracked;
                var205 = (tracked4.cy + tracked4.yr) * 24.0 - tracked4.hei * 0.5;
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
                        var var252: Float;
                        var252 = tracked7.dx + tracked7.bdx;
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
                        if (tracked8.collisionMode != CollisionMode.Ladder && tracked8.collisionMode != CollisionMode.WallGrab) {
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
                                if (!this.tracked.cd.fastCheck.exists(39845888) && this.tracked.dy >= 0.25 && this.tracked.dy + this.tracked.bdy > 0.0) {
                                    this.vertical = Viewport.damp(this.vertical, 55.0, targetDampRate * 2.0, this.tmod);
                                }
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
                                        var var365: Int;
                                        var365 = tracked11.cy + 1;
                                        var var392: LevelMap;
                                        var var394: Int;
                                        var var395: Int;
                                        if (cx2 < 0 || cx2 >= var361.wid || var365 < 0 || var365 >= var361.hei || var361.collisions[cx2 + var365 * var361.wid] & 1 != 0) {
                                            var yr2: Float;
                                            yr2 = tracked11.yr;
                                            var var44: LevelMap;
                                            if (tracked11._level == null) {
                                                var44 = null;
                                            } else {
                                                var44 = tracked11._level.map;
                                            }
                                            var groundYr: Float;
                                            groundYr = var44.getGroundYr(tracked11.cx, tracked11.cy, tracked11.xr, tracked11.yr);
                                            if (yr2 >= groundYr && tracked11.dy == 0.0) {
                                                var50 = true;
                                            } else {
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
                                            }
                                        } else {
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
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                                if (var50) {
                                    var verticalTarget: Float;
                                    verticalTarget = -5.0;
                                    var var56: Null<Int>;
                                    var56 = 1;
                                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                    infosFlagsProps = this.level.map.infos.flagsProps;
                                    var var419: Bool;
                                    if (null != null) {
                                        var419 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        if (null != null) {
                                            var419 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                                        } else {
                                            if (var56 != null) {
                                                var419 = infosFlagsProps.gameplayFlags & 1 << cast(var56, Int) != 0;
                                            } else {
                                                if (null != null) {
                                                    var419 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                                } else {
                                                    var419 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                                }
                                            }
                                        }
                                    }
                                    if (var419) {
                                        verticalTarget += 30.0;
                                    }
                                    var var64: Null<Int>;
                                    var64 = 2;
                                    var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                    infosFlagsProps2 = this.level.map.infos.flagsProps;
                                    var var455: Bool;
                                    if (null != null) {
                                        var455 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        if (null != null) {
                                            var455 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                                        } else {
                                            if (var64 != null) {
                                                var455 = infosFlagsProps2.gameplayFlags & 1 << cast(var64, Int) != 0;
                                            } else {
                                                if (null != null) {
                                                    var455 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                                } else {
                                                    var455 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                                }
                                            }
                                        }
                                    }
                                    if (var455) {
                                        verticalTarget -= 30.0;
                                    }
                                    if (this.tracked.cd.fastCheck.exists(941621248)) {
                                        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
                                            var tracked12: Entity;
                                            tracked12 = this.tracked;
                                            if (e.isSnapping(this.tracked)) {
                                                var q: Float;
                                                if (e.dy < 0.0) {
                                                    var eDy: Float;
                                                    eDy = e.dy;
                                                    var var503: Float;
                                                    var503 = e.dy * -1.0;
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
                        } else {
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
                            if (this.tracked.dy + this.tracked.bdy < 0.0) {
                                this.vertical = Viewport.damp(this.vertical, -offset, targetDampRate, this.tmod);
                            }
                            if (this.tracked.dy + this.tracked.bdy > 0.0) {
                                this.vertical = Viewport.damp(this.vertical, offset, targetDampRate, this.tmod);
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
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var570: Float;
                        var570 = e1Cx2 + e1.xr;
                        var var573: en.mob.Boss;
                        var573 = (cast e1 : en.mob.Boss);
                        var offsetCamX2: Int;
                        offsetCamX2 = var573.offsetCamX;
                        newPoi.x = newPoiX + (var570 * 24.0 + var573.offsetCamX);
                        var newPoiY: Float;
                        newPoiY = newPoi.y;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var584: Float;
                        var584 = (e1Cy2 + e1.yr) * 24.0;
                        var e1Hei2: Float;
                        e1Hei2 = e1.hei;
                        var var587: Float;
                        var587 = var584 - e1.hei * 0.5;
                        var var588: en.mob.Boss;
                        var588 = (cast e1 : en.mob.Boss);
                        var offsetCamY2: Int;
                        offsetCamY2 = var588.offsetCamY;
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
                                    var cx3: Int;
                                    cx3 = tracked13.cx;
                                    var cx4: Float;
                                    cx4 = tracked13.cx;
                                    var xr2: Float;
                                    xr2 = tracked13.xr;
                                    var var603: Float;
                                    var603 = cx4 + tracked13.xr;
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var var607: Float;
                                    var607 = var603 - (e1Cx4 + e1.xr);
                                    var cy2: Int;
                                    cy2 = tracked13.cy;
                                    var cy3: Float;
                                    cy3 = tracked13.cy;
                                    var yr3: Float;
                                    yr3 = tracked13.yr;
                                    var var611: Float;
                                    var611 = cy3 + tracked13.yr;
                                    var hei2: Float;
                                    hei2 = tracked13.hei;
                                    var var613: Float;
                                    var613 = var611 - 0.020833333333333332 * tracked13.hei;
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var var617: Float;
                                    var617 = e1Cy4 + e1.yr;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var var619: Float;
                                    var619 = var617 - 0.020833333333333332 * e1.hei;
                                    var599 = var607 * var607 + (var613 - var619) * (var613 - var619);
                                }
                                var597 = Math.sqrt(var599);
                            }
                            var var628: Float;
                            var628 = (var597 - 25.0) / -15.0;
                            var distRatio: Float;
                            distRatio = (var628 < 0.0 ? 0.0 : (var628 > 1.0 ? 1.0 : var628));
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var636: Float;
                            var636 = (e1Cx6 + e1.xr) * 24.0;
                            var var637: en.mob.Boss;
                            var637 = (cast e1 : en.mob.Boss);
                            var offsetCamX3: Int;
                            offsetCamX3 = var637.offsetCamX;
                            x = var636 + var637.offsetCamX;
                            var e1Cy5: Int;
                            e1Cy5 = e1.cy;
                            var e1Cy6: Float;
                            e1Cy6 = e1.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e1.yr;
                            var var645: Float;
                            var645 = (e1Cy6 + e1.yr) * 24.0;
                            var e1Hei3: Float;
                            e1Hei3 = e1.hei;
                            var var649: Float;
                            var649 = var645 - e1.hei * 0.5;
                            var var650: en.mob.Boss;
                            var650 = (cast e1 : en.mob.Boss);
                            var offsetCamY3: Int;
                            offsetCamY3 = var650.offsetCamY;
                            y = var649 + var650.offsetCamY;
                            var tx2: Float;
                            tx2 = this.tx;
                            var newPoiX2: Float;
                            newPoiX2 = newPoi.x;
                            newPoi.x += tx2 + (x - tx2) * distRatio;
                            var ty2: Float;
                            ty2 = this.ty;
                            var newPoiY2: Float;
                            newPoiY2 = newPoi.y;
                            newPoi.y += ty2 + (y - ty2) * distRatio;
                            nPois++;
                        } else {
                            if (Std.is(e1, en.mob.Tick) && !(cast e1 : en.mob.Tick).hidden && !game.isTraining()) {
                                var newPoiX3: Float;
                                newPoiX3 = newPoi.x;
                                var e1Cx7: Int;
                                e1Cx7 = e1.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e1.xr;
                                newPoi.x = newPoiX3 + (e1Cx8 + e1.xr) * 24.0;
                                var newPoiY3: Float;
                                newPoiY3 = newPoi.y;
                                var e1Cy7: Int;
                                e1Cy7 = e1.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e1.yr;
                                var var678: Float;
                                var678 = e1Cy8 + e1.yr;
                                var e1Hei4: Float;
                                e1Hei4 = e1.hei;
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
                                    var gameHero3: en.Hero;
                                    gameHero3 = game.hero;
                                    var heroCx: Int;
                                    heroCx = game.hero.cx;
                                    var gameHero6: en.Hero;
                                    gameHero6 = game.hero;
                                    var heroCy: Int;
                                    heroCy = game.hero.cy;
                                    if (heroCx >= m.cx && m.cx + m.wid - 1 >= heroCx && heroCy >= m.cy && m.cy + m.hei - 1 >= heroCy) {
                                        var newPoiX4: Float;
                                        newPoiX4 = newPoi.x;
                                        var mCx: Int;
                                        mCx = m.cx;
                                        var mCx2: Float;
                                        mCx2 = m.cx;
                                        var mWid: Int;
                                        mWid = m.wid;
                                        newPoi.x = newPoiX4 + (mCx2 + m.wid / 2.0) * 24.0;
                                        var newPoiY4: Float;
                                        newPoiY4 = newPoi.y;
                                        var mCy: Int;
                                        mCy = m.cy;
                                        var mCy2: Float;
                                        mCy2 = m.cy;
                                        var mHei: Int;
                                        mHei = m.hei;
                                        newPoi.y = newPoiY4 + (mCy2 + m.hei / 2.0) * 24.0;
                                        nPois++;
                                    } else {
                                        var gameHero7: en.Hero;
                                        gameHero7 = game.hero;
                                        var newPoiX5: Float;
                                        newPoiX5 = newPoi.x;
                                        var cx5: Int;
                                        cx5 = gameHero7.cx;
                                        var cx6: Float;
                                        cx6 = gameHero7.cx;
                                        var xr3: Float;
                                        xr3 = gameHero7.xr;
                                        newPoi.x = newPoiX5 + (cx6 + gameHero7.xr) * 24.0;
                                        var gameHero4: en.Hero;
                                        gameHero4 = game.hero;
                                        var newPoiY5: Float;
                                        newPoiY5 = newPoi.y;
                                        var cy4: Int;
                                        cy4 = gameHero4.cy;
                                        var cy5: Float;
                                        cy5 = gameHero4.cy;
                                        var yr4: Float;
                                        yr4 = gameHero4.yr;
                                        var var764: Float;
                                        var764 = (cy5 + gameHero4.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = gameHero4.hei;
                                        newPoi.y = newPoiY5 + (var764 - gameHero4.hei * 0.5 - 150.0);
                                        nPois++;
                                    }
                                } else {
                                    if (Std.is(e1, en.mob.boss.DookuBeast) && (cast e1 : en.mob.boss.DookuBeast).magmaBall != null) {
                                        var gameHero8: en.Hero;
                                        gameHero8 = game.hero;
                                        var newPoiX6: Float;
                                        newPoiX6 = newPoi.x;
                                        var cx7: Int;
                                        cx7 = gameHero8.cx;
                                        var cx8: Float;
                                        cx8 = gameHero8.cx;
                                        var xr4: Float;
                                        xr4 = gameHero8.xr;
                                        newPoi.x = newPoiX6 + (cx8 + gameHero8.xr) * 24.0;
                                        var newPoiY6: Float;
                                        newPoiY6 = newPoi.y;
                                        var var783: en.mob.boss.DookuBeast;
                                        var783 = (cast e1 : en.mob.boss.DookuBeast);
                                        var cameraYFocusMagmaBall2: Float;
                                        cameraYFocusMagmaBall2 = var783.cameraYFocusMagmaBall;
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
                            var wid2: Int;
                            wid2 = var791.wid;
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
                            var wid3: Int;
                            wid3 = var811.wid;
                            var823 = var811.cellToRoom[e1Cx9 + e1Cy9 * var811.wid];
                        } else {
                            var823 = -1;
                        }
                        var809 = var823;
                    }
                    if (var789 != var809) {
                        continue;
                    }
                    var tracked15: Entity;
                    tracked15 = this.tracked;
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
                                var cx10: Int;
                                cx10 = tracked16.cx;
                                var cx11: Float;
                                cx11 = tracked16.cx;
                                var xr5: Float;
                                xr5 = tracked16.xr;
                                var var840: Float;
                                var840 = cx11 + tracked16.xr;
                                var e1Cx10: Int;
                                e1Cx10 = e1.cx;
                                var e1Cx11: Float;
                                e1Cx11 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var var845: Float;
                                var845 = var840 - (e1Cx11 + e1.xr);
                                var cy7: Int;
                                cy7 = tracked16.cy;
                                var cy8: Float;
                                cy8 = tracked16.cy;
                                var yr5: Float;
                                yr5 = tracked16.yr;
                                var var849: Float;
                                var849 = cy8 + tracked16.yr;
                                var hei4: Float;
                                hei4 = tracked16.hei;
                                var var852: Float;
                                var852 = var849 - 0.020833333333333332 * tracked16.hei;
                                var e1Cy10: Int;
                                e1Cy10 = e1.cy;
                                var e1Cy11: Float;
                                e1Cy11 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var856: Float;
                                var856 = e1Cy11 + e1.yr;
                                var e1Hei5: Float;
                                e1Hei5 = e1.hei;
                                var var859: Float;
                                var859 = var856 - 0.020833333333333332 * e1.hei;
                                var835 = var845 * var845 + (var852 - var859) * (var852 - var859);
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
                        var is4: Bool;
                        is4 = Std.is(e1, en.inter.Door);
                        var var103: Bool;
                        if (!is4 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var103 = false;
                        } else {
                            var var873: LevelMap;
                            if (tracked17._level == null) {
                                var873 = null;
                            } else {
                                var873 = tracked17._level.map;
                            }
                            var e1Cx12: Int;
                            e1Cx12 = e1.cx;
                            var e1Cy12: Int;
                            e1Cy12 = e1.cy;
                            if (e1Cx12 >= 0 && e1Cx12 < var873.wid && e1Cy12 >= 0 && e1Cy12 < var873.hei) {
                                var wid6: Int;
                                wid6 = var873.wid;
                                var103 = var873.collisions[e1Cx12 + e1Cy12 * var873.wid] & 1 != 0;
                            } else {
                                var103 = true;
                            }
                        }
                        if (var103) {
                            var e1Cx13: Int;
                            e1Cx13 = e1.cx;
                            var var895: Int;
                            var895 = (e1.cx : Int) - 1;
                            var e1Cy13: Int;
                            e1Cy13 = e1.cy;
                            var907 = tracked17.sightCheckCase(var895, e1.cy, false, null) || tracked17.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            var cx12: Int;
                            cx12 = tracked17.cx;
                            var cx13: Float;
                            cx13 = tracked17.cx;
                            var xr6: Float;
                            xr6 = tracked17.xr;
                            var var916: Int;
                            var916 = Std.int((cx13 + tracked17.xr) * 24.0 / 24.0);
                            var cy9: Int;
                            cy9 = tracked17.cy;
                            var cy10: Float;
                            cy10 = tracked17.cy;
                            var yr6: Float;
                            yr6 = tracked17.yr;
                            var var922: Float;
                            var922 = (cy10 + tracked17.yr) * 24.0;
                            var hei5: Float;
                            hei5 = tracked17.hei;
                            var var929: Int;
                            var929 = Std.int((var922 - tracked17.hei * 0.5) / 24.0);
                            var e1Cx14: Int;
                            e1Cx14 = e1.cx;
                            var e1Cx15: Float;
                            e1Cx15 = e1.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e1.xr;
                            var var938: Int;
                            var938 = Std.int((e1Cx15 + e1.xr) * 24.0 / 24.0);
                            var e1Cy14: Int;
                            e1Cy14 = e1.cy;
                            var e1Cy15: Float;
                            e1Cy15 = e1.cy;
                            var e1Yr6: Float;
                            e1Yr6 = e1.yr;
                            var var944: Float;
                            var944 = (e1Cy15 + e1.yr) * 24.0;
                            var e1Hei6: Float;
                            e1Hei6 = e1.hei;
                            var var951: Int;
                            var951 = Std.int((var944 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var952: Int;
                                var952 = var916;
                                var var105: Int;
                                var105 = var929;
                                var var106: Int;
                                var106 = var938;
                                var var107: Int;
                                var107 = var951;
                                var var954: LevelMap;
                                if (tracked17._level == null) {
                                    var954 = null;
                                } else {
                                    var954 = tracked17._level.map;
                                }
                                var var987: LevelMap;
                                var var993: Array<Int>;
                                var var994: Int;
                                var var996: Int;
                                var var998: Int;
                                var var112: Bool;
                                if (var916 >= 0 && var916 < var954.wid && var929 >= 0 && var929 < var954.hei) {
                                    var var973: Bool;
                                    if (var916 >= 0 && var916 < var954.wid && var929 >= 0 && var929 < var954.hei) {
                                        var wid4: Int;
                                        wid4 = var954.wid;
                                        var973 = var954.collisions[var916 + var929 * var954.wid] & 1 != 0;
                                    } else {
                                        var973 = true;
                                    }
                                    if (var973) {
                                        var wid7: Int;
                                        wid7 = var954.wid;
                                        if (var954.collisions[var916 + var929 * var954.wid] & 4 == 0) {
                                            if (false) {
                                                if (tracked17._level == null) {
                                                    var987 = null;
                                                } else {
                                                    var987 = tracked17._level.map;
                                                }
                                                if (var916 >= 0 && var916 < var987.wid && var929 >= 0 && var929 < var987.hei) {
                                                    var993 = var987.collisions;
                                                    var994 = var987.wid;
                                                    var996 = var916 + var929 * var994;
                                                    if ((var916 + var929 * var994 : UInt) >= (var993.length : UInt)) {
                                                        var998 = 0;
                                                    } else {
                                                        var998 = var993[var996];
                                                    }
                                                    if (var998 & 8 != 0) {
                                                        if (var916 < 0 || var916 >= var987.wid || var929 + 1 < 0 || var929 + 1 >= var987.hei || var987.collisions[var916 + (var929 + 1) * var987.wid] & 1 != 0) {
                                                            var112 = var916 >= 0 && var916 < var987.wid && var929 - 1 >= 0 && var929 - 1 < var987.hei && var987.collisions[var916 + (var929 - 1) * var987.wid] & 512 != 0;
                                                        } else {
                                                            var112 = true;
                                                        }
                                                    } else {
                                                        var112 = false;
                                                    }
                                                } else {
                                                    var112 = false;
                                                }
                                            } else {
                                                var112 = false;
                                            }
                                        } else {
                                            var112 = true;
                                        }
                                    } else {
                                        var112 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (tracked17._level == null) {
                                            var987 = null;
                                        } else {
                                            var987 = tracked17._level.map;
                                        }
                                        if (var916 >= 0 && var916 < var987.wid && var929 >= 0 && var929 < var987.hei) {
                                            var993 = var987.collisions;
                                            var994 = var987.wid;
                                            var996 = var916 + var929 * var994;
                                            if ((var916 + var929 * var994 : UInt) >= (var993.length : UInt)) {
                                                var998 = 0;
                                            } else {
                                                var998 = var993[var996];
                                            }
                                            if (var998 & 8 != 0) {
                                                if (var916 < 0 || var916 >= var987.wid || var929 + 1 < 0 || var929 + 1 >= var987.hei || var987.collisions[var916 + (var929 + 1) * var987.wid] & 1 != 0) {
                                                    var112 = var916 >= 0 && var916 < var987.wid && var929 - 1 >= 0 && var929 - 1 < var987.hei && var987.collisions[var916 + (var929 - 1) * var987.wid] & 512 != 0;
                                                } else {
                                                    var112 = true;
                                                }
                                            } else {
                                                var112 = false;
                                            }
                                        } else {
                                            var112 = false;
                                        }
                                    } else {
                                        var112 = false;
                                    }
                                }
                                var var114: Bool;
                                if (!var112) {
                                    var var1041: LevelMap;
                                    if (tracked17._level == null) {
                                        var1041 = null;
                                    } else {
                                        var1041 = tracked17._level.map;
                                    }
                                    var var1043: Int;
                                    var1043 = cast(null, Int);
                                    var wid8: Int;
                                    wid8 = var1041.wid;
                                    var var1046: Int;
                                    var1046 = var916 + var929 * var1041.wid;
                                    if (var1046 >= var1041.fastSpots.length) {
                                        var114 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var1041.fastSpots;
                                        var var115: SpotFlags;
                                        var115 = var1041.fastSpots[var1046];
                                        if (var115 != null) {
                                            var var1053: Int;
                                            if (var1043 > 31) {
                                                var1053 = var115.high;
                                            } else {
                                                var1053 = var115.low;
                                            }
                                            var114 = var1053 & 1 << var1043 != 0;
                                        } else {
                                            var114 = false;
                                        }
                                    }
                                } else {
                                    var114 = true;
                                }
                                var var1169: Bool;
                                if (var114) {
                                    var var1059: LevelMap;
                                    if (tracked17._level == null) {
                                        var1059 = null;
                                    } else {
                                        var1059 = tracked17._level.map;
                                    }
                                    var var52: LevelMap;
                                    var var1100: Array<Int>;
                                    var var1101: Int;
                                    var var1103: Int;
                                    var var1105: Int;
                                    var var116: Bool;
                                    if (var938 >= 0 && var938 < var1059.wid && var951 >= 0 && var951 < var1059.hei) {
                                        var var1081: Bool;
                                        if (var938 >= 0 && var938 < var1059.wid && var951 >= 0 && var951 < var1059.hei) {
                                            var wid9: Int;
                                            wid9 = var1059.wid;
                                            var1081 = var1059.collisions[var938 + var951 * var1059.wid] & 1 != 0;
                                        } else {
                                            var1081 = true;
                                        }
                                        if (var1081) {
                                            var wid10: Int;
                                            wid10 = var1059.wid;
                                            if (var1059.collisions[var938 + var951 * var1059.wid] & 4 == 0) {
                                                if (false) {
                                                    if (tracked17._level == null) {
                                                        var52 = null;
                                                    } else {
                                                        var52 = tracked17._level.map;
                                                    }
                                                    if (var938 >= 0 && var938 < var52.wid && var951 >= 0 && var951 < var52.hei) {
                                                        var1100 = var52.collisions;
                                                        var1101 = var52.wid;
                                                        var1103 = var938 + var951 * var1101;
                                                        if ((var938 + var951 * var1101 : UInt) >= (var1100.length : UInt)) {
                                                            var1105 = 0;
                                                        } else {
                                                            var1105 = var1100[var1103];
                                                        }
                                                        if (var1105 & 8 != 0) {
                                                            if (var938 < 0 || var938 >= var52.wid || var951 + 1 < 0 || var951 + 1 >= var52.hei || var52.collisions[var938 + (var951 + 1) * var52.wid] & 1 != 0) {
                                                                var116 = var938 >= 0 && var938 < var52.wid && var951 - 1 >= 0 && var951 - 1 < var52.hei && var52.collisions[var938 + (var951 - 1) * var52.wid] & 512 != 0;
                                                            } else {
                                                                var116 = true;
                                                            }
                                                        } else {
                                                            var116 = false;
                                                        }
                                                    } else {
                                                        var116 = false;
                                                    }
                                                } else {
                                                    var116 = false;
                                                }
                                            } else {
                                                var116 = true;
                                            }
                                        } else {
                                            var116 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (tracked17._level == null) {
                                                var52 = null;
                                            } else {
                                                var52 = tracked17._level.map;
                                            }
                                            if (var938 >= 0 && var938 < var52.wid && var951 >= 0 && var951 < var52.hei) {
                                                var1100 = var52.collisions;
                                                var1101 = var52.wid;
                                                var1103 = var938 + var951 * var1101;
                                                if ((var938 + var951 * var1101 : UInt) >= (var1100.length : UInt)) {
                                                    var1105 = 0;
                                                } else {
                                                    var1105 = var1100[var1103];
                                                }
                                                if (var1105 & 8 != 0) {
                                                    if (var938 < 0 || var938 >= var52.wid || var951 + 1 < 0 || var951 + 1 >= var52.hei || var52.collisions[var938 + (var951 + 1) * var52.wid] & 1 != 0) {
                                                        var116 = var938 >= 0 && var938 < var52.wid && var951 - 1 >= 0 && var951 - 1 < var52.hei && var52.collisions[var938 + (var951 - 1) * var52.wid] & 512 != 0;
                                                    } else {
                                                        var116 = true;
                                                    }
                                                } else {
                                                    var116 = false;
                                                }
                                            } else {
                                                var116 = false;
                                            }
                                        } else {
                                            var116 = false;
                                        }
                                    }
                                    var var117: Bool;
                                    if (!var116) {
                                        var var1150: LevelMap;
                                        if (tracked17._level == null) {
                                            var1150 = null;
                                        } else {
                                            var1150 = tracked17._level.map;
                                        }
                                        var var1152: Int;
                                        var1152 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var1150.wid;
                                        var var1155: Int;
                                        var1155 = var938 + var951 * var1150.wid;
                                        if (var1155 >= var1150.fastSpots.length) {
                                            var117 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var1150.fastSpots;
                                            var var1160: SpotFlags;
                                            var1160 = var1150.fastSpots[var1155];
                                            if (var1160 != null) {
                                                var var1164: Int;
                                                if (var1152 > 31) {
                                                    var1164 = var1160.high;
                                                } else {
                                                    var1164 = var1160.low;
                                                }
                                                var117 = var1164 & 1 << var1152 != 0;
                                            } else {
                                                var117 = false;
                                            }
                                        }
                                    } else {
                                        var117 = true;
                                    }
                                    var1169 = !var117;
                                } else {
                                    var1169 = true;
                                }
                                if (var1169) {
                                    var907 = false;
                                } else {
                                    var var1172: Int;
                                    var1172 = var951 - var929;
                                    var var1173: Int;
                                    var1173 = var938 - var916;
                                    var var1175: Int;
                                    var1175 = (var1172 < 0 ? -var1172 : var1172);
                                    var var1177: Int;
                                    var1177 = (var1173 < 0 ? -var1173 : var1173);
                                    var var1178: Bool;
                                    var1178 = var1175 > var1177;
                                    if (var1175 > var1177) {
                                        var952 = var929;
                                        var105 = var916;
                                        var106 = var951;
                                        var107 = var938;
                                    }
                                    if (var106 < var952) {
                                        var var1179: Int;
                                        var1179 = var952;
                                        var952 = var106;
                                        var106 = var1179;
                                        var var1180: Int;
                                        var1180 = var105;
                                        var105 = var107;
                                        var107 = var1180;
                                    }
                                    var var1181: Int;
                                    var1181 = var106 - var952;
                                    var var1182: Int;
                                    var1182 = var107 - var105;
                                    var var1184: Int;
                                    var1184 = Math.floor((var107 - var105 < 0 ? -var1182 : var1182));
                                    var var1188: Int;
                                    var1188 = Math.floor(var1181 / 2.0);
                                    var var121: Int;
                                    var121 = var105;
                                    var var122: Int;
                                    var122 = (var105 < var107 ? 1 : -1);
                                    var var1189: Bool;
                                    var1189 = true;
                                    if (var1178) {
                                        var var124: Int;
                                        var124 = var106 + 1;
                                        for (var1190 in var952...var124) {
                                            var var1192: LevelMap;
                                            if (tracked17._level == null) {
                                                var1192 = null;
                                            } else {
                                                var1192 = tracked17._level.map;
                                            }
                                            var var1225: LevelMap;
                                            var var1231: Array<Int>;
                                            var var1232: Int;
                                            var var1234: Int;
                                            var var1236: Int;
                                            var var130: Bool;
                                            if (var121 >= 0 && var121 < var1192.wid && var1190 >= 0 && var1190 < var1192.hei) {
                                                var var1211: Bool;
                                                if (var121 >= 0 && var121 < var1192.wid && var1190 >= 0 && var1190 < var1192.hei) {
                                                    var wid5: Int;
                                                    wid5 = var1192.wid;
                                                    var1211 = var1192.collisions[var121 + var1190 * var1192.wid] & 1 != 0;
                                                } else {
                                                    var1211 = true;
                                                }
                                                if (var1211) {
                                                    var wid12: Int;
                                                    wid12 = var1192.wid;
                                                    if (var1192.collisions[var121 + var1190 * var1192.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (tracked17._level == null) {
                                                                var1225 = null;
                                                            } else {
                                                                var1225 = tracked17._level.map;
                                                            }
                                                            if (var121 >= 0 && var121 < var1225.wid && var1190 >= 0 && var1190 < var1225.hei) {
                                                                var1231 = var1225.collisions;
                                                                var1232 = var1225.wid;
                                                                var1234 = var121 + var1190 * var1232;
                                                                var1236 = var1231[var1234];
                                                                if (var1236 & 8 != 0) {
                                                                    if (var121 < 0 || var121 >= var1225.wid || var1190 + 1 < 0 || var1190 + 1 >= var1225.hei || var1225.collisions[var121 + (var1190 + 1) * var1225.wid] & 1 != 0) {
                                                                        var130 = var121 >= 0 && var121 < var1225.wid && var1190 - 1 >= 0 && var1190 - 1 < var1225.hei && var1225.collisions[var121 + (var1190 - 1) * var1225.wid] & 512 != 0;
                                                                    } else {
                                                                        var130 = true;
                                                                    }
                                                                } else {
                                                                    var130 = false;
                                                                }
                                                            } else {
                                                                var130 = false;
                                                            }
                                                        } else {
                                                            var130 = false;
                                                        }
                                                    } else {
                                                        var130 = true;
                                                    }
                                                } else {
                                                    var130 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (tracked17._level == null) {
                                                        var1225 = null;
                                                    } else {
                                                        var1225 = tracked17._level.map;
                                                    }
                                                    if (var121 >= 0 && var121 < var1225.wid && var1190 >= 0 && var1190 < var1225.hei) {
                                                        var1231 = var1225.collisions;
                                                        var1232 = var1225.wid;
                                                        var1234 = var121 + var1190 * var1232;
                                                        var1236 = var1231[var1234];
                                                        if (var1236 & 8 != 0) {
                                                            if (var121 < 0 || var121 >= var1225.wid || var1190 + 1 < 0 || var1190 + 1 >= var1225.hei || var1225.collisions[var121 + (var1190 + 1) * var1225.wid] & 1 != 0) {
                                                                var130 = var121 >= 0 && var121 < var1225.wid && var1190 - 1 >= 0 && var1190 - 1 < var1225.hei && var1225.collisions[var121 + (var1190 - 1) * var1225.wid] & 512 != 0;
                                                            } else {
                                                                var130 = true;
                                                            }
                                                        } else {
                                                            var130 = false;
                                                        }
                                                    } else {
                                                        var130 = false;
                                                    }
                                                } else {
                                                    var130 = false;
                                                }
                                            }
                                            var var132: Bool;
                                            if (!var130) {
                                                var var1279: LevelMap;
                                                if (tracked17._level == null) {
                                                    var1279 = null;
                                                } else {
                                                    var1279 = tracked17._level.map;
                                                }
                                                var var1281: Int;
                                                var1281 = cast(null, Int);
                                                var wid13: Int;
                                                wid13 = var1279.wid;
                                                var var1284: Int;
                                                var1284 = var121 + var1190 * var1279.wid;
                                                if (var1284 >= var1279.fastSpots.length) {
                                                    var132 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var1279.fastSpots;
                                                    var var1289: SpotFlags;
                                                    var1289 = var1279.fastSpots[var1284];
                                                    if (var1289 != null) {
                                                        var var1293: Int;
                                                        if (var1281 > 31) {
                                                            var1293 = var1289.high;
                                                        } else {
                                                            var1293 = var1289.low;
                                                        }
                                                        var132 = var1293 & 1 << var1281 != 0;
                                                    } else {
                                                        var132 = false;
                                                    }
                                                }
                                            } else {
                                                var132 = true;
                                            }
                                            if (!var132) {
                                                var1189 = false;
                                                break;
                                            }
                                            var var1299: Int;
                                            var1299 = var1188 - var1184;
                                            var1188 = var1299;
                                            if (var1299 < 0) {
                                                var121 += var122;
                                                var1188 += var1181;
                                            }
                                        }
                                    } else {
                                        var var1305: Int;
                                        var1305 = var106 + 1;
                                        for (var1306 in var952...var1305) {
                                            var var1308: LevelMap;
                                            if (tracked17._level == null) {
                                                var1308 = null;
                                            } else {
                                                var1308 = tracked17._level.map;
                                            }
                                            var var1344: LevelMap;
                                            var var1350: Array<Int>;
                                            var var1351: Int;
                                            var var1353: Int;
                                            var var1355: Int;
                                            var var1399: Bool;
                                            if (var1306 >= 0 && var1306 < var1308.wid && var121 >= 0 && var121 < var1308.hei) {
                                                var var1330: Bool;
                                                if (var1306 >= 0 && var1306 < var1308.wid && var121 >= 0 && var121 < var1308.hei) {
                                                    var wid14: Int;
                                                    wid14 = var1308.wid;
                                                    var1330 = var1308.collisions[var1306 + var121 * var1308.wid] & 1 != 0;
                                                } else {
                                                    var1330 = true;
                                                }
                                                if (var1330) {
                                                    var wid15: Int;
                                                    wid15 = var1308.wid;
                                                    if (var1308.collisions[var1306 + var121 * var1308.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (tracked17._level == null) {
                                                                var1344 = null;
                                                            } else {
                                                                var1344 = tracked17._level.map;
                                                            }
                                                            if (var1306 >= 0 && var1306 < var1344.wid && var121 >= 0 && var121 < var1344.hei) {
                                                                var1350 = var1344.collisions;
                                                                var1351 = var1344.wid;
                                                                var1353 = var1306 + var121 * var1351;
                                                                var1355 = var1350[var1353];
                                                                if (var1355 & 8 != 0) {
                                                                    if (var1306 < 0 || var1306 >= var1344.wid || var121 + 1 < 0 || var121 + 1 >= var1344.hei || var1344.collisions[var1306 + (var121 + 1) * var1344.wid] & 1 != 0) {
                                                                        var1399 = var1306 >= 0 && var1306 < var1344.wid && var121 - 1 >= 0 && var121 - 1 < var1344.hei && var1344.collisions[var1306 + (var121 - 1) * var1344.wid] & 512 != 0;
                                                                    } else {
                                                                        var1399 = true;
                                                                    }
                                                                } else {
                                                                    var1399 = false;
                                                                }
                                                            } else {
                                                                var1399 = false;
                                                            }
                                                        } else {
                                                            var1399 = false;
                                                        }
                                                    } else {
                                                        var1399 = true;
                                                    }
                                                } else {
                                                    var1399 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (tracked17._level == null) {
                                                        var1344 = null;
                                                    } else {
                                                        var1344 = tracked17._level.map;
                                                    }
                                                    if (var1306 >= 0 && var1306 < var1344.wid && var121 >= 0 && var121 < var1344.hei) {
                                                        var1350 = var1344.collisions;
                                                        var1351 = var1344.wid;
                                                        var1353 = var1306 + var121 * var1351;
                                                        var1355 = var1350[var1353];
                                                        if (var1355 & 8 != 0) {
                                                            if (var1306 < 0 || var1306 >= var1344.wid || var121 + 1 < 0 || var121 + 1 >= var1344.hei || var1344.collisions[var1306 + (var121 + 1) * var1344.wid] & 1 != 0) {
                                                                var1399 = var1306 >= 0 && var1306 < var1344.wid && var121 - 1 >= 0 && var121 - 1 < var1344.hei && var1344.collisions[var1306 + (var121 - 1) * var1344.wid] & 512 != 0;
                                                            } else {
                                                                var1399 = true;
                                                            }
                                                        } else {
                                                            var1399 = false;
                                                        }
                                                    } else {
                                                        var1399 = false;
                                                    }
                                                } else {
                                                    var1399 = false;
                                                }
                                            }
                                            var var1409: Bool;
                                            if (!var1399) {
                                                var var1401: LevelMap;
                                                if (tracked17._level == null) {
                                                    var1401 = null;
                                                } else {
                                                    var1401 = tracked17._level.map;
                                                }
                                                var var1403: Int;
                                                var1403 = cast(null, Int);
                                                var wid16: Int;
                                                wid16 = var1401.wid;
                                                var var1406: Int;
                                                var1406 = var1306 + var121 * var1401.wid;
                                                if (var1406 >= var1401.fastSpots.length) {
                                                    var1409 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var1401.fastSpots;
                                                    var var1412: SpotFlags;
                                                    var1412 = var1401.fastSpots[var1406];
                                                    if (var1412 != null) {
                                                        var var1416: Int;
                                                        if (var1403 > 31) {
                                                            var1416 = var1412.high;
                                                        } else {
                                                            var1416 = var1412.low;
                                                        }
                                                        var1409 = var1416 & 1 << var1403 != 0;
                                                    } else {
                                                        var1409 = false;
                                                    }
                                                }
                                            } else {
                                                var1409 = true;
                                            }
                                            if (!var1409) {
                                                var1189 = false;
                                                break;
                                            }
                                            var var1422: Int;
                                            var1422 = var1188 - var1184;
                                            var1188 = var1422;
                                            if (var1422 < 0) {
                                                var121 += var122;
                                                var1188 += var1181;
                                            }
                                        }
                                    }
                                    var907 = var1189;
                                }
                            } else {
                                var var1426: Int;
                                var1426 = var916;
                                var var1427: Int;
                                var1427 = var929;
                                var var1428: Int;
                                var1428 = var938;
                                var var1429: Int;
                                var1429 = var951;
                                var var133: ((Int, Int) -> Bool);
                                if (false) {
                                    var133 = tracked17.isPositionEmptyWithoutOneWay;
                                } else {
                                    var133 = tracked17.isPositionEmpty;
                                }
                                if (var133(var916, var929) && var133(var938, var951)) {
                                    var var1433: Int;
                                    var1433 = var951 - var929;
                                    var var1434: Int;
                                    var1434 = var938 - var916;
                                    var var1436: Int;
                                    var1436 = (var1433 < 0 ? -var1433 : var1433);
                                    var var1438: Int;
                                    var1438 = (var1434 < 0 ? -var1434 : var1434);
                                    var var1439: Bool;
                                    var1439 = var1436 > var1438;
                                    if (var1436 > var1438) {
                                        var1426 = var929;
                                        var1427 = var916;
                                        var1428 = var951;
                                        var1429 = var938;
                                    }
                                    if (var1428 < var1426) {
                                        var var1440: Int;
                                        var1440 = var1426;
                                        var1426 = var1428;
                                        var1428 = var1440;
                                        var var1441: Int;
                                        var1441 = var1427;
                                        var1427 = var1429;
                                        var1429 = var1441;
                                    }
                                    var var1442: Int;
                                    var1442 = var1428 - var1426;
                                    var var1443: Int;
                                    var1443 = var1429 - var1427;
                                    var var1447: Int;
                                    var1447 = Math.floor((var1429 - var1427 < 0 ? -var1443 : var1443));
                                    var var1451: Int;
                                    var1451 = Math.floor(var1442 / 2.0);
                                    var var1452: Int;
                                    var1452 = var1427;
                                    var var1453: Int;
                                    var1453 = (var1427 < var1429 ? 1 : -1);
                                    var var1454: Bool;
                                    var1454 = true;
                                    if (var1439) {
                                        var var1457: Int;
                                        var1457 = var1428 + 1;
                                        for (var1458 in var1426...var1457) {
                                            var var1459: Bool;
                                            var1459 = var133(var1452, var1458);
                                            if (!var1459) {
                                                var1454 = false;
                                                break;
                                            }
                                            var var1461: Int;
                                            var1461 = var1451 - var1447;
                                            var1451 = var1461;
                                            if (var1461 < 0) {
                                                var1452 += var1453;
                                                var1451 += var1442;
                                            }
                                        }
                                    } else {
                                        var var1467: Int;
                                        var1467 = var1428 + 1;
                                        for (var1468 in var1426...var1467) {
                                            var var1469: Bool;
                                            var1469 = var133(var1468, var1452);
                                            if (!var1469) {
                                                var1454 = false;
                                                break;
                                            }
                                            var var1471: Int;
                                            var1471 = var1451 - var1447;
                                            var1451 = var1471;
                                            if (var1471 < 0) {
                                                var1452 += var1453;
                                                var1451 += var1442;
                                            }
                                        }
                                    }
                                    var907 = var1454;
                                } else {
                                    var907 = false;
                                }
                            }
                        }
                    } else {
                        var907 = false;
                    }
                    if (var907) {
                        var newPoiX7: Float;
                        newPoiX7 = newPoi.x;
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var e1Cx17: Float;
                        e1Cx17 = e1.cx;
                        var e1Xr7: Float;
                        e1Xr7 = e1.xr;
                        var var1480: Float;
                        var1480 = e1Cx17 + e1.xr;
                        var var1483: en.mob.Boss;
                        var1483 = (cast e1 : en.mob.Boss);
                        var offsetCamX4: Int;
                        offsetCamX4 = var1483.offsetCamX;
                        newPoi.x = newPoiX7 + (var1480 * 24.0 + var1483.offsetCamX);
                        var newPoiY7: Float;
                        newPoiY7 = newPoi.y;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        var e1Cy17: Float;
                        e1Cy17 = e1.cy;
                        var e1Yr7: Float;
                        e1Yr7 = e1.yr;
                        var var1494: Float;
                        var1494 = (e1Cy17 + e1.yr) * 24.0;
                        var e1Hei7: Float;
                        e1Hei7 = e1.hei;
                        var var1498: Float;
                        var1498 = var1494 - e1.hei * 0.5;
                        var var1499: en.mob.Boss;
                        var1499 = (cast e1 : en.mob.Boss);
                        var offsetCamY4: Int;
                        offsetCamY4 = var1499.offsetCamY;
                        var var1502: Float;
                        var1502 = var1498 + var1499.offsetCamY;
                        var var134: en.mob.boss.GardenerBoss;
                        var134 = (cast e1 : en.mob.boss.GardenerBoss);
                        var extraOffsetY2: Int;
                        extraOffsetY2 = var134.extraOffsetY;
                        newPoi.y = newPoiY7 + (var1502 + 150.0 + var134.extraOffsetY);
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
                                    var cx14: Int;
                                    cx14 = tracked18.cx;
                                    var cx15: Float;
                                    cx15 = tracked18.cx;
                                    var xr7: Float;
                                    xr7 = tracked18.xr;
                                    var var1520: Float;
                                    var1520 = cx15 + tracked18.xr;
                                    var e1Cx18: Int;
                                    e1Cx18 = e1.cx;
                                    var e1Cx19: Float;
                                    e1Cx19 = e1.cx;
                                    var e1Xr8: Float;
                                    e1Xr8 = e1.xr;
                                    var var1525: Float;
                                    var1525 = var1520 - (e1Cx19 + e1.xr);
                                    var cy11: Int;
                                    cy11 = tracked18.cy;
                                    var cy12: Float;
                                    cy12 = tracked18.cy;
                                    var yr7: Float;
                                    yr7 = tracked18.yr;
                                    var var1529: Float;
                                    var1529 = cy12 + tracked18.yr;
                                    var hei6: Float;
                                    hei6 = tracked18.hei;
                                    var var1532: Float;
                                    var1532 = var1529 - 0.020833333333333332 * tracked18.hei;
                                    var e1Cy18: Int;
                                    e1Cy18 = e1.cy;
                                    var e1Cy19: Float;
                                    e1Cy19 = e1.cy;
                                    var e1Yr8: Float;
                                    e1Yr8 = e1.yr;
                                    var var1536: Float;
                                    var1536 = e1Cy19 + e1.yr;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var var1539: Float;
                                    var1539 = var1536 - 0.020833333333333332 * e1.hei;
                                    var1515 = var1525 * var1525 + (var1532 - var1539) * (var1532 - var1539);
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
                            var is6: Bool;
                            is6 = Std.is(e1, en.inter.Door);
                            var var1576: Bool;
                            if (!is6 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                                var1576 = false;
                            } else {
                                var var1556: LevelMap;
                                if (tracked19._level == null) {
                                    var1556 = null;
                                } else {
                                    var1556 = tracked19._level.map;
                                }
                                var e1Cx20: Int;
                                e1Cx20 = e1.cx;
                                var e1Cy20: Int;
                                e1Cy20 = e1.cy;
                                if (e1Cx20 >= 0 && e1Cx20 < var1556.wid && e1Cy20 >= 0 && e1Cy20 < var1556.hei) {
                                    var wid17: Int;
                                    wid17 = var1556.wid;
                                    var1576 = var1556.collisions[e1Cx20 + e1Cy20 * var1556.wid] & 1 != 0;
                                } else {
                                    var1576 = true;
                                }
                            }
                            if (var1576) {
                                var e1Cx21: Int;
                                e1Cx21 = e1.cx;
                                var var1579: Int;
                                var1579 = (e1.cx : Int) - 1;
                                var e1Cy21: Int;
                                e1Cy21 = e1.cy;
                                var1592 = tracked19.sightCheckCase(var1579, e1.cy, false, null) || tracked19.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                            } else {
                                var cx16: Int;
                                cx16 = tracked19.cx;
                                var cx17: Float;
                                cx17 = tracked19.cx;
                                var xr8: Float;
                                xr8 = tracked19.xr;
                                var var1601: Int;
                                var1601 = Std.int((cx17 + tracked19.xr) * 24.0 / 24.0);
                                var cy13: Int;
                                cy13 = tracked19.cy;
                                var cy14: Float;
                                cy14 = tracked19.cy;
                                var yr8: Float;
                                yr8 = tracked19.yr;
                                var var1607: Float;
                                var1607 = (cy14 + tracked19.yr) * 24.0;
                                var hei7: Float;
                                hei7 = tracked19.hei;
                                var var1614: Int;
                                var1614 = Std.int((var1607 - tracked19.hei * 0.5) / 24.0);
                                var e1Cx22: Int;
                                e1Cx22 = e1.cx;
                                var e1Cx23: Float;
                                e1Cx23 = e1.cx;
                                var e1Xr9: Float;
                                e1Xr9 = e1.xr;
                                var var1623: Int;
                                var1623 = Std.int((e1Cx23 + e1.xr) * 24.0 / 24.0);
                                var e1Cy22: Int;
                                e1Cy22 = e1.cy;
                                var e1Cy23: Float;
                                e1Cy23 = e1.cy;
                                var e1Yr9: Float;
                                e1Yr9 = e1.yr;
                                var var1629: Float;
                                var1629 = (e1Cy23 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var var1636: Int;
                                var1636 = Std.int((var1629 - e1.hei * 0.5) / 24.0);
                                if (null != null) {
                                    var var1637: Int;
                                    var1637 = var1601;
                                    var var1638: Int;
                                    var1638 = var1614;
                                    var var1639: Int;
                                    var1639 = var1623;
                                    var var1640: Int;
                                    var1640 = var1636;
                                    var var1642: LevelMap;
                                    if (tracked19._level == null) {
                                        var1642 = null;
                                    } else {
                                        var1642 = tracked19._level.map;
                                    }
                                    var var1678: LevelMap;
                                    var var1684: Array<Int>;
                                    var var1685: Int;
                                    var var1687: Int;
                                    var var1689: Int;
                                    var var1733: Bool;
                                    if (var1601 >= 0 && var1601 < var1642.wid && var1614 >= 0 && var1614 < var1642.hei) {
                                        var var1664: Bool;
                                        if (var1601 >= 0 && var1601 < var1642.wid && var1614 >= 0 && var1614 < var1642.hei) {
                                            var wid18: Int;
                                            wid18 = var1642.wid;
                                            var1664 = var1642.collisions[var1601 + var1614 * var1642.wid] & 1 != 0;
                                        } else {
                                            var1664 = true;
                                        }
                                        if (var1664) {
                                            var wid19: Int;
                                            wid19 = var1642.wid;
                                            if (var1642.collisions[var1601 + var1614 * var1642.wid] & 4 == 0) {
                                                if (false) {
                                                    if (tracked19._level == null) {
                                                        var1678 = null;
                                                    } else {
                                                        var1678 = tracked19._level.map;
                                                    }
                                                    if (var1601 >= 0 && var1601 < var1678.wid && var1614 >= 0 && var1614 < var1678.hei) {
                                                        var1684 = var1678.collisions;
                                                        var1685 = var1678.wid;
                                                        var1687 = var1601 + var1614 * var1685;
                                                        if ((var1601 + var1614 * var1685 : UInt) >= (var1684.length : UInt)) {
                                                            var1689 = 0;
                                                        } else {
                                                            var1689 = var1684[var1687];
                                                        }
                                                        if (var1689 & 8 != 0) {
                                                            if (var1601 < 0 || var1601 >= var1678.wid || var1614 + 1 < 0 || var1614 + 1 >= var1678.hei || var1678.collisions[var1601 + (var1614 + 1) * var1678.wid] & 1 != 0) {
                                                                var1733 = var1601 >= 0 && var1601 < var1678.wid && var1614 - 1 >= 0 && var1614 - 1 < var1678.hei && var1678.collisions[var1601 + (var1614 - 1) * var1678.wid] & 512 != 0;
                                                            } else {
                                                                var1733 = true;
                                                            }
                                                        } else {
                                                            var1733 = false;
                                                        }
                                                    } else {
                                                        var1733 = false;
                                                    }
                                                } else {
                                                    var1733 = false;
                                                }
                                            } else {
                                                var1733 = true;
                                            }
                                        } else {
                                            var1733 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (tracked19._level == null) {
                                                var1678 = null;
                                            } else {
                                                var1678 = tracked19._level.map;
                                            }
                                            if (var1601 >= 0 && var1601 < var1678.wid && var1614 >= 0 && var1614 < var1678.hei) {
                                                var1684 = var1678.collisions;
                                                var1685 = var1678.wid;
                                                var1687 = var1601 + var1614 * var1685;
                                                if ((var1601 + var1614 * var1685 : UInt) >= (var1684.length : UInt)) {
                                                    var1689 = 0;
                                                } else {
                                                    var1689 = var1684[var1687];
                                                }
                                                if (var1689 & 8 != 0) {
                                                    if (var1601 < 0 || var1601 >= var1678.wid || var1614 + 1 < 0 || var1614 + 1 >= var1678.hei || var1678.collisions[var1601 + (var1614 + 1) * var1678.wid] & 1 != 0) {
                                                        var1733 = var1601 >= 0 && var1601 < var1678.wid && var1614 - 1 >= 0 && var1614 - 1 < var1678.hei && var1678.collisions[var1601 + (var1614 - 1) * var1678.wid] & 512 != 0;
                                                    } else {
                                                        var1733 = true;
                                                    }
                                                } else {
                                                    var1733 = false;
                                                }
                                            } else {
                                                var1733 = false;
                                            }
                                        } else {
                                            var1733 = false;
                                        }
                                    }
                                    var var1743: Bool;
                                    if (!var1733) {
                                        var var1735: LevelMap;
                                        if (tracked19._level == null) {
                                            var1735 = null;
                                        } else {
                                            var1735 = tracked19._level.map;
                                        }
                                        var var1737: Int;
                                        var1737 = cast(null, Int);
                                        var wid20: Int;
                                        wid20 = var1735.wid;
                                        var var1740: Int;
                                        var1740 = var1601 + var1614 * var1735.wid;
                                        if (var1740 >= var1735.fastSpots.length) {
                                            var1743 = false;
                                        } else {
                                            var fastSpots6: Array<SpotFlags>;
                                            fastSpots6 = cast var1735.fastSpots;
                                            var var1746: SpotFlags;
                                            var1746 = var1735.fastSpots[var1740];
                                            if (var1746 != null) {
                                                var var1750: Int;
                                                if (var1737 > 31) {
                                                    var1750 = var1746.high;
                                                } else {
                                                    var1750 = var1746.low;
                                                }
                                                var1743 = var1750 & 1 << var1737 != 0;
                                            } else {
                                                var1743 = false;
                                            }
                                        }
                                    } else {
                                        var1743 = true;
                                    }
                                    var var1870: Bool;
                                    if (var1743) {
                                        var var1756: LevelMap;
                                        if (tracked19._level == null) {
                                            var1756 = null;
                                        } else {
                                            var1756 = tracked19._level.map;
                                        }
                                        var var1792: LevelMap;
                                        var var1798: Array<Int>;
                                        var var1799: Int;
                                        var var1801: Int;
                                        var var1803: Int;
                                        var var1847: Bool;
                                        if (var1623 >= 0 && var1623 < var1756.wid && var1636 >= 0 && var1636 < var1756.hei) {
                                            var var1778: Bool;
                                            if (var1623 >= 0 && var1623 < var1756.wid && var1636 >= 0 && var1636 < var1756.hei) {
                                                var wid21: Int;
                                                wid21 = var1756.wid;
                                                var1778 = var1756.collisions[var1623 + var1636 * var1756.wid] & 1 != 0;
                                            } else {
                                                var1778 = true;
                                            }
                                            if (var1778) {
                                                var wid22: Int;
                                                wid22 = var1756.wid;
                                                if (var1756.collisions[var1623 + var1636 * var1756.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (tracked19._level == null) {
                                                            var1792 = null;
                                                        } else {
                                                            var1792 = tracked19._level.map;
                                                        }
                                                        if (var1623 >= 0 && var1623 < var1792.wid && var1636 >= 0 && var1636 < var1792.hei) {
                                                            var1798 = var1792.collisions;
                                                            var1799 = var1792.wid;
                                                            var1801 = var1623 + var1636 * var1799;
                                                            if ((var1623 + var1636 * var1799 : UInt) >= (var1798.length : UInt)) {
                                                                var1803 = 0;
                                                            } else {
                                                                var1803 = var1798[var1801];
                                                            }
                                                            if (var1803 & 8 != 0) {
                                                                if (var1623 < 0 || var1623 >= var1792.wid || var1636 + 1 < 0 || var1636 + 1 >= var1792.hei || var1792.collisions[var1623 + (var1636 + 1) * var1792.wid] & 1 != 0) {
                                                                    var1847 = var1623 >= 0 && var1623 < var1792.wid && var1636 - 1 >= 0 && var1636 - 1 < var1792.hei && var1792.collisions[var1623 + (var1636 - 1) * var1792.wid] & 512 != 0;
                                                                } else {
                                                                    var1847 = true;
                                                                }
                                                            } else {
                                                                var1847 = false;
                                                            }
                                                        } else {
                                                            var1847 = false;
                                                        }
                                                    } else {
                                                        var1847 = false;
                                                    }
                                                } else {
                                                    var1847 = true;
                                                }
                                            } else {
                                                var1847 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (tracked19._level == null) {
                                                    var1792 = null;
                                                } else {
                                                    var1792 = tracked19._level.map;
                                                }
                                                if (var1623 >= 0 && var1623 < var1792.wid && var1636 >= 0 && var1636 < var1792.hei) {
                                                    var1798 = var1792.collisions;
                                                    var1799 = var1792.wid;
                                                    var1801 = var1623 + var1636 * var1799;
                                                    if ((var1623 + var1636 * var1799 : UInt) >= (var1798.length : UInt)) {
                                                        var1803 = 0;
                                                    } else {
                                                        var1803 = var1798[var1801];
                                                    }
                                                    if (var1803 & 8 != 0) {
                                                        if (var1623 < 0 || var1623 >= var1792.wid || var1636 + 1 < 0 || var1636 + 1 >= var1792.hei || var1792.collisions[var1623 + (var1636 + 1) * var1792.wid] & 1 != 0) {
                                                            var1847 = var1623 >= 0 && var1623 < var1792.wid && var1636 - 1 >= 0 && var1636 - 1 < var1792.hei && var1792.collisions[var1623 + (var1636 - 1) * var1792.wid] & 512 != 0;
                                                        } else {
                                                            var1847 = true;
                                                        }
                                                    } else {
                                                        var1847 = false;
                                                    }
                                                } else {
                                                    var1847 = false;
                                                }
                                            } else {
                                                var1847 = false;
                                            }
                                        }
                                        var var1857: Bool;
                                        if (!var1847) {
                                            var var1849: LevelMap;
                                            if (tracked19._level == null) {
                                                var1849 = null;
                                            } else {
                                                var1849 = tracked19._level.map;
                                            }
                                            var var1851: Int;
                                            var1851 = cast(null, Int);
                                            var wid23: Int;
                                            wid23 = var1849.wid;
                                            var var1854: Int;
                                            var1854 = var1623 + var1636 * var1849.wid;
                                            if (var1854 >= var1849.fastSpots.length) {
                                                var1857 = false;
                                            } else {
                                                var fastSpots7: Array<SpotFlags>;
                                                fastSpots7 = cast var1849.fastSpots;
                                                var var1860: SpotFlags;
                                                var1860 = var1849.fastSpots[var1854];
                                                if (var1860 != null) {
                                                    var var1864: Int;
                                                    if (var1851 > 31) {
                                                        var1864 = var1860.high;
                                                    } else {
                                                        var1864 = var1860.low;
                                                    }
                                                    var1857 = var1864 & 1 << var1851 != 0;
                                                } else {
                                                    var1857 = false;
                                                }
                                            }
                                        } else {
                                            var1857 = true;
                                        }
                                        var1870 = !var1857;
                                    } else {
                                        var1870 = true;
                                    }
                                    if (var1870) {
                                        var1592 = false;
                                    } else {
                                        var var1873: Int;
                                        var1873 = var1636 - var1614;
                                        var var1874: Int;
                                        var1874 = var1623 - var1601;
                                        var var1876: Int;
                                        var1876 = (var1873 < 0 ? -var1873 : var1873);
                                        var var1878: Int;
                                        var1878 = (var1874 < 0 ? -var1874 : var1874);
                                        var var1879: Bool;
                                        var1879 = var1876 > var1878;
                                        if (var1876 > var1878) {
                                            var1637 = var1614;
                                            var1638 = var1601;
                                            var1639 = var1636;
                                            var1640 = var1623;
                                        }
                                        if (var1639 < var1637) {
                                            var var1880: Int;
                                            var1880 = var1637;
                                            var1637 = var1639;
                                            var1639 = var1880;
                                            var var1881: Int;
                                            var1881 = var1638;
                                            var1638 = var1640;
                                            var1640 = var1881;
                                        }
                                        var var1882: Int;
                                        var1882 = var1639 - var1637;
                                        var var1883: Int;
                                        var1883 = var1640 - var1638;
                                        var var1887: Int;
                                        var1887 = Math.floor((var1640 - var1638 < 0 ? -var1883 : var1883));
                                        var var1891: Int;
                                        var1891 = Math.floor(var1882 / 2.0);
                                        var var1892: Int;
                                        var1892 = var1638;
                                        var var1893: Int;
                                        var1893 = (var1638 < var1640 ? 1 : -1);
                                        var var1894: Bool;
                                        var1894 = true;
                                        if (var1879) {
                                            var var1897: Int;
                                            var1897 = var1639 + 1;
                                            for (var1898 in var1637...var1897) {
                                                var var1900: LevelMap;
                                                if (tracked19._level == null) {
                                                    var1900 = null;
                                                } else {
                                                    var1900 = tracked19._level.map;
                                                }
                                                var var1936: LevelMap;
                                                var var1942: Array<Int>;
                                                var var1943: Int;
                                                var var1945: Int;
                                                var var1947: Int;
                                                var var137: Bool;
                                                if (var1892 >= 0 && var1892 < var1900.wid && var1898 >= 0 && var1898 < var1900.hei) {
                                                    var var1922: Bool;
                                                    if (var1892 >= 0 && var1892 < var1900.wid && var1898 >= 0 && var1898 < var1900.hei) {
                                                        var wid24: Int;
                                                        wid24 = var1900.wid;
                                                        var1922 = var1900.collisions[var1892 + var1898 * var1900.wid] & 1 != 0;
                                                    } else {
                                                        var1922 = true;
                                                    }
                                                    if (var1922) {
                                                        var wid25: Int;
                                                        wid25 = var1900.wid;
                                                        if (var1900.collisions[var1892 + var1898 * var1900.wid] & 4 == 0) {
                                                            if (false) {
                                                                if (tracked19._level == null) {
                                                                    var1936 = null;
                                                                } else {
                                                                    var1936 = tracked19._level.map;
                                                                }
                                                                if (var1892 >= 0 && var1892 < var1936.wid && var1898 >= 0 && var1898 < var1936.hei) {
                                                                    var1942 = var1936.collisions;
                                                                    var1943 = var1936.wid;
                                                                    var1945 = var1892 + var1898 * var1943;
                                                                    var1947 = var1942[var1945];
                                                                    if (var1947 & 8 != 0) {
                                                                        if (var1892 < 0 || var1892 >= var1936.wid || var1898 + 1 < 0 || var1898 + 1 >= var1936.hei || var1936.collisions[var1892 + (var1898 + 1) * var1936.wid] & 1 != 0) {
                                                                            var137 = var1892 >= 0 && var1892 < var1936.wid && var1898 - 1 >= 0 && var1898 - 1 < var1936.hei && var1936.collisions[var1892 + (var1898 - 1) * var1936.wid] & 512 != 0;
                                                                        } else {
                                                                            var137 = true;
                                                                        }
                                                                    } else {
                                                                        var137 = false;
                                                                    }
                                                                } else {
                                                                    var137 = false;
                                                                }
                                                            } else {
                                                                var137 = false;
                                                            }
                                                        } else {
                                                            var137 = true;
                                                        }
                                                    } else {
                                                        var137 = true;
                                                    }
                                                } else {
                                                    if (false) {
                                                        if (tracked19._level == null) {
                                                            var1936 = null;
                                                        } else {
                                                            var1936 = tracked19._level.map;
                                                        }
                                                        if (var1892 >= 0 && var1892 < var1936.wid && var1898 >= 0 && var1898 < var1936.hei) {
                                                            var1942 = var1936.collisions;
                                                            var1943 = var1936.wid;
                                                            var1945 = var1892 + var1898 * var1943;
                                                            var1947 = var1942[var1945];
                                                            if (var1947 & 8 != 0) {
                                                                if (var1892 < 0 || var1892 >= var1936.wid || var1898 + 1 < 0 || var1898 + 1 >= var1936.hei || var1936.collisions[var1892 + (var1898 + 1) * var1936.wid] & 1 != 0) {
                                                                    var137 = var1892 >= 0 && var1892 < var1936.wid && var1898 - 1 >= 0 && var1898 - 1 < var1936.hei && var1936.collisions[var1892 + (var1898 - 1) * var1936.wid] & 512 != 0;
                                                                } else {
                                                                    var137 = true;
                                                                }
                                                            } else {
                                                                var137 = false;
                                                            }
                                                        } else {
                                                            var137 = false;
                                                        }
                                                    } else {
                                                        var137 = false;
                                                    }
                                                }
                                                var var138: Bool;
                                                if (!var137) {
                                                    var var1992: LevelMap;
                                                    if (tracked19._level == null) {
                                                        var1992 = null;
                                                    } else {
                                                        var1992 = tracked19._level.map;
                                                    }
                                                    var var1994: Int;
                                                    var1994 = cast(null, Int);
                                                    var wid26: Int;
                                                    wid26 = var1992.wid;
                                                    var var1997: Int;
                                                    var1997 = var1892 + var1898 * var1992.wid;
                                                    if (var1997 >= var1992.fastSpots.length) {
                                                        var138 = false;
                                                    } else {
                                                        var fastSpots8: Array<SpotFlags>;
                                                        fastSpots8 = cast var1992.fastSpots;
                                                        var var2002: SpotFlags;
                                                        var2002 = var1992.fastSpots[var1997];
                                                        if (var2002 != null) {
                                                            var var2006: Int;
                                                            if (var1994 > 31) {
                                                                var2006 = var2002.high;
                                                            } else {
                                                                var2006 = var2002.low;
                                                            }
                                                            var138 = var2006 & 1 << var1994 != 0;
                                                        } else {
                                                            var138 = false;
                                                        }
                                                    }
                                                } else {
                                                    var138 = true;
                                                }
                                                if (!var138) {
                                                    var1894 = false;
                                                    break;
                                                }
                                                var var2012: Int;
                                                var2012 = var1891 - var1887;
                                                var1891 = var2012;
                                                if (var2012 < 0) {
                                                    var1892 += var1893;
                                                    var1891 += var1882;
                                                }
                                            }
                                        } else {
                                            var var2018: Int;
                                            var2018 = var1639 + 1;
                                            for (var2019 in var1637...var2018) {
                                                var var2021: LevelMap;
                                                if (tracked19._level == null) {
                                                    var2021 = null;
                                                } else {
                                                    var2021 = tracked19._level.map;
                                                }
                                                var var2057: LevelMap;
                                                var var2063: Array<Int>;
                                                var var2064: Int;
                                                var var2066: Int;
                                                var var2068: Int;
                                                var var2112: Bool;
                                                if (var2019 >= 0 && var2019 < var2021.wid && var1892 >= 0 && var1892 < var2021.hei) {
                                                    var var2043: Bool;
                                                    if (var2019 >= 0 && var2019 < var2021.wid && var1892 >= 0 && var1892 < var2021.hei) {
                                                        var wid27: Int;
                                                        wid27 = var2021.wid;
                                                        var2043 = var2021.collisions[var2019 + var1892 * var2021.wid] & 1 != 0;
                                                    } else {
                                                        var2043 = true;
                                                    }
                                                    if (var2043) {
                                                        var wid28: Int;
                                                        wid28 = var2021.wid;
                                                        if (var2021.collisions[var2019 + var1892 * var2021.wid] & 4 == 0) {
                                                            if (false) {
                                                                if (tracked19._level == null) {
                                                                    var2057 = null;
                                                                } else {
                                                                    var2057 = tracked19._level.map;
                                                                }
                                                                if (var2019 >= 0 && var2019 < var2057.wid && var1892 >= 0 && var1892 < var2057.hei) {
                                                                    var2063 = var2057.collisions;
                                                                    var2064 = var2057.wid;
                                                                    var2066 = var2019 + var1892 * var2064;
                                                                    var2068 = var2063[var2066];
                                                                    if (var2068 & 8 != 0) {
                                                                        if (var2019 < 0 || var2019 >= var2057.wid || var1892 + 1 < 0 || var1892 + 1 >= var2057.hei || var2057.collisions[var2019 + (var1892 + 1) * var2057.wid] & 1 != 0) {
                                                                            var2112 = var2019 >= 0 && var2019 < var2057.wid && var1892 - 1 >= 0 && var1892 - 1 < var2057.hei && var2057.collisions[var2019 + (var1892 - 1) * var2057.wid] & 512 != 0;
                                                                        } else {
                                                                            var2112 = true;
                                                                        }
                                                                    } else {
                                                                        var2112 = false;
                                                                    }
                                                                } else {
                                                                    var2112 = false;
                                                                }
                                                            } else {
                                                                var2112 = false;
                                                            }
                                                        } else {
                                                            var2112 = true;
                                                        }
                                                    } else {
                                                        var2112 = true;
                                                    }
                                                } else {
                                                    if (false) {
                                                        if (tracked19._level == null) {
                                                            var2057 = null;
                                                        } else {
                                                            var2057 = tracked19._level.map;
                                                        }
                                                        if (var2019 >= 0 && var2019 < var2057.wid && var1892 >= 0 && var1892 < var2057.hei) {
                                                            var2063 = var2057.collisions;
                                                            var2064 = var2057.wid;
                                                            var2066 = var2019 + var1892 * var2064;
                                                            var2068 = var2063[var2066];
                                                            if (var2068 & 8 != 0) {
                                                                if (var2019 < 0 || var2019 >= var2057.wid || var1892 + 1 < 0 || var1892 + 1 >= var2057.hei || var2057.collisions[var2019 + (var1892 + 1) * var2057.wid] & 1 != 0) {
                                                                    var2112 = var2019 >= 0 && var2019 < var2057.wid && var1892 - 1 >= 0 && var1892 - 1 < var2057.hei && var2057.collisions[var2019 + (var1892 - 1) * var2057.wid] & 512 != 0;
                                                                } else {
                                                                    var2112 = true;
                                                                }
                                                            } else {
                                                                var2112 = false;
                                                            }
                                                        } else {
                                                            var2112 = false;
                                                        }
                                                    } else {
                                                        var2112 = false;
                                                    }
                                                }
                                                var var2122: Bool;
                                                if (!var2112) {
                                                    var var2114: LevelMap;
                                                    if (tracked19._level == null) {
                                                        var2114 = null;
                                                    } else {
                                                        var2114 = tracked19._level.map;
                                                    }
                                                    var var2116: Int;
                                                    var2116 = cast(null, Int);
                                                    var wid29: Int;
                                                    wid29 = var2114.wid;
                                                    var var2119: Int;
                                                    var2119 = var2019 + var1892 * var2114.wid;
                                                    if (var2119 >= var2114.fastSpots.length) {
                                                        var2122 = false;
                                                    } else {
                                                        var fastSpots9: Array<SpotFlags>;
                                                        fastSpots9 = cast var2114.fastSpots;
                                                        var var2125: SpotFlags;
                                                        var2125 = var2114.fastSpots[var2119];
                                                        if (var2125 != null) {
                                                            var var2129: Int;
                                                            if (var2116 > 31) {
                                                                var2129 = var2125.high;
                                                            } else {
                                                                var2129 = var2125.low;
                                                            }
                                                            var2122 = var2129 & 1 << var2116 != 0;
                                                        } else {
                                                            var2122 = false;
                                                        }
                                                    }
                                                } else {
                                                    var2122 = true;
                                                }
                                                if (!var2122) {
                                                    var1894 = false;
                                                    break;
                                                }
                                                var var2135: Int;
                                                var2135 = var1891 - var1887;
                                                var1891 = var2135;
                                                if (var2135 < 0) {
                                                    var1892 += var1893;
                                                    var1891 += var1882;
                                                }
                                            }
                                        }
                                        var1592 = var1894;
                                    }
                                } else {
                                    var var2139: Int;
                                    var2139 = var1601;
                                    var var2140: Int;
                                    var2140 = var1614;
                                    var var2141: Int;
                                    var2141 = var1623;
                                    var var2142: Int;
                                    var2142 = var1636;
                                    var var2143: ((Int, Int) -> Bool);
                                    if (false) {
                                        var2143 = tracked19.isPositionEmptyWithoutOneWay;
                                    } else {
                                        var2143 = tracked19.isPositionEmpty;
                                    }
                                    if (var2143(var1601, var1614) && var2143(var1623, var1636)) {
                                        var var2147: Int;
                                        var2147 = var1636 - var1614;
                                        var var2148: Int;
                                        var2148 = var1623 - var1601;
                                        var var2150: Int;
                                        var2150 = (var2147 < 0 ? -var2147 : var2147);
                                        var var2152: Int;
                                        var2152 = (var2148 < 0 ? -var2148 : var2148);
                                        var var2153: Bool;
                                        var2153 = var2150 > var2152;
                                        if (var2150 > var2152) {
                                            var2139 = var1614;
                                            var2140 = var1601;
                                            var2141 = var1636;
                                            var2142 = var1623;
                                        }
                                        if (var2141 < var2139) {
                                            var var2154: Int;
                                            var2154 = var2139;
                                            var2139 = var2141;
                                            var2141 = var2154;
                                            var var2155: Int;
                                            var2155 = var2140;
                                            var2140 = var2142;
                                            var2142 = var2155;
                                        }
                                        var var2156: Int;
                                        var2156 = var2141 - var2139;
                                        var var2157: Int;
                                        var2157 = var2142 - var2140;
                                        var var2161: Int;
                                        var2161 = Math.floor((var2142 - var2140 < 0 ? -var2157 : var2157));
                                        var var2165: Int;
                                        var2165 = Math.floor(var2156 / 2.0);
                                        var var2166: Int;
                                        var2166 = var2140;
                                        var var2167: Int;
                                        var2167 = (var2140 < var2142 ? 1 : -1);
                                        var var2168: Bool;
                                        var2168 = true;
                                        if (var2153) {
                                            var var2171: Int;
                                            var2171 = var2141 + 1;
                                            for (var2172 in var2139...var2171) {
                                                var var2173: Bool;
                                                var2173 = var2143(var2166, var2172);
                                                if (!var2173) {
                                                    var2168 = false;
                                                    break;
                                                }
                                                var var2175: Int;
                                                var2175 = var2165 - var2161;
                                                var2165 = var2175;
                                                if (var2175 < 0) {
                                                    var2166 += var2167;
                                                    var2165 += var2156;
                                                }
                                            }
                                        } else {
                                            var var2181: Int;
                                            var2181 = var2141 + 1;
                                            for (var2182 in var2139...var2181) {
                                                var var2183: Bool;
                                                var2183 = var2143(var2182, var2166);
                                                if (!var2183) {
                                                    var2168 = false;
                                                    break;
                                                }
                                                var var2185: Int;
                                                var2185 = var2165 - var2161;
                                                var2165 = var2185;
                                                if (var2185 < 0) {
                                                    var2166 += var2167;
                                                    var2165 += var2156;
                                                }
                                            }
                                        }
                                        var1592 = var2168;
                                    } else {
                                        var1592 = false;
                                    }
                                }
                            }
                        } else {
                            var1592 = false;
                        }
                        if (var1592) {
                            var newPoiX8: Float;
                            newPoiX8 = newPoi.x;
                            var e1Cx24: Int;
                            e1Cx24 = e1.cx;
                            var e1Cx25: Float;
                            e1Cx25 = e1.cx;
                            var e1Xr10: Float;
                            e1Xr10 = e1.xr;
                            newPoi.x = newPoiX8 + (e1Cx25 + e1.xr) * 24.0;
                            var newPoiY8: Float;
                            newPoiY8 = newPoi.y;
                            var e1Cy24: Int;
                            e1Cy24 = e1.cy;
                            var e1Cy25: Float;
                            e1Cy25 = e1.cy;
                            var e1Yr10: Float;
                            e1Yr10 = e1.yr;
                            var var2204: Float;
                            var2204 = (e1Cy25 + e1.yr) * 24.0;
                            var e1Hei10: Float;
                            e1Hei10 = e1.hei;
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
                                        var cx18: Int;
                                        cx18 = tracked20.cx;
                                        var cx19: Float;
                                        cx19 = tracked20.cx;
                                        var xr9: Float;
                                        xr9 = tracked20.xr;
                                        var var2223: Float;
                                        var2223 = cx19 + tracked20.xr;
                                        var e1Cx26: Int;
                                        e1Cx26 = e1.cx;
                                        var e1Cx27: Float;
                                        e1Cx27 = e1.cx;
                                        var e1Xr11: Float;
                                        e1Xr11 = e1.xr;
                                        var var2228: Float;
                                        var2228 = var2223 - (e1Cx27 + e1.xr);
                                        var cy15: Int;
                                        cy15 = tracked20.cy;
                                        var cy16: Float;
                                        cy16 = tracked20.cy;
                                        var yr9: Float;
                                        yr9 = tracked20.yr;
                                        var var2232: Float;
                                        var2232 = cy16 + tracked20.yr;
                                        var hei8: Float;
                                        hei8 = tracked20.hei;
                                        var var2235: Float;
                                        var2235 = var2232 - 0.020833333333333332 * tracked20.hei;
                                        var e1Cy26: Int;
                                        e1Cy26 = e1.cy;
                                        var e1Cy27: Float;
                                        e1Cy27 = e1.cy;
                                        var e1Yr11: Float;
                                        e1Yr11 = e1.yr;
                                        var var2239: Float;
                                        var2239 = e1Cy27 + e1.yr;
                                        var e1Hei11: Float;
                                        e1Hei11 = e1.hei;
                                        var var2242: Float;
                                        var2242 = var2239 - 0.020833333333333332 * e1.hei;
                                        var2218 = var2228 * var2228 + (var2235 - var2242) * (var2235 - var2242);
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
                                var is8: Bool;
                                is8 = Std.is(e1, en.inter.Door);
                                var var2279: Bool;
                                if (!is8 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                                    var2279 = false;
                                } else {
                                    var var2259: LevelMap;
                                    if (tracked21._level == null) {
                                        var2259 = null;
                                    } else {
                                        var2259 = tracked21._level.map;
                                    }
                                    var e1Cx28: Int;
                                    e1Cx28 = e1.cx;
                                    var e1Cy28: Int;
                                    e1Cy28 = e1.cy;
                                    if (e1Cx28 >= 0 && e1Cx28 < var2259.wid && e1Cy28 >= 0 && e1Cy28 < var2259.hei) {
                                        var wid30: Int;
                                        wid30 = var2259.wid;
                                        var2279 = var2259.collisions[e1Cx28 + e1Cy28 * var2259.wid] & 1 != 0;
                                    } else {
                                        var2279 = true;
                                    }
                                }
                                if (var2279) {
                                    var e1Cx29: Int;
                                    e1Cx29 = e1.cx;
                                    var var2282: Int;
                                    var2282 = (e1.cx : Int) - 1;
                                    var e1Cy29: Int;
                                    e1Cy29 = e1.cy;
                                    var2295 = tracked21.sightCheckCase(var2282, e1.cy, false, null) || tracked21.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                                } else {
                                    var cx20: Int;
                                    cx20 = tracked21.cx;
                                    var cx21: Float;
                                    cx21 = tracked21.cx;
                                    var xr10: Float;
                                    xr10 = tracked21.xr;
                                    var var2304: Int;
                                    var2304 = Std.int((cx21 + tracked21.xr) * 24.0 / 24.0);
                                    var cy17: Int;
                                    cy17 = tracked21.cy;
                                    var cy18: Float;
                                    cy18 = tracked21.cy;
                                    var yr10: Float;
                                    yr10 = tracked21.yr;
                                    var var2310: Float;
                                    var2310 = (cy18 + tracked21.yr) * 24.0;
                                    var hei9: Float;
                                    hei9 = tracked21.hei;
                                    var var2317: Int;
                                    var2317 = Std.int((var2310 - tracked21.hei * 0.5) / 24.0);
                                    var e1Cx30: Int;
                                    e1Cx30 = e1.cx;
                                    var e1Cx31: Float;
                                    e1Cx31 = e1.cx;
                                    var e1Xr12: Float;
                                    e1Xr12 = e1.xr;
                                    var var2326: Int;
                                    var2326 = Std.int((e1Cx31 + e1.xr) * 24.0 / 24.0);
                                    var e1Cy30: Int;
                                    e1Cy30 = e1.cy;
                                    var e1Cy31: Float;
                                    e1Cy31 = e1.cy;
                                    var e1Yr12: Float;
                                    e1Yr12 = e1.yr;
                                    var var2332: Float;
                                    var2332 = (e1Cy31 + e1.yr) * 24.0;
                                    var e1Hei12: Float;
                                    e1Hei12 = e1.hei;
                                    var var2339: Int;
                                    var2339 = Std.int((var2332 - e1.hei * 0.5) / 24.0);
                                    if (null != null) {
                                        var var2340: Int;
                                        var2340 = var2304;
                                        var var2341: Int;
                                        var2341 = var2317;
                                        var var2342: Int;
                                        var2342 = var2326;
                                        var var2343: Int;
                                        var2343 = var2339;
                                        var var2345: LevelMap;
                                        if (tracked21._level == null) {
                                            var2345 = null;
                                        } else {
                                            var2345 = tracked21._level.map;
                                        }
                                        var var2381: LevelMap;
                                        var var2387: Array<Int>;
                                        var var2388: Int;
                                        var var2390: Int;
                                        var var2392: Int;
                                        var var2436: Bool;
                                        if (var2304 >= 0 && var2304 < var2345.wid && var2317 >= 0 && var2317 < var2345.hei) {
                                            var var2367: Bool;
                                            if (var2304 >= 0 && var2304 < var2345.wid && var2317 >= 0 && var2317 < var2345.hei) {
                                                var wid31: Int;
                                                wid31 = var2345.wid;
                                                var2367 = var2345.collisions[var2304 + var2317 * var2345.wid] & 1 != 0;
                                            } else {
                                                var2367 = true;
                                            }
                                            if (var2367) {
                                                var wid32: Int;
                                                wid32 = var2345.wid;
                                                if (var2345.collisions[var2304 + var2317 * var2345.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (tracked21._level == null) {
                                                            var2381 = null;
                                                        } else {
                                                            var2381 = tracked21._level.map;
                                                        }
                                                        if (var2304 >= 0 && var2304 < var2381.wid && var2317 >= 0 && var2317 < var2381.hei) {
                                                            var2387 = var2381.collisions;
                                                            var2388 = var2381.wid;
                                                            var2390 = var2304 + var2317 * var2388;
                                                            if ((var2304 + var2317 * var2388 : UInt) >= (var2387.length : UInt)) {
                                                                var2392 = 0;
                                                            } else {
                                                                var2392 = var2387[var2390];
                                                            }
                                                            if (var2392 & 8 != 0) {
                                                                if (var2304 < 0 || var2304 >= var2381.wid || var2317 + 1 < 0 || var2317 + 1 >= var2381.hei || var2381.collisions[var2304 + (var2317 + 1) * var2381.wid] & 1 != 0) {
                                                                    var2436 = var2304 >= 0 && var2304 < var2381.wid && var2317 - 1 >= 0 && var2317 - 1 < var2381.hei && var2381.collisions[var2304 + (var2317 - 1) * var2381.wid] & 512 != 0;
                                                                } else {
                                                                    var2436 = true;
                                                                }
                                                            } else {
                                                                var2436 = false;
                                                            }
                                                        } else {
                                                            var2436 = false;
                                                        }
                                                    } else {
                                                        var2436 = false;
                                                    }
                                                } else {
                                                    var2436 = true;
                                                }
                                            } else {
                                                var2436 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (tracked21._level == null) {
                                                    var2381 = null;
                                                } else {
                                                    var2381 = tracked21._level.map;
                                                }
                                                if (var2304 >= 0 && var2304 < var2381.wid && var2317 >= 0 && var2317 < var2381.hei) {
                                                    var2387 = var2381.collisions;
                                                    var2388 = var2381.wid;
                                                    var2390 = var2304 + var2317 * var2388;
                                                    if ((var2304 + var2317 * var2388 : UInt) >= (var2387.length : UInt)) {
                                                        var2392 = 0;
                                                    } else {
                                                        var2392 = var2387[var2390];
                                                    }
                                                    if (var2392 & 8 != 0) {
                                                        if (var2304 < 0 || var2304 >= var2381.wid || var2317 + 1 < 0 || var2317 + 1 >= var2381.hei || var2381.collisions[var2304 + (var2317 + 1) * var2381.wid] & 1 != 0) {
                                                            var2436 = var2304 >= 0 && var2304 < var2381.wid && var2317 - 1 >= 0 && var2317 - 1 < var2381.hei && var2381.collisions[var2304 + (var2317 - 1) * var2381.wid] & 512 != 0;
                                                        } else {
                                                            var2436 = true;
                                                        }
                                                    } else {
                                                        var2436 = false;
                                                    }
                                                } else {
                                                    var2436 = false;
                                                }
                                            } else {
                                                var2436 = false;
                                            }
                                        }
                                        var var2446: Bool;
                                        if (!var2436) {
                                            var var2438: LevelMap;
                                            if (tracked21._level == null) {
                                                var2438 = null;
                                            } else {
                                                var2438 = tracked21._level.map;
                                            }
                                            var var2440: Int;
                                            var2440 = cast(null, Int);
                                            var wid33: Int;
                                            wid33 = var2438.wid;
                                            var var2443: Int;
                                            var2443 = var2304 + var2317 * var2438.wid;
                                            if (var2443 >= var2438.fastSpots.length) {
                                                var2446 = false;
                                            } else {
                                                var fastSpots10: Array<SpotFlags>;
                                                fastSpots10 = cast var2438.fastSpots;
                                                var var2449: SpotFlags;
                                                var2449 = var2438.fastSpots[var2443];
                                                if (var2449 != null) {
                                                    var var2453: Int;
                                                    if (var2440 > 31) {
                                                        var2453 = var2449.high;
                                                    } else {
                                                        var2453 = var2449.low;
                                                    }
                                                    var2446 = var2453 & 1 << var2440 != 0;
                                                } else {
                                                    var2446 = false;
                                                }
                                            }
                                        } else {
                                            var2446 = true;
                                        }
                                        var var2573: Bool;
                                        if (var2446) {
                                            var var2459: LevelMap;
                                            if (tracked21._level == null) {
                                                var2459 = null;
                                            } else {
                                                var2459 = tracked21._level.map;
                                            }
                                            var var2495: LevelMap;
                                            var var2501: Array<Int>;
                                            var var2502: Int;
                                            var var2504: Int;
                                            var var2506: Int;
                                            var var2550: Bool;
                                            if (var2326 >= 0 && var2326 < var2459.wid && var2339 >= 0 && var2339 < var2459.hei) {
                                                var var2481: Bool;
                                                if (var2326 >= 0 && var2326 < var2459.wid && var2339 >= 0 && var2339 < var2459.hei) {
                                                    var wid34: Int;
                                                    wid34 = var2459.wid;
                                                    var2481 = var2459.collisions[var2326 + var2339 * var2459.wid] & 1 != 0;
                                                } else {
                                                    var2481 = true;
                                                }
                                                if (var2481) {
                                                    var wid35: Int;
                                                    wid35 = var2459.wid;
                                                    if (var2459.collisions[var2326 + var2339 * var2459.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (tracked21._level == null) {
                                                                var2495 = null;
                                                            } else {
                                                                var2495 = tracked21._level.map;
                                                            }
                                                            if (var2326 >= 0 && var2326 < var2495.wid && var2339 >= 0 && var2339 < var2495.hei) {
                                                                var2501 = var2495.collisions;
                                                                var2502 = var2495.wid;
                                                                var2504 = var2326 + var2339 * var2502;
                                                                if ((var2326 + var2339 * var2502 : UInt) >= (var2501.length : UInt)) {
                                                                    var2506 = 0;
                                                                } else {
                                                                    var2506 = var2501[var2504];
                                                                }
                                                                if (var2506 & 8 != 0) {
                                                                    if (var2326 < 0 || var2326 >= var2495.wid || var2339 + 1 < 0 || var2339 + 1 >= var2495.hei || var2495.collisions[var2326 + (var2339 + 1) * var2495.wid] & 1 != 0) {
                                                                        var2550 = var2326 >= 0 && var2326 < var2495.wid && var2339 - 1 >= 0 && var2339 - 1 < var2495.hei && var2495.collisions[var2326 + (var2339 - 1) * var2495.wid] & 512 != 0;
                                                                    } else {
                                                                        var2550 = true;
                                                                    }
                                                                } else {
                                                                    var2550 = false;
                                                                }
                                                            } else {
                                                                var2550 = false;
                                                            }
                                                        } else {
                                                            var2550 = false;
                                                        }
                                                    } else {
                                                        var2550 = true;
                                                    }
                                                } else {
                                                    var2550 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (tracked21._level == null) {
                                                        var2495 = null;
                                                    } else {
                                                        var2495 = tracked21._level.map;
                                                    }
                                                    if (var2326 >= 0 && var2326 < var2495.wid && var2339 >= 0 && var2339 < var2495.hei) {
                                                        var2501 = var2495.collisions;
                                                        var2502 = var2495.wid;
                                                        var2504 = var2326 + var2339 * var2502;
                                                        if ((var2326 + var2339 * var2502 : UInt) >= (var2501.length : UInt)) {
                                                            var2506 = 0;
                                                        } else {
                                                            var2506 = var2501[var2504];
                                                        }
                                                        if (var2506 & 8 != 0) {
                                                            if (var2326 < 0 || var2326 >= var2495.wid || var2339 + 1 < 0 || var2339 + 1 >= var2495.hei || var2495.collisions[var2326 + (var2339 + 1) * var2495.wid] & 1 != 0) {
                                                                var2550 = var2326 >= 0 && var2326 < var2495.wid && var2339 - 1 >= 0 && var2339 - 1 < var2495.hei && var2495.collisions[var2326 + (var2339 - 1) * var2495.wid] & 512 != 0;
                                                            } else {
                                                                var2550 = true;
                                                            }
                                                        } else {
                                                            var2550 = false;
                                                        }
                                                    } else {
                                                        var2550 = false;
                                                    }
                                                } else {
                                                    var2550 = false;
                                                }
                                            }
                                            var var2560: Bool;
                                            if (!var2550) {
                                                var var2552: LevelMap;
                                                if (tracked21._level == null) {
                                                    var2552 = null;
                                                } else {
                                                    var2552 = tracked21._level.map;
                                                }
                                                var var2554: Int;
                                                var2554 = cast(null, Int);
                                                var wid36: Int;
                                                wid36 = var2552.wid;
                                                var var2557: Int;
                                                var2557 = var2326 + var2339 * var2552.wid;
                                                if (var2557 >= var2552.fastSpots.length) {
                                                    var2560 = false;
                                                } else {
                                                    var fastSpots11: Array<SpotFlags>;
                                                    fastSpots11 = cast var2552.fastSpots;
                                                    var var2563: SpotFlags;
                                                    var2563 = var2552.fastSpots[var2557];
                                                    if (var2563 != null) {
                                                        var var2567: Int;
                                                        if (var2554 > 31) {
                                                            var2567 = var2563.high;
                                                        } else {
                                                            var2567 = var2563.low;
                                                        }
                                                        var2560 = var2567 & 1 << var2554 != 0;
                                                    } else {
                                                        var2560 = false;
                                                    }
                                                }
                                            } else {
                                                var2560 = true;
                                            }
                                            var2573 = !var2560;
                                        } else {
                                            var2573 = true;
                                        }
                                        if (var2573) {
                                            var2295 = false;
                                        } else {
                                            var var2576: Int;
                                            var2576 = var2339 - var2317;
                                            var var2577: Int;
                                            var2577 = var2326 - var2304;
                                            var var2579: Int;
                                            var2579 = (var2576 < 0 ? -var2576 : var2576);
                                            var var2581: Int;
                                            var2581 = (var2577 < 0 ? -var2577 : var2577);
                                            var var2582: Bool;
                                            var2582 = var2579 > var2581;
                                            if (var2579 > var2581) {
                                                var2340 = var2317;
                                                var2341 = var2304;
                                                var2342 = var2339;
                                                var2343 = var2326;
                                            }
                                            if (var2342 < var2340) {
                                                var var2583: Int;
                                                var2583 = var2340;
                                                var2340 = var2342;
                                                var2342 = var2583;
                                                var var2584: Int;
                                                var2584 = var2341;
                                                var2341 = var2343;
                                                var2343 = var2584;
                                            }
                                            var var2585: Int;
                                            var2585 = var2342 - var2340;
                                            var var2586: Int;
                                            var2586 = var2343 - var2341;
                                            var var2590: Int;
                                            var2590 = Math.floor((var2343 - var2341 < 0 ? -var2586 : var2586));
                                            var var2594: Int;
                                            var2594 = Math.floor(var2585 / 2.0);
                                            var var2595: Int;
                                            var2595 = var2341;
                                            var var2596: Int;
                                            var2596 = (var2341 < var2343 ? 1 : -1);
                                            var var2597: Bool;
                                            var2597 = true;
                                            if (var2582) {
                                                var var2600: Int;
                                                var2600 = var2342 + 1;
                                                for (var2601 in var2340...var2600) {
                                                    var var2603: LevelMap;
                                                    if (tracked21._level == null) {
                                                        var2603 = null;
                                                    } else {
                                                        var2603 = tracked21._level.map;
                                                    }
                                                    var var2639: LevelMap;
                                                    var var2645: Array<Int>;
                                                    var var2646: Int;
                                                    var var2648: Int;
                                                    var var2650: Int;
                                                    var var141: Bool;
                                                    if (var2595 >= 0 && var2595 < var2603.wid && var2601 >= 0 && var2601 < var2603.hei) {
                                                        var var2625: Bool;
                                                        if (var2595 >= 0 && var2595 < var2603.wid && var2601 >= 0 && var2601 < var2603.hei) {
                                                            var wid37: Int;
                                                            wid37 = var2603.wid;
                                                            var2625 = var2603.collisions[var2595 + var2601 * var2603.wid] & 1 != 0;
                                                        } else {
                                                            var2625 = true;
                                                        }
                                                        if (var2625) {
                                                            var wid38: Int;
                                                            wid38 = var2603.wid;
                                                            if (var2603.collisions[var2595 + var2601 * var2603.wid] & 4 == 0) {
                                                                if (false) {
                                                                    if (tracked21._level == null) {
                                                                        var2639 = null;
                                                                    } else {
                                                                        var2639 = tracked21._level.map;
                                                                    }
                                                                    if (var2595 >= 0 && var2595 < var2639.wid && var2601 >= 0 && var2601 < var2639.hei) {
                                                                        var2645 = var2639.collisions;
                                                                        var2646 = var2639.wid;
                                                                        var2648 = var2595 + var2601 * var2646;
                                                                        var2650 = var2645[var2648];
                                                                        if (var2650 & 8 != 0) {
                                                                            if (var2595 < 0 || var2595 >= var2639.wid || var2601 + 1 < 0 || var2601 + 1 >= var2639.hei || var2639.collisions[var2595 + (var2601 + 1) * var2639.wid] & 1 != 0) {
                                                                                var141 = var2595 >= 0 && var2595 < var2639.wid && var2601 - 1 >= 0 && var2601 - 1 < var2639.hei && var2639.collisions[var2595 + (var2601 - 1) * var2639.wid] & 512 != 0;
                                                                            } else {
                                                                                var141 = true;
                                                                            }
                                                                        } else {
                                                                            var141 = false;
                                                                        }
                                                                    } else {
                                                                        var141 = false;
                                                                    }
                                                                } else {
                                                                    var141 = false;
                                                                }
                                                            } else {
                                                                var141 = true;
                                                            }
                                                        } else {
                                                            var141 = true;
                                                        }
                                                    } else {
                                                        if (false) {
                                                            if (tracked21._level == null) {
                                                                var2639 = null;
                                                            } else {
                                                                var2639 = tracked21._level.map;
                                                            }
                                                            if (var2595 >= 0 && var2595 < var2639.wid && var2601 >= 0 && var2601 < var2639.hei) {
                                                                var2645 = var2639.collisions;
                                                                var2646 = var2639.wid;
                                                                var2648 = var2595 + var2601 * var2646;
                                                                var2650 = var2645[var2648];
                                                                if (var2650 & 8 != 0) {
                                                                    if (var2595 < 0 || var2595 >= var2639.wid || var2601 + 1 < 0 || var2601 + 1 >= var2639.hei || var2639.collisions[var2595 + (var2601 + 1) * var2639.wid] & 1 != 0) {
                                                                        var141 = var2595 >= 0 && var2595 < var2639.wid && var2601 - 1 >= 0 && var2601 - 1 < var2639.hei && var2639.collisions[var2595 + (var2601 - 1) * var2639.wid] & 512 != 0;
                                                                    } else {
                                                                        var141 = true;
                                                                    }
                                                                } else {
                                                                    var141 = false;
                                                                }
                                                            } else {
                                                                var141 = false;
                                                            }
                                                        } else {
                                                            var141 = false;
                                                        }
                                                    }
                                                    var var142: Bool;
                                                    if (!var141) {
                                                        var var2695: LevelMap;
                                                        if (tracked21._level == null) {
                                                            var2695 = null;
                                                        } else {
                                                            var2695 = tracked21._level.map;
                                                        }
                                                        var var2697: Int;
                                                        var2697 = cast(null, Int);
                                                        var wid39: Int;
                                                        wid39 = var2695.wid;
                                                        var var2700: Int;
                                                        var2700 = var2595 + var2601 * var2695.wid;
                                                        if (var2700 >= var2695.fastSpots.length) {
                                                            var142 = false;
                                                        } else {
                                                            var fastSpots12: Array<SpotFlags>;
                                                            fastSpots12 = cast var2695.fastSpots;
                                                            var var2705: SpotFlags;
                                                            var2705 = var2695.fastSpots[var2700];
                                                            if (var2705 != null) {
                                                                var var2709: Int;
                                                                if (var2697 > 31) {
                                                                    var2709 = var2705.high;
                                                                } else {
                                                                    var2709 = var2705.low;
                                                                }
                                                                var142 = var2709 & 1 << var2697 != 0;
                                                            } else {
                                                                var142 = false;
                                                            }
                                                        }
                                                    } else {
                                                        var142 = true;
                                                    }
                                                    if (!var142) {
                                                        var2597 = false;
                                                        break;
                                                    }
                                                    var var2715: Int;
                                                    var2715 = var2594 - var2590;
                                                    var2594 = var2715;
                                                    if (var2715 < 0) {
                                                        var2595 += var2596;
                                                        var2594 += var2585;
                                                    }
                                                }
                                            } else {
                                                var var2721: Int;
                                                var2721 = var2342 + 1;
                                                for (var2722 in var2340...var2721) {
                                                    var var2724: LevelMap;
                                                    if (tracked21._level == null) {
                                                        var2724 = null;
                                                    } else {
                                                        var2724 = tracked21._level.map;
                                                    }
                                                    var var2760: LevelMap;
                                                    var var2766: Array<Int>;
                                                    var var2767: Int;
                                                    var var2769: Int;
                                                    var var2771: Int;
                                                    var var2815: Bool;
                                                    if (var2722 >= 0 && var2722 < var2724.wid && var2595 >= 0 && var2595 < var2724.hei) {
                                                        var var2746: Bool;
                                                        if (var2722 >= 0 && var2722 < var2724.wid && var2595 >= 0 && var2595 < var2724.hei) {
                                                            var wid40: Int;
                                                            wid40 = var2724.wid;
                                                            var2746 = var2724.collisions[var2722 + var2595 * var2724.wid] & 1 != 0;
                                                        } else {
                                                            var2746 = true;
                                                        }
                                                        if (var2746) {
                                                            var wid41: Int;
                                                            wid41 = var2724.wid;
                                                            if (var2724.collisions[var2722 + var2595 * var2724.wid] & 4 == 0) {
                                                                if (false) {
                                                                    if (tracked21._level == null) {
                                                                        var2760 = null;
                                                                    } else {
                                                                        var2760 = tracked21._level.map;
                                                                    }
                                                                    if (var2722 >= 0 && var2722 < var2760.wid && var2595 >= 0 && var2595 < var2760.hei) {
                                                                        var2766 = var2760.collisions;
                                                                        var2767 = var2760.wid;
                                                                        var2769 = var2722 + var2595 * var2767;
                                                                        var2771 = var2766[var2769];
                                                                        if (var2771 & 8 != 0) {
                                                                            if (var2722 < 0 || var2722 >= var2760.wid || var2595 + 1 < 0 || var2595 + 1 >= var2760.hei || var2760.collisions[var2722 + (var2595 + 1) * var2760.wid] & 1 != 0) {
                                                                                var2815 = var2722 >= 0 && var2722 < var2760.wid && var2595 - 1 >= 0 && var2595 - 1 < var2760.hei && var2760.collisions[var2722 + (var2595 - 1) * var2760.wid] & 512 != 0;
                                                                            } else {
                                                                                var2815 = true;
                                                                            }
                                                                        } else {
                                                                            var2815 = false;
                                                                        }
                                                                    } else {
                                                                        var2815 = false;
                                                                    }
                                                                } else {
                                                                    var2815 = false;
                                                                }
                                                            } else {
                                                                var2815 = true;
                                                            }
                                                        } else {
                                                            var2815 = true;
                                                        }
                                                    } else {
                                                        if (false) {
                                                            if (tracked21._level == null) {
                                                                var2760 = null;
                                                            } else {
                                                                var2760 = tracked21._level.map;
                                                            }
                                                            if (var2722 >= 0 && var2722 < var2760.wid && var2595 >= 0 && var2595 < var2760.hei) {
                                                                var2766 = var2760.collisions;
                                                                var2767 = var2760.wid;
                                                                var2769 = var2722 + var2595 * var2767;
                                                                var2771 = var2766[var2769];
                                                                if (var2771 & 8 != 0) {
                                                                    if (var2722 < 0 || var2722 >= var2760.wid || var2595 + 1 < 0 || var2595 + 1 >= var2760.hei || var2760.collisions[var2722 + (var2595 + 1) * var2760.wid] & 1 != 0) {
                                                                        var2815 = var2722 >= 0 && var2722 < var2760.wid && var2595 - 1 >= 0 && var2595 - 1 < var2760.hei && var2760.collisions[var2722 + (var2595 - 1) * var2760.wid] & 512 != 0;
                                                                    } else {
                                                                        var2815 = true;
                                                                    }
                                                                } else {
                                                                    var2815 = false;
                                                                }
                                                            } else {
                                                                var2815 = false;
                                                            }
                                                        } else {
                                                            var2815 = false;
                                                        }
                                                    }
                                                    var var2825: Bool;
                                                    if (!var2815) {
                                                        var var2817: LevelMap;
                                                        if (tracked21._level == null) {
                                                            var2817 = null;
                                                        } else {
                                                            var2817 = tracked21._level.map;
                                                        }
                                                        var var2819: Int;
                                                        var2819 = cast(null, Int);
                                                        var wid42: Int;
                                                        wid42 = var2817.wid;
                                                        var var2822: Int;
                                                        var2822 = var2722 + var2595 * var2817.wid;
                                                        if (var2822 >= var2817.fastSpots.length) {
                                                            var2825 = false;
                                                        } else {
                                                            var fastSpots13: Array<SpotFlags>;
                                                            fastSpots13 = cast var2817.fastSpots;
                                                            var var2828: SpotFlags;
                                                            var2828 = var2817.fastSpots[var2822];
                                                            if (var2828 != null) {
                                                                var var2832: Int;
                                                                if (var2819 > 31) {
                                                                    var2832 = var2828.high;
                                                                } else {
                                                                    var2832 = var2828.low;
                                                                }
                                                                var2825 = var2832 & 1 << var2819 != 0;
                                                            } else {
                                                                var2825 = false;
                                                            }
                                                        }
                                                    } else {
                                                        var2825 = true;
                                                    }
                                                    if (!var2825) {
                                                        var2597 = false;
                                                        break;
                                                    }
                                                    var var2838: Int;
                                                    var2838 = var2594 - var2590;
                                                    var2594 = var2838;
                                                    if (var2838 < 0) {
                                                        var2595 += var2596;
                                                        var2594 += var2585;
                                                    }
                                                }
                                            }
                                            var2295 = var2597;
                                        }
                                    } else {
                                        var var2842: Int;
                                        var2842 = var2304;
                                        var var2843: Int;
                                        var2843 = var2317;
                                        var var2844: Int;
                                        var2844 = var2326;
                                        var var2845: Int;
                                        var2845 = var2339;
                                        var var2846: ((Int, Int) -> Bool);
                                        if (false) {
                                            var2846 = tracked21.isPositionEmptyWithoutOneWay;
                                        } else {
                                            var2846 = tracked21.isPositionEmpty;
                                        }
                                        if (var2846(var2304, var2317) && var2846(var2326, var2339)) {
                                            var var2850: Int;
                                            var2850 = var2339 - var2317;
                                            var var2851: Int;
                                            var2851 = var2326 - var2304;
                                            var var2853: Int;
                                            var2853 = (var2850 < 0 ? -var2850 : var2850);
                                            var var2855: Int;
                                            var2855 = (var2851 < 0 ? -var2851 : var2851);
                                            var var2856: Bool;
                                            var2856 = var2853 > var2855;
                                            if (var2853 > var2855) {
                                                var2842 = var2317;
                                                var2843 = var2304;
                                                var2844 = var2339;
                                                var2845 = var2326;
                                            }
                                            if (var2844 < var2842) {
                                                var var2857: Int;
                                                var2857 = var2842;
                                                var2842 = var2844;
                                                var2844 = var2857;
                                                var var2858: Int;
                                                var2858 = var2843;
                                                var2843 = var2845;
                                                var2845 = var2858;
                                            }
                                            var var2859: Int;
                                            var2859 = var2844 - var2842;
                                            var var2860: Int;
                                            var2860 = var2845 - var2843;
                                            var var2864: Int;
                                            var2864 = Math.floor((var2845 - var2843 < 0 ? -var2860 : var2860));
                                            var var2868: Int;
                                            var2868 = Math.floor(var2859 / 2.0);
                                            var var2869: Int;
                                            var2869 = var2843;
                                            var var2870: Int;
                                            var2870 = (var2843 < var2845 ? 1 : -1);
                                            var var2871: Bool;
                                            var2871 = true;
                                            if (var2856) {
                                                var var2874: Int;
                                                var2874 = var2844 + 1;
                                                for (var2875 in var2842...var2874) {
                                                    var var2876: Bool;
                                                    var2876 = var2846(var2869, var2875);
                                                    if (!var2876) {
                                                        var2871 = false;
                                                        break;
                                                    }
                                                    var var2878: Int;
                                                    var2878 = var2868 - var2864;
                                                    var2868 = var2878;
                                                    if (var2878 < 0) {
                                                        var2869 += var2870;
                                                        var2868 += var2859;
                                                    }
                                                }
                                            } else {
                                                var var2884: Int;
                                                var2884 = var2844 + 1;
                                                for (var2885 in var2842...var2884) {
                                                    var var2886: Bool;
                                                    var2886 = var2846(var2885, var2869);
                                                    if (!var2886) {
                                                        var2871 = false;
                                                        break;
                                                    }
                                                    var var2888: Int;
                                                    var2888 = var2868 - var2864;
                                                    var2868 = var2888;
                                                    if (var2888 < 0) {
                                                        var2869 += var2870;
                                                        var2868 += var2859;
                                                    }
                                                }
                                            }
                                            var2295 = var2871;
                                        } else {
                                            var2295 = false;
                                        }
                                    }
                                }
                            } else {
                                var2295 = false;
                            }
                            if (var2295) {
                                var newPoiX9: Float;
                                newPoiX9 = newPoi.x;
                                var e1Cx32: Int;
                                e1Cx32 = e1.cx;
                                var e1Cx33: Float;
                                e1Cx33 = e1.cx;
                                var e1Xr13: Float;
                                e1Xr13 = e1.xr;
                                newPoi.x = newPoiX9 + (e1Cx33 + e1.xr) * 24.0;
                                var newPoiY9: Float;
                                newPoiY9 = newPoi.y;
                                var e1Cy32: Int;
                                e1Cy32 = e1.cy;
                                var e1Cy33: Float;
                                e1Cy33 = e1.cy;
                                var e1Yr13: Float;
                                e1Yr13 = e1.yr;
                                var var2907: Float;
                                var2907 = (e1Cy33 + e1.yr) * 24.0;
                                var e1Hei13: Float;
                                e1Hei13 = e1.hei;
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
                                            var cx22: Int;
                                            cx22 = tracked22.cx;
                                            var cx23: Float;
                                            cx23 = tracked22.cx;
                                            var xr11: Float;
                                            xr11 = tracked22.xr;
                                            var var2925: Float;
                                            var2925 = cx23 + tracked22.xr;
                                            var e1Cx34: Int;
                                            e1Cx34 = e1.cx;
                                            var e1Cx35: Float;
                                            e1Cx35 = e1.cx;
                                            var e1Xr14: Float;
                                            e1Xr14 = e1.xr;
                                            var var2930: Float;
                                            var2930 = var2925 - (e1Cx35 + e1.xr);
                                            var cy19: Int;
                                            cy19 = tracked22.cy;
                                            var cy20: Float;
                                            cy20 = tracked22.cy;
                                            var yr11: Float;
                                            yr11 = tracked22.yr;
                                            var var2934: Float;
                                            var2934 = cy20 + tracked22.yr;
                                            var hei10: Float;
                                            hei10 = tracked22.hei;
                                            var var2937: Float;
                                            var2937 = var2934 - 0.020833333333333332 * tracked22.hei;
                                            var e1Cy34: Int;
                                            e1Cy34 = e1.cy;
                                            var e1Cy35: Float;
                                            e1Cy35 = e1.cy;
                                            var e1Yr14: Float;
                                            e1Yr14 = e1.yr;
                                            var var2941: Float;
                                            var2941 = e1Cy35 + e1.yr;
                                            var e1Hei14: Float;
                                            e1Hei14 = e1.hei;
                                            var var2944: Float;
                                            var2944 = var2941 - 0.020833333333333332 * e1.hei;
                                            var2920 = var2930 * var2930 + (var2937 - var2944) * (var2937 - var2944);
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
                                    var is10: Bool;
                                    is10 = Std.is(e1, en.inter.Door);
                                    var var2981: Bool;
                                    if (!is10 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                                        var2981 = false;
                                    } else {
                                        var var2961: LevelMap;
                                        if (tracked23._level == null) {
                                            var2961 = null;
                                        } else {
                                            var2961 = tracked23._level.map;
                                        }
                                        var e1Cx36: Int;
                                        e1Cx36 = e1.cx;
                                        var e1Cy36: Int;
                                        e1Cy36 = e1.cy;
                                        if (e1Cx36 >= 0 && e1Cx36 < var2961.wid && e1Cy36 >= 0 && e1Cy36 < var2961.hei) {
                                            var wid43: Int;
                                            wid43 = var2961.wid;
                                            var2981 = var2961.collisions[e1Cx36 + e1Cy36 * var2961.wid] & 1 != 0;
                                        } else {
                                            var2981 = true;
                                        }
                                    }
                                    if (var2981) {
                                        var e1Cx37: Int;
                                        e1Cx37 = e1.cx;
                                        var var2984: Int;
                                        var2984 = (e1.cx : Int) - 1;
                                        var e1Cy37: Int;
                                        e1Cy37 = e1.cy;
                                        var2997 = tracked23.sightCheckCase(var2984, e1.cy, false, null) || tracked23.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                                    } else {
                                        var cx24: Int;
                                        cx24 = tracked23.cx;
                                        var cx25: Float;
                                        cx25 = tracked23.cx;
                                        var xr12: Float;
                                        xr12 = tracked23.xr;
                                        var var3006: Int;
                                        var3006 = Std.int((cx25 + tracked23.xr) * 24.0 / 24.0);
                                        var cy21: Int;
                                        cy21 = tracked23.cy;
                                        var cy22: Float;
                                        cy22 = tracked23.cy;
                                        var yr12: Float;
                                        yr12 = tracked23.yr;
                                        var var3012: Float;
                                        var3012 = (cy22 + tracked23.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = tracked23.hei;
                                        var var3019: Int;
                                        var3019 = Std.int((var3012 - tracked23.hei * 0.5) / 24.0);
                                        var e1Cx38: Int;
                                        e1Cx38 = e1.cx;
                                        var e1Cx39: Float;
                                        e1Cx39 = e1.cx;
                                        var e1Xr15: Float;
                                        e1Xr15 = e1.xr;
                                        var var3028: Int;
                                        var3028 = Std.int((e1Cx39 + e1.xr) * 24.0 / 24.0);
                                        var e1Cy38: Int;
                                        e1Cy38 = e1.cy;
                                        var e1Cy39: Float;
                                        e1Cy39 = e1.cy;
                                        var e1Yr15: Float;
                                        e1Yr15 = e1.yr;
                                        var var3034: Float;
                                        var3034 = (e1Cy39 + e1.yr) * 24.0;
                                        var e1Hei15: Float;
                                        e1Hei15 = e1.hei;
                                        var var3041: Int;
                                        var3041 = Std.int((var3034 - e1.hei * 0.5) / 24.0);
                                        if (null != null) {
                                            var var3042: Int;
                                            var3042 = var3006;
                                            var var3043: Int;
                                            var3043 = var3019;
                                            var var3044: Int;
                                            var3044 = var3028;
                                            var var3045: Int;
                                            var3045 = var3041;
                                            var var3047: LevelMap;
                                            if (tracked23._level == null) {
                                                var3047 = null;
                                            } else {
                                                var3047 = tracked23._level.map;
                                            }
                                            var var3083: LevelMap;
                                            var var3089: Array<Int>;
                                            var var3090: Int;
                                            var var3092: Int;
                                            var var3094: Int;
                                            var var3138: Bool;
                                            if (var3006 >= 0 && var3006 < var3047.wid && var3019 >= 0 && var3019 < var3047.hei) {
                                                var var3069: Bool;
                                                if (var3006 >= 0 && var3006 < var3047.wid && var3019 >= 0 && var3019 < var3047.hei) {
                                                    var wid44: Int;
                                                    wid44 = var3047.wid;
                                                    var3069 = var3047.collisions[var3006 + var3019 * var3047.wid] & 1 != 0;
                                                } else {
                                                    var3069 = true;
                                                }
                                                if (var3069) {
                                                    var wid45: Int;
                                                    wid45 = var3047.wid;
                                                    if (var3047.collisions[var3006 + var3019 * var3047.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (tracked23._level == null) {
                                                                var3083 = null;
                                                            } else {
                                                                var3083 = tracked23._level.map;
                                                            }
                                                            if (var3006 >= 0 && var3006 < var3083.wid && var3019 >= 0 && var3019 < var3083.hei) {
                                                                var3089 = var3083.collisions;
                                                                var3090 = var3083.wid;
                                                                var3092 = var3006 + var3019 * var3090;
                                                                if ((var3006 + var3019 * var3090 : UInt) >= (var3089.length : UInt)) {
                                                                    var3094 = 0;
                                                                } else {
                                                                    var3094 = var3089[var3092];
                                                                }
                                                                if (var3094 & 8 != 0) {
                                                                    if (var3006 < 0 || var3006 >= var3083.wid || var3019 + 1 < 0 || var3019 + 1 >= var3083.hei || var3083.collisions[var3006 + (var3019 + 1) * var3083.wid] & 1 != 0) {
                                                                        var3138 = var3006 >= 0 && var3006 < var3083.wid && var3019 - 1 >= 0 && var3019 - 1 < var3083.hei && var3083.collisions[var3006 + (var3019 - 1) * var3083.wid] & 512 != 0;
                                                                    } else {
                                                                        var3138 = true;
                                                                    }
                                                                } else {
                                                                    var3138 = false;
                                                                }
                                                            } else {
                                                                var3138 = false;
                                                            }
                                                        } else {
                                                            var3138 = false;
                                                        }
                                                    } else {
                                                        var3138 = true;
                                                    }
                                                } else {
                                                    var3138 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (tracked23._level == null) {
                                                        var3083 = null;
                                                    } else {
                                                        var3083 = tracked23._level.map;
                                                    }
                                                    if (var3006 >= 0 && var3006 < var3083.wid && var3019 >= 0 && var3019 < var3083.hei) {
                                                        var3089 = var3083.collisions;
                                                        var3090 = var3083.wid;
                                                        var3092 = var3006 + var3019 * var3090;
                                                        if ((var3006 + var3019 * var3090 : UInt) >= (var3089.length : UInt)) {
                                                            var3094 = 0;
                                                        } else {
                                                            var3094 = var3089[var3092];
                                                        }
                                                        if (var3094 & 8 != 0) {
                                                            if (var3006 < 0 || var3006 >= var3083.wid || var3019 + 1 < 0 || var3019 + 1 >= var3083.hei || var3083.collisions[var3006 + (var3019 + 1) * var3083.wid] & 1 != 0) {
                                                                var3138 = var3006 >= 0 && var3006 < var3083.wid && var3019 - 1 >= 0 && var3019 - 1 < var3083.hei && var3083.collisions[var3006 + (var3019 - 1) * var3083.wid] & 512 != 0;
                                                            } else {
                                                                var3138 = true;
                                                            }
                                                        } else {
                                                            var3138 = false;
                                                        }
                                                    } else {
                                                        var3138 = false;
                                                    }
                                                } else {
                                                    var3138 = false;
                                                }
                                            }
                                            var var3148: Bool;
                                            if (!var3138) {
                                                var var3140: LevelMap;
                                                if (tracked23._level == null) {
                                                    var3140 = null;
                                                } else {
                                                    var3140 = tracked23._level.map;
                                                }
                                                var var3142: Int;
                                                var3142 = cast(null, Int);
                                                var wid46: Int;
                                                wid46 = var3140.wid;
                                                var var3145: Int;
                                                var3145 = var3006 + var3019 * var3140.wid;
                                                if (var3145 >= var3140.fastSpots.length) {
                                                    var3148 = false;
                                                } else {
                                                    var fastSpots14: Array<SpotFlags>;
                                                    fastSpots14 = cast var3140.fastSpots;
                                                    var var3151: SpotFlags;
                                                    var3151 = var3140.fastSpots[var3145];
                                                    if (var3151 != null) {
                                                        var var3155: Int;
                                                        if (var3142 > 31) {
                                                            var3155 = var3151.high;
                                                        } else {
                                                            var3155 = var3151.low;
                                                        }
                                                        var3148 = var3155 & 1 << var3142 != 0;
                                                    } else {
                                                        var3148 = false;
                                                    }
                                                }
                                            } else {
                                                var3148 = true;
                                            }
                                            var var3275: Bool;
                                            if (var3148) {
                                                var var3161: LevelMap;
                                                if (tracked23._level == null) {
                                                    var3161 = null;
                                                } else {
                                                    var3161 = tracked23._level.map;
                                                }
                                                var var3197: LevelMap;
                                                var var3203: Array<Int>;
                                                var var3204: Int;
                                                var var3206: Int;
                                                var var3208: Int;
                                                var var3252: Bool;
                                                if (var3028 >= 0 && var3028 < var3161.wid && var3041 >= 0 && var3041 < var3161.hei) {
                                                    var var3183: Bool;
                                                    if (var3028 >= 0 && var3028 < var3161.wid && var3041 >= 0 && var3041 < var3161.hei) {
                                                        var wid47: Int;
                                                        wid47 = var3161.wid;
                                                        var3183 = var3161.collisions[var3028 + var3041 * var3161.wid] & 1 != 0;
                                                    } else {
                                                        var3183 = true;
                                                    }
                                                    if (var3183) {
                                                        var wid48: Int;
                                                        wid48 = var3161.wid;
                                                        if (var3161.collisions[var3028 + var3041 * var3161.wid] & 4 == 0) {
                                                            if (false) {
                                                                if (tracked23._level == null) {
                                                                    var3197 = null;
                                                                } else {
                                                                    var3197 = tracked23._level.map;
                                                                }
                                                                if (var3028 >= 0 && var3028 < var3197.wid && var3041 >= 0 && var3041 < var3197.hei) {
                                                                    var3203 = var3197.collisions;
                                                                    var3204 = var3197.wid;
                                                                    var3206 = var3028 + var3041 * var3204;
                                                                    if ((var3028 + var3041 * var3204 : UInt) >= (var3203.length : UInt)) {
                                                                        var3208 = 0;
                                                                    } else {
                                                                        var3208 = var3203[var3206];
                                                                    }
                                                                    if (var3208 & 8 != 0) {
                                                                        if (var3028 < 0 || var3028 >= var3197.wid || var3041 + 1 < 0 || var3041 + 1 >= var3197.hei || var3197.collisions[var3028 + (var3041 + 1) * var3197.wid] & 1 != 0) {
                                                                            var3252 = var3028 >= 0 && var3028 < var3197.wid && var3041 - 1 >= 0 && var3041 - 1 < var3197.hei && var3197.collisions[var3028 + (var3041 - 1) * var3197.wid] & 512 != 0;
                                                                        } else {
                                                                            var3252 = true;
                                                                        }
                                                                    } else {
                                                                        var3252 = false;
                                                                    }
                                                                } else {
                                                                    var3252 = false;
                                                                }
                                                            } else {
                                                                var3252 = false;
                                                            }
                                                        } else {
                                                            var3252 = true;
                                                        }
                                                    } else {
                                                        var3252 = true;
                                                    }
                                                } else {
                                                    if (false) {
                                                        if (tracked23._level == null) {
                                                            var3197 = null;
                                                        } else {
                                                            var3197 = tracked23._level.map;
                                                        }
                                                        if (var3028 >= 0 && var3028 < var3197.wid && var3041 >= 0 && var3041 < var3197.hei) {
                                                            var3203 = var3197.collisions;
                                                            var3204 = var3197.wid;
                                                            var3206 = var3028 + var3041 * var3204;
                                                            if ((var3028 + var3041 * var3204 : UInt) >= (var3203.length : UInt)) {
                                                                var3208 = 0;
                                                            } else {
                                                                var3208 = var3203[var3206];
                                                            }
                                                            if (var3208 & 8 != 0) {
                                                                if (var3028 < 0 || var3028 >= var3197.wid || var3041 + 1 < 0 || var3041 + 1 >= var3197.hei || var3197.collisions[var3028 + (var3041 + 1) * var3197.wid] & 1 != 0) {
                                                                    var3252 = var3028 >= 0 && var3028 < var3197.wid && var3041 - 1 >= 0 && var3041 - 1 < var3197.hei && var3197.collisions[var3028 + (var3041 - 1) * var3197.wid] & 512 != 0;
                                                                } else {
                                                                    var3252 = true;
                                                                }
                                                            } else {
                                                                var3252 = false;
                                                            }
                                                        } else {
                                                            var3252 = false;
                                                        }
                                                    } else {
                                                        var3252 = false;
                                                    }
                                                }
                                                var var3262: Bool;
                                                if (!var3252) {
                                                    var var3254: LevelMap;
                                                    if (tracked23._level == null) {
                                                        var3254 = null;
                                                    } else {
                                                        var3254 = tracked23._level.map;
                                                    }
                                                    var var3256: Int;
                                                    var3256 = cast(null, Int);
                                                    var wid49: Int;
                                                    wid49 = var3254.wid;
                                                    var var3259: Int;
                                                    var3259 = var3028 + var3041 * var3254.wid;
                                                    if (var3259 >= var3254.fastSpots.length) {
                                                        var3262 = false;
                                                    } else {
                                                        var fastSpots15: Array<SpotFlags>;
                                                        fastSpots15 = cast var3254.fastSpots;
                                                        var var3265: SpotFlags;
                                                        var3265 = var3254.fastSpots[var3259];
                                                        if (var3265 != null) {
                                                            var var3269: Int;
                                                            if (var3256 > 31) {
                                                                var3269 = var3265.high;
                                                            } else {
                                                                var3269 = var3265.low;
                                                            }
                                                            var3262 = var3269 & 1 << var3256 != 0;
                                                        } else {
                                                            var3262 = false;
                                                        }
                                                    }
                                                } else {
                                                    var3262 = true;
                                                }
                                                var3275 = !var3262;
                                            } else {
                                                var3275 = true;
                                            }
                                            if (var3275) {
                                                var2997 = false;
                                            } else {
                                                var var3278: Int;
                                                var3278 = var3041 - var3019;
                                                var var3279: Int;
                                                var3279 = var3028 - var3006;
                                                var var3281: Int;
                                                var3281 = (var3278 < 0 ? -var3278 : var3278);
                                                var var3283: Int;
                                                var3283 = (var3279 < 0 ? -var3279 : var3279);
                                                var var3284: Bool;
                                                var3284 = var3281 > var3283;
                                                if (var3281 > var3283) {
                                                    var3042 = var3019;
                                                    var3043 = var3006;
                                                    var3044 = var3041;
                                                    var3045 = var3028;
                                                }
                                                if (var3044 < var3042) {
                                                    var var3285: Int;
                                                    var3285 = var3042;
                                                    var3042 = var3044;
                                                    var3044 = var3285;
                                                    var var3286: Int;
                                                    var3286 = var3043;
                                                    var3043 = var3045;
                                                    var3045 = var3286;
                                                }
                                                var var3287: Int;
                                                var3287 = var3044 - var3042;
                                                var var3288: Int;
                                                var3288 = var3045 - var3043;
                                                var var3292: Int;
                                                var3292 = Math.floor((var3045 - var3043 < 0 ? -var3288 : var3288));
                                                var var3296: Int;
                                                var3296 = Math.floor(var3287 / 2.0);
                                                var var3297: Int;
                                                var3297 = var3043;
                                                var var3298: Int;
                                                var3298 = (var3043 < var3045 ? 1 : -1);
                                                var var3299: Bool;
                                                var3299 = true;
                                                if (var3284) {
                                                    var var3302: Int;
                                                    var3302 = var3044 + 1;
                                                    for (var3303 in var3042...var3302) {
                                                        var var3305: LevelMap;
                                                        if (tracked23._level == null) {
                                                            var3305 = null;
                                                        } else {
                                                            var3305 = tracked23._level.map;
                                                        }
                                                        var var3341: LevelMap;
                                                        var var3347: Array<Int>;
                                                        var var3348: Int;
                                                        var var3350: Int;
                                                        var var3352: Int;
                                                        var var144: Bool;
                                                        if (var3297 >= 0 && var3297 < var3305.wid && var3303 >= 0 && var3303 < var3305.hei) {
                                                            var var3327: Bool;
                                                            if (var3297 >= 0 && var3297 < var3305.wid && var3303 >= 0 && var3303 < var3305.hei) {
                                                                var wid50: Int;
                                                                wid50 = var3305.wid;
                                                                var3327 = var3305.collisions[var3297 + var3303 * var3305.wid] & 1 != 0;
                                                            } else {
                                                                var3327 = true;
                                                            }
                                                            if (var3327) {
                                                                var wid51: Int;
                                                                wid51 = var3305.wid;
                                                                if (var3305.collisions[var3297 + var3303 * var3305.wid] & 4 == 0) {
                                                                    if (false) {
                                                                        if (tracked23._level == null) {
                                                                            var3341 = null;
                                                                        } else {
                                                                            var3341 = tracked23._level.map;
                                                                        }
                                                                        if (var3297 >= 0 && var3297 < var3341.wid && var3303 >= 0 && var3303 < var3341.hei) {
                                                                            var3347 = var3341.collisions;
                                                                            var3348 = var3341.wid;
                                                                            var3350 = var3297 + var3303 * var3348;
                                                                            var3352 = var3347[var3350];
                                                                            if (var3352 & 8 != 0) {
                                                                                if (var3297 < 0 || var3297 >= var3341.wid || var3303 + 1 < 0 || var3303 + 1 >= var3341.hei || var3341.collisions[var3297 + (var3303 + 1) * var3341.wid] & 1 != 0) {
                                                                                    var144 = var3297 >= 0 && var3297 < var3341.wid && var3303 - 1 >= 0 && var3303 - 1 < var3341.hei && var3341.collisions[var3297 + (var3303 - 1) * var3341.wid] & 512 != 0;
                                                                                } else {
                                                                                    var144 = true;
                                                                                }
                                                                            } else {
                                                                                var144 = false;
                                                                            }
                                                                        } else {
                                                                            var144 = false;
                                                                        }
                                                                    } else {
                                                                        var144 = false;
                                                                    }
                                                                } else {
                                                                    var144 = true;
                                                                }
                                                            } else {
                                                                var144 = true;
                                                            }
                                                        } else {
                                                            if (false) {
                                                                if (tracked23._level == null) {
                                                                    var3341 = null;
                                                                } else {
                                                                    var3341 = tracked23._level.map;
                                                                }
                                                                if (var3297 >= 0 && var3297 < var3341.wid && var3303 >= 0 && var3303 < var3341.hei) {
                                                                    var3347 = var3341.collisions;
                                                                    var3348 = var3341.wid;
                                                                    var3350 = var3297 + var3303 * var3348;
                                                                    var3352 = var3347[var3350];
                                                                    if (var3352 & 8 != 0) {
                                                                        if (var3297 < 0 || var3297 >= var3341.wid || var3303 + 1 < 0 || var3303 + 1 >= var3341.hei || var3341.collisions[var3297 + (var3303 + 1) * var3341.wid] & 1 != 0) {
                                                                            var144 = var3297 >= 0 && var3297 < var3341.wid && var3303 - 1 >= 0 && var3303 - 1 < var3341.hei && var3341.collisions[var3297 + (var3303 - 1) * var3341.wid] & 512 != 0;
                                                                        } else {
                                                                            var144 = true;
                                                                        }
                                                                    } else {
                                                                        var144 = false;
                                                                    }
                                                                } else {
                                                                    var144 = false;
                                                                }
                                                            } else {
                                                                var144 = false;
                                                            }
                                                        }
                                                        var var145: Bool;
                                                        if (!var144) {
                                                            var var3397: LevelMap;
                                                            if (tracked23._level == null) {
                                                                var3397 = null;
                                                            } else {
                                                                var3397 = tracked23._level.map;
                                                            }
                                                            var var3399: Int;
                                                            var3399 = cast(null, Int);
                                                            var wid52: Int;
                                                            wid52 = var3397.wid;
                                                            var var3402: Int;
                                                            var3402 = var3297 + var3303 * var3397.wid;
                                                            if (var3402 >= var3397.fastSpots.length) {
                                                                var145 = false;
                                                            } else {
                                                                var fastSpots16: Array<SpotFlags>;
                                                                fastSpots16 = cast var3397.fastSpots;
                                                                var var3407: SpotFlags;
                                                                var3407 = var3397.fastSpots[var3402];
                                                                if (var3407 != null) {
                                                                    var var3411: Int;
                                                                    if (var3399 > 31) {
                                                                        var3411 = var3407.high;
                                                                    } else {
                                                                        var3411 = var3407.low;
                                                                    }
                                                                    var145 = var3411 & 1 << var3399 != 0;
                                                                } else {
                                                                    var145 = false;
                                                                }
                                                            }
                                                        } else {
                                                            var145 = true;
                                                        }
                                                        if (!var145) {
                                                            var3299 = false;
                                                            break;
                                                        }
                                                        var var3417: Int;
                                                        var3417 = var3296 - var3292;
                                                        var3296 = var3417;
                                                        if (var3417 < 0) {
                                                            var3297 += var3298;
                                                            var3296 += var3287;
                                                        }
                                                    }
                                                } else {
                                                    var var3423: Int;
                                                    var3423 = var3044 + 1;
                                                    for (var3424 in var3042...var3423) {
                                                        var var3426: LevelMap;
                                                        if (tracked23._level == null) {
                                                            var3426 = null;
                                                        } else {
                                                            var3426 = tracked23._level.map;
                                                        }
                                                        var var3462: LevelMap;
                                                        var var3468: Array<Int>;
                                                        var var3469: Int;
                                                        var var3471: Int;
                                                        var var3473: Int;
                                                        var var3517: Bool;
                                                        if (var3424 >= 0 && var3424 < var3426.wid && var3297 >= 0 && var3297 < var3426.hei) {
                                                            var var3448: Bool;
                                                            if (var3424 >= 0 && var3424 < var3426.wid && var3297 >= 0 && var3297 < var3426.hei) {
                                                                var wid53: Int;
                                                                wid53 = var3426.wid;
                                                                var3448 = var3426.collisions[var3424 + var3297 * var3426.wid] & 1 != 0;
                                                            } else {
                                                                var3448 = true;
                                                            }
                                                            if (var3448) {
                                                                var wid54: Int;
                                                                wid54 = var3426.wid;
                                                                if (var3426.collisions[var3424 + var3297 * var3426.wid] & 4 == 0) {
                                                                    if (false) {
                                                                        if (tracked23._level == null) {
                                                                            var3462 = null;
                                                                        } else {
                                                                            var3462 = tracked23._level.map;
                                                                        }
                                                                        if (var3424 >= 0 && var3424 < var3462.wid && var3297 >= 0 && var3297 < var3462.hei) {
                                                                            var3468 = var3462.collisions;
                                                                            var3469 = var3462.wid;
                                                                            var3471 = var3424 + var3297 * var3469;
                                                                            var3473 = var3468[var3471];
                                                                            if (var3473 & 8 != 0) {
                                                                                if (var3424 < 0 || var3424 >= var3462.wid || var3297 + 1 < 0 || var3297 + 1 >= var3462.hei || var3462.collisions[var3424 + (var3297 + 1) * var3462.wid] & 1 != 0) {
                                                                                    var3517 = var3424 >= 0 && var3424 < var3462.wid && var3297 - 1 >= 0 && var3297 - 1 < var3462.hei && var3462.collisions[var3424 + (var3297 - 1) * var3462.wid] & 512 != 0;
                                                                                } else {
                                                                                    var3517 = true;
                                                                                }
                                                                            } else {
                                                                                var3517 = false;
                                                                            }
                                                                        } else {
                                                                            var3517 = false;
                                                                        }
                                                                    } else {
                                                                        var3517 = false;
                                                                    }
                                                                } else {
                                                                    var3517 = true;
                                                                }
                                                            } else {
                                                                var3517 = true;
                                                            }
                                                        } else {
                                                            if (false) {
                                                                if (tracked23._level == null) {
                                                                    var3462 = null;
                                                                } else {
                                                                    var3462 = tracked23._level.map;
                                                                }
                                                                if (var3424 >= 0 && var3424 < var3462.wid && var3297 >= 0 && var3297 < var3462.hei) {
                                                                    var3468 = var3462.collisions;
                                                                    var3469 = var3462.wid;
                                                                    var3471 = var3424 + var3297 * var3469;
                                                                    var3473 = var3468[var3471];
                                                                    if (var3473 & 8 != 0) {
                                                                        if (var3424 < 0 || var3424 >= var3462.wid || var3297 + 1 < 0 || var3297 + 1 >= var3462.hei || var3462.collisions[var3424 + (var3297 + 1) * var3462.wid] & 1 != 0) {
                                                                            var3517 = var3424 >= 0 && var3424 < var3462.wid && var3297 - 1 >= 0 && var3297 - 1 < var3462.hei && var3462.collisions[var3424 + (var3297 - 1) * var3462.wid] & 512 != 0;
                                                                        } else {
                                                                            var3517 = true;
                                                                        }
                                                                    } else {
                                                                        var3517 = false;
                                                                    }
                                                                } else {
                                                                    var3517 = false;
                                                                }
                                                            } else {
                                                                var3517 = false;
                                                            }
                                                        }
                                                        var var3527: Bool;
                                                        if (!var3517) {
                                                            var var3519: LevelMap;
                                                            if (tracked23._level == null) {
                                                                var3519 = null;
                                                            } else {
                                                                var3519 = tracked23._level.map;
                                                            }
                                                            var var3521: Int;
                                                            var3521 = cast(null, Int);
                                                            var wid55: Int;
                                                            wid55 = var3519.wid;
                                                            var var3524: Int;
                                                            var3524 = var3424 + var3297 * var3519.wid;
                                                            if (var3524 >= var3519.fastSpots.length) {
                                                                var3527 = false;
                                                            } else {
                                                                var fastSpots17: Array<SpotFlags>;
                                                                fastSpots17 = cast var3519.fastSpots;
                                                                var var3530: SpotFlags;
                                                                var3530 = var3519.fastSpots[var3524];
                                                                if (var3530 != null) {
                                                                    var var3534: Int;
                                                                    if (var3521 > 31) {
                                                                        var3534 = var3530.high;
                                                                    } else {
                                                                        var3534 = var3530.low;
                                                                    }
                                                                    var3527 = var3534 & 1 << var3521 != 0;
                                                                } else {
                                                                    var3527 = false;
                                                                }
                                                            }
                                                        } else {
                                                            var3527 = true;
                                                        }
                                                        if (!var3527) {
                                                            var3299 = false;
                                                            break;
                                                        }
                                                        var var3540: Int;
                                                        var3540 = var3296 - var3292;
                                                        var3296 = var3540;
                                                        if (var3540 < 0) {
                                                            var3297 += var3298;
                                                            var3296 += var3287;
                                                        }
                                                    }
                                                }
                                                var2997 = var3299;
                                            }
                                        } else {
                                            var var3544: Int;
                                            var3544 = var3006;
                                            var var3545: Int;
                                            var3545 = var3019;
                                            var var3546: Int;
                                            var3546 = var3028;
                                            var var3547: Int;
                                            var3547 = var3041;
                                            var var3548: ((Int, Int) -> Bool);
                                            if (false) {
                                                var3548 = tracked23.isPositionEmptyWithoutOneWay;
                                            } else {
                                                var3548 = tracked23.isPositionEmpty;
                                            }
                                            if (var3548(var3006, var3019) && var3548(var3028, var3041)) {
                                                var var3552: Int;
                                                var3552 = var3041 - var3019;
                                                var var3553: Int;
                                                var3553 = var3028 - var3006;
                                                var var3555: Int;
                                                var3555 = (var3552 < 0 ? -var3552 : var3552);
                                                var var3557: Int;
                                                var3557 = (var3553 < 0 ? -var3553 : var3553);
                                                var var3558: Bool;
                                                var3558 = var3555 > var3557;
                                                if (var3555 > var3557) {
                                                    var3544 = var3019;
                                                    var3545 = var3006;
                                                    var3546 = var3041;
                                                    var3547 = var3028;
                                                }
                                                if (var3546 < var3544) {
                                                    var var3559: Int;
                                                    var3559 = var3544;
                                                    var3544 = var3546;
                                                    var3546 = var3559;
                                                    var var3560: Int;
                                                    var3560 = var3545;
                                                    var3545 = var3547;
                                                    var3547 = var3560;
                                                }
                                                var var3561: Int;
                                                var3561 = var3546 - var3544;
                                                var var3562: Int;
                                                var3562 = var3547 - var3545;
                                                var var3566: Int;
                                                var3566 = Math.floor((var3547 - var3545 < 0 ? -var3562 : var3562));
                                                var var3570: Int;
                                                var3570 = Math.floor(var3561 / 2.0);
                                                var var3571: Int;
                                                var3571 = var3545;
                                                var var3572: Int;
                                                var3572 = (var3545 < var3547 ? 1 : -1);
                                                var var3573: Bool;
                                                var3573 = true;
                                                if (var3558) {
                                                    var var3576: Int;
                                                    var3576 = var3546 + 1;
                                                    for (var3577 in var3544...var3576) {
                                                        var var3578: Bool;
                                                        var3578 = var3548(var3571, var3577);
                                                        if (!var3578) {
                                                            var3573 = false;
                                                            break;
                                                        }
                                                        var var3580: Int;
                                                        var3580 = var3570 - var3566;
                                                        var3570 = var3580;
                                                        if (var3580 < 0) {
                                                            var3571 += var3572;
                                                            var3570 += var3561;
                                                        }
                                                    }
                                                } else {
                                                    var var3586: Int;
                                                    var3586 = var3546 + 1;
                                                    for (var3587 in var3544...var3586) {
                                                        var var3588: Bool;
                                                        var3588 = var3548(var3587, var3571);
                                                        if (!var3588) {
                                                            var3573 = false;
                                                            break;
                                                        }
                                                        var var3590: Int;
                                                        var3590 = var3570 - var3566;
                                                        var3570 = var3590;
                                                        if (var3590 < 0) {
                                                            var3571 += var3572;
                                                            var3570 += var3561;
                                                        }
                                                    }
                                                }
                                                var2997 = var3573;
                                            } else {
                                                var2997 = false;
                                            }
                                        }
                                    }
                                } else {
                                    var2997 = false;
                                }
                                if (var2997) {
                                    var newPoiX10: Float;
                                    newPoiX10 = newPoi.x;
                                    var e1Cx40: Int;
                                    e1Cx40 = e1.cx;
                                    var e1Cx41: Float;
                                    e1Cx41 = e1.cx;
                                    var e1Xr16: Float;
                                    e1Xr16 = e1.xr;
                                    newPoi.x = newPoiX10 + (e1Cx41 + e1.xr) * 24.0;
                                    var newPoiY10: Float;
                                    newPoiY10 = newPoi.y;
                                    var e1Cy40: Int;
                                    e1Cy40 = e1.cy;
                                    var e1Cy41: Float;
                                    e1Cy41 = e1.cy;
                                    var e1Yr16: Float;
                                    e1Yr16 = e1.yr;
                                    var var3609: Float;
                                    var3609 = (e1Cy41 + e1.yr) * 24.0;
                                    var e1Hei16: Float;
                                    e1Hei16 = e1.hei;
                                    newPoi.y = newPoiY10 + (var3609 - e1.hei * 0.5 - 125.0);
                                    nPois++;
                                } else {
                                    var tracked24: Entity;
                                    tracked24 = this.tracked;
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
                                                var cx26: Int;
                                                cx26 = tracked25.cx;
                                                var cx27: Float;
                                                cx27 = tracked25.cx;
                                                var xr13: Float;
                                                xr13 = tracked25.xr;
                                                var var3630: Float;
                                                var3630 = cx27 + tracked25.xr;
                                                var e1Cx42: Int;
                                                e1Cx42 = e1.cx;
                                                var e1Cx43: Float;
                                                e1Cx43 = e1.cx;
                                                var e1Xr17: Float;
                                                e1Xr17 = e1.xr;
                                                var var3635: Float;
                                                var3635 = var3630 - (e1Cx43 + e1.xr);
                                                var cy23: Int;
                                                cy23 = tracked25.cy;
                                                var cy24: Float;
                                                cy24 = tracked25.cy;
                                                var yr13: Float;
                                                yr13 = tracked25.yr;
                                                var var3639: Float;
                                                var3639 = cy24 + tracked25.yr;
                                                var hei12: Float;
                                                hei12 = tracked25.hei;
                                                var var3642: Float;
                                                var3642 = var3639 - 0.020833333333333332 * tracked25.hei;
                                                var e1Cy42: Int;
                                                e1Cy42 = e1.cy;
                                                var e1Cy43: Float;
                                                e1Cy43 = e1.cy;
                                                var e1Yr17: Float;
                                                e1Yr17 = e1.yr;
                                                var var3646: Float;
                                                var3646 = e1Cy43 + e1.yr;
                                                var e1Hei17: Float;
                                                e1Hei17 = e1.hei;
                                                var var3649: Float;
                                                var3649 = var3646 - 0.020833333333333332 * e1.hei;
                                                var3625 = var3635 * var3635 + (var3642 - var3649) * (var3642 - var3649);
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
                                        var e1Cx44: Int;
                                        e1Cx44 = e1.cx;
                                        var e1Cx45: Float;
                                        e1Cx45 = e1.cx;
                                        var e1Xr18: Float;
                                        e1Xr18 = e1.xr;
                                        newPoi.x = newPoiX11 + (e1Cx45 + e1.xr) * 24.0;
                                        var newPoiY11: Float;
                                        newPoiY11 = newPoi.y;
                                        var e1Cy44: Int;
                                        e1Cy44 = e1.cy;
                                        var e1Cy45: Float;
                                        e1Cy45 = e1.cy;
                                        var e1Yr18: Float;
                                        e1Yr18 = e1.yr;
                                        var var3671: Float;
                                        var3671 = (e1Cy45 + e1.yr) * 24.0;
                                        var e1Hei18: Float;
                                        e1Hei18 = e1.hei;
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
                                                    var cx28: Int;
                                                    cx28 = tracked26.cx;
                                                    var cx29: Float;
                                                    cx29 = tracked26.cx;
                                                    var xr14: Float;
                                                    xr14 = tracked26.xr;
                                                    var var3689: Float;
                                                    var3689 = cx29 + tracked26.xr;
                                                    var e1Cx46: Int;
                                                    e1Cx46 = e1.cx;
                                                    var e1Cx47: Float;
                                                    e1Cx47 = e1.cx;
                                                    var e1Xr19: Float;
                                                    e1Xr19 = e1.xr;
                                                    var var3694: Float;
                                                    var3694 = var3689 - (e1Cx47 + e1.xr);
                                                    var cy25: Int;
                                                    cy25 = tracked26.cy;
                                                    var cy26: Float;
                                                    cy26 = tracked26.cy;
                                                    var yr14: Float;
                                                    yr14 = tracked26.yr;
                                                    var var3698: Float;
                                                    var3698 = cy26 + tracked26.yr;
                                                    var hei13: Float;
                                                    hei13 = tracked26.hei;
                                                    var var3701: Float;
                                                    var3701 = var3698 - 0.020833333333333332 * tracked26.hei;
                                                    var e1Cy46: Int;
                                                    e1Cy46 = e1.cy;
                                                    var e1Cy47: Float;
                                                    e1Cy47 = e1.cy;
                                                    var e1Yr19: Float;
                                                    e1Yr19 = e1.yr;
                                                    var var3705: Float;
                                                    var3705 = e1Cy47 + e1.yr;
                                                    var e1Hei19: Float;
                                                    e1Hei19 = e1.hei;
                                                    var var3708: Float;
                                                    var3708 = var3705 - 0.020833333333333332 * e1.hei;
                                                    var3684 = var3694 * var3694 + (var3701 - var3708) * (var3701 - var3708);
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
                                            var e1Cx48: Int;
                                            e1Cx48 = e1.cx;
                                            var e1Cx49: Float;
                                            e1Cx49 = e1.cx;
                                            var e1Xr20: Float;
                                            e1Xr20 = e1.xr;
                                            newPoi.x = newPoiX12 + (e1Cx49 + e1.xr) * 24.0;
                                            var newPoiY12: Float;
                                            newPoiY12 = newPoi.y;
                                            var e1Cy48: Int;
                                            e1Cy48 = e1.cy;
                                            var e1Cy49: Float;
                                            e1Cy49 = e1.cy;
                                            var e1Yr20: Float;
                                            e1Yr20 = e1.yr;
                                            var var3730: Float;
                                            var3730 = (e1Cy49 + e1.yr) * 24.0;
                                            var e1Hei20: Float;
                                            e1Hei20 = e1.hei;
                                            newPoi.y = newPoiY12 + (var3730 - e1.hei * 0.5 - 125.0);
                                            nPois++;
                                        } else {
                                            var is13: Bool;
                                            is13 = Std.is(e1, en.FocusEntity);
                                            var var3747: Bool;
                                            if (is13) {
                                                var tracked27: Entity;
                                                tracked27 = this.tracked;
                                                var trackedCx: Int;
                                                trackedCx = this.tracked.cx;
                                                var e1Cx50: Int;
                                                e1Cx50 = e1.cx;
                                                var var3743: Float;
                                                var3743 = trackedCx - (e1.cx : Int);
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
                                                        var is14: Bool;
                                                        is14 = Std.is(e1, en.inter.Door);
                                                        var var3779: Bool;
                                                        if (!is14 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                                                            var3779 = false;
                                                        } else {
                                                            var var3759: LevelMap;
                                                            if (tracked28._level == null) {
                                                                var3759 = null;
                                                            } else {
                                                                var3759 = tracked28._level.map;
                                                            }
                                                            var e1Cx51: Int;
                                                            e1Cx51 = e1.cx;
                                                            var e1Cy50: Int;
                                                            e1Cy50 = e1.cy;
                                                            if (e1Cx51 >= 0 && e1Cx51 < var3759.wid && e1Cy50 >= 0 && e1Cy50 < var3759.hei) {
                                                                var wid56: Int;
                                                                wid56 = var3759.wid;
                                                                var3779 = var3759.collisions[e1Cx51 + e1Cy50 * var3759.wid] & 1 != 0;
                                                            } else {
                                                                var3779 = true;
                                                            }
                                                        }
                                                        if (var3779) {
                                                            var e1Cx52: Int;
                                                            e1Cx52 = e1.cx;
                                                            var var3782: Int;
                                                            var3782 = (e1.cx : Int) - 1;
                                                            var e1Cy51: Int;
                                                            e1Cy51 = e1.cy;
                                                            var3795 = tracked28.sightCheckCase(var3782, e1.cy, false, null) || tracked28.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                                                        } else {
                                                            var cx30: Int;
                                                            cx30 = tracked28.cx;
                                                            var cx31: Float;
                                                            cx31 = tracked28.cx;
                                                            var xr15: Float;
                                                            xr15 = tracked28.xr;
                                                            var var3804: Int;
                                                            var3804 = Std.int((cx31 + tracked28.xr) * 24.0 / 24.0);
                                                            var cy27: Int;
                                                            cy27 = tracked28.cy;
                                                            var cy28: Float;
                                                            cy28 = tracked28.cy;
                                                            var yr15: Float;
                                                            yr15 = tracked28.yr;
                                                            var var3810: Float;
                                                            var3810 = (cy28 + tracked28.yr) * 24.0;
                                                            var hei14: Float;
                                                            hei14 = tracked28.hei;
                                                            var var3817: Int;
                                                            var3817 = Std.int((var3810 - tracked28.hei * 0.5) / 24.0);
                                                            var e1Cx53: Int;
                                                            e1Cx53 = e1.cx;
                                                            var e1Cx54: Float;
                                                            e1Cx54 = e1.cx;
                                                            var e1Xr21: Float;
                                                            e1Xr21 = e1.xr;
                                                            var var3826: Int;
                                                            var3826 = Std.int((e1Cx54 + e1.xr) * 24.0 / 24.0);
                                                            var e1Cy52: Int;
                                                            e1Cy52 = e1.cy;
                                                            var e1Cy53: Float;
                                                            e1Cy53 = e1.cy;
                                                            var e1Yr21: Float;
                                                            e1Yr21 = e1.yr;
                                                            var var3832: Float;
                                                            var3832 = (e1Cy53 + e1.yr) * 24.0;
                                                            var e1Hei21: Float;
                                                            e1Hei21 = e1.hei;
                                                            var var3839: Int;
                                                            var3839 = Std.int((var3832 - e1.hei * 0.5) / 24.0);
                                                            if (null != null) {
                                                                var var3840: Int;
                                                                var3840 = var3804;
                                                                var var3841: Int;
                                                                var3841 = var3817;
                                                                var var3842: Int;
                                                                var3842 = var3826;
                                                                var var3843: Int;
                                                                var3843 = var3839;
                                                                var var3845: LevelMap;
                                                                if (tracked28._level == null) {
                                                                    var3845 = null;
                                                                } else {
                                                                    var3845 = tracked28._level.map;
                                                                }
                                                                var var3881: LevelMap;
                                                                var var3887: Array<Int>;
                                                                var var3888: Int;
                                                                var var3890: Int;
                                                                var var3892: Int;
                                                                var var3936: Bool;
                                                                if (var3804 >= 0 && var3804 < var3845.wid && var3817 >= 0 && var3817 < var3845.hei) {
                                                                    var var3867: Bool;
                                                                    if (var3804 >= 0 && var3804 < var3845.wid && var3817 >= 0 && var3817 < var3845.hei) {
                                                                        var wid57: Int;
                                                                        wid57 = var3845.wid;
                                                                        var3867 = var3845.collisions[var3804 + var3817 * var3845.wid] & 1 != 0;
                                                                    } else {
                                                                        var3867 = true;
                                                                    }
                                                                    if (var3867) {
                                                                        var wid58: Int;
                                                                        wid58 = var3845.wid;
                                                                        if (var3845.collisions[var3804 + var3817 * var3845.wid] & 4 == 0) {
                                                                            if (false) {
                                                                                if (tracked28._level == null) {
                                                                                    var3881 = null;
                                                                                } else {
                                                                                    var3881 = tracked28._level.map;
                                                                                }
                                                                                if (var3804 >= 0 && var3804 < var3881.wid && var3817 >= 0 && var3817 < var3881.hei) {
                                                                                    var3887 = var3881.collisions;
                                                                                    var3888 = var3881.wid;
                                                                                    var3890 = var3804 + var3817 * var3888;
                                                                                    if ((var3804 + var3817 * var3888 : UInt) >= (var3887.length : UInt)) {
                                                                                        var3892 = 0;
                                                                                    } else {
                                                                                        var3892 = var3887[var3890];
                                                                                    }
                                                                                    if (var3892 & 8 != 0) {
                                                                                        if (var3804 < 0 || var3804 >= var3881.wid || var3817 + 1 < 0 || var3817 + 1 >= var3881.hei || var3881.collisions[var3804 + (var3817 + 1) * var3881.wid] & 1 != 0) {
                                                                                            var3936 = var3804 >= 0 && var3804 < var3881.wid && var3817 - 1 >= 0 && var3817 - 1 < var3881.hei && var3881.collisions[var3804 + (var3817 - 1) * var3881.wid] & 512 != 0;
                                                                                        } else {
                                                                                            var3936 = true;
                                                                                        }
                                                                                    } else {
                                                                                        var3936 = false;
                                                                                    }
                                                                                } else {
                                                                                    var3936 = false;
                                                                                }
                                                                            } else {
                                                                                var3936 = false;
                                                                            }
                                                                        } else {
                                                                            var3936 = true;
                                                                        }
                                                                    } else {
                                                                        var3936 = true;
                                                                    }
                                                                } else {
                                                                    if (false) {
                                                                        if (tracked28._level == null) {
                                                                            var3881 = null;
                                                                        } else {
                                                                            var3881 = tracked28._level.map;
                                                                        }
                                                                        if (var3804 >= 0 && var3804 < var3881.wid && var3817 >= 0 && var3817 < var3881.hei) {
                                                                            var3887 = var3881.collisions;
                                                                            var3888 = var3881.wid;
                                                                            var3890 = var3804 + var3817 * var3888;
                                                                            if ((var3804 + var3817 * var3888 : UInt) >= (var3887.length : UInt)) {
                                                                                var3892 = 0;
                                                                            } else {
                                                                                var3892 = var3887[var3890];
                                                                            }
                                                                            if (var3892 & 8 != 0) {
                                                                                if (var3804 < 0 || var3804 >= var3881.wid || var3817 + 1 < 0 || var3817 + 1 >= var3881.hei || var3881.collisions[var3804 + (var3817 + 1) * var3881.wid] & 1 != 0) {
                                                                                    var3936 = var3804 >= 0 && var3804 < var3881.wid && var3817 - 1 >= 0 && var3817 - 1 < var3881.hei && var3881.collisions[var3804 + (var3817 - 1) * var3881.wid] & 512 != 0;
                                                                                } else {
                                                                                    var3936 = true;
                                                                                }
                                                                            } else {
                                                                                var3936 = false;
                                                                            }
                                                                        } else {
                                                                            var3936 = false;
                                                                        }
                                                                    } else {
                                                                        var3936 = false;
                                                                    }
                                                                }
                                                                var var3946: Bool;
                                                                if (!var3936) {
                                                                    var var3938: LevelMap;
                                                                    if (tracked28._level == null) {
                                                                        var3938 = null;
                                                                    } else {
                                                                        var3938 = tracked28._level.map;
                                                                    }
                                                                    var var3940: Int;
                                                                    var3940 = cast(null, Int);
                                                                    var wid59: Int;
                                                                    wid59 = var3938.wid;
                                                                    var var3943: Int;
                                                                    var3943 = var3804 + var3817 * var3938.wid;
                                                                    if (var3943 >= var3938.fastSpots.length) {
                                                                        var3946 = false;
                                                                    } else {
                                                                        var fastSpots18: Array<SpotFlags>;
                                                                        fastSpots18 = cast var3938.fastSpots;
                                                                        var var3949: SpotFlags;
                                                                        var3949 = var3938.fastSpots[var3943];
                                                                        if (var3949 != null) {
                                                                            var var3953: Int;
                                                                            if (var3940 > 31) {
                                                                                var3953 = var3949.high;
                                                                            } else {
                                                                                var3953 = var3949.low;
                                                                            }
                                                                            var3946 = var3953 & 1 << var3940 != 0;
                                                                        } else {
                                                                            var3946 = false;
                                                                        }
                                                                    }
                                                                } else {
                                                                    var3946 = true;
                                                                }
                                                                var var4071: Bool;
                                                                if (var3946) {
                                                                    var var3959: LevelMap;
                                                                    if (tracked28._level == null) {
                                                                        var3959 = null;
                                                                    } else {
                                                                        var3959 = tracked28._level.map;
                                                                    }
                                                                    var var3995: LevelMap;
                                                                    var var4001: Array<Int>;
                                                                    var var4002: Int;
                                                                    var var4004: Int;
                                                                    var var4006: Int;
                                                                    var var4050: Bool;
                                                                    if (var3826 >= 0 && var3826 < var3959.wid && var3839 >= 0 && var3839 < var3959.hei) {
                                                                        var var3981: Bool;
                                                                        if (var3826 >= 0 && var3826 < var3959.wid && var3839 >= 0 && var3839 < var3959.hei) {
                                                                            var wid60: Int;
                                                                            wid60 = var3959.wid;
                                                                            var3981 = var3959.collisions[var3826 + var3839 * var3959.wid] & 1 != 0;
                                                                        } else {
                                                                            var3981 = true;
                                                                        }
                                                                        if (var3981) {
                                                                            var wid61: Int;
                                                                            wid61 = var3959.wid;
                                                                            if (var3959.collisions[var3826 + var3839 * var3959.wid] & 4 == 0) {
                                                                                if (false) {
                                                                                    if (tracked28._level == null) {
                                                                                        var3995 = null;
                                                                                    } else {
                                                                                        var3995 = tracked28._level.map;
                                                                                    }
                                                                                    if (var3826 >= 0 && var3826 < var3995.wid && var3839 >= 0 && var3839 < var3995.hei) {
                                                                                        var4001 = var3995.collisions;
                                                                                        var4002 = var3995.wid;
                                                                                        var4004 = var3826 + var3839 * var4002;
                                                                                        if ((var3826 + var3839 * var4002 : UInt) >= (var4001.length : UInt)) {
                                                                                            var4006 = 0;
                                                                                        } else {
                                                                                            var4006 = var4001[var4004];
                                                                                        }
                                                                                        if (var4006 & 8 != 0) {
                                                                                            if (var3826 < 0 || var3826 >= var3995.wid || var3839 + 1 < 0 || var3839 + 1 >= var3995.hei || var3995.collisions[var3826 + (var3839 + 1) * var3995.wid] & 1 != 0) {
                                                                                                var4050 = var3826 >= 0 && var3826 < var3995.wid && var3839 - 1 >= 0 && var3839 - 1 < var3995.hei && var3995.collisions[var3826 + (var3839 - 1) * var3995.wid] & 512 != 0;
                                                                                            } else {
                                                                                                var4050 = true;
                                                                                            }
                                                                                        } else {
                                                                                            var4050 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var4050 = false;
                                                                                    }
                                                                                } else {
                                                                                    var4050 = false;
                                                                                }
                                                                            } else {
                                                                                var4050 = true;
                                                                            }
                                                                        } else {
                                                                            var4050 = true;
                                                                        }
                                                                    } else {
                                                                        if (false) {
                                                                            if (tracked28._level == null) {
                                                                                var3995 = null;
                                                                            } else {
                                                                                var3995 = tracked28._level.map;
                                                                            }
                                                                            if (var3826 >= 0 && var3826 < var3995.wid && var3839 >= 0 && var3839 < var3995.hei) {
                                                                                var4001 = var3995.collisions;
                                                                                var4002 = var3995.wid;
                                                                                var4004 = var3826 + var3839 * var4002;
                                                                                if ((var3826 + var3839 * var4002 : UInt) >= (var4001.length : UInt)) {
                                                                                    var4006 = 0;
                                                                                } else {
                                                                                    var4006 = var4001[var4004];
                                                                                }
                                                                                if (var4006 & 8 != 0) {
                                                                                    if (var3826 < 0 || var3826 >= var3995.wid || var3839 + 1 < 0 || var3839 + 1 >= var3995.hei || var3995.collisions[var3826 + (var3839 + 1) * var3995.wid] & 1 != 0) {
                                                                                        var4050 = var3826 >= 0 && var3826 < var3995.wid && var3839 - 1 >= 0 && var3839 - 1 < var3995.hei && var3995.collisions[var3826 + (var3839 - 1) * var3995.wid] & 512 != 0;
                                                                                    } else {
                                                                                        var4050 = true;
                                                                                    }
                                                                                } else {
                                                                                    var4050 = false;
                                                                                }
                                                                            } else {
                                                                                var4050 = false;
                                                                            }
                                                                        } else {
                                                                            var4050 = false;
                                                                        }
                                                                    }
                                                                    var var150: Bool;
                                                                    if (!var4050) {
                                                                        var var4052: LevelMap;
                                                                        if (tracked28._level == null) {
                                                                            var4052 = null;
                                                                        } else {
                                                                            var4052 = tracked28._level.map;
                                                                        }
                                                                        var var4054: Int;
                                                                        var4054 = cast(null, Int);
                                                                        var wid62: Int;
                                                                        wid62 = var4052.wid;
                                                                        var var4057: Int;
                                                                        var4057 = var3826 + var3839 * var4052.wid;
                                                                        if (var4057 >= var4052.fastSpots.length) {
                                                                            var150 = false;
                                                                        } else {
                                                                            var fastSpots19: Array<SpotFlags>;
                                                                            fastSpots19 = cast var4052.fastSpots;
                                                                            var var4062: SpotFlags;
                                                                            var4062 = var4052.fastSpots[var4057];
                                                                            if (var4062 != null) {
                                                                                var var4066: Int;
                                                                                if (var4054 > 31) {
                                                                                    var4066 = var4062.high;
                                                                                } else {
                                                                                    var4066 = var4062.low;
                                                                                }
                                                                                var150 = var4066 & 1 << var4054 != 0;
                                                                            } else {
                                                                                var150 = false;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        var150 = true;
                                                                    }
                                                                    var4071 = !var150;
                                                                } else {
                                                                    var4071 = true;
                                                                }
                                                                if (var4071) {
                                                                    var3795 = false;
                                                                } else {
                                                                    var var4074: Int;
                                                                    var4074 = var3839 - var3817;
                                                                    var var4075: Int;
                                                                    var4075 = var3826 - var3804;
                                                                    var var4077: Int;
                                                                    var4077 = (var4074 < 0 ? -var4074 : var4074);
                                                                    var var4079: Int;
                                                                    var4079 = (var4075 < 0 ? -var4075 : var4075);
                                                                    var var4080: Bool;
                                                                    var4080 = var4077 > var4079;
                                                                    if (var4077 > var4079) {
                                                                        var3840 = var3817;
                                                                        var3841 = var3804;
                                                                        var3842 = var3839;
                                                                        var3843 = var3826;
                                                                    }
                                                                    if (var3842 < var3840) {
                                                                        var var4081: Int;
                                                                        var4081 = var3840;
                                                                        var3840 = var3842;
                                                                        var3842 = var4081;
                                                                        var var4082: Int;
                                                                        var4082 = var3841;
                                                                        var3841 = var3843;
                                                                        var3843 = var4082;
                                                                    }
                                                                    var var4083: Int;
                                                                    var4083 = var3842 - var3840;
                                                                    var var4084: Int;
                                                                    var4084 = var3843 - var3841;
                                                                    var var4088: Int;
                                                                    var4088 = Math.floor((var3843 - var3841 < 0 ? -var4084 : var4084));
                                                                    var var4092: Int;
                                                                    var4092 = Math.floor(var4083 / 2.0);
                                                                    var var4093: Int;
                                                                    var4093 = var3841;
                                                                    var var4094: Int;
                                                                    var4094 = (var3841 < var3843 ? 1 : -1);
                                                                    var var4095: Bool;
                                                                    var4095 = true;
                                                                    if (var4080) {
                                                                        var var4098: Int;
                                                                        var4098 = var3842 + 1;
                                                                        for (var4099 in var3840...var4098) {
                                                                            var var4101: LevelMap;
                                                                            if (tracked28._level == null) {
                                                                                var4101 = null;
                                                                            } else {
                                                                                var4101 = tracked28._level.map;
                                                                            }
                                                                            var var4137: LevelMap;
                                                                            var var4143: Array<Int>;
                                                                            var var4144: Int;
                                                                            var var4146: Int;
                                                                            var var4148: Int;
                                                                            var var152: Bool;
                                                                            if (var4093 >= 0 && var4093 < var4101.wid && var4099 >= 0 && var4099 < var4101.hei) {
                                                                                var var4123: Bool;
                                                                                if (var4093 >= 0 && var4093 < var4101.wid && var4099 >= 0 && var4099 < var4101.hei) {
                                                                                    var wid63: Int;
                                                                                    wid63 = var4101.wid;
                                                                                    var4123 = var4101.collisions[var4093 + var4099 * var4101.wid] & 1 != 0;
                                                                                } else {
                                                                                    var4123 = true;
                                                                                }
                                                                                if (var4123) {
                                                                                    var wid64: Int;
                                                                                    wid64 = var4101.wid;
                                                                                    if (var4101.collisions[var4093 + var4099 * var4101.wid] & 4 == 0) {
                                                                                        if (false) {
                                                                                            if (tracked28._level == null) {
                                                                                                var4137 = null;
                                                                                            } else {
                                                                                                var4137 = tracked28._level.map;
                                                                                            }
                                                                                            if (var4093 >= 0 && var4093 < var4137.wid && var4099 >= 0 && var4099 < var4137.hei) {
                                                                                                var4143 = var4137.collisions;
                                                                                                var4144 = var4137.wid;
                                                                                                var4146 = var4093 + var4099 * var4144;
                                                                                                var4148 = var4143[var4146];
                                                                                                if (var4148 & 8 != 0) {
                                                                                                    if (var4093 < 0 || var4093 >= var4137.wid || var4099 + 1 < 0 || var4099 + 1 >= var4137.hei || var4137.collisions[var4093 + (var4099 + 1) * var4137.wid] & 1 != 0) {
                                                                                                        var152 = var4093 >= 0 && var4093 < var4137.wid && var4099 - 1 >= 0 && var4099 - 1 < var4137.hei && var4137.collisions[var4093 + (var4099 - 1) * var4137.wid] & 512 != 0;
                                                                                                    } else {
                                                                                                        var152 = true;
                                                                                                    }
                                                                                                } else {
                                                                                                    var152 = false;
                                                                                                }
                                                                                            } else {
                                                                                                var152 = false;
                                                                                            }
                                                                                        } else {
                                                                                            var152 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var152 = true;
                                                                                    }
                                                                                } else {
                                                                                    var152 = true;
                                                                                }
                                                                            } else {
                                                                                if (false) {
                                                                                    if (tracked28._level == null) {
                                                                                        var4137 = null;
                                                                                    } else {
                                                                                        var4137 = tracked28._level.map;
                                                                                    }
                                                                                    if (var4093 >= 0 && var4093 < var4137.wid && var4099 >= 0 && var4099 < var4137.hei) {
                                                                                        var4143 = var4137.collisions;
                                                                                        var4144 = var4137.wid;
                                                                                        var4146 = var4093 + var4099 * var4144;
                                                                                        var4148 = var4143[var4146];
                                                                                        if (var4148 & 8 != 0) {
                                                                                            if (var4093 < 0 || var4093 >= var4137.wid || var4099 + 1 < 0 || var4099 + 1 >= var4137.hei || var4137.collisions[var4093 + (var4099 + 1) * var4137.wid] & 1 != 0) {
                                                                                                var152 = var4093 >= 0 && var4093 < var4137.wid && var4099 - 1 >= 0 && var4099 - 1 < var4137.hei && var4137.collisions[var4093 + (var4099 - 1) * var4137.wid] & 512 != 0;
                                                                                            } else {
                                                                                                var152 = true;
                                                                                            }
                                                                                        } else {
                                                                                            var152 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var152 = false;
                                                                                    }
                                                                                } else {
                                                                                    var152 = false;
                                                                                }
                                                                            }
                                                                            var var153: Bool;
                                                                            if (!var152) {
                                                                                var var4193: LevelMap;
                                                                                if (tracked28._level == null) {
                                                                                    var4193 = null;
                                                                                } else {
                                                                                    var4193 = tracked28._level.map;
                                                                                }
                                                                                var var4195: Int;
                                                                                var4195 = cast(null, Int);
                                                                                var wid65: Int;
                                                                                wid65 = var4193.wid;
                                                                                var var4198: Int;
                                                                                var4198 = var4093 + var4099 * var4193.wid;
                                                                                if (var4198 >= var4193.fastSpots.length) {
                                                                                    var153 = false;
                                                                                } else {
                                                                                    var fastSpots20: Array<SpotFlags>;
                                                                                    fastSpots20 = cast var4193.fastSpots;
                                                                                    var var4203: SpotFlags;
                                                                                    var4203 = var4193.fastSpots[var4198];
                                                                                    if (var4203 != null) {
                                                                                        var var4207: Int;
                                                                                        if (var4195 > 31) {
                                                                                            var4207 = var4203.high;
                                                                                        } else {
                                                                                            var4207 = var4203.low;
                                                                                        }
                                                                                        var153 = var4207 & 1 << var4195 != 0;
                                                                                    } else {
                                                                                        var153 = false;
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                var153 = true;
                                                                            }
                                                                            if (!var153) {
                                                                                var4095 = false;
                                                                                break;
                                                                            }
                                                                            var var4213: Int;
                                                                            var4213 = var4092 - var4088;
                                                                            var4092 = var4213;
                                                                            if (var4213 < 0) {
                                                                                var4093 += var4094;
                                                                                var4092 += var4083;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        var var4219: Int;
                                                                        var4219 = var3842 + 1;
                                                                        for (var4220 in var3840...var4219) {
                                                                            var var4222: LevelMap;
                                                                            if (tracked28._level == null) {
                                                                                var4222 = null;
                                                                            } else {
                                                                                var4222 = tracked28._level.map;
                                                                            }
                                                                            var var4258: LevelMap;
                                                                            var var4264: Array<Int>;
                                                                            var var4265: Int;
                                                                            var var4267: Int;
                                                                            var var4269: Int;
                                                                            var var4313: Bool;
                                                                            if (var4220 >= 0 && var4220 < var4222.wid && var4093 >= 0 && var4093 < var4222.hei) {
                                                                                var var4244: Bool;
                                                                                if (var4220 >= 0 && var4220 < var4222.wid && var4093 >= 0 && var4093 < var4222.hei) {
                                                                                    var wid66: Int;
                                                                                    wid66 = var4222.wid;
                                                                                    var4244 = var4222.collisions[var4220 + var4093 * var4222.wid] & 1 != 0;
                                                                                } else {
                                                                                    var4244 = true;
                                                                                }
                                                                                if (var4244) {
                                                                                    var wid67: Int;
                                                                                    wid67 = var4222.wid;
                                                                                    if (var4222.collisions[var4220 + var4093 * var4222.wid] & 4 == 0) {
                                                                                        if (false) {
                                                                                            if (tracked28._level == null) {
                                                                                                var4258 = null;
                                                                                            } else {
                                                                                                var4258 = tracked28._level.map;
                                                                                            }
                                                                                            if (var4220 >= 0 && var4220 < var4258.wid && var4093 >= 0 && var4093 < var4258.hei) {
                                                                                                var4264 = var4258.collisions;
                                                                                                var4265 = var4258.wid;
                                                                                                var4267 = var4220 + var4093 * var4265;
                                                                                                var4269 = var4264[var4267];
                                                                                                if (var4269 & 8 != 0) {
                                                                                                    if (var4220 < 0 || var4220 >= var4258.wid || var4093 + 1 < 0 || var4093 + 1 >= var4258.hei || var4258.collisions[var4220 + (var4093 + 1) * var4258.wid] & 1 != 0) {
                                                                                                        var4313 = var4220 >= 0 && var4220 < var4258.wid && var4093 - 1 >= 0 && var4093 - 1 < var4258.hei && var4258.collisions[var4220 + (var4093 - 1) * var4258.wid] & 512 != 0;
                                                                                                    } else {
                                                                                                        var4313 = true;
                                                                                                    }
                                                                                                } else {
                                                                                                    var4313 = false;
                                                                                                }
                                                                                            } else {
                                                                                                var4313 = false;
                                                                                            }
                                                                                        } else {
                                                                                            var4313 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var4313 = true;
                                                                                    }
                                                                                } else {
                                                                                    var4313 = true;
                                                                                }
                                                                            } else {
                                                                                if (false) {
                                                                                    if (tracked28._level == null) {
                                                                                        var4258 = null;
                                                                                    } else {
                                                                                        var4258 = tracked28._level.map;
                                                                                    }
                                                                                    if (var4220 >= 0 && var4220 < var4258.wid && var4093 >= 0 && var4093 < var4258.hei) {
                                                                                        var4264 = var4258.collisions;
                                                                                        var4265 = var4258.wid;
                                                                                        var4267 = var4220 + var4093 * var4265;
                                                                                        var4269 = var4264[var4267];
                                                                                        if (var4269 & 8 != 0) {
                                                                                            if (var4220 < 0 || var4220 >= var4258.wid || var4093 + 1 < 0 || var4093 + 1 >= var4258.hei || var4258.collisions[var4220 + (var4093 + 1) * var4258.wid] & 1 != 0) {
                                                                                                var4313 = var4220 >= 0 && var4220 < var4258.wid && var4093 - 1 >= 0 && var4093 - 1 < var4258.hei && var4258.collisions[var4220 + (var4093 - 1) * var4258.wid] & 512 != 0;
                                                                                            } else {
                                                                                                var4313 = true;
                                                                                            }
                                                                                        } else {
                                                                                            var4313 = false;
                                                                                        }
                                                                                    } else {
                                                                                        var4313 = false;
                                                                                    }
                                                                                } else {
                                                                                    var4313 = false;
                                                                                }
                                                                            }
                                                                            var var4323: Bool;
                                                                            if (!var4313) {
                                                                                var var4315: LevelMap;
                                                                                if (tracked28._level == null) {
                                                                                    var4315 = null;
                                                                                } else {
                                                                                    var4315 = tracked28._level.map;
                                                                                }
                                                                                var var4317: Int;
                                                                                var4317 = cast(null, Int);
                                                                                var wid68: Int;
                                                                                wid68 = var4315.wid;
                                                                                var var4320: Int;
                                                                                var4320 = var4220 + var4093 * var4315.wid;
                                                                                if (var4320 >= var4315.fastSpots.length) {
                                                                                    var4323 = false;
                                                                                } else {
                                                                                    var fastSpots21: Array<SpotFlags>;
                                                                                    fastSpots21 = cast var4315.fastSpots;
                                                                                    var var4326: SpotFlags;
                                                                                    var4326 = var4315.fastSpots[var4320];
                                                                                    if (var4326 != null) {
                                                                                        var var4330: Int;
                                                                                        if (var4317 > 31) {
                                                                                            var4330 = var4326.high;
                                                                                        } else {
                                                                                            var4330 = var4326.low;
                                                                                        }
                                                                                        var4323 = var4330 & 1 << var4317 != 0;
                                                                                    } else {
                                                                                        var4323 = false;
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                var4323 = true;
                                                                            }
                                                                            if (!var4323) {
                                                                                var4095 = false;
                                                                                break;
                                                                            }
                                                                            var var4336: Int;
                                                                            var4336 = var4092 - var4088;
                                                                            var4092 = var4336;
                                                                            if (var4336 < 0) {
                                                                                var4093 += var4094;
                                                                                var4092 += var4083;
                                                                            }
                                                                        }
                                                                    }
                                                                    var3795 = var4095;
                                                                }
                                                            } else {
                                                                var var4340: Int;
                                                                var4340 = var3804;
                                                                var var4341: Int;
                                                                var4341 = var3817;
                                                                var var4342: Int;
                                                                var4342 = var3826;
                                                                var var4343: Int;
                                                                var4343 = var3839;
                                                                var var4344: ((Int, Int) -> Bool);
                                                                if (false) {
                                                                    var4344 = tracked28.isPositionEmptyWithoutOneWay;
                                                                } else {
                                                                    var4344 = tracked28.isPositionEmpty;
                                                                }
                                                                if (var4344(var3804, var3817) && var4344(var3826, var3839)) {
                                                                    var var4348: Int;
                                                                    var4348 = var3839 - var3817;
                                                                    var var4349: Int;
                                                                    var4349 = var3826 - var3804;
                                                                    var var4351: Int;
                                                                    var4351 = (var4348 < 0 ? -var4348 : var4348);
                                                                    var var4353: Int;
                                                                    var4353 = (var4349 < 0 ? -var4349 : var4349);
                                                                    var var4354: Bool;
                                                                    var4354 = var4351 > var4353;
                                                                    if (var4351 > var4353) {
                                                                        var4340 = var3817;
                                                                        var4341 = var3804;
                                                                        var4342 = var3839;
                                                                        var4343 = var3826;
                                                                    }
                                                                    if (var4342 < var4340) {
                                                                        var var4355: Int;
                                                                        var4355 = var4340;
                                                                        var4340 = var4342;
                                                                        var4342 = var4355;
                                                                        var var4356: Int;
                                                                        var4356 = var4341;
                                                                        var4341 = var4343;
                                                                        var4343 = var4356;
                                                                    }
                                                                    var var4357: Int;
                                                                    var4357 = var4342 - var4340;
                                                                    var var4358: Int;
                                                                    var4358 = var4343 - var4341;
                                                                    var var4362: Int;
                                                                    var4362 = Math.floor((var4343 - var4341 < 0 ? -var4358 : var4358));
                                                                    var var4366: Int;
                                                                    var4366 = Math.floor(var4357 / 2.0);
                                                                    var var4367: Int;
                                                                    var4367 = var4341;
                                                                    var var4368: Int;
                                                                    var4368 = (var4341 < var4343 ? 1 : -1);
                                                                    var var4369: Bool;
                                                                    var4369 = true;
                                                                    if (var4354) {
                                                                        var var4372: Int;
                                                                        var4372 = var4342 + 1;
                                                                        for (var4373 in var4340...var4372) {
                                                                            var var4374: Bool;
                                                                            var4374 = var4344(var4367, var4373);
                                                                            if (!var4374) {
                                                                                var4369 = false;
                                                                                break;
                                                                            }
                                                                            var var4376: Int;
                                                                            var4376 = var4366 - var4362;
                                                                            var4366 = var4376;
                                                                            if (var4376 < 0) {
                                                                                var4367 += var4368;
                                                                                var4366 += var4357;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        var var4382: Int;
                                                                        var4382 = var4342 + 1;
                                                                        for (var4383 in var4340...var4382) {
                                                                            var var4384: Bool;
                                                                            var4384 = var4344(var4383, var4367);
                                                                            if (!var4384) {
                                                                                var4369 = false;
                                                                                break;
                                                                            }
                                                                            var var4386: Int;
                                                                            var4386 = var4366 - var4362;
                                                                            var4366 = var4386;
                                                                            if (var4386 < 0) {
                                                                                var4367 += var4368;
                                                                                var4366 += var4357;
                                                                            }
                                                                        }
                                                                    }
                                                                    var3795 = var4369;
                                                                } else {
                                                                    var3795 = false;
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
                                                    var e1Cx55: Int;
                                                    e1Cx55 = e1.cx;
                                                    var e1Cx56: Float;
                                                    e1Cx56 = e1.cx;
                                                    var e1Xr22: Float;
                                                    e1Xr22 = e1.xr;
                                                    newPoi.x = newPoiX13 + (e1Cx56 + e1.xr) * 24.0;
                                                    var newPoiY13: Float;
                                                    newPoiY13 = newPoi.y;
                                                    var e1Cy54: Int;
                                                    e1Cy54 = e1.cy;
                                                    var e1Cy55: Float;
                                                    e1Cy55 = e1.cy;
                                                    var e1Yr22: Float;
                                                    e1Yr22 = e1.yr;
                                                    var var4404: Float;
                                                    var4404 = e1Cy55 + e1.yr;
                                                    var e1Hei22: Float;
                                                    e1Hei22 = e1.hei;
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
                var poiX: Float;
                poiX = this.poi.x;
                poi2.x = Viewport.damp(poiX, newPoi.x, poiDampRate, this.tmod);
                var poi4: tool.FPoint;
                poi4 = this.poi;
                var poiY: Float;
                poiY = this.poi.y;
                poi4.y = Viewport.damp(poiY, newPoi.y, poiDampRate, this.tmod);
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
                var var4495: Float;
                if (null != null) {
                    var x2: Float;
                    x2 = combat3.x;
                    var y2: Float;
                    y2 = combat3.y;
                    var var4478: Float;
                    var4478 = (null.cx + null.xr) * 24.0;
                    var var4488: Float;
                    var4488 = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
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
                    var var4522: Float;
                    var4522 = this.tx + Math.cos(a) * maxDist;
                    this.combat.x = Viewport.damp(combatX2, var4522, poiDampRate, this.tmod);
                    var combatY: Float;
                    combatY = this.combat.y;
                    var var4532: Float;
                    var4532 = this.ty + Math.sin(a) * maxDist;
                    this.combat.y = Viewport.damp(combatY, var4532, poiDampRate, this.tmod);
                }
            } else {
                var combat4: tool.FPoint;
                combat4 = this.combat;
                var combatX3: Float;
                combatX3 = this.combat.x;
                combat4.x = Viewport.damp(combatX3, this.tx, poiDampRate, this.tmod);
                var combat5: tool.FPoint;
                combat5 = this.combat;
                var combatY2: Float;
                combatY2 = this.combat.y;
                combat5.y = Viewport.damp(combatY2, this.ty, poiDampRate, this.tmod);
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
        var var4573: Int;
        if (vpRectXMin < dynVpRectXMin) {
            var4573 = dynVpRectXMin;
        } else {
            var4573 = vpRectXMin;
        }
        newVpRect2.xMin = var4573;
        var vpRectYMin: Int = vpRect.yMin;
        var dynVpRectYMin: Int = dynVpRect.yMin;
        var newVpRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        var var4577: Int;
        if (vpRectYMin < dynVpRectYMin) {
            var4577 = dynVpRectYMin;
        } else {
            var4577 = vpRectYMin;
        }
        newVpRect3.yMin = var4577;
        var vpRectXMax: Int = vpRect.xMax;
        var dynVpRectXMax: Int = dynVpRect.xMax;
        var newVpRect4: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        var var4581: Int;
        if (dynVpRectXMax < vpRectXMax) {
            var4581 = dynVpRectXMax;
        } else {
            var4581 = vpRectXMax;
        }
        newVpRect4.xMax = var4581;
        var vpRectYMax: Int = vpRect.yMax;
        var dynVpRectYMax: Int = dynVpRect.yMax;
        var newVpRect5: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.newVpRect;
        var var4585: Int;
        if (dynVpRectYMax < vpRectYMax) {
            var4585 = dynVpRectYMax;
        } else {
            var4585 = vpRectYMax;
        }
        newVpRect5.yMax = var4585;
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
        var inPos2: Int = __ctx.inPos;
        var var55: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var57: Int = input2.get(inPos2);
        if (var57 == 128) {
            var57 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wid = var57;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var66: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var68: Int = input3.get(inPos3);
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
