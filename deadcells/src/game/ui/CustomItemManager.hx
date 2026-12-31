// This file has been completely decompiled.
package ui;

import ui.CustomGame;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.ControlLabel;
import ui.FlowBox;
import ui.NewItemDesc;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;

class CustomItemManager extends Process {
    public var blackBG: HSprite;
    public var controller: tool.Controller.ControllerAccess;
    public var title: Text;
    public var mask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var fbItems: FlowBox;
    public var wrapperItem: h2d.Object;
    public var items: Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; }>;
    public var flowHelp: h2d.Flow;
    public var wid: Int;
    public var hei: Int;
    public var cg: CustomGame;
    public var group: Null<Int>;
    public var curX: Int;
    public var curY: Int;
    public var selectionSG: h2d.ScaleGrid;
    public var itemDesc: NewItemDesc;
    public var metaItems: Array<String>;

    public function new(cg: CustomGame, group: Null<Int>, metaItems: Array<String>) {
        super(Main.ME);
        this.cg = cg;
        this.group = group;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("CustomItemManager", true);
        if (cg != null) {
            cg.blur();
        }
        var zzSmooth0: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.blackBG = hSprite;
        var blackBGColor: h3d.Vector = this.blackBG.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (n >> 16 & 255) / 255.0;
        blackBGColor.y = (n >> 8 & 255) / 255.0;
        blackBGColor.z = (n & 255) / 255.0;
        blackBGColor.w = (n >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.85;
        this.title = new Text(null, false, true);
        this.title.set_text(((group != null ? Lang.getGroupName(cast(group, Int), true) : Lang.getGroupName(9))));
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5);
        this.fbItems.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.fbItems.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.root.addChildAt(this.fbItems, 1);
        this.selectionSG = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.root.addChildAt(this.selectionSG, 2);
        super.createControlLabel(cast ([{ acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: () -> group != null }, { acts: [21], label: Lang.t.get("Défaut", null), cond: (null : (Void -> Bool)) }, { acts: [20], label: Lang.t.get("Sélectionner/Désélectionner tout", null), cond: (null : (Void -> Bool)) }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        this.items = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; }>);
        this.mask = new h2d.Mask(0, 0, null);
        this.root.addChildAt(this.mask, 3);
        this.wrapperItem = new h2d.Object(null);
        this.mask.addChildAt(this.wrapperItem, 1);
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
            this.selectItem(0, -1);
        } else {
            if (e.wheelDelta > 0.0) {
                this.selectItem(0, 1);
            }
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.mask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var mask: h2d.Object = this.mask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (mask != null) {
            mask.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite2;
        this.metaItems = metaItems;
        this.showGroup();
        this.itemDesc = new NewItemDesc(this, null, (null : Null<Float>), null);
        this.root.addChildAt(this.itemDesc, 1);
        this.flowHelp = new h2d.Flow(this.root);
        this.flowHelp.set_isVertical(true);
        this.flowHelp.onBeforeReflow = function() {
        var f: h2d.Flow;
        var statusIcon: HSprite;
        var statusIconPivot: SpritePivot;
        var pixelScale: Float;
        var minWidth: Int;
        var text: Text;
        var bmp: Icon;
        var minWidth2: Int;
        var arg0PixelScale: Float;
        var arg0PixelScale2: Float;
        var minWidth3: Int;
        this.flowHelp.removeChildren();
        this.flowHelp.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        for (i in 0...3) {
            f = new h2d.Flow(this.flowHelp);
            f.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            f.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            switch (i) {
                case 0:
                    var zzSmooth2: Null<Bool> = null;
                    statusIcon = new HSprite(Assets.ui, "locked", 0);
                    if (f != null) {
                        f.addChild(statusIcon);
                    }
                    statusIconPivot = statusIcon.pivot;
                    statusIconPivot.centerFactorX = 0.0;
                    statusIconPivot.centerFactorY = 0.0;
                    statusIconPivot.usingFactor = true;
                    statusIconPivot.isUndefined = false;
                    if (zzSmooth2 != null) {
                        statusIcon.smooth = zzSmooth2;
                    }
                    pixelScale = this.get_pixelScale();
                    statusIcon.scaleX = pixelScale;
                    statusIcon.scaleY = pixelScale;
                    minWidth = Std.int(this.get_pixelScale() * 25.0);
                    f.getProperties(statusIcon).minWidth = minWidth;
                    text = new Text(f, false, null);
                    text.set_text(GetText.inlineL113(Lang.t, "Nécessite d'être débloqué auprès du Collecteur", null));
                    text.maxWidthWanted = Std.int(this.fbItems.x) >> 1;
                    text.onResize();
                case 1:
                    bmp = Icon.createItemIcon(this.items[0].id, f);
                    minWidth2 = Std.int(this.get_pixelScale() * 25.0);
                    f.getProperties(bmp).minWidth = minWidth2;
                    arg0PixelScale = this.get_pixelScale();
                    bmp.scaleX = arg0PixelScale;
                    bmp.scaleY = arg0PixelScale;
                    text = new Text(f, false, null);
                    text.set_text(GetText.inlineL113(Lang.t, "Disponible", null));
                case 2:
                    bmp = Icon.createItemIcon(this.items[0].id, f);
                    arg0PixelScale2 = this.get_pixelScale();
                    bmp.scaleX = arg0PixelScale2;
                    bmp.scaleY = arg0PixelScale2;
                    bmp.alpha = 0.2;
                    minWidth3 = Std.int(this.get_pixelScale() * 25.0);
                    f.getProperties(bmp).minWidth = minWidth3;
                    text = new Text(f, false, null);
                    text.set_text(GetText.inlineL113(Lang.t, "Pas disponible", null));
            }
        }
    };
        this.onResize();
    }

    public function showGroup(): Void {
        var f: h2d.Flow;
        var hSprite: HSprite;
        var pivot: SpritePivot;
        var inter: h2d.Interactive;
        var onMove: ((hxd.Event) -> Void);
        var cx: Int = 0;
        var cy: Int = 0;
        this.wid = 6;
        var all: Array<String> = ([] : Array<String>);
        if (this.metaItems != null) {
            all = cast this.metaItems;
        } else {
            if (this.group != null) {
                var rtIterator855Rows = (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>);
                var rtIterator855Index: Int = 0;
                while (rtIterator855Index < rtIterator855Rows.length) {
                    var s = rtIterator855Rows[rtIterator855Index++];
                    if (s.group == this.group && s.droppable && !tool.DLC.itemIsPressHidden(s.id)) {
                        all.push(s.id);
                    }
                }
            }
        }
        all.sort((a, b) -> (this.cg.user.itemMeta.hasUnlockedItem(a) && !this.cg.user.itemMeta.hasUnlockedItem(b) ? -1 : 1));
        for (id in all) {
            this.hei = cy + 1;
            var isLocked: Bool = !this.cg.user.itemMeta.hasUnlockedItem(id);
            f = new h2d.Flow(this.wrapperItem);
            var bmp: h2d.Drawable;
            if (isLocked) {
                var zzSmooth: Null<Bool> = null;
                hSprite = new HSprite(Assets.ui, "locked", 0, null);
                if (f != null) {
                    f.addChild(hSprite);
                }
                pivot = hSprite.pivot;
                pivot.centerFactorX = 0.0;
                pivot.centerFactorY = 0.0;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                if (zzSmooth != null) {
                    hSprite.smooth = zzSmooth;
                }
                bmp = hSprite;
            } else {
                bmp = Icon.createItemIcon(id, f);
            }
            var item = { f: f, id: id, cx: cx, cy: cy, isLocked: isLocked };
            this.items.push(item);
            f.onBeforeReflow = function(): Void {
                var pixelScale: Float = this.get_pixelScale();
                bmp.scaleX = pixelScale;
                bmp.scaleY = pixelScale;
                var flag: Bool = this.cg.cgData.itemIsLocked(item.id) && !isLocked;
                bmp.alpha = (flag ? 0.2 : 1.0);
            };
            inter = new h2d.Interactive(24.0, 24.0, bmp, null);
            onMove = (this_) -> {
        this.curX = item.cx;
        this.curY = item.cy;
        this.updateSelection();
        return;
    };
            inter.onMove = onMove;
            inter.onClick = (e) -> this.onValidate();
            cx++;
            if (cx >= this.wid) {
                cx = 0;
                cy++;
            }
        }
    }

    public function getItemAt(cx: Int, cy: Int): { var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; } {
        for (i in this.items) {
            if (i.cx == cx && i.cy == cy) {
                return i;
            }
        }
        return null;
    }

    public function selectItem(dx: Int, dy: Int): Void {
        if (dx != 0) {
            this.curX += dx;
            if (this.curX < 0) {
                this.curX = this.wid - 1;
                while (this.getItemAt(this.curX, this.curY) == null) {
                    this.curX--;
                }
            } else {
                if (this.curX >= this.wid || this.getItemAt(this.curX, this.curY) == null) {
                    this.curX = 0;
                }
            }
        }
        if (dy != 0) {
            this.curY += dy;
            if (this.curY < 0) {
                this.curY = this.hei - 1;
                while (this.getItemAt(this.curX, this.curY) == null) {
                    this.curY--;
                }
            } else {
                if (this.curY >= this.hei || this.getItemAt(this.curX, this.curY) == null) {
                    this.curY = 0;
                }
            }
        }
        this.updateSelection();
    }

    public function updateSelection(): Void {
        this.updateScrollingBox();
        this.selectionSG.set_width(Std.int((this.getItemAt(this.curX, this.curY).f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0)) / this.get_pixelScale()));
        this.selectionSG.set_height(Std.int((this.getItemAt(this.curX, this.curY).f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) / this.get_pixelScale()));
        var pos: h2d.col.Point = Main.ME.localToGlobal(this.getItemAt(this.curX, this.curY).f, cast 0, cast 0);
        var selectionSG3: h2d.ScaleGrid = this.selectionSG;
        var x: Float = pos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG3.x = x;
        var selectionSG5: h2d.ScaleGrid = this.selectionSG;
        var y: Float = pos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG5.y = y;
        this.itemDesc.setItem(this.getItemAt(this.curX, this.curY).isLocked ? null : tool.InventItem.fromItem(this.getItemAt(this.curX, this.curY).id, null));
        var desc: NewItemDesc = this.itemDesc;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x2: Float = Std.int(customStageWidth * 0.5 + Std.int(this.get_pixelScale() * 20.0));
        desc.x = x2;
        var desc2: NewItemDesc = this.itemDesc;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value: Float = customStageHeight - this.itemDesc.hei;
        var y2: Float = Std.int(value) >> 1;
        desc2.y = y2;
    }

    public function updateScrollingBox(): Void {
        var ratio: Float = this.getItemAt(this.curX, this.curY).cy / (this.hei - 1);
        var sliderScroller: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var x: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2 >> 1);
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var y2: Float = boxScrollerY + Std.int((boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2) * ratio);
        sliderScroller.posChanged = true;
        @:bypassAccessor sliderScroller.x = x;
        sliderScroller.posChanged = true;
        @:bypassAccessor sliderScroller.y = y2;
        if (this.items.length <= 35) {
            var wrapperItem2: h2d.Object = this.wrapperItem;
            var maskHeight: Int = this.mask.height;
            var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var y3: Int = Std.int(maskHeight - (bounds.yMax - bounds.yMin)) >> 1;
            wrapperItem2.posChanged = true;
            @:bypassAccessor wrapperItem2.y = y3;
        } else {
            var maskHeight2: Int = this.mask.height;
            var bounds2: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var minY: Int = Std.int(maskHeight2 - (bounds2.yMax - bounds2.yMin)) - Std.int(this.get_pixelScale() * 5.0);
            var maxY: Int = Std.int(this.get_pixelScale() * 5.0);
            var y: Int = -Std.int(this.getItemAt(this.curX, this.curY).f.y) + Std.int(this.get_pixelScale() * 125.0);
            var wrapperItem3: h2d.Object = this.wrapperItem;
            wrapperItem3.posChanged = true;
            var minY2: Int;
            if (y < minY) {
                minY2 = minY;
            } else {
                if (maxY < y) {
                    minY2 = maxY;
                } else {
                    minY2 = y;
                }
            }
            @:bypassAccessor wrapperItem3.y = minY2;
        }
    }

    public function onValidate(): Void {
        if (this.getItemAt(this.curX, this.curY).isLocked) {
            var audio: Audio = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            return;
        }
        var audio2: Audio = Audio.ME;
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        audio2.playUIEvent((cast loader2.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (this.cg.cgData.itemIsLocked(this.getItemAt(this.curX, this.curY).id)) {
            this.cg.cgData.unlockItem(this.getItemAt(this.curX, this.curY).id);
        } else {
            this.cg.cgData.lockItem(this.getItemAt(this.curX, this.curY).id);
        }
        this.getItemAt(this.curX, this.curY).f.reflow();
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var customStageWidth: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        blackBG2.scaleX = customStageWidth;
        var blackBG3: HSprite = this.blackBG;
        var customStageHeight: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        blackBG3.scaleY = customStageHeight;
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.scaleX = pixelScale;
        selectionSG2.scaleY = pixelScale;
        for (i in this.items) {
            i.f.reflow();
            var iF: h2d.Flow;
            iF = i.f;
            var x: Float;
            x = (i.cx : Int) * (i.f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0));
            var y: Float;
            y = (i.cy : Int) * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0));
            iF.x = x;
            iF.y = y;
        }
        this.fbItems.set_minWidth(this.fbItems.set_maxWidth(Std.int(this.get_pixelScale() * 225.0)));
        this.fbItems.set_minHeight(this.fbItems.set_maxHeight(Std.int(this.get_pixelScale() * 250.0)));
        this.fbItems.reflow();
        var fbItems2: FlowBox = this.fbItems;
        var customStageWidth2: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var fbItemsBox: UIBox = this.fbItems.box;
        var wid: Int = fbItemsBox.wid;
        var value: Float = fbItemsBox.padH * fbItemsBox.get_pixelScale();
        var x2: Int = Std.int(customStageWidth2 * 0.5 - (wid + Std.int(value) * 2));
        fbItems2.x = x2;
        var fbItems3: FlowBox = this.fbItems;
        var customStageHeight2: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight2 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight2 = hxd.Window.getInstance().get_height();
        }
        var fbItemsBox3: UIBox = this.fbItems.box;
        var y2: Int = Std.int(customStageHeight2 - (fbItemsBox3.hei + Std.int(fbItemsBox3.padV * fbItemsBox3.get_pixelScale()) * 2)) >> 1;
        fbItems3.y = y2;
        var fbItemsBox4: UIBox = this.fbItems.box;
        var n: Int = fbItemsBox4.wid + Std.int(fbItemsBox4.padH * fbItemsBox4.get_pixelScale()) * 2;
        var n2: Int = Std.int(this.get_pixelScale() * 20.0);
        this.mask.width = n + n2;
        var fbItemsBox2: UIBox = this.fbItems.box;
        var n3: Int = fbItemsBox2.hei + Std.int(fbItemsBox2.padV * fbItemsBox2.get_pixelScale()) * 2;
        var n4: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = n3 - n4;
        var mask2: h2d.Mask = this.mask;
        mask2.x = this.fbItems.x;
        var mask3: h2d.Mask = this.mask;
        var y3: Float = this.fbItems.y + Std.int(this.get_pixelScale() * 5.0);
        mask3.y = y3;
        var wrapperItem2: h2d.Object = this.wrapperItem;
        var y4: Int = Std.int(this.get_pixelScale() * 5.0);
        wrapperItem2.y = y4;
        var wrapperItem3: h2d.Object = this.wrapperItem;
        var x3: Int = Std.int(this.get_pixelScale() * 25.0);
        wrapperItem3.x = x3;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        var value2: Float = this.mask.height - Std.int(this.get_pixelScale() * 20.0);
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var value3: Float = bounds.yMax - bounds.yMin;
        var scrollerHeight: Float;
        if (value2 < value3) {
            scrollerHeight = value2;
        } else {
            scrollerHeight = value3;
        }
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), scrollerHeight);
        var boxScroller2: UIBox = this.boxScroller;
        var x4: Float = Std.int(this.get_pixelScale() * 5.0);
        var y5: Int = Std.int(this.mask.height - scrollerHeight) >> 1;
        boxScroller2.x = x4;
        boxScroller2.y = y5;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller3: UIBox = this.boxScroller;
        var x5: Float = boxScrollerX + (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x5;
        sliderScroller3.y = this.boxScroller.y;
        this.itemDesc.onResize();
        this.selectItem(0, 0);
        this.title.onResize();
        var title3: Text = this.title;
        var customStageWidth3: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth3 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth3 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var x6: Float = customStageWidth3 - Std.int(title2.get_textWidth() * title2.scaleX) >> 1;
        var customStageHeight3: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight3 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight3 = hxd.Window.getInstance().get_height();
        }
        var value4: Float = customStageHeight3 * 0.025;
        var value5: Int = Std.int(value4);
        title3.x = x6;
        title3.y = value5;
        this.flowHelp.reflow();
        var flowHelp: h2d.Flow = this.flowHelp;
        var x7: Float = Std.int(this.fbItems.x - this.flowHelp.get_outerWidth()) >> 1;
        var customStageHeight4: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight4 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight4 = hxd.Window.getInstance().get_height();
        }
        var value6: Float = customStageHeight4 - this.flowHelp.get_outerHeight();
        var y6: Int = Std.int(value6) >> 1;
        flowHelp.x = x7;
        flowHelp.y = y6;
    }

    public function toggleAll(): Void {
        if (this.getItemAt(this.curX, this.curY).isLocked) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            return;
        }
        var isUnavailable: Bool = this.cg.cgData.itemIsLocked(this.getItemAt(this.curX, this.curY).id);
        for (i in this.items) {
            if (!this.cg.user.itemMeta.hasUnlockedItem(this.getItemAt(this.curX, this.curY).id)) {
                continue;
            }
            if (isUnavailable) {
                this.cg.cgData.unlockItem(i.id);
            } else {
                this.cg.cgData.lockItem(i.id);
            }
            i.f.reflow();
        }
    }

    public function defaultAll(): Void {
        for (i in this.items) {
            this.cg.cgData.unlockItem(i.id);
            i.f.reflow();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cg.unblur();
        this.cg.updatePreset();
        this.controller.dispose();
    }

    public override function update(): Void {
        var flag: Bool;
        var n: Int;
        var flag2: Bool;
        var n2: Int;
        var flag3: Bool;
        var flag4: Bool;
        var isPressedDir: Bool;
        var n3: Int;
        var flag5: Bool;
        var n4: Int;
        var flag6: Bool;
        var n5: Int;
        var flag7: Bool;
        var flag8: Bool;
        var n6: Int;
        var flag9: Bool;
        var n7: Int;
        var flag11: Bool;
        var n8: Int;
        var flag12: Bool;
        var flag13: Bool;
        var n9: Int;
        var flag15: Bool;
        var n10: Int;
        var flag16: Bool;
        var n11: Int;
        var flag10: Bool;
        var flag17: Bool;
        var n12: Int;
        var flag18: Bool;
        var n13: Int;
        var flag19: Bool;
        var n14: Int;
        var flag20: Bool;
        var n15: Int;
        var flag21: Bool;
        var n16: Int;
        var flag22: Bool;
        var n17: Int;
        var flag23: Bool;
        var n18: Int;
        var flag24: Bool;
        var n19: Int;
        var flag25: Bool;
        var n20: Int;
        var flag14: Bool;
        var parent9: tool.Controller;
        var n21: Int;
        var flag26: Bool;
        var n22: Int;
        var flag27: Bool;
        var n23: Int;
        var flag28: Bool;
        var isPressed: Bool;
        var controller10: tool.Controller.ControllerAccess;
        var parent10: tool.Controller;
        var n24: Int;
        var flag29: Bool;
        var n25: Int;
        var flag30: Bool;
        var n26: Int;
        var flag31: Bool;
        var isPressed2: Bool;
        var n27: Int;
        var flag32: Bool;
        var n28: Int;
        var flag33: Bool;
        var n29: Int;
        var flag34: Bool;
        super.update();
        var controller2: tool.Controller.ControllerAccess = this.controller;
        isPressedDir = controller2.isPressedDir(13);
        if (isPressedDir) {
            this.selectItem(1, 0);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var isPressedDir2: Bool = controller3.isPressedDir(11);
        if (isPressedDir2) {
            this.selectItem(-1, 0);
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var isPressedDir3: Bool = controller4.isPressedDir(10);
        if (isPressedDir3) {
            this.selectItem(0, -1);
        }
        var controller5: tool.Controller.ControllerAccess = this.controller;
        var isPressedDir4: Bool = controller5.isPressedDir(12);
        if (isPressedDir4) {
            this.selectItem(0, 1);
        }
        var controller6: tool.Controller.ControllerAccess = this.controller;
        var isPressed3: Bool = controller6.isPressed(14);
        if (isPressed3) {
            this.onValidate();
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        var isPressed4: Bool = controller7.isPressed(20);
        if (isPressed4) {
            this.toggleAll();
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var isPressed5: Bool = controller8.isPressed(21);
        if (isPressed5) {
            this.defaultAll();
        }
        if (this.group != null) {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            isPressed = controller9.isPressed(22);
            if (isPressed) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.destroyed = true;
                this.cg.openPrevGroup(cast(this.group, Int));
            } else {
                controller10 = this.controller;
                isPressed2 = controller10.isPressed(23);
                if (isPressed2) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.destroyed = true;
                    this.cg.openNextGroup(cast(this.group, Int));
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        var isPressed6: Bool = controller11.isPressed(16);
        if (isPressed6) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.destroyed = true;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selectionSG.alpha = 0.8 + value2;
    }
}
