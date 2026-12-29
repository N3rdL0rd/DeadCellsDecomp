// This file has been completely decompiled.
package libs.heaps.slib;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteInterface;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class HSprite extends h2d.Drawable implements SpriteInterface {
    public var _animManager: AnimManager;
    public var lib: SpriteLib;
    public var groupName: String;
    public var group: LibGroup;
    public var frame: Int;
    public var frameData: FrameData;
    public var pivot: SpritePivot;
    public var destroyed: Bool;
    public var onAnimManAlloc: ((AnimManager) -> Void);
    public var onFrameChange: (Void -> Void);
    public var onPageChange: (Void -> Void);
    public var rawTile: h2d.Tile;
    public var lastPage: Int;
    public var syncOnlyIfVisible: Bool;

    @:extern public var animAllocated: Bool;
    public var anim(get, never): AnimManager;

    extern public inline function syncTile(): Void {
        var offset: h2d.col.IPoint;
        if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
            var frameData: FrameData = this.frameData;
            this.rawTile.setPosition(frameData.x, frameData.y);
            this.rawTile.setSize(frameData.wid, frameData.hei);
            var realX: Float = frameData.realX;
            var realY: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            offset = new h2d.col.IPoint();
            if (this.pivot.isUsingCoord()) {
                offset.x = -Std.int(this.pivot.coordX + realX);
                offset.y = -Std.int(this.pivot.coordY + realY);
            } else if (this.pivot.isUsingFactor()) {
                offset.x = -Std.int(realWid * this.pivot.centerFactorX + realX);
                offset.y = -Std.int(realHei * this.pivot.centerFactorY + realY);
            }
        } else {
            var rawTileWidth: Float = this.rawTile.width;
            var rawTileHeight: Float = this.rawTile.height;
            offset = new h2d.col.IPoint();
            if (this.pivot.isUsingCoord()) {
                offset.x = -Std.int(this.pivot.coordX);
                offset.y = -Std.int(this.pivot.coordY);
            } else if (this.pivot.isUsingFactor()) {
                offset.x = -Std.int(rawTileWidth * this.pivot.centerFactorX);
                offset.y = -Std.int(rawTileHeight * this.pivot.centerFactorY);
            }
        }
        this.rawTile.dx = offset.x;
        this.rawTile.dy = offset.y;
    }

    public function new(l: SpriteLib, g: String, f: Int = 0, parent: h2d.Object<Dynamic> = null) {
        super(parent);
        this.destroyed = false;
        this.pivot = new SpritePivot();
        this.lastPage = -1;
        this.syncOnlyIfVisible = true;
        if (l != null) {
            if (l != null) {
                if (l.pages == null || l.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (g == null) {
                    this.groupName = null;
                    this.group = null;
                    this.frameData = null;
                }
                if (this.allocated && this.lib != null) {
                    this.lib.removeChild(this);
                }
                this.lib = l;
                if (this.allocated) {
                    this.lib.addChild(this);
                }
                if (this.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = this.pivot;
                    pivot2.centerFactorX = this.lib.defaultCenterX;
                    pivot2.centerFactorY = this.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (g != null && g != this.groupName) {
                this.groupName = g;
            }
            if (!this.destroyed && this.lib != null && this.groupName != null) {
                var lib3: SpriteLib;
                lib3 = this.lib;
                var groupName2: String;
                groupName2 = this.groupName;
                var var52: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                this.group = var52;
                var lib2: SpriteLib;
                lib2 = this.lib;
                var groupName3: String;
                groupName3 = this.groupName;
                var var54: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var var57: FrameData = (var54 == null ? null : var54.frames[f]);
                this.frameData = var57;
                if (this.frameData == null) {
                    throw 'Unknown frame: ${this.groupName}($f)';
                }
                if (this.rawTile == null) {
                    this.rawTile = this.lib.pages[this.frameData.page].clone();
                } else {
                    this.rawTile.setTexture(this.lib.pages[this.frameData.page].innerTex);
                }
                if (this.lastPage != this.frameData.page && this.onPageChange != null) {
                    this.onPageChange();
                }
                this.lastPage = this.frameData.page;
                this.setFrame(f);
            } else {
                this.setEmptyTexture();
            }
        } else {
            this.setEmptyTexture();
        }
    }

    public override function toString(): String {
        return 'HSprite_${this.groupName}[${this.frame}]';
    }

    public function get_anim(): AnimManager {
        if (this._animManager == null) {
            this._animManager = new AnimManager(this);
            if (this.onAnimManAlloc != null) {
                this.onAnimManAlloc(this._animManager);
            }
        }
        return this._animManager;
    }

    public function setEmptyTexture(): Void {
        this.rawTile = h2d.Tile.fromColor(8453888, 4, 4, null, null);
    }

    public inline function set(l: SpriteLib, g: String, frame: Int = 0, stopAllAnims: Bool = false): Void {
        if (l != null) {
            if (l.pages == null || l.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (g == null) {
                this.groupName = null;
                this.group = null;
                this.frameData = null;
            }
            if (this.allocated && this.lib != null) {
                this.lib.removeChild(this);
            }
            this.lib = l;
            if (this.allocated) {
                this.lib.addChild(this);
            }
            if (this.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = this.pivot;
                pivot2.centerFactorX = this.lib.defaultCenterX;
                pivot2.centerFactorY = this.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (g != null && g != this.groupName) {
            this.groupName = g;
        }
        if (!this.destroyed && this.lib != null && this.groupName != null) {
            if (stopAllAnims && this._animManager != null) {
                this.get_anim().stopWithoutStateAnims(null, null);
            }
            var lib3: SpriteLib = this.lib;
            var groupName2: String = this.groupName;
            var var54: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            this.group = var54;
            var lib2: SpriteLib = this.lib;
            var groupName3: String = this.groupName;
            var var56: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var var59: FrameData = (var56 == null ? null : var56.frames[frame]);
            this.frameData = var59;
            if (this.frameData == null) {
                throw 'Unknown frame: ${this.groupName}($frame)';
            }
            if (this.rawTile == null) {
                this.rawTile = this.lib.pages[this.frameData.page].clone();
            } else {
                this.rawTile.setTexture(this.lib.pages[this.frameData.page].innerTex);
            }
            if (this.lastPage != this.frameData.page && this.onPageChange != null) {
                this.onPageChange();
            }
            this.lastPage = this.frameData.page;
            this.setFrame(frame);
        } else {
            this.setEmptyTexture();
        }
    }

    public function setFrame(f: Int): Void {
        var old: Int = this.frame;
        this.frame = f;
        if (!this.destroyed && this.lib != null && this.groupName != null) {
            var prev: FrameData = this.frameData;
            var lib2: SpriteLib = this.lib;
            var groupName2: String = this.groupName;
            var frame: Int = this.frame;
            var var9: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2));
            var var14: FrameData = (var9 == null ? null : var9.frames[frame]);
            this.frameData = var14;
            if (this.frameData == null) {
                throw 'Unknown frame: ${this.groupName}(${this.frame})';
            }
            var lastPage2: Int = this.lastPage;
            if (lastPage2 != this.frameData.page) {
                this.rawTile.setTexture(this.lib.pages[this.frameData.page].innerTex);
                this.lastPage = this.frameData.page;
                if (this.onPageChange != null) {
                    this.onPageChange();
                }
            }
            if (this.onFrameChange != null) {
                this.onFrameChange();
            }
        }
    }

    public function fitToBox(w: Float, h: Null<Float>, useFrameDataRealSize: Null<Bool> = false): Void {
        if (cast(useFrameDataRealSize, Bool) && this.frameData != null) {
            var var7: Float = w / this.frameData.realWid;
            var var10: Null<Float> = (h == null ? w : h);
            var var32: Float = cast(var10, Float) / this.frameData.realHei;
            var var33: Float = (var7 < var32 ? var7 : var32);
            this.posChanged = true;
            this.scaleX = var33;
            this.posChanged = true;
            this.scaleY = var33;
        } else {
            var offset: h2d.col.IPoint;
            if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
                var frameData2: FrameData = this.frameData;
                this.rawTile.setPosition(frameData2.x, frameData2.y);
                this.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                offset = new h2d.col.IPoint();
                var pivot1: SpritePivot = this.pivot;
                if (!pivot1.isUndefined && !pivot1.usingFactor) {
                    offset.x = -Std.int(this.pivot.coordX + realX2);
                    offset.y = -Std.int(this.pivot.coordY + realY2);
                } else {
                    var pivot2: SpritePivot = this.pivot;
                    if (!pivot2.isUndefined && pivot2.usingFactor) {
                        offset.x = -Std.int(realWid2 * this.pivot.centerFactorX + realX2);
                        offset.y = -Std.int(realHei2 * this.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = this.rawTile.width;
                var rawTileHeight: Float = this.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot3: SpritePivot = this.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    offset.x = -Std.int(this.pivot.coordX);
                    offset.y = -Std.int(this.pivot.coordY);
                } else {
                    var pivot4: SpritePivot = this.pivot;
                    if (!pivot4.isUndefined && pivot4.usingFactor) {
                        offset.x = -Std.int(rawTileWidth * this.pivot.centerFactorX);
                        offset.y = -Std.int(rawTileHeight * this.pivot.centerFactorY);
                    }
                }
            }
            this.rawTile.dx = offset.x;
            this.rawTile.dy = offset.y;
            var var111: Float = w / this.rawTile.width;
            if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
                var frameData3: FrameData = this.frameData;
                this.rawTile.setPosition(frameData3.x, frameData3.y);
                this.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                offset = new h2d.col.IPoint();
                var pivot5: SpritePivot = this.pivot;
                if (!pivot5.isUndefined && !pivot5.usingFactor) {
                    offset.x = -Std.int(this.pivot.coordX + realX3);
                    offset.y = -Std.int(this.pivot.coordY + realY3);
                } else {
                    var pivot6: SpritePivot = this.pivot;
                    if (!pivot6.isUndefined && pivot6.usingFactor) {
                        offset.x = -Std.int(realWid3 * this.pivot.centerFactorX + realX3);
                        offset.y = -Std.int(realHei3 * this.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = this.rawTile.width;
                var rawTileHeight2: Float = this.rawTile.height;
                offset = new h2d.col.IPoint();
                var pivot7: SpritePivot = this.pivot;
                if (!pivot7.isUndefined && !pivot7.usingFactor) {
                    offset.x = -Std.int(this.pivot.coordX);
                    offset.y = -Std.int(this.pivot.coordY);
                } else {
                    var pivot8: SpritePivot = this.pivot;
                    if (!pivot8.isUndefined && pivot8.usingFactor) {
                        offset.x = -Std.int(rawTileWidth2 * this.pivot.centerFactorX);
                        offset.y = -Std.int(rawTileHeight2 * this.pivot.centerFactorY);
                    }
                }
            }
            this.rawTile.dx = offset.x;
            this.rawTile.dy = offset.y;
            var var197: Null<Float> = (h == null ? w : h);
            var var202: Float = cast(var197, Float) / this.rawTile.height;
            var var203: Float = (var111 < var202 ? var111 : var202);
            this.posChanged = true;
            this.scaleX = var203;
            this.posChanged = true;
            this.scaleY = var203;
        }
    }

    public function totalFrames(): Int {
        return this.group.frames.length;
    }

    public function addOrUpdateNormalMapTexture(normalMapTexture: h3d.mat.Texture): Void {
        var normalMapShader: NormalMap = (cast super.getShader(NormalMap) : NormalMap);
        if (normalMapShader == null) {
            normalMapShader = new NormalMap(normalMapTexture);
            var normalMapShaderScale__: h3d.Vector = normalMapShader.scale__;
            normalMapShaderScale__.x = (this.scaleX < 0.0 ? -1.0 : 1.0);
            normalMapShaderScale__.y = 1.0;
            normalMapShaderScale__.z = 1.0;
            normalMapShaderScale__.w = 1.0;
            (cast super.addShader(normalMapShader) : NormalMap);
        } else {
            var texture__Id: Int = normalMapShader.texture__.id;
            if (texture__Id != normalMapTexture.id) {
                normalMapShader.texture__ = normalMapTexture;
            } else {
                tool.log.LogUtils.logWarning("Trying to add an already registered normal map texture on sprite " + this.groupName + ".", cast { fileName: "libs/heaps/slib/HSprite.hx", lineNumber: 218, className: "libs.heaps.slib.HSprite", methodName: "addOrUpdateNormalMapTexture" });
            }
        }
    }

    public override function onAdd(): Void {
        super.onAdd();
        this.destroyed = false;
        if (this.lib != null) {
            this.lib.addChild(this);
        }
    }

    public override function onRemove(): Void {
        super.onRemove();
        this.destroyed = true;
        if (this.lib != null) {
            this.lib.removeChild(this);
        }
        if (this._animManager != null) {
            this._animManager.destroy();
            this._animManager = null;
        }
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.getBoundsRec(relativeTo, out, forSize);
        if (this.frameData != null) {
            var realWid: Float = this.frameData.realWid;
            var realHei: Float = this.frameData.realHei;
            var dx: Int = 0;
            var dy: Int = 0;
            if (this.pivot.isUsingCoord()) {
                dx = -Std.int(this.pivot.coordX);
                dy = -Std.int(this.pivot.coordY);
            } else if (this.pivot.isUsingFactor()) {
                dx = -Std.int(realWid * this.pivot.centerFactorX);
                dy = -Std.int(realHei * this.pivot.centerFactorY);
            }
            super.addBounds(relativeTo, out, dx, dy, this.frameData.realWid, this.frameData.realHei);
        } else {
            var offset: h2d.col.IPoint;
            if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
                var frameData2: FrameData = this.frameData;
                this.rawTile.setPosition(frameData2.x, frameData2.y);
                this.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX + realX2);
                    offset.y = -Std.int(this.pivot.coordY + realY2);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid2 * this.pivot.centerFactorX + realX2);
                    offset.y = -Std.int(realHei2 * this.pivot.centerFactorY + realY2);
                }
            } else {
                var rawTileWidth: Float = this.rawTile.width;
                var rawTileHeight: Float = this.rawTile.height;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX);
                    offset.y = -Std.int(this.pivot.coordY);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth * this.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight * this.pivot.centerFactorY);
                }
            }
            this.rawTile.dx = offset.x;
            this.rawTile.dy = offset.y;
            var rawTileDx: Int = this.rawTile.dx;
            if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
                var frameData3: FrameData = this.frameData;
                this.rawTile.setPosition(frameData3.x, frameData3.y);
                this.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX + realX3);
                    offset.y = -Std.int(this.pivot.coordY + realY3);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid3 * this.pivot.centerFactorX + realX3);
                    offset.y = -Std.int(realHei3 * this.pivot.centerFactorY + realY3);
                }
            } else {
                var rawTileWidth2: Float = this.rawTile.width;
                var rawTileHeight2: Float = this.rawTile.height;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX);
                    offset.y = -Std.int(this.pivot.coordY);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth2 * this.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight2 * this.pivot.centerFactorY);
                }
            }
            this.rawTile.dx = offset.x;
            this.rawTile.dy = offset.y;
            var rawTileDy: Int = this.rawTile.dy;
            if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
                var frameData4: FrameData = this.frameData;
                this.rawTile.setPosition(frameData4.x, frameData4.y);
                this.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float = frameData4.realX;
                var realY4: Float = frameData4.realY;
                var realWid4: Float = frameData4.realWid;
                var realHei4: Float = frameData4.realHei;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX + realX4);
                    offset.y = -Std.int(this.pivot.coordY + realY4);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid4 * this.pivot.centerFactorX + realX4);
                    offset.y = -Std.int(realHei4 * this.pivot.centerFactorY + realY4);
                }
            } else {
                var rawTileWidth3: Float = this.rawTile.width;
                var rawTileHeight3: Float = this.rawTile.height;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX);
                    offset.y = -Std.int(this.pivot.coordY);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth3 * this.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight3 * this.pivot.centerFactorY);
                }
            }
            this.rawTile.dx = offset.x;
            this.rawTile.dy = offset.y;
            var rawTileWidth4: Int = this.rawTile.width;
            if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
                var frameData5: FrameData = this.frameData;
                this.rawTile.setPosition(frameData5.x, frameData5.y);
                this.rawTile.setSize(frameData5.wid, frameData5.hei);
                var realX5: Float = frameData5.realX;
                var realY5: Float = frameData5.realY;
                var realWid5: Float = frameData5.realWid;
                var realHei5: Float = frameData5.realHei;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX + realX5);
                    offset.y = -Std.int(this.pivot.coordY + realY5);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(realWid5 * this.pivot.centerFactorX + realX5);
                    offset.y = -Std.int(realHei5 * this.pivot.centerFactorY + realY5);
                }
            } else {
                var rawTileWidth5: Float = this.rawTile.width;
                var rawTileHeight4: Float = this.rawTile.height;
                offset = new h2d.col.IPoint();
                if (this.pivot.isUsingCoord()) {
                    offset.x = -Std.int(this.pivot.coordX);
                    offset.y = -Std.int(this.pivot.coordY);
                } else if (this.pivot.isUsingFactor()) {
                    offset.x = -Std.int(rawTileWidth5 * this.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight4 * this.pivot.centerFactorY);
                }
            }
            this.rawTile.dx = offset.x;
            this.rawTile.dy = offset.y;
            super.addBounds(relativeTo, out, rawTileDx, rawTileDy, rawTileWidth4, this.rawTile.height);
        }
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        var var14: h2d.col.IPoint;
        if (!this.destroyed && this.lib != null && this.groupName != null && this.frameData != null) {
            var frameData2: FrameData = this.frameData;
            this.rawTile.setPosition(frameData2.x, frameData2.y);
            this.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var14 = new h2d.col.IPoint();
            if (this.pivot.isUsingCoord()) {
                var14.x = -Std.int(this.pivot.coordX + realX2);
                var14.y = -Std.int(this.pivot.coordY + realY2);
            } else {
                if (this.pivot.isUsingFactor()) {
                    var14.x = -Std.int(realWid2 * this.pivot.centerFactorX + realX2);
                    var14.y = -Std.int(realHei2 * this.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = this.rawTile.width;
            var rawTileHeight: Float = this.rawTile.height;
            var14 = new h2d.col.IPoint();
            if (this.pivot.isUsingCoord()) {
                var14.x = -Std.int(this.pivot.coordX);
                var14.y = -Std.int(this.pivot.coordY);
            } else {
                if (this.pivot.isUsingFactor()) {
                    var14.x = -Std.int(rawTileWidth * this.pivot.centerFactorX);
                    var14.y = -Std.int(rawTileHeight * this.pivot.centerFactorY);
                }
            }
        }
        this.rawTile.dx = var14.x;
        this.rawTile.dy = var14.y;
        super.emitTile(ctx, this.rawTile);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (this.syncOnlyIfVisible && !this.visible) {
            return;
        }
        super.sync(ctx);
        if (this._animManager != null) {
            var anim: AnimManager = this.get_anim();
            var var13: Float = (!Math.isNaN(SpriteLib.TMOD) ? SpriteLib.TMOD : ctx.elapsedTime * hxd.Timer.wantedFPS);
            if (anim.needUpdates) {
                anim._update(var13);
            }
        }
    }
}
