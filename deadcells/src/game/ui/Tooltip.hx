// This file has been completely decompiled.
package ui;

import ui.Window;
import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.NewItemDesc;
import ui.Position;
import ui.SynergyUIHandler;
import ui.Window.Wrapper;

class Tooltip extends Window {
    public var x: Float;
    public var y: Float;
    public var offset: Int;
    public var pos: Position;
    public var pointer: HSprite;
    public var visible: Bool;
    public var clampInScreen: Bool;
    public var trackedEnt: Entity;
    public var itemDesc: NewItemDesc;
    public var level: pr.Level;

    public function new(level_: pr.Level, plan: Null<Int> = 0) {
        super(level_, false);
        this.level = level_;
        level_.root.addChildAt(this.root, cast(plan, Int));
        level_.uiProcesses.push(this);
        this.pos = Position.Bottom;
        this.paused = true;
        this.visible = true;
        this.clampInScreen = false;
        if (level_.isBlur) {
            super.blur();
        }
    }

    public function show(): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        this.visible = true;
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.root.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, cast 0, 1.0, cast 200);
        super.resume();
    }

    public function hide(instant: Bool = false): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        if (this.destroyed || !this.visible) {
            return;
        }
        if (instant) {
            this.root.alpha = 0.0;
            this.root.set_visible((this.visible = false));
            super.pause();
        } else {
            var tw2: Tweenie = this.tw;
            var var9: (Void -> Dynamic) = () -> this.root.alpha;
            if (var9 == null) {
                var10 = null;
            } else {
                var10 = () -> cast(var9(), Float);
            }
            var var11: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
            var12 = var11;
            var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, cast 1, 0.0, cast 300);
            var t: Tween = _tween;
            _tween.onEnd = function() {
        this.root.set_visible((this.visible = false));
        this.pause();
    };
        }
    }

    public function trackEntity(viewport: Viewport, e: Entity, pos: Position, off: Null<Float> = 0.0): Void {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        this.trackedEnt = e;
        this.pos = pos;
        this.offset = Std.int(cast(off, Float));
        if (this.offset != 0) {
            var tw2: Tweenie = this.tw;
            var var13: (Void -> Dynamic) = () -> this.offset;
            if (var13 == null) {
                var14 = null;
            } else {
                var14 = () -> cast(var13(), Float);
            }
            var var15: ((Dynamic) -> Void) = (_setV) -> this.offset = cast(_setV, Int);
            var16 = var15;
            var _tween: Tween = Tweenie.inlineL357(tw2, var14, var16, (this.offset + 8 : Float), this.offset, cast 250);
        }
        this.x = this.getTrackedX();
        this.y = this.getTrackedY();
        var viewportDx: Float = viewport.dx;
        this.x += -1000 * (viewportDx > 0.0 ? 1 : (viewportDx < 0.0 ? -1 : 0));
    }

    public function addPointer(): Void {
        if (this.pointer != null) {
            var pointer2: HSprite = this.pointer;
            if (pointer2 != null && pointer2.parent != null) {
                pointer2.parent.removeChild(pointer2);
            }
        }
        var var6: Null<Int> = 0;
        var var8: Null<Float> = 0.5;
        var var9: Null<Float> = cast 1;
        var win2: Wrapper = this.win;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var6 == null) {
            var6 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiTipPointer", var6, null);
        if (win2 != null) {
            win2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var8, Float);
        pivot2.centerFactorY = cast(var9, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.pointer = hSprite;
        if (this.bgColor != null) {
            var bgColor2: Int = cast(this.bgColor, Int);
            var pointerColor: h3d.Vector = this.pointer.color;
            var var43: Null<Float> = 1.0;
            if (var43 == null) {
                var43 = 1.0;
            }
            var var48: Int = Std.int(cast(var43, Float) * 255.0) << 24 | bgColor2;
            pointerColor.x = (var48 >> 16 & 255) / 255.0;
            pointerColor.y = (var48 >> 8 & 255) / 255.0;
            pointerColor.z = (var48 & 255) / 255.0;
            pointerColor.w = (var48 >>> 24) / 255.0;
        }
        this.invalidated = true;
    }

    public function newItem(i: tool.InventItem, buyValue: Null<Int>, sellValue: Null<Int>): Void {
        var var41: Int;
        this.itemDesc = new NewItemDesc(this, i, Std.int(this.uMaxWid * this.get_pixelScale()), this.flow, true, true);
        var itemDesc2: NewItemDesc = this.itemDesc;
        itemDesc2.isIngame = true;
        itemDesc2.buyValue = buyValue;
        itemDesc2.sellValue = sellValue;
        itemDesc2.onResize(itemDesc2.wid);
        this.disableBG = true;
        this.postUpdate();
        while (true) {
            var var35: Float = this.win.y + this.itemDesc.hei;
            if (!(this.getTrackedY() < var35)) {
                break;
            }
            var itemDescWid: Float = this.itemDesc.wid;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var41 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var41 = hxd.Window.getInstance().get_width();
            }
            var var22: Float = var41;
            var22 *= 0.4;
            if (!(itemDescWid < var22)) {
                break;
            }
            this.itemDesc.onResize(this.itemDesc.wid + Std.int(this.get_pixelScale() * 50.0));
            this.postUpdate();
        }
    }

    public override function clear(): Void {
        SynergyUIHandler.resetIncludedAndExcluded();
        if (this.itemDesc != null) {
            var itemDesc2: NewItemDesc = this.itemDesc;
            if (itemDesc2 != null && itemDesc2.parent != null) {
                itemDesc2.parent.removeChild(itemDesc2);
            }
        }
        this.itemDesc = null;
        super.clear();
    }

    public override function render(): Void {
        var var29: Float;
        var itemDescWid: Float;
        var var35: Int;
        var var14: Float;
        if (this.pointer != null) {
            var pointer2: HSprite = this.pointer;
            var var22: Float = this.get_pixelScale() * 0.5;
            pointer2.posChanged = true;
            pointer2.scaleX = var22;
            pointer2.posChanged = true;
            pointer2.scaleY = var22;
        }
        super.render();
        if (this.itemDesc != null) {
            this.itemDesc.onResize(Std.int(this.uMaxWid * this.get_pixelScale()));
            this.postUpdate();
            while (true) {
                var29 = this.win.y + this.itemDesc.hei;
                if (!(this.getTrackedY() < var29)) {
                    break;
                }
                itemDescWid = this.itemDesc.wid;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var35 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var35 = hxd.Window.getInstance().get_width();
                }
                var14 = var35;
                var14 *= 0.4;
                if (!(itemDescWid < var14)) {
                    break;
                }
                this.itemDesc.onResize(this.itemDesc.wid + Std.int(this.get_pixelScale() * 20.0));
                this.postUpdate();
            }
        }
    }

    public function getTrackedX(): Float {
        if (this.trackedEnt == null) {
            return 0.0;
        }
        var tx: Float = this.trackedEnt.get_globalSprX();
        var var3: Int = Type.enumIndex(this.pos);
        switch (var3) {
            case 2, 3:
        }
        return tx;
    }

    public function getTrackedY(): Float {
        if (this.trackedEnt == null) {
            return 0.0;
        }
        var trackedEnt2: Entity = this.trackedEnt;
        var ty: Float = (trackedEnt2.cy + trackedEnt2.yr) * 24.0 * trackedEnt2._level.scroller.scaleY + trackedEnt2._level.scroller.y;
        var var21: Int = Type.enumIndex(this.pos);
        switch (var21) {
            case 2:
                ty -= (this.trackedEnt.hei + 10.0) * this.trackedEnt._level.scroller.scaleY;
            case 3:
        }
        return ty;
    }

    public function getSize(): { var h: Float; var w: Float; } {
        var w: Int;
        var h: Int;
        if (this.itemDesc != null) {
            w = this.itemDesc.wid + Std.int(this.uSpacing * this.get_pixelScale());
        } else {
            w = this.flow.get_outerWidth();
        }
        if (this.itemDesc != null) {
            h = this.itemDesc.hei + Std.int(this.uSpacing * this.get_pixelScale());
        } else {
            h = this.flow.get_outerHeight();
        }
        return { w: w, h: h };
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.level.uiProcesses.remove(this);
    }

    public override function postUpdate(): Void {
        var p: Float;
        var var87: Int;
        var var95: Int;
        var var109: Int;
        var var118: Int;
        var var133: Int;
        var var140: Int;
        var var150: Int;
        var var152: Float;
        var var157: Int;
        var var174: Int;
        var var181: Int;
        var var191: Int;
        var var193: Float;
        var var198: Int;
        var pointer3: HSprite;
        var var225: Int;
        var pointer4: HSprite;
        var pointer5: HSprite;
        var var237: Int;
        var pointer6: HSprite;
        var var248: Float;
        var pointer7: HSprite;
        var var255: Float;
        super.postUpdate();
        var size: { var h: Float; var w: Float; } = this.getSize();
        var wid: Float = size.w;
        var hei: Float = size.h;
        if (this.trackedEnt != null) {
            var tx: Float = this.getTrackedX();
            var ty: Float = this.getTrackedY();
            if (this.pointer == null) {
                p = 0.0;
            } else {
                p = 30.0 * this.pointer.scaleX;
            }
            var var31: Float = this.x - wid * 0.5 + p;
            if (tx < var31) {
                this.x += tx - (this.x - wid * 0.5 + p);
            }
            var var43: Float = this.x + wid * 0.5 - p;
            if (var43 < tx) {
                this.x += tx - (this.x + wid * 0.5 - p);
            }
            this.y = ty;
        }
        var var15: Int = Type.enumIndex(this.pos);
        switch (var15) {
            case 2:
                var win2: Wrapper = this.win;
                win2.posChanged = true;
                win2.x = this.x - wid * 0.5;
                win2.posChanged = true;
                win2.y = this.y - hei - this.offset;
            case 3:
                var win3: Wrapper = this.win;
                win3.posChanged = true;
                win3.x = this.x - wid * 0.5;
                win3.posChanged = true;
                win3.y = this.y + this.offset;
        }
        var win4: Wrapper = this.win;
        var winX: Int = Std.int(this.win.x);
        win4.posChanged = true;
        win4.x = winX;
        var win5: Wrapper = this.win;
        var winY: Int = Std.int(this.win.y);
        win5.posChanged = true;
        win5.y = winY;
        var clampOffX: Float = 0.0;
        var clampOffY: Float = 0.0;
        if (this.clampInScreen) {
            var winX2: Float = this.win.x;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var87 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var87 = hxd.Window.getInstance().get_width();
            }
            var var90: Float = var87 * 0.01;
            if (winX2 < var90) {
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var95 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var95 = hxd.Window.getInstance().get_width();
                }
                clampOffX = var95 * 0.01 - this.win.x;
            }
            var winY2: Float = this.win.y;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var109 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var109 = hxd.Window.getInstance().get_height();
            }
            var var113: Float = var109 * 0.01;
            if (winY2 < var113) {
                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var118 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var118 = hxd.Window.getInstance().get_height();
                }
                clampOffY = var118 * 0.01 - this.win.y;
            }
            var var128: Float = this.win.x + wid;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var133 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var133 = hxd.Window.getInstance().get_width();
            }
            var var135: Float = var133;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var140 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var140 = hxd.Window.getInstance().get_width();
            }
            var var144: Float = var140 * 0.01;
            if (var135 - var144 < var128) {
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var150 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var150 = hxd.Window.getInstance().get_width();
                }
                var152 = var150;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var157 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var157 = hxd.Window.getInstance().get_width();
                }
                clampOffX = var152 - var157 * 0.01 - (this.win.x + wid);
            }
            var var169: Float = this.win.y + hei;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var174 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var174 = hxd.Window.getInstance().get_height();
            }
            var var176: Float = var174;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var181 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var181 = hxd.Window.getInstance().get_height();
            }
            var var185: Float = var181 * 0.01;
            if (var176 - var185 < var169) {
                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var191 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var191 = hxd.Window.getInstance().get_height();
                }
                var193 = var191;
                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var198 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var198 = hxd.Window.getInstance().get_height();
                }
                clampOffY = var193 - var198 * 0.01 - (this.win.y + hei);
            }
            var win6: Wrapper = this.win;
            win6.posChanged = true;
            win6.x += clampOffX;
            var win7: Wrapper = this.win;
            win7.posChanged = true;
            win7.y += clampOffY;
        }
        if (this.pointer != null) {
            var pointer2: HSprite = this.pointer;
            pointer2.posChanged = true;
            pointer2.scaleY = this.pointer.scaleX;
            var var221: Int = Type.enumIndex(this.pos);
            switch (var221) {
                case 2:
                    pointer3 = this.pointer;
                    var225 = Std.int(wid * 0.5);
                    pointer3.posChanged = true;
                    pointer3.x = var225;
                    pointer3.posChanged = true;
                    pointer3.y = hei;
                    pointer4 = this.pointer;
                    pointer4.posChanged = true;
                    pointer4.scaleY *= -1.0;
                case 3:
                    pointer5 = this.pointer;
                    var237 = Std.int(wid * 0.5);
                    pointer5.posChanged = true;
                    pointer5.x = var237;
                    pointer5.posChanged = true;
                    pointer5.y = 0.0;
            }
            if (this.trackedEnt != null) {
                pointer6 = this.pointer;
                var248 = pointer6.x + (this.getTrackedX() - this.x);
                pointer6.posChanged = true;
                pointer6.x = var248;
                pointer7 = this.pointer;
                var255 = pointer7.y + (this.getTrackedY() - this.y);
                pointer7.posChanged = true;
                pointer7.y = var255;
            }
        }
        this.root.set_visible(this.visible && !ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }
}
