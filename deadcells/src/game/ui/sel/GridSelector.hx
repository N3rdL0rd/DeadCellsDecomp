// This file has been completely decompiled.
package ui.sel;

import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Cooldown.__ClosureCtx_24652;
import libs.Cooldown.__ClosureCtx_24654;
import libs.Cooldown.__ClosureCtx_24660;

class GridSelector extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var mainFlow: h2d.Flow;
    public var title: Text;
    public var mask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var fbItems: FlowBox;
    public var wrapperItem: h2d.Object;
    public var entries: Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }>;
    public var sections: Array<{ var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; }>;
    public var hei: Int;
    public var sectionIdx: Int;
    public var curX: Int;
    public var curY: Int;
    public var selectionSG: h2d.ScaleGrid;
    public var rightFlow: h2d.Flow;
    public var scrollTweenTime: Float;
    public var disableNextScrollTween: Bool;
    public var closeOnValidate: Bool;
    public var onClose: (Void -> Void);
    public var hasMoved: Bool;

    public function new() {
        this.hasMoved = false;
        this.closeOnValidate = true;
        this.disableNextScrollTween = false;
        this.scrollTweenTime = 0.2;
        this.curY = -1;
        this.curX = -1;
        this.sectionIdx = 0;
        super(Main.ME);
        this.pauseGame();
        this.controller = Boot.ME.controller.createAccess("GridSelector", true);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.setControlLabel();
        this.mainFlow = new h2d.Flow(this.root);
        this.mainFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.mainFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var mainFlow3: h2d.Flow = this.mainFlow;
        var mainFlow2: h2d.Flow = this.mainFlow;
        var sp: Float = this.get_pixelScale() * 8.0;
        mainFlow3.set_horizontalSpacing(mainFlow2.set_verticalSpacing(Std.int(sp)));
        this.title = new Text(null, false, true);
        this.title.set_text(this.getTitleText());
        this.title.set_textAlign(h2d.Text.Align.Center);
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5);
        this.mainFlow.addChild(this.fbItems);
        this.mask = new h2d.Mask(0, 0, null);
        this.fbItems.addChild(this.mask);
        this.wrapperItem = new h2d.Object(null);
        this.mask.addChild(this.wrapperItem);
        this.selectionSG = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.mask.addChild(this.selectionSG);
        this.inter = new h2d.Interactive(this.mask.width, this.mask.height, this.mask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        if (this.controller == null) {
            return;
        }
        var arg0Controller: tool.Controller.ControllerAccess = this.controller;
        if (arg0Controller.parent.exclusiveId != arg0Controller.id) {
            return;
        }
        if (e.wheelDelta < 0.0) {
            this.moveSelection(0, -1, true, false);
        } else {
            if (e.wheelDelta > 0.0) {
                this.moveSelection(0, 1, true, false);
            }
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.mask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var mask: h2d.Object = this.mask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (mask != null) {
            mask.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.sliderScroller = hSprite;
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.initRightFlow();
        this.initGrid();
        this.onResize();
    }

    public function get_wid(): Int {
        return 8;
    }

    public function get_maxPixelHei(): Int {
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        return Std.int(customStageHeight * 0.6);
    }

    public function get_entryWid(): Int {
        return 24;
    }

    public function get_entryHei(): Int {
        return 24;
    }

    public function pauseGame(): Void {
        HUD.ME.hide(null);
        pr.Game.ME.modalPause(false);
    }

    public function setControlLabel(): Void {
        super.createControlLabel([cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) }, cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }]);
    }

    public function getTitleText(): String {
        return Lang.t.untranslated("Grid Selector");
    }

    public function isEntryLocked(i: Int): Bool {
        return false;
    }

    public function getIconBmp(i: Int, p: h2d.Object): h2d.Object {
        return new h2d.Bitmap(h2d.Tile.fromColor(16777215, this.get_entryWid(), this.get_entryHei(), null, null), p);
    }

    public function getLockSprite(p: h2d.Object, i: Null<Int>): h2d.Object {
        var zzSmooth: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0, null);
        if (p != null) {
            p.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        return hSprite;
    }

    public function initGrid(): Void {
        var placeholderArray: Array<Int> = ([] : Array<Int>);
        for (i in 0...50) {
            placeholderArray.push(i);
        }
        this.initEntries(placeholderArray.length);
    }

    public function initEntries(size: Int): Void {
        var cx: Int = 0;
        var cy: Int = 0;
        this.sections = ([] : Array<{ var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; }>);
        this.entries = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }>);
        for (i in 0...size) {
            this.addEntryAt(i, cx, cy);
            cx++;
            if (cx >= this.get_wid()) {
                cx = 0;
                cy++;
            }
        }
    }

    public function addSectionAt(sectionName: String, cy: Int, length: Int): Int {
        this.hei = cy + 1;
        var f: h2d.Flow = new h2d.Flow(this.wrapperItem);
        this.sectionIdx++;
        var section: { var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; } = { f: f, cy: cy, firstIndex: this.entries.length, idx: this.sectionIdx };
        this.sections.push(section);
        this.createNewSectionText(f, sectionName);
        var n: Int = Std.int(this.get_pixelScale() * 4.0);
        f.set_paddingTop(n);
        f.set_paddingBottom(n);
        var cx: Int = 0;
        cy++;
        for (i in 0...length) {
            if (cx >= this.get_wid()) {
                cx = 0;
                cy++;
            }
            this.addEntryAt(section.firstIndex + i, cx, cy, this.sectionIdx);
            cx++;
        }
        return cy + 1;
    }

    public function createNewSectionText(f: h2d.Flow, sectionName: String): Text {
        var text: Text = new Text(f, null, null);
        text.set_text(sectionName);
        f.onBeforeReflow = () -> {
        var pixelScale: Float = this.get_pixelScale();
        text.scaleX = pixelScale;
        text.scaleY = pixelScale;
        return;
    };
        return text;
    }

    public function addEntryAt(i: Int, cx: Int, cy: Int, sectionIdx: Int = 0): { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } {
        this.hei = cy + 1;
        var f = new h2d.Flow(this.wrapperItem);
        var isLocked = this.isEntryLocked(i);
        var bmp: h2d.Object = isLocked ? this.getLockSprite(f, i) : this.getIconBmp(i, f);
        var entry: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } = { f: f, i: i, cx: cx, cy: cy, isLocked: isLocked, sectionIdx: sectionIdx };
        this.entries.push(entry);
        f.onBeforeReflow = function() {
            var pixelScale: Float = this.get_pixelScale();
            bmp.scaleX = pixelScale;
            bmp.scaleY = pixelScale;
        };
        var inter: h2d.Interactive = new h2d.Interactive(this.get_entryWid(), this.get_entryHei(), bmp, null);
        inter.onMove = function(event: hxd.Event) {
            this.selectEntry(entry, false);
        };
        inter.onClick = function(e: hxd.Event) {
            this.onValidate();
        };
        return entry;
    }

    public function initRightFlow(): Void {
    }

    public function getEntryAt(cx: Int, cy: Int): { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } {
        for (i in this.entries) {
            if (i.cx == cx && i.cy == cy) {
                return i;
            }
        }
        return null;
    }

    public function moveSelection(dx: Int, dy: Int, scroll: Bool = true, wrapAround: Bool = true, forceUpdate: Bool = false): Void {
        var newX = this.curX;
        var newY = this.curY;
        var computeMovement = function(start: Int, change: Int, limit: Int, vertical: Bool = false): Int {
                var newVal: Int = start;
                var getEntry: (Void -> { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }) = () -> {
                if (vertical) {
                    return this.getEntryAt(newX, newVal);
                }
                return this.getEntryAt(newVal, newY);
            };
                while (true) {
                    newVal += change;
                    if (newVal < 0) {
                        if (!wrapAround) {
                            return start;
                        }
                        newVal = limit - 1;
                        if (!(vertical)) {
                            dy = -1;
                        }
                        if (getEntry() != null) {
                            return newVal;
                        }
                    }
                    if (newVal >= limit) {
                        if (!wrapAround) {
                            return start;
                        }
                        newVal = 0;
                        if (!(vertical)) {
                            dy = 1;
                        }
                    }
                    if (getEntry() == null && vertical) {
                        var newX2: Int = newX;
                        if (newX2 > 0) {
                            var tempX: Int;
                            tempX = newX;
                            while (tempX > 0) {
                                tempX--;
                                if (this.getEntryAt(tempX, newVal) != null) {
                                    newX = tempX;
                                    return newVal;
                                }
                            }
                        }
                    }
                    if (getEntry() != null) {
                        break;
                    }
                }
                return newVal;
        };
        if (dx != 0) {
            newX = computeMovement(this.curX, dx, this.get_wid());
        }
        if (dy != 0) {
            newY = computeMovement(this.curY, dy, this.hei, true);
        }
        if (newX != this.curX || newY != this.curY || forceUpdate) {
            this.beforeUpdateSelection();
            this.curX = newX;
            this.curY = newY;
            this.updateSelection(scroll);
        }
    }

    public function selectEntry(entry: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }, scroll: Bool = true): Void {
        this.selectEntryAt(entry.cx, entry.cy, scroll);
    }

    public function selectEntryAt(cx: Int, cy: Int, scroll: Bool = true): Void {
        if (this.curX == cx && this.curY == cy) {
            return;
        }
        this.beforeUpdateSelection();
        this.curX = cx;
        this.curY = cy;
        this.updateSelection(scroll);
    }

    public function beforeUpdateSelection(): Void {
    }

    public function updateSelection(scroll: Bool = true): Void {
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        if (scroll) {
            this.updateScrollingBox();
        }
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var outerWidth: Int = this.getEntryAt(this.curX, this.curY).f.get_outerWidth();
        var n: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.set_width(Std.int((outerWidth + n) / pixelScale));
        var selectionSG3: h2d.ScaleGrid = this.selectionSG;
        var outerHeight: Int = this.getEntryAt(this.curX, this.curY).f.get_outerHeight();
        var n2: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale2: Float = this.get_pixelScale();
        selectionSG3.set_height(Std.int((outerHeight + n2) / pixelScale2));
        this.updateRightFlow();
    }

    public function updateRightFlow(): Void {
    }

    public function updateScrollingBox(): Void {
        var ratio: Float = this.getEntryAt(this.curX, this.curY).cy / (this.hei - 1);
        var upperMargin: Int = Std.int(this.get_pixelScale() * 5.0);
        var maxY: Int = upperMargin;
        var maskHeight: Int = this.mask.height;
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var minY: Int = Std.int(maskHeight - (bounds.yMax - bounds.yMin)) - upperMargin;
        var y: Int = -Std.int(this.getEntryAt(this.curX, this.curY).f.y) + Std.int(this.get_pixelScale() * 125.0);
        var finalY: Int;
        if (y < minY) {
            finalY = minY;
        } else {
            if (upperMargin < y) {
                finalY = upperMargin;
            } else {
                finalY = y;
            }
        }
        var tweenTime: Float = (this.disableNextScrollTween ? 0.0 : this.scrollTweenTime);
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.wrapperItem.y; }, function(_setV: Dynamic) {
        var arg0WrapperItem: h2d.Object = this.wrapperItem;
        arg0WrapperItem.y = cast(_setV, Float);
    }, null, finalY, tweenTime * 1000.0);
        var scrollerRatio: Float = (finalY - upperMargin) / (minY - upperMargin);
        var sliderScroller: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var x: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) / 2.0;
        sliderScroller.x = x;
        var tw3: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var value: Float = (boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2) * scrollerRatio;

        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + Std.int(value), tweenTime * 1000.0);
        if (this.disableNextScrollTween) {
            this.disableNextScrollTween = false;
        }
    }

    public function disableScrollTweenOnce(): Void {
        this.disableNextScrollTween = true;
    }

    public function onValidate(): Void {
        if (this.getEntryAt(this.curX, this.curY).isLocked) {
            var audio: Audio = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            return;
        }
        var audio2: Audio = Audio.ME;
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        audio2.playUIEvent((cast loader2.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (this.closeOnValidate) {
            this.close();
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.mainFlow.reflow();
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.scaleX = pixelScale;
        selectionSG2.scaleY = pixelScale;
        var maxY: Int = 0;
        for (i in this.entries) {
            i.f.reflow();
            var beforeSectionSize = if (this.sections.length > 0) {
                i.sectionIdx * this.sections[this.sectionIdx - 1].f.get_outerHeight();
            } else {
                0;
            };
            var entryLineCount: Int = i.cy - i.sectionIdx;
            var posY: Int = entryLineCount * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) + beforeSectionSize;
            if (maxY < posY) {
                maxY = posY;
            }
        }
        for (i in 0...this.sections.length) {
            var allActualSectionSize: Int = i * this.sections[0].f.get_outerHeight();
            var entriesLineCount: Int = this.sections[i].cy - i;
            var posY: Int = entriesLineCount * (this.entries[this.sections[i].firstIndex].f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) + allActualSectionSize;
            var f2: h2d.Flow = this.sections[i].f;
            f2.x = 0.0;
            f2.y = posY;
            this.sections[i].f.reflow();
        }
        this.mask.width = 0;
        this.mask.height = 0;
        var fbItems2: FlowBox = this.fbItems;
        var fbItems3: FlowBox = this.fbItems;
        var value: Float = this.get_wid() * (this.get_entryWid() + this.fbItems.padH * 2.0);
        fbItems2.set_minWidth(fbItems3.set_maxWidth(Std.int(this.get_pixelScale() * (value + 22.0))));
        this.fbItems.reflow();
        var value2: Float = maxY + this.hei * (this.fbItems.padV * 2.0) + 22.0;
        var hei: Int = Std.int(this.get_pixelScale() * value2);
        if (this.get_maxPixelHei() < hei) {
            hei = this.get_maxPixelHei();
        }
        this.fbItems.set_minHeight(this.fbItems.set_maxHeight(hei));
        this.fbItems.reflow();
        for (i in this.entries) {
            i.f.reflow();
            var beforeSectionSize = if (this.sections.length > 0) {
                i.sectionIdx * this.sections[this.sectionIdx - 1].f.get_outerHeight();
            } else {
                0;
            };
            var entryLineCount: Int = i.cy - i.sectionIdx;
            var posY: Int = entryLineCount * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) + beforeSectionSize;
            var iF: h2d.Flow = i.f;
            var x: Float = i.cx * (i.f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0));
            iF.x = x;
            iF.y = posY;
        }
        var fbItemsBox: UIBox = this.fbItems.box;
        var width: Int = fbItemsBox.wid + Std.int(fbItemsBox.padH * fbItemsBox.get_pixelScale()) * 2;
        this.mask.width = width;
        var fbItemsBox2: UIBox = this.fbItems.box;
        var n: Int = fbItemsBox2.hei + Std.int(fbItemsBox2.padV * fbItemsBox2.get_pixelScale()) * 2;
        var n2: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = n - n2;
        var mask: h2d.Mask = this.mask;
        var y: Float = Std.int(this.get_pixelScale() * 5.0);
        mask.y = y;
        var wrapperItem2: h2d.Object = this.wrapperItem;
        var y2: Float = Std.int(this.get_pixelScale() * 5.0);
        wrapperItem2.y = y2;
        var wrapperItem3: h2d.Object = this.wrapperItem;
        var x2: Float = Std.int(this.get_pixelScale() * 25.0);
        wrapperItem3.x = x2;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        this.fbItems.reflow();
        var value3: Float = this.mask.height - Std.int(this.get_pixelScale() * 20.0);
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var value4: Float = bounds.yMax - bounds.yMin;
        var scrollerHeight: Float = (value3 < value4 ? value3 : value4);
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), scrollerHeight);
        var boxScroller2: UIBox = this.boxScroller;
        var x3: Float = Std.int(this.get_pixelScale() * 5.0);
        var y3: Float = Std.int(this.mask.height - scrollerHeight) >> 1;
        boxScroller2.x = x3;
        boxScroller2.y = y3;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller3: UIBox = this.boxScroller;
        var x4: Float = boxScrollerX + (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x4;
        sliderScroller3.y = this.boxScroller.y;
        this.title.onResize();
        var title: Text = this.title;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        title.x = customStageWidth / 2.0;
        title.y = customStageHeight * 0.05;
        this.setMainFlowPos();
        this.disableScrollTweenOnce();
        this.moveSelection(0, 0, true, true, true);
        this.mainFlow.reflow();
    }

    public function setMainFlowPos(): Void {
        this.mainFlow.reflow();
        var mainFlow: h2d.Flow = this.mainFlow;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = customStageWidth / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var y: Float = customStageHeight / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow.x = x;
        mainFlow.y = y;
    }

    public function close(): Void {
        if (this.onClose != null) {
            this.onClose();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            pr.Game.ME.resume();
        }
        this.destroyed = true;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
    }

    public override function update(): Void {
        super.update();
        this.controlsUpdate();
    }

    public function controlsUpdate(): Bool {
        if (this.cd.fastCheck.exists(25165824)) {
            return false;
        }
        this.hasMoved = false;
        this.controlMoveCheck(13, 1, 0, true);
        this.controlMoveCheck(11, -1, 0, true);
        this.controlMoveCheck(10, 0, -1);
        this.controlMoveCheck(12, 0, 1);
        if (!this.hasMoved) {
            var cd2: Cooldown = this.cd;
            for (item in cd2.cdList) {
                if (item.k == 218103808) {
                    cd2.cdList.remove(item);
                    item.frames = 0.0;
                    item.cb = null;
                    cd2.fastCheck.remove(item.k);
                    break;
                }
            }
        }
        var isPressed: Bool;
        if (this.controller != null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            isPressed = controller2.isPressed(14);
        } else {
            isPressed = false;
        }
        if (isPressed) {
            this.onValidate();
        }
        var isPressed2: Bool;
        if (this.controller != null) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction: Int = 16;
            isPressed2 = controller3.isPressed(16);
        } else {
            isPressed2 = false;
        }
        if (isPressed2) {
            var rtPaired5074Obj = Audio.ME;
            var rtPaired5074Loader = hxd.Res.get_loader();
            rtPaired5074Obj.playUIEvent((cast rtPaired5074Loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.close();
        }
        return true;
    }

    public function controlMoveCheck(act: Int, dx: Int, dy: Int, forceWrapAround: Bool = false): Void {
        if (this.controller == null) {
            return;
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var isPressed: Bool = (!controller3.isInputLocked() && controller3.parent.isPressedDir(act));
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var isDown: Bool = (!controller2.isInputLocked() && controller2.parent.isDownDir(act));
        if (isPressed || isDown && !this.cd.fastCheck.exists(54525952)) {
            var wrapAround: Bool = isPressed || forceWrapAround;
            this.moveSelection(dx, dy, true, wrapAround);
            this.hasMoved = true;
            if (isPressed) {
                var cd2: Cooldown;
                cd2 = this.cd;
                cd2._setCd(159383552, 0.3 * this.cd.baseFps, false, null);
            }
            var cd3: Cooldown = this.cd;
            var rtTimer = this.cd;
            cd3._setCd(54525952, (this.cd.fastCheck.exists(159383552) ? 0.2 : 0.06) * rtTimer.baseFps, false, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var curEntryAbsPos: h2d.col.Point = Main.ME.localToGlobal(this.getEntryAt(this.curX, this.curY).f);
        var maskAbsPos: h2d.col.Point = Main.ME.localToGlobal(this.mask);
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var x: Float = curEntryAbsPos.x - maskAbsPos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG2.x = x;
        var selectionSG3: h2d.ScaleGrid = this.selectionSG;
        var y: Float = curEntryAbsPos.y - maskAbsPos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG3.y = y;
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selectionSG.alpha = 0.8 + value2;
    }

    public function setOnCloseCallback(callback: (Void -> Void)): Void {
        this.onClose = callback;
    }
}
