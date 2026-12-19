// This file has been completely decompiled.
package libs.heaps.slib;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteInterface;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class HSpriteBE extends h2d.SpriteBatch.BatchElement implements SpriteInterface {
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
    public var allocated: Bool;

    @:extern public var animAllocated: Bool;
    public var anim(get, never): AnimManager;

    public function new(sb: HSpriteBatch, l: SpriteLib, g: String, f: Int = 0) {
        if (l.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        super(l.pages[0].clone());
        this.destroyed = false;
        this.pivot = new SpritePivot();
        sb.add(this);
        var var34: Bool = false;
        if (l != null && this.lib != l) {
            var34 = true;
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
                this.updateTile();
            }
        }
        if (g != null && g != this.groupName) {
            var34 = true;
            this.groupName = g;
        }
        if (f != this.frame) {
            var34 = true;
            this.frame = f;
        }
        if (!this.destroyed && this.groupName != null && var34) {
            var lib3: SpriteLib = this.lib;
            var groupName2: String = this.groupName;
            var var57: LibGroup;
            if (groupName2 == null) {
                var57 = lib3.currentGroup;
            } else {
                var57 = lib3.groups.get(groupName2);
            }
            this.group = var57;
            var lib2: SpriteLib = this.lib;
            var groupName3: String = this.groupName;
            var var60: LibGroup;
            if (groupName3 == null) {
                var60 = lib2.currentGroup;
            } else {
                var60 = lib2.groups.get(groupName3);
            }
            var var63: FrameData;
            if (var60 == null) {
                var63 = null;
            } else {
                var63 = var60.frames[f];
            }
            this.frameData = var63;
            if (this.frameData == null) {
                throw 'Unknown frame: ${this.groupName}($f)';
            }
            this.updateTile();
            if (this.onFrameChange != null) {
                this.onFrameChange();
            }
        }
    }

    public function onAdd(): Void {
        if (this.allocated) {
            return;
        }
        this.allocated = true;
        if (this.lib != null) {
            this.lib.addChild(this);
        }
    }

    public function onRemove(): Void {
        if (!this.allocated) {
            return;
        }
        this.allocated = false;
        if (this.lib != null) {
            this.lib.removeChild(this);
        }
    }

    public function get_anim(): AnimManager {
        if (this._animManager == null) {
            this._animManager = new AnimManager(this);
            if (this.batch != null) {
                this.batch.hasUpdate = true;
            }
            if (this.onAnimManAlloc != null) {
                this.onAnimManAlloc(this._animManager);
            }
        }
        return this._animManager;
    }

    public function toString(): String {
        return 'HSpriteBE_${this.groupName}[${this.frame}]';
    }

    public function set(l: SpriteLib, g: String, f: Int = 0, stopAllAnims: Bool = false): Void {
        var changed: Bool = false;
        if (l != null && this.lib != l) {
            changed = true;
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
                this.updateTile();
            }
        }
        if (g != null && g != this.groupName) {
            changed = true;
            this.groupName = g;
        }
        if (f != this.frame) {
            changed = true;
            this.frame = f;
        }
        if (!this.destroyed && this.groupName != null && changed) {
            if (stopAllAnims && this._animManager != null) {
                if (this._animManager == null) {
                    this._animManager = new AnimManager(this);
                    if (this.batch != null) {
                        this.batch.hasUpdate = true;
                    }
                    if (this.onAnimManAlloc != null) {
                        this.onAnimManAlloc(this._animManager);
                    }
                }
                this._animManager.stopWithoutStateAnims(null, null);
            }
            var lib3: SpriteLib = this.lib;
            var groupName2: String = this.groupName;
            var var61: LibGroup;
            if (groupName2 == null) {
                var61 = lib3.currentGroup;
            } else {
                var61 = lib3.groups.get(groupName2);
            }
            this.group = var61;
            var lib2: SpriteLib = this.lib;
            var groupName3: String = this.groupName;
            var var63: LibGroup;
            if (groupName3 == null) {
                var63 = lib2.currentGroup;
            } else {
                var63 = lib2.groups.get(groupName3);
            }
            var var66: FrameData;
            if (var63 == null) {
                var66 = null;
            } else {
                var66 = var63.frames[f];
            }
            this.frameData = var66;
            if (this.frameData == null) {
                throw 'Unknown frame: ${this.groupName}($f)';
            }
            this.updateTile();
            if (this.onFrameChange != null) {
                this.onFrameChange();
            }
        }
    }

    public function setFrame(f: Int): Void {
        var changed: Bool = f != this.frame;
        this.frame = f;
        if (!this.destroyed && this.groupName != null && changed) {
            var lib2: SpriteLib = this.lib;
            var groupName2: String = this.groupName;
            var frame2: Int = this.frame;
            var var9: LibGroup;
            if (groupName2 == null) {
                var9 = lib2.currentGroup;
            } else {
                var9 = lib2.groups.get(groupName2);
            }
            var var13: FrameData;
            if (var9 == null) {
                var13 = null;
            } else {
                var13 = var9.frames[frame2];
            }
            this.frameData = var13;
            if (this.frameData == null) {
                throw 'Unknown frame: ${this.groupName}(${this.frame})';
            }
            if (this.onFrameChange != null) {
                this.onFrameChange();
            }
            this.updateTile();
        }
    }

    public function totalFrames(): Int {
        return this.group.frames.length;
    }

    public function updateTile(): Void {
        if (this.destroyed || this.groupName == null) {
            return;
        }
        var fd: FrameData = this.frameData;
        this.lib.updTile(this.t, this.groupName, this.frame, 0.0, 0.0, null);
        if (!this.pivot.isUndefined && !this.pivot.usingFactor) {
            var var27: Float = -this.pivot.coordX - fd.realX;
            this.t.dx = Std.int((var27 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0)));
            var var38: Float = -this.pivot.coordY - fd.realY;
            this.t.dy = Std.int((var38 > 0.0 ? var38 + 0.5 : (var38 < 0.0 ? var38 - 0.5 : 0.0)));
        }
        if (!this.pivot.isUndefined && this.pivot.usingFactor) {
            this.t.dx = -Std.int(fd.realWid * this.pivot.centerFactorX + fd.realX);
            this.t.dy = -Std.int(fd.realHei * this.pivot.centerFactorY + fd.realY);
        }
    }

    public override function remove(): Void {
        super.remove();
        if (!this.destroyed) {
            this.destroyed = true;
            if (this._animManager != null) {
                this._animManager.destroy();
                this._animManager = null;
            }
        }
    }

    public override function update(et: Float): Bool {
        if (this._animManager != null) {
            if (this._animManager == null) {
                this._animManager = new AnimManager(this);
                if (this.batch != null) {
                    this.batch.hasUpdate = true;
                }
                if (this.onAnimManAlloc != null) {
                    this.onAnimManAlloc(this._animManager);
                }
            }
            var var17: AnimManager = this._animManager;
            var var20: Float;
            if (!Math.isNaN(SpriteLib.TMOD)) {
                var20 = SpriteLib.TMOD;
            } else {
                var20 = et * hxd.Timer.wantedFPS;
            }
            if (var17.needUpdates) {
                var17._update(var20);
            }
        }
        return super.update(et);
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
