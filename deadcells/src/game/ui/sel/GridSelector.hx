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
    public var wrapperItem: h2d.Object<Dynamic>;
    public var entries: Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }>;
    public var sections: Array<{ var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; }>;
    public var hei: Int;
    public var sectionIdx: Int;
    public var curX: Int;
    public var curY: Int;
    public var selectionSG: h2d.TileGroup.ScaleGrid;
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
        this.mainFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        this.mainFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        var mainFlow3: h2d.Flow = this.mainFlow;
        var mainFlow2: h2d.Flow = this.mainFlow;
        var var3: Int = Std.int(this.get_pixelScale() * 8.0);
        var3 = mainFlow2.set_verticalSpacing(var3);
        mainFlow3.set_horizontalSpacing(var3);
        this.title = new Text(null, false, true);
        this.title.set_text(this.getTitleText());
        this.title.set_textAlign(h2d.Align.Center);
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5, false, null);
        this.mainFlow.addChild(this.fbItems);
        this.mask = new h2d.Mask(0, 0, null);
        this.fbItems.addChild(this.mask);
        this.wrapperItem = new h2d.Object<Dynamic>(null);
        this.mask.addChild(this.wrapperItem);
        this.selectionSG = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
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
        var var51: Null<Float> = 0.5;
        var var52: Null<Float> = 0.5;
        var mask2: h2d.Mask = this.mask;
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var51 == null) {
            var51 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (mask2 != null) {
            mask2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var51, Float);
        pivot2.centerFactorY = cast(var52, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.sliderScroller = hSprite;
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.initRightFlow();
        this.initGrid();
        this.onResize();
    }

    public function get_wid(): Int {
        return 8;
    }

    public function get_maxPixelHei(): Int {
        var var8: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var8 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var8 = hxd.Window.getInstance().get_height();
        }
        return Std.int(var8 * 0.6);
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
        super.createControlLabel([cast { acts: [14], label: Lang.t.get("Valider", null), cond: null }, cast { acts: [16], label: Lang.t.get("Retour", null), cond: null }]);
    }

    public function getTitleText(): String {
        return Lang.t.untranslated("Grid Selector");
    }

    public function isEntryLocked(i: Int): Bool {
        return false;
    }

    public function getIconBmp(i: Int, p: h2d.Object<Dynamic>): h2d.Object<Dynamic> {
        return new h2d.Bitmap(h2d.Tile.fromColor(16777215, this.get_entryWid(), this.get_entryHei(), null, null), p);
    }

    public function getLockSprite(p: h2d.Object<Dynamic>, i: Null<Int>): h2d.Object<Dynamic> {
        var zzSmooth1: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0, null);
        if (p != null) {
            p.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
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
        var var29: Int = Std.int(this.get_pixelScale() * 4.0);
        f.set_paddingTop(var29);
        f.set_paddingBottom(var29);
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
        text.posChanged = true;
        text.scaleX = pixelScale;
        text.posChanged = true;
        text.scaleY = pixelScale;
        return;
    };
        return text;
    }

    public function addEntryAt(i: Int, cx: Int, cy: Int, sectionIdx: Int = 0): { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } {
        var bmp: h2d.Object<Dynamic>;
        this.hei = cy + 1;
        var f: h2d.Flow = new h2d.Flow(this.wrapperItem);
        var isLocked: Bool = this.isEntryLocked(i);
        if (isLocked) {
            bmp = this.getLockSprite(f, i);
        } else {
            bmp = this.getIconBmp(i, f);
        }
        var entry: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } = { f: f, i: i, cx: cx, cy: cy, isLocked: isLocked, sectionIdx: sectionIdx };
        this.entries.push(entry);
        f.onBeforeReflow = () -> __anon_37848(__ClosureCtx_24652.Ctx(bmp, this));
        var inter: h2d.Interactive = new h2d.Interactive(this.get_entryWid(), this.get_entryHei(), bmp, null);
        inter.onMove = (__lam0: hxd.Event) -> __anon_37849(__ClosureCtx_24654.Ctx(entry, this), __lam0);
        inter.onClick = (e) -> this.onValidate();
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
        var dy1: Array<Int> = [dy];
        var newX: Array<Int> = [this.curX];
        var newY: Array<Int> = [this.curY];
        var computeMovement: ((Int, Int, Int, ?Null<Bool>) -> Int) = (__lam0: Int, __lam1: Int, __lam2: Int, __lam3: Bool = false) -> __anon_37851(__ClosureCtx_24660.Ctx(dy1, wrapAround, newX, newY, this), __lam0, __lam1, __lam2, __lam3);
        if (dx != 0) {
            newX[0] = computeMovement(this.curX, dx, this.get_wid());
        }
        if (dy1[0] != 0) {
            var curY2: Int = this.curY;
            var var59: Int = dy1[0];
            var hei2: Int = this.hei;
            var var20: Bool = true;
            var var3: hl.Ref<Bool> = new hl.Ref(var20);
            newY[0] = computeMovement(curY2, var59, hei2, var20);
        }
        if (newX[0] != this.curX || newY[0] != this.curY || forceUpdate) {
            this.beforeUpdateSelection();
            this.curX = newX[0];
            this.curY = newY[0];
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        if (scroll) {
            this.updateScrollingBox();
        }
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var outerWidth: Int = this.getEntryAt(this.curX, this.curY).f.get_outerWidth();
        var var21: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.set_width(Std.int((outerWidth + var21) / pixelScale));
        var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var outerHeight: Int = this.getEntryAt(this.curX, this.curY).f.get_outerHeight();
        var var25: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale2: Float = this.get_pixelScale();
        selectionSG3.set_height(Std.int((outerHeight + var25) / pixelScale2));
        this.updateRightFlow();
    }

    public function updateRightFlow(): Void {
    }

    public function updateScrollingBox(): Void {
        var finalY: Int;
        var tweenTime: Float;
        var var63: (Void -> Float);
        var var27: ((Float) -> Void);
        var var95: (Void -> Float);
        var var97: ((Float) -> Void);
        var ratio: Float = this.getEntryAt(this.curX, this.curY).cy / (this.hei - 1);
        var upperMargin: Int = Std.int(this.get_pixelScale() * 5.0);
        var maxY: Int = upperMargin;
        var maskHeight: Int = this.mask.height;
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var minY: Int = Std.int(maskHeight - (bounds.yMax - bounds.yMin)) - upperMargin;
        var y: Int = -Std.int(this.getEntryAt(this.curX, this.curY).f.y) + Std.int(this.get_pixelScale() * 125.0);
        if (y < minY) {
            finalY = minY;
        } else {
            if (upperMargin < y) {
                finalY = upperMargin;
            } else {
                finalY = y;
            }
        }
        if (this.disableNextScrollTween) {
            tweenTime = 0.0;
        } else {
            tweenTime = this.scrollTweenTime;
        }
        var tw2: Tweenie = this.tw;
        var var25: (Void -> Dynamic) = () -> this.wrapperItem.y;
        if (var25 == null) {
            var63 = null;
        } else {
            var63 = () -> cast(var25(), Float);
        }
        var var26: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0WrapperItem: h2d.Object<Dynamic> = this.wrapperItem;
        arg0WrapperItem.posChanged = true;
        arg0WrapperItem.y = cast(_setV, Float);
    };
        var27 = var26;
        var _tween: Tween = Tweenie.inlineL357(tw2, var63, var27, null, finalY, tweenTime * 1000.0);
        var scrollerRatio: Float = (finalY - upperMargin) / (minY - upperMargin);
        var sliderScroller2: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var var76: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2) / 2.0;
        sliderScroller2.posChanged = true;
        sliderScroller2.x = var76;
        var tw3: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var var93: Float = (boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2) * scrollerRatio;
        var var94: (Void -> Dynamic) = () -> this.sliderScroller.y;
        if (var94 == null) {
            var95 = null;
        } else {
            var95 = () -> cast(var94(), Float);
        }
        var var96: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
        var97 = var96;
        _tween = Tweenie.inlineL357(tw3, var95, var97, null, boxScrollerY + Std.int(var93), tweenTime * 1000.0);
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
        var beforeSectionSize: Int;
        var entryLineCount: Int;
        var posY: Int;
        var allActualSectionSize: Int;
        var var101: Int;
        var var105: { var cy: Int; var f: h2d.Flow; var firstIndex: Int; var idx: Int; };
        var firstIndex2: Int;
        var f2: h2d.Flow;
        var iSectionIdx: Int;
        var var1210: Int;
        var iF: h2d.Flow;
        var var211: Float;
        var scrollerHeight: Float;
        var var321: Int;
        var var326: Int;
        super.onResize();
        this.mainFlow.reflow();
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.posChanged = true;
        selectionSG2.scaleX = pixelScale;
        selectionSG2.posChanged = true;
        selectionSG2.scaleY = pixelScale;
        var maxY: Int = 0;
        var i: { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; } = null;
        for (i_it in this.entries) {
            i = i_it;
            i.f.reflow();
            if (this.sections.length > 0) {
                beforeSectionSize = (i.sectionIdx : Int) * this.sections[this.sectionIdx - 1].f.get_outerHeight();
            } else {
                beforeSectionSize = 0;
            }
            entryLineCount = (i.cy : Int) - (i.sectionIdx : Int);
            posY = entryLineCount * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) + beforeSectionSize;
            if (maxY < posY) {
                maxY = posY;
            }
        }
        var sectionsLength: Int = this.sections.length;
        for (i1 in 0...sectionsLength) {
            allActualSectionSize = i1 * this.sections[0].f.get_outerHeight();
            var101 = this.sections[i1].cy - i1;
            var105 = this.sections[i1];
            firstIndex2 = var105.firstIndex;
            posY = var101 * (this.entries[var105.firstIndex].f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) + allActualSectionSize;
            f2 = this.sections[i1].f;
            f2.posChanged = true;
            f2.x = 0.0;
            f2.posChanged = true;
            f2.y = posY;
            this.sections[i1].f.reflow();
        }
        this.mask.width = 0;
        this.mask.height = 0;
        var fbItems2: FlowBox = this.fbItems;
        var fbItems3: FlowBox = this.fbItems;
        var var142: Float = this.get_wid() * (this.get_entryWid() + this.fbItems.padH * 2.0);
        fbItems2.set_minWidth(fbItems3.set_maxWidth(Std.int(this.get_pixelScale() * (var142 + 22.0))));
        this.fbItems.reflow();
        var var160: Float = maxY + this.hei * (this.fbItems.padV * 2.0) + 22.0;
        var hei: Int = Std.int(this.get_pixelScale() * var160);
        if (this.get_maxPixelHei() < hei) {
            hei = this.get_maxPixelHei();
        }
        this.fbItems.set_minHeight(this.fbItems.set_maxHeight(hei));
        this.fbItems.reflow();
        for (i in this.entries) {
            i.f.reflow();
            if (this.sections.length > 0) {
                iSectionIdx = i.sectionIdx;
                var1210 = (i.sectionIdx : Int) * this.sections[this.sectionIdx - 1].f.get_outerHeight();
            } else {
                beforeSectionSize = 0;
                var1210 = beforeSectionSize;
            }
            posY = ((i.cy : Int) - (i.sectionIdx : Int)) * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) + var1210;
            iF = i.f;
            var211 = (i.cx : Int) * (i.f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0));
            iF.posChanged = true;
            iF.x = var211;
            iF.posChanged = true;
            iF.y = posY;
        }
        var fbItemsBox: UIBox = this.fbItems.box;
        var var222: Int = fbItemsBox.wid + Std.int(fbItemsBox.padH * fbItemsBox.get_pixelScale()) * 2;
        this.mask.width = var222;
        var fbItemsBox2: UIBox = this.fbItems.box;
        var var234: Int = fbItemsBox2.hei + Std.int(fbItemsBox2.padV * fbItemsBox2.get_pixelScale()) * 2;
        var var239: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = var234 - var239;
        var mask2: h2d.Mask = this.mask;
        var var246: Int = Std.int(this.get_pixelScale() * 5.0);
        mask2.posChanged = true;
        mask2.y = var246;
        var wrapperItem2: h2d.Object<Dynamic> = this.wrapperItem;
        var var252: Int = Std.int(this.get_pixelScale() * 5.0);
        wrapperItem2.posChanged = true;
        wrapperItem2.y = var252;
        var wrapperItem3: h2d.Object<Dynamic> = this.wrapperItem;
        var var259: Int = Std.int(this.get_pixelScale() * 25.0);
        wrapperItem3.posChanged = true;
        wrapperItem3.x = var259;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        this.fbItems.reflow();
        var var277: Float = this.mask.height - Std.int(this.get_pixelScale() * 20.0);
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var var280: Float = bounds.yMax - bounds.yMin;
        if (var277 < var280) {
            scrollerHeight = var277;
        } else {
            scrollerHeight = var280;
        }
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), scrollerHeight);
        var boxScroller2: UIBox = this.boxScroller;
        var var289: Float = Std.int(this.get_pixelScale() * 5.0);
        var var295: Int = Std.int(this.mask.height - scrollerHeight) >> 1;
        boxScroller2.posChanged = true;
        boxScroller2.x = var289;
        boxScroller2.posChanged = true;
        boxScroller2.y = var295;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller3: UIBox = this.boxScroller;
        var var315: Float = boxScrollerX + (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var315;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        this.title.onResize();
        var title2: Text = this.title;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var321 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var321 = hxd.Window.getInstance().get_width();
        }
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var326 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var326 = hxd.Window.getInstance().get_height();
        }
        title2.posChanged = true;
        title2.x = var321 / 2.0;
        title2.posChanged = true;
        title2.y = var326 * 0.05;
        this.setMainFlowPos();
        this.disableScrollTweenOnce();
        this.moveSelection(0, 0, true, true, true);
        this.mainFlow.reflow();
    }

    public function setMainFlowPos(): Void {
        var var15: Int;
        var var25: Int;
        this.mainFlow.reflow();
        var mainFlow2: h2d.Flow = this.mainFlow;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var15 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var15 = hxd.Window.getInstance().get_width();
        }
        var var20: Float = var15 / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var25 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var25 = hxd.Window.getInstance().get_height();
        }
        var var34: Float = var25 / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow2.posChanged = true;
        mainFlow2.x = var20;
        mainFlow2.posChanged = true;
        mainFlow2.y = var34;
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
        var parent2: tool.Controller;
        var var97: Int;
        var var105: Bool;
        var var109: Int;
        var var28: Bool;
        var var121: Int;
        var var30: Bool;
        var var131: Bool;
        var parent3: tool.Controller;
        var var178: Int;
        var var188: Bool;
        var var192: Int;
        var var202: Bool;
        var var206: Int;
        var var31: Bool;
        var var216: Bool;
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
            for (var14 in cd2.cdList) {
                if (var14.k == 218103808) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                    break;
                }
            }
        }
        if (this.controller != null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                    var97 = parent2.get_bindings().primary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var97 >= 0) {
                        var105 = hxd.Key.isPressed(var97);
                    } else {
                        var105 = false;
                    }
                    if (!var105) {
                        var109 = parent2.get_bindings().secondary[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var109 >= 0) {
                            var28 = hxd.Key.isPressed(var109);
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = true;
                    }
                    if (!var28) {
                        var121 = parent2.get_bindings().third[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var121 >= 0) {
                            var30 = hxd.Key.isPressed(var121);
                        } else {
                            var30 = false;
                        }
                        var131 = var30;
                    } else {
                        var131 = true;
                    }
                } else {
                    var131 = true;
                }
            } else {
                var131 = false;
            }
        } else {
            var131 = false;
        }
        if (var131) {
            this.onValidate();
        }
        if (this.controller != null) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent3 = controller3.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[16]) && !parent3.padIsPressed(parent3.get_bindings().padB[16]) && !parent3.padIsPressed(parent3.get_bindings().padC[16])) {
                    var178 = parent3.get_bindings().primary[16];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var178 >= 0) {
                        var188 = hxd.Key.isPressed(var178);
                    } else {
                        var188 = false;
                    }
                    if (!var188) {
                        var192 = parent3.get_bindings().secondary[16];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var192 >= 0) {
                            var202 = hxd.Key.isPressed(var192);
                        } else {
                            var202 = false;
                        }
                    } else {
                        var202 = true;
                    }
                    if (!var202) {
                        var206 = parent3.get_bindings().third[16];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var206 >= 0) {
                            var31 = hxd.Key.isPressed(var206);
                        } else {
                            var31 = false;
                        }
                        var216 = var31;
                    } else {
                        var216 = true;
                    }
                } else {
                    var216 = true;
                }
            } else {
                var216 = false;
            }
        } else {
            var216 = false;
        }
        if (var216) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.close();
        }
        return true;
    }

    public function controlMoveCheck(act: Int, dx: Int, dy: Int, forceWrapAround: Bool = false): Void {
        var var71: Int;
        var var79: Bool;
        var var83: Int;
        var var23: Bool;
        var var95: Int;
        var var25: Bool;
        var var105: Bool;
        var isPressed: Bool;
        var var165: Int;
        var var175: Bool;
        var var179: Int;
        var var189: Bool;
        var var193: Int;
        var var26: Bool;
        var var203: Bool;
        var isDown: Bool;
        var cd2: Cooldown;
        var var229: Float;
        var var36: CdInst;
        var var248: CdInst;
        var var300: CdInst;
        if (this.controller == null) {
            return;
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent2: tool.Controller = controller3.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[act]) && !parent2.padIsPressed(parent2.get_bindings().padB[act]) && !parent2.padIsPressed(parent2.get_bindings().padC[act])) {
                var71 = parent2.get_bindings().primary[act];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var71 >= 0) {
                    var79 = hxd.Key.isPressed(var71);
                } else {
                    var79 = false;
                }
                if (!var79) {
                    var83 = parent2.get_bindings().secondary[act];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var83 >= 0) {
                        var23 = hxd.Key.isPressed(var83);
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = true;
                }
                if (!var23) {
                    var95 = parent2.get_bindings().third[act];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var95 >= 0) {
                        var25 = hxd.Key.isPressed(var95);
                    } else {
                        var25 = false;
                    }
                    var105 = var25;
                } else {
                    var105 = true;
                }
            } else {
                var105 = true;
            }
            isPressed = var105 || parent2.padIsPressed(parent2.defaultInputsForDir(act)[0]) || parent2.padIsPressed(parent2.defaultInputsForDir(act)[1]);
        } else {
            isPressed = false;
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent3: tool.Controller = controller2.parent;
            if (!parent3.padIsDown(parent3.get_bindings().padA[act]) && !parent3.padIsDown(parent3.get_bindings().padB[act]) && !parent3.padIsDown(parent3.get_bindings().padC[act])) {
                var165 = parent3.get_bindings().primary[act];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var165 >= 0) {
                    var175 = hxd.Key.isDown(var165);
                } else {
                    var175 = false;
                }
                if (!var175) {
                    var179 = parent3.get_bindings().secondary[act];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var179 >= 0) {
                        var189 = hxd.Key.isDown(var179);
                    } else {
                        var189 = false;
                    }
                } else {
                    var189 = true;
                }
                if (!var189) {
                    var193 = parent3.get_bindings().third[act];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var193 >= 0) {
                        var26 = hxd.Key.isDown(var193);
                    } else {
                        var26 = false;
                    }
                    var203 = var26;
                } else {
                    var203 = true;
                }
            } else {
                var203 = true;
            }
            if (!var203) {
                var26 = parent3.padIsDown(parent3.defaultInputsForDir(act)[0]);
                if (!var26) {
                    var26 = parent3.padIsDown(parent3.defaultInputsForDir(act)[1]);
                } else {
                    var26 = true;
                }
            } else {
                var26 = true;
            }
            isDown = var26;
        } else {
            isDown = false;
        }
        if (isPressed || isDown && !this.cd.fastCheck.exists(54525952)) {
            var wrapAround: Bool = isPressed || forceWrapAround;
            this.moveSelection(dx, dy, true, wrapAround);
            this.hasMoved = true;
            if (isPressed) {
                cd2 = this.cd;
                var229 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var36 = cd2._getCdObject(159383552);
                if (var36 == null || !(var229 < var36.frames) || !false) {
                    if (var229 <= 0.0) {
                        if (var36 != null) {
                            cd2.cdList.remove(var36);
                            var36.frames = 0.0;
                            var36.cb = null;
                            cd2.fastCheck.remove(var36.k);
                        }
                    } else {
                        cd2.fastCheck.set(159383552, true);
                        if (var36 != null) {
                            var36.frames = var229;
                        } else {
                            cd2.cdList.push(new CdInst(159383552, var229));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var229 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var248 = cd2._getCdObject(159383552);
                            if (var248 == null) {
                                throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                            }
                            var248.cb = null;
                        }
                    }
                }
            }
            var cd3: Cooldown = this.cd;
            var var276: Float = Math.ffloor((this.cd.fastCheck.exists(159383552) ? 0.2 : 0.06) * this.cd.baseFps * 1000.0) / 1000.0;
            var var279: CdInst = cd3._getCdObject(54525952);
            if (var279 == null || !(var276 < var279.frames) || !false) {
                if (var276 <= 0.0) {
                    if (var279 != null) {
                        cd3.cdList.remove(var279);
                        var279.frames = 0.0;
                        var279.cb = null;
                        cd3.fastCheck.remove(var279.k);
                    }
                } else {
                    cd3.fastCheck.set(54525952, true);
                    if (var279 != null) {
                        var279.frames = var276;
                    } else {
                        cd3.cdList.push(new CdInst(54525952, var276));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var276 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var300 = cd3._getCdObject(54525952);
                        if (var300 == null) {
                            throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                        }
                        var300.cb = null;
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var curEntryAbsPos: h2d.col.Point = Main.ME.localToGlobal(this.getEntryAt(this.curX, this.curY).f);
        var maskAbsPos: h2d.col.Point = Main.ME.localToGlobal(this.mask);
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var36: Float = curEntryAbsPos.x - maskAbsPos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG2.posChanged = true;
        selectionSG2.x = var36;
        var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var47: Float = curEntryAbsPos.y - maskAbsPos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG3.posChanged = true;
        selectionSG3.y = var47;
        var var51: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var57: Float = 0.2 * Math.cos(var51 * cast(v02, Float));
        this.selectionSG.alpha = 0.8 + var57;
    }

    public function setOnCloseCallback(callback: (Void -> Void)): Void {
        this.onClose = callback;
    }

    public static function __anon_37848(bmp: __ClosureCtx_24652): Void {
        var pixelScale: Float = (switch (bmp) { case __ClosureCtx_24652.Ctx(_, __param): __param; }).get_pixelScale();
        (switch (bmp) { case __ClosureCtx_24652.Ctx(__param, _): __param; }).posChanged = true;
        (switch (bmp) { case __ClosureCtx_24652.Ctx(__param, _): __param; }).scaleX = pixelScale;
        (switch (bmp) { case __ClosureCtx_24652.Ctx(__param, _): __param; }).posChanged = true;
        (switch (bmp) { case __ClosureCtx_24652.Ctx(__param, _): __param; }).scaleY = pixelScale;
    }

    public static function __anon_37849(e: __ClosureCtx_24654, entry: hxd.Event): Void {
        (switch (e) { case __ClosureCtx_24654.Ctx(_, __param): __param; }).selectEntry((switch (e) { case __ClosureCtx_24654.Ctx(__param, _): __param; }), false);
    }

    public static function __anon_37851(dy: __ClosureCtx_24660, wrapAround: Int, newX: Int, newY: Int, this_: Bool = false): Int {
        var var45: Array<Int>;
        var var71: Array<Int>;
        var tempX: Int;
        var var101: Array<Int>;
        var newVal: Array<Int> = [wrapAround];
        var getEntry: (Void -> { var cx: Int; var cy: Int; var f: h2d.Flow; var i: Int; var isLocked: Bool; var sectionIdx: Int; }) = () -> {
        if (this_) {
            return (switch (dy) { case __ClosureCtx_24660.Ctx(_, _, _, _, __param): __param; }).getEntryAt((switch (dy) { case __ClosureCtx_24660.Ctx(_, _, __param, _, _): __param; })[0], newVal[0]);
        }
        return (switch (dy) { case __ClosureCtx_24660.Ctx(_, _, _, _, __param): __param; }).getEntryAt(newVal[0], (switch (dy) { case __ClosureCtx_24660.Ctx(_, _, _, __param, _): __param; })[0]);
    };
        while (true) {
            newVal[0] = newVal[0] + newX;
            if (newVal[0] < 0) {
                if (!(switch (dy) { case __ClosureCtx_24660.Ctx(_, __param, _, _, _): __param; })) {
                    return wrapAround;
                }
                newVal[0] = newY - 1;
                if (!this_) {
                    var45 = (switch (dy) { case __ClosureCtx_24660.Ctx(__param, _, _, _, _): __param; });
                    var45[0] = -1;
                }
                if (getEntry() != null) {
                    return newVal[0];
                }
            }
            if (newVal[0] >= newY) {
                if (!(switch (dy) { case __ClosureCtx_24660.Ctx(_, __param, _, _, _): __param; })) {
                    return wrapAround;
                }
                newVal[0] = 0;
                if (!this_) {
                    var71 = (switch (dy) { case __ClosureCtx_24660.Ctx(__param, _, _, _, _): __param; });
                    var71[0] = 1;
                }
            }
            if (getEntry() == null && this_) {
                var var82: Int = (switch (dy) { case __ClosureCtx_24660.Ctx(_, _, __param, _, _): __param; })[0];
                if (var82 > 0) {
                    tempX = (switch (dy) { case __ClosureCtx_24660.Ctx(_, _, __param, _, _): __param; })[0];
                    while (tempX > 0) {
                        tempX--;
                        if ((switch (dy) { case __ClosureCtx_24660.Ctx(_, _, _, _, __param): __param; }).getEntryAt(tempX, newVal[0]) != null) {
                            var101 = (switch (dy) { case __ClosureCtx_24660.Ctx(_, _, __param, _, _): __param; });
                            var101[0] = tempX;
                            return newVal[0];
                        }
                    }
                }
            }
            if (getEntry() != null) {
                break;
            }
        }
        return newVal[0];
    }
}
