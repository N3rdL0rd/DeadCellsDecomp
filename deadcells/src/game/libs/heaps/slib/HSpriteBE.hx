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
        var flag: Bool = false;
        if (l != null && this.lib != l) {
            flag = true;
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
                var pivot: SpritePivot;
                pivot = this.pivot;
                pivot.centerFactorX = this.lib.defaultCenterX;
                pivot.centerFactorY = this.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                this.updateTile();
            }
        }
        if (g != null && g != this.groupName) {
            flag = true;
            this.groupName = g;
        }
        if (f != this.frame) {
            flag = true;
            this.frame = f;
        }
        if (!this.destroyed && this.groupName != null && flag) {
            var lib3: SpriteLib = this.lib;
            var groupName2: String = this.groupName;
            var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            this.group = currentGroup;
            var lib2: SpriteLib = this.lib;
            var groupName3: String = this.groupName;
            var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[f]);
            this.frameData = frame;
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
                var pivot: SpritePivot;
                pivot = this.pivot;
                pivot.centerFactorX = this.lib.defaultCenterX;
                pivot.centerFactorY = this.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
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
            var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            this.group = currentGroup;
            var lib2: SpriteLib = this.lib;
            var groupName3: String = this.groupName;
            var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[f]);
            this.frameData = frame;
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
            var lib: SpriteLib = this.lib;
            var groupName: String = this.groupName;
            var frame: Int = this.frame;
            var currentGroup: LibGroup = (groupName == null ? lib.currentGroup : lib.groups.get(groupName));
            var frame3: FrameData = (currentGroup == null ? null : currentGroup.frames[frame]);
            this.frameData = frame3;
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
        this.lib.updTile(this.t, this.groupName, this.frame, (null : TileFlipMode));
        var checkedPivot = this.pivot;
        if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
            var value: Float = -this.pivot.coordX - fd.realX;
            var offset427: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            this.t.dx = offset427;
            var value2: Float = -this.pivot.coordY - fd.realY;
            var offset587: Int = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
            this.t.dy = offset587;
        }
        var checkedPivot2 = this.pivot;
        if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
            var offset806: Int = Std.int(fd.realWid * this.pivot.centerFactorX + fd.realX);
            this.t.dx = -offset806;
            var offset890: Int = Std.int(fd.realHei * this.pivot.centerFactorY + fd.realY);
            this.t.dy = -offset890;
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
            var animManager: AnimManager = this._animManager;
            var tmod: Float = (!Math.isNaN(SpriteLib.TMOD) ? SpriteLib.TMOD : et * hxd.Timer.wantedFPS);
            if (animManager.needUpdates) {
                animManager._update(tmod);
            }
        }
        return super.update(et);
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
