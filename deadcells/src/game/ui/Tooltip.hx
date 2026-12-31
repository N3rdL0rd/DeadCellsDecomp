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
        this.visible = true;
        var _tween: Tween = this.tw.create_((cast (() -> cast this.root.alpha) : (Void -> Dynamic)), (_setV:Dynamic) -> { this.root.alpha = cast(_setV, Float); return null; }, cast 0, 1.0, null, cast 200);
        super.resume();
    }

    public function hide(instant: Bool = false): Void {
        if (this.destroyed || !this.visible) {
            return;
        }
        if (instant) {
            this.root.alpha = 0.0;
            this.root.set_visible((this.visible = false));
            super.pause();
        } else {
            var _tween: Tween = this.tw.create_(function(): Dynamic { return cast this.root.alpha; }, function(_setV: Dynamic) { this.root.alpha = cast(_setV, Float); }, cast 1, 0.0, null, cast 300);
            var t: Tween = _tween;
            _tween.onEnd = function() {
        this.root.set_visible((this.visible = false));
        this.pause();
    };
        }
    }

    public function trackEntity(viewport: Viewport, e: Entity, pos: Position, off: Null<Float> = 0.0): Void {
        this.trackedEnt = e;
        this.pos = pos;
        this.offset = Std.int(cast(off, Float));
        if (this.offset != 0) {
            Tweenie.inlineL357(this.tw, function(): Dynamic { return this.offset; }, function(_setV: Dynamic): Void { this.offset = cast(_setV, Int); }, (this.offset + 8 : Float), this.offset, cast 250);
        }
        this.x = this.getTrackedX();
        this.y = this.getTrackedY();
        var viewportDx: Float = viewport.dx;
        this.x += -1000 * (viewportDx > 0.0 ? 1 : (viewportDx < 0.0 ? -1 : 0));
    }

    public function addPointer(): Void {
        if (this.pointer != null) {
            var pointer: HSprite = this.pointer;
            if (pointer != null && pointer.parent != null) {
                pointer.parent.removeChild(pointer);
            }
        }
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        var win: Wrapper = this.win;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiTipPointer", n);
        if (win != null) {
            win.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.pointer = hSprite;
        if (this.bgColor != null) {
            var bgColor: Int = cast(this.bgColor, Int);
            var pointerColor: h3d.Vector = this.pointer.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | bgColor;
            pointerColor.x = (n2 >> 16 & 255) / 255.0;
            pointerColor.y = (n2 >> 8 & 255) / 255.0;
            pointerColor.z = (n2 & 255) / 255.0;
            pointerColor.w = (n2 >>> 24) / 255.0;
        }
        this.invalidated = true;
    }

    public function newItem(i: tool.InventItem, buyValue: Null<Int>, sellValue: Null<Int>): Void {
        this.itemDesc = new NewItemDesc(this, i, Std.int(this.uMaxWid * this.get_pixelScale()), this.flow, true, true);
        var itemDesc: NewItemDesc = this.itemDesc;
        itemDesc.isIngame = true;
        itemDesc.buyValue = buyValue;
        itemDesc.sellValue = sellValue;
        itemDesc.onResize(itemDesc.wid);
        this.disableBG = true;
        this.postUpdate();
        while (this.win.y + this.itemDesc.hei > this.getTrackedY() && this.itemDesc.wid < ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int) * 0.4) {
            this.itemDesc.onResize(this.itemDesc.wid + Std.int(this.get_pixelScale() * 50.0));
            this.postUpdate();
        }
    }

    public override function clear(): Void {
        SynergyUIHandler.resetIncludedAndExcluded();
        if (this.itemDesc != null) {
            var itemDesc: NewItemDesc = this.itemDesc;
            if (itemDesc != null && itemDesc.parent != null) {
                itemDesc.parent.removeChild(itemDesc);
            }
        }
        this.itemDesc = null;
        super.clear();
    }

    public override function render(): Void {
        if (this.pointer != null) {
            var pointer: HSprite = this.pointer;
            var scaleX: Float = this.get_pixelScale() * 0.5;
            pointer.scaleX = scaleX;
            pointer.scaleY = scaleX;
        }
        super.render();
        if (this.itemDesc != null) {
            this.itemDesc.onResize(Std.int(this.uMaxWid * this.get_pixelScale()));
            this.postUpdate();
            while (this.win.y + this.itemDesc.hei > this.getTrackedY() && this.itemDesc.wid < ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int) * 0.4) {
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
        var enumIndex: Int = Type.enumIndex(this.pos);
        switch (enumIndex) {
            case 2, 3:
        }
        return tx;
    }

    public function getTrackedY(): Float {
        if (this.trackedEnt == null) {
            return 0.0;
        }
        var trackedEnt: Entity = this.trackedEnt;
        var ty: Float = (trackedEnt.cy + trackedEnt.yr) * 24.0 * trackedEnt._level.scroller.scaleY + trackedEnt._level.scroller.y;
        var enumIndex: Int = Type.enumIndex(this.pos);
        switch (enumIndex) {
            case 2:
                ty -= (this.trackedEnt.hei + 10.0) * this.trackedEnt._level.scroller.scaleY;
            case 3:
        }
        return ty;
    }

    public function getSize(): { var h: Float; var w: Float; } {
        var w: Int = (this.itemDesc != null ? this.itemDesc.wid + Std.int(this.uSpacing * this.get_pixelScale()) : this.flow.get_outerWidth());
        var h: Int = (this.itemDesc != null ? this.itemDesc.hei + Std.int(this.uSpacing * this.get_pixelScale()) : this.flow.get_outerHeight());
        return { w: w, h: h };
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.level.uiProcesses.remove(this);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var size: { var h: Float; var w: Float; } = this.getSize();
        var wid: Float = size.w;
        var hei: Float = size.h;
        if (this.trackedEnt != null) {
            var tx: Float = this.getTrackedX();
            var ty: Float = this.getTrackedY();
            var p: Float = (this.pointer == null ? 0.0 : 30.0 * this.pointer.scaleX);
            var value: Float = this.x - wid * 0.5 + p;
            if (tx < value) {
                this.x += tx - (this.x - wid * 0.5 + p);
            }
            var value2: Float = this.x + wid * 0.5 - p;
            if (value2 < tx) {
                this.x += tx - (this.x + wid * 0.5 - p);
            }
            this.y = ty;
        }
        var enumIndex: Int = Type.enumIndex(this.pos);
        switch (enumIndex) {
            case 2:
                var win2: Wrapper = this.win;
                win2.x = this.x - wid * 0.5;
                win2.y = this.y - hei - this.offset;
            case 3:
                var win3: Wrapper = this.win;
                win3.x = this.x - wid * 0.5;
                win3.y = this.y + this.offset;
        }
        var win4: Wrapper = this.win;
        var winX: Int = Std.int(this.win.x);
        win4.x = winX;
        var win5: Wrapper = this.win;
        var winY: Int = Std.int(this.win.y);
        win5.y = winY;
        var clampOffX: Float = 0.0;
        var clampOffY: Float = 0.0;
        if (this.clampInScreen) {
            var winX2: Float = this.win.x;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value3: Float = customStageWidth * 0.01;
            if (winX2 < value3) {
                var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                clampOffX = customStageWidth2 * 0.01 - this.win.x;
            }
            var winY2: Float = this.win.y;
            var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value4: Float = customStageHeight * 0.01;
            if (winY2 < value4) {
                var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                clampOffY = customStageHeight2 * 0.01 - this.win.y;
            }
            var value5: Float = this.win.x + wid;
            var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var customStageWidth4: Float = customStageWidth3;
            var customStageWidth5: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value6: Float = customStageWidth5 * 0.01;
            if (customStageWidth4 - value6 < value5) {
                var customStageWidth6: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var customStageWidth7: Float;
                customStageWidth7 = customStageWidth6;
                var customStageWidth8: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                clampOffX = customStageWidth7 - customStageWidth8 * 0.01 - (this.win.x + wid);
            }
            var value7: Float = this.win.y + hei;
            var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var customStageHeight4: Float = customStageHeight3;
            var customStageHeight5: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var value8: Float = customStageHeight5 * 0.01;
            if (customStageHeight4 - value8 < value7) {
                var customStageHeight6: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                var customStageHeight7: Float;
                customStageHeight7 = customStageHeight6;
                var customStageHeight8: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                clampOffY = customStageHeight7 - customStageHeight8 * 0.01 - (this.win.y + hei);
            }
            var win6: Wrapper = this.win;
            win6.x += clampOffX;
            var win7: Wrapper = this.win;
            win7.y += clampOffY;
        }
        if (this.pointer != null) {
            var pointer2: HSprite = this.pointer;
            pointer2.scaleY = this.pointer.scaleX;
            var enumIndex2: Int = Type.enumIndex(this.pos);
            var pointer3: HSprite;
            var x: Int;
            var pointer4: HSprite;
            var pointer5: HSprite;
            var x2: Int;
            switch (enumIndex2) {
                case 2:
                    pointer3 = this.pointer;
                    x = Std.int(wid * 0.5);
                    pointer3.x = x;
                    pointer3.y = hei;
                    pointer4 = this.pointer;
                    pointer4.scaleY *= -1.0;
                case 3:
                    pointer5 = this.pointer;
                    x2 = Std.int(wid * 0.5);
                    pointer5.x = x2;
                    pointer5.y = 0.0;
            }
            if (this.trackedEnt != null) {
                var pointer6: HSprite;
                pointer6 = this.pointer;
                var x3: Float;
                x3 = pointer6.x + (this.getTrackedX() - this.x);
                pointer6.x = x3;
                var pointer7: HSprite;
                pointer7 = this.pointer;
                var y: Float;
                y = pointer7.y + (this.getTrackedY() - this.y);
                pointer7.y = y;
            }
        }
        this.root.set_visible(this.visible && !ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }
}
