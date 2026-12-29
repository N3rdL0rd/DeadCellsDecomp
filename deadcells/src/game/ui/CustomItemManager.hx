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

enum __ClosureCtx_23903 {
    Ctx(arg0: CustomItemManager, arg1: Bool, arg2: h2d.Drawable, arg3: { var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; });
}

class CustomItemManager extends Process {
    public var blackBG: HSprite;
    public var controller: tool.Controller.ControllerAccess;
    public var title: Text;
    public var mask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var fbItems: FlowBox;
    public var wrapperItem: h2d.Object<Dynamic>;
    public var items: Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; }>;
    public var flowHelp: h2d.Flow;
    public var wid: Int;
    public var hei: Int;
    public var cg: CustomGame;
    public var group: Null<Int>;
    public var curX: Int;
    public var curY: Int;
    public var selectionSG: h2d.TileGroup.ScaleGrid;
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
        var zzParent0: h2d.Object<Dynamic> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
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
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var34: Int = Std.int(cast(var32, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var34 >> 16 & 255) / 255.0;
        blackBGColor.y = (var34 >> 8 & 255) / 255.0;
        blackBGColor.z = (var34 & 255) / 255.0;
        blackBGColor.w = (var34 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.85;
        this.title = new Text(null, false, true);
        this.title.set_text(((group != null ? Lang.getGroupName(cast(group, Int), true) : Lang.getGroupName(9))));
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5);
        this.fbItems.set_verticalAlign(h2d.FlowAlign.Middle);
        this.fbItems.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.fbItems, 1);
        this.selectionSG = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.root.addChildAt(this.selectionSG, 2);
        super.createControlLabel(cast ([{ acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: () -> group != null }, { acts: [21], label: Lang.t.get("Défaut", null), cond: (null : (Void -> Bool)) }, { acts: [20], label: Lang.t.get("Sélectionner/Désélectionner tout", null), cond: (null : (Void -> Bool)) }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        this.items = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; }>);
        this.mask = new h2d.Mask(0, 0, null);
        this.root.addChildAt(this.mask, 3);
        this.wrapperItem = new h2d.Object<Dynamic>(null);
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
        var var191: Null<Float> = 0.5;
        var var193: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var mask2: h2d.Object<Dynamic> = this.mask;
        if (var193 == null) {
            var193 = 0.0;
        }
        if (var191 == null) {
            var191 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (mask2 != null) {
            mask2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var191, Float);
        pivot3.centerFactorY = cast(var193, Float);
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
        var var24: Int;
        var text: Text;
        var bmp: Icon;
        var var75: Int;
        var arg0PixelScale: Float;
        var arg0PixelScale2: Float;
        var var110: Int;
        this.flowHelp.removeChildren();
        this.flowHelp.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        for (i in 0...3) {
            f = new h2d.Flow(this.flowHelp);
            f.set_verticalAlign(h2d.FlowAlign.Middle);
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
                    statusIcon.posChanged = true;
                    statusIcon.scaleX = pixelScale;
                    statusIcon.posChanged = true;
                    statusIcon.scaleY = pixelScale;
                    var24 = Std.int(this.get_pixelScale() * 25.0);
                    f.getProperties(statusIcon).minWidth = var24;
                    text = new Text(f, false, null);
                    text.set_text(GetText.inlineL113(Lang.t, "Nécessite d'être débloqué auprès du Collecteur", null));
                    text.maxWidthWanted = Std.int(this.fbItems.x) >> 1;
                    text.onResize();
                case 1:
                    bmp = Icon.createItemIcon(this.items[0].id, f);
                    var75 = Std.int(this.get_pixelScale() * 25.0);
                    f.getProperties(bmp).minWidth = var75;
                    arg0PixelScale = this.get_pixelScale();
                    bmp.posChanged = true;
                    bmp.scaleX = arg0PixelScale;
                    bmp.posChanged = true;
                    bmp.scaleY = arg0PixelScale;
                    text = new Text(f, false, null);
                    text.set_text(GetText.inlineL113(Lang.t, "Disponible", null));
                case 2:
                    bmp = Icon.createItemIcon(this.items[0].id, f);
                    arg0PixelScale2 = this.get_pixelScale();
                    bmp.posChanged = true;
                    bmp.scaleX = arg0PixelScale2;
                    bmp.posChanged = true;
                    bmp.scaleY = arg0PixelScale2;
                    bmp.alpha = 0.2;
                    var110 = Std.int(this.get_pixelScale() * 25.0);
                    f.getProperties(bmp).minWidth = var110;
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
        var pivot2: SpritePivot;
        var inter: h2d.Interactive;
        var var45: ((hxd.Event) -> Void);
        var cx: Int = 0;
        var cy: Int = 0;
        this.wid = 6;
        var all: Array<String> = ([] : Array<String>);
        if (this.metaItems != null) {
            all = cast this.metaItems;
        } else {
            if (this.group != null) {
                var rtIterator855Rows = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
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
                var zzSmooth3: Null<Bool> = null;
                hSprite = new HSprite(Assets.ui, "locked", 0, null);
                if (f != null) {
                    f.addChild(hSprite);
                }
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (zzSmooth3 != null) {
                    hSprite.smooth = zzSmooth3;
                }
                bmp = hSprite;
            } else {
                bmp = Icon.createItemIcon(id, f);
            }
            var item = { f: f, id: id, cx: cx, cy: cy, isLocked: isLocked };
            this.items.push(item);
            f.onBeforeReflow = function(): Void {
                var pixelScale: Float = this.get_pixelScale();
                bmp.posChanged = true;
                bmp.scaleX = pixelScale;
                bmp.posChanged = true;
                bmp.scaleY = pixelScale;
                var var18: Bool = this.cg.cgData.itemIsLocked(item.id) && !isLocked;
                bmp.alpha = (var18 ? 0.2 : 1.0);
            };
            inter = new h2d.Interactive(24.0, 24.0, bmp, null);
            var45 = (this_) -> {
        this.curX = item.cx;
        this.curY = item.cy;
        this.updateSelection();
        return;
    };
            inter.onMove = var45;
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
        var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var66: Float = pos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG3.posChanged = true;
        selectionSG3.x = var66;
        var selectionSG5: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var75: Float = pos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG5.posChanged = true;
        selectionSG5.y = var75;
        this.itemDesc.setItem(this.getItemAt(this.curX, this.curY).isLocked ? null : tool.InventItem.fromItem(this.getItemAt(this.curX, this.curY).id, null));
        var desc: NewItemDesc = this.itemDesc;
        var var88: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var99: Float = Std.int(var88 * 0.5 + Std.int(this.get_pixelScale() * 20.0));
        desc.posChanged = true;
        desc.x = var99;
        var desc2: NewItemDesc = this.itemDesc;
        var var107: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var111: Float = var107 - this.itemDesc.hei;
        var var114: Float = Std.int(var111) >> 1;
        desc2.posChanged = true;
        desc2.y = var114;
    }

    public function updateScrollingBox(): Void {
        var ratio: Float = this.getItemAt(this.curX, this.curY).cy / (this.hei - 1);
        var sliderScroller2: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var var44: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2 >> 1);
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var var19: Float = boxScrollerY + Std.int((boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2) * ratio);
        sliderScroller2.posChanged = true;
        sliderScroller2.x = var44;
        sliderScroller2.posChanged = true;
        sliderScroller2.y = var19;
        if (this.items.length <= 35) {
            var wrapperItem2: h2d.Object<Dynamic> = this.wrapperItem;
            var maskHeight: Int = this.mask.height;
            var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var var69: Int = Std.int(maskHeight - (bounds.yMax - bounds.yMin)) >> 1;
            wrapperItem2.posChanged = true;
            wrapperItem2.y = var69;
        } else {
            var maskHeight2: Int = this.mask.height;
            var bounds2: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var minY: Int = Std.int(maskHeight2 - (bounds2.yMax - bounds2.yMin)) - Std.int(this.get_pixelScale() * 5.0);
            var maxY: Int = Std.int(this.get_pixelScale() * 5.0);
            var y: Int = -Std.int(this.getItemAt(this.curX, this.curY).f.y) + Std.int(this.get_pixelScale() * 125.0);
            var wrapperItem3: h2d.Object<Dynamic> = this.wrapperItem;
            wrapperItem3.posChanged = true;
            var var104: Int;
            if (y < minY) {
                var104 = minY;
            } else {
                if (maxY < y) {
                    var104 = maxY;
                } else {
                    var104 = y;
                }
            }
            wrapperItem3.y = var104;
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
        var var63: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var63 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var63 = hxd.Window.getInstance().get_width();
        }
        blackBG2.posChanged = true;
        blackBG2.scaleX = var63;
        var blackBG3: HSprite = this.blackBG;
        var var69: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var69 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var69 = hxd.Window.getInstance().get_height();
        }
        blackBG3.posChanged = true;
        blackBG3.scaleY = var69;
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.posChanged = true;
        selectionSG2.scaleX = pixelScale;
        selectionSG2.posChanged = true;
        selectionSG2.scaleY = pixelScale;
        for (i in this.items) {
            i.f.reflow();
            var iF: h2d.Flow;
            iF = i.f;
            var var84: Float;
            var84 = (i.cx : Int) * (i.f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0));
            var var91: Float;
            var91 = (i.cy : Int) * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0));
            iF.posChanged = true;
            iF.x = var84;
            iF.posChanged = true;
            iF.y = var91;
        }
        this.fbItems.set_minWidth(this.fbItems.set_maxWidth(Std.int(this.get_pixelScale() * 225.0)));
        this.fbItems.set_minHeight(this.fbItems.set_maxHeight(Std.int(this.get_pixelScale() * 250.0)));
        this.fbItems.reflow();
        var fbItems2: FlowBox = this.fbItems;
        var var114: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var114 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var114 = hxd.Window.getInstance().get_width();
        }
        var fbItemsBox: UIBox = this.fbItems.box;
        var wid2: Int = fbItemsBox.wid;
        var var121: Float = fbItemsBox.padH * fbItemsBox.get_pixelScale();
        var var130: Int = Std.int(var114 * 0.5 - (wid2 + Std.int(var121) * 2));
        fbItems2.posChanged = true;
        fbItems2.x = var130;
        var fbItems3: FlowBox = this.fbItems;
        var var138: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var138 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var138 = hxd.Window.getInstance().get_height();
        }
        var fbItemsBox3: UIBox = this.fbItems.box;
        var var156: Int = Std.int(var138 - (fbItemsBox3.hei + Std.int(fbItemsBox3.padV * fbItemsBox3.get_pixelScale()) * 2)) >> 1;
        fbItems3.posChanged = true;
        fbItems3.y = var156;
        var fbItemsBox4: UIBox = this.fbItems.box;
        var var170: Int = fbItemsBox4.wid + Std.int(fbItemsBox4.padH * fbItemsBox4.get_pixelScale()) * 2;
        var var175: Int = Std.int(this.get_pixelScale() * 20.0);
        this.mask.width = var170 + var175;
        var fbItemsBox2: UIBox = this.fbItems.box;
        var var186: Int = fbItemsBox2.hei + Std.int(fbItemsBox2.padV * fbItemsBox2.get_pixelScale()) * 2;
        var var190: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = var186 - var190;
        var mask2: h2d.Mask = this.mask;
        mask2.posChanged = true;
        mask2.x = this.fbItems.x;
        var mask3: h2d.Mask = this.mask;
        var var203: Float = this.fbItems.y + Std.int(this.get_pixelScale() * 5.0);
        mask3.posChanged = true;
        mask3.y = var203;
        var wrapperItem2: h2d.Object<Dynamic> = this.wrapperItem;
        var var209: Int = Std.int(this.get_pixelScale() * 5.0);
        wrapperItem2.posChanged = true;
        wrapperItem2.y = var209;
        var wrapperItem3: h2d.Object<Dynamic> = this.wrapperItem;
        var var217: Int = Std.int(this.get_pixelScale() * 25.0);
        wrapperItem3.posChanged = true;
        wrapperItem3.x = var217;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        var var234: Float = this.mask.height - Std.int(this.get_pixelScale() * 20.0);
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var var239: Float = bounds.yMax - bounds.yMin;
        var scrollerHeight: Float;
        if (var234 < var239) {
            scrollerHeight = var234;
        } else {
            scrollerHeight = var239;
        }
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), scrollerHeight);
        var boxScroller2: UIBox = this.boxScroller;
        var var248: Float = Std.int(this.get_pixelScale() * 5.0);
        var var254: Int = Std.int(this.mask.height - scrollerHeight) >> 1;
        boxScroller2.posChanged = true;
        boxScroller2.x = var248;
        boxScroller2.posChanged = true;
        boxScroller2.y = var254;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale2: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale2;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale2;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller3: UIBox = this.boxScroller;
        var var277: Float = boxScrollerX + (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var277;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        this.itemDesc.onResize();
        this.selectItem(0, 0);
        this.title.onResize();
        var title3: Text = this.title;
        var var288: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var288 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var288 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var var298: Float = var288 - Std.int(title2.get_textWidth() * title2.scaleX) >> 1;
        var var303: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var303 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var303 = hxd.Window.getInstance().get_height();
        }
        var var307: Float = var303 * 0.025;
        var var308: Int = Std.int(var307);
        title3.posChanged = true;
        title3.x = var298;
        title3.posChanged = true;
        title3.y = var308;
        this.flowHelp.reflow();
        var flowHelp2: h2d.Flow = this.flowHelp;
        var var323: Float = Std.int(this.fbItems.x - this.flowHelp.get_outerWidth()) >> 1;
        var var328: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var328 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var328 = hxd.Window.getInstance().get_height();
        }
        var var333: Float = var328 - this.flowHelp.get_outerHeight();
        var var336: Int = Std.int(var333) >> 1;
        flowHelp2.posChanged = true;
        flowHelp2.x = var323;
        flowHelp2.posChanged = true;
        flowHelp2.y = var336;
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
        var var90: Bool;
        var var94: Int;
        var var18: Bool;
        var var106: Int;
        var var20: Bool;
        var var116: Bool;
        var var136: Bool;
        var var180: Int;
        var var190: Bool;
        var var194: Int;
        var var203: Bool;
        var var207: Int;
        var var23: Bool;
        var var217: Bool;
        var var281: Int;
        var var291: Bool;
        var var295: Int;
        var var304: Bool;
        var var308: Int;
        var var26: Bool;
        var var318: Bool;
        var var382: Int;
        var var392: Bool;
        var var396: Int;
        var var405: Bool;
        var var409: Int;
        var var29: Bool;
        var var419: Bool;
        var var483: Int;
        var var493: Bool;
        var var497: Int;
        var var506: Bool;
        var var510: Int;
        var var32: Bool;
        var var564: Int;
        var var574: Bool;
        var var578: Int;
        var var587: Bool;
        var var591: Int;
        var var35: Bool;
        var var645: Int;
        var var655: Bool;
        var var659: Int;
        var var668: Bool;
        var var672: Int;
        var var38: Bool;
        var parent9: tool.Controller;
        var var726: Int;
        var var736: Bool;
        var var740: Int;
        var var749: Bool;
        var var753: Int;
        var var42: Bool;
        var var763: Bool;
        var controller10: tool.Controller.ControllerAccess;
        var parent10: tool.Controller;
        var var811: Int;
        var var821: Bool;
        var var825: Int;
        var var834: Bool;
        var var838: Int;
        var var53: Bool;
        var var848: Bool;
        var var906: Int;
        var var916: Bool;
        var var920: Int;
        var var930: Bool;
        var var934: Int;
        var var944: Bool;
        super.update();
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var136 = controller2.isPressedDir(13);
        if (var136) {
            this.selectItem(1, 0);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var var237: Bool = controller3.isPressedDir(11);
        if (var237) {
            this.selectItem(-1, 0);
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var var338: Bool = controller4.isPressedDir(10);
        if (var338) {
            this.selectItem(0, -1);
        }
        var controller5: tool.Controller.ControllerAccess = this.controller;
        var var439: Bool = controller5.isPressedDir(12);
        if (var439) {
            this.selectItem(0, 1);
        }
        var controller6: tool.Controller.ControllerAccess = this.controller;
        var var520: Bool = controller6.isPressed(14);
        if (var520) {
            this.onValidate();
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        var var601: Bool = controller7.isPressed(20);
        if (var601) {
            this.toggleAll();
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        var var682: Bool = controller8.isPressed(21);
        if (var682) {
            this.defaultAll();
        }
        if (this.group != null) {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var763 = controller9.isPressed(22);
            if (var763) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.destroyed = true;
                this.cg.openPrevGroup(cast(this.group, Int));
            } else {
                controller10 = this.controller;
                var848 = controller10.isPressed(23);
                if (var848) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.destroyed = true;
                    this.cg.openNextGroup(cast(this.group, Int));
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        var var945: Bool = controller11.isPressed(16);
        if (var945) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.destroyed = true;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var15: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var19: Float = 0.2 * Math.cos(var15 * cast(v02, Float));
        this.selectionSG.alpha = 0.8 + var19;
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String = (var1 == null ? null : Std.string(var1));
        var var4: String = (var2 == null ? null : Std.string(var2));
        return var0(var3, var4);
    }

    public static function __anon_36770(arg0: __ClosureCtx_23903): Void {
        var pixelScale: Float = (switch (arg0) { case __ClosureCtx_23903.Ctx(__param, _, _, _): __param; }).get_pixelScale();
        (switch (arg0) { case __ClosureCtx_23903.Ctx(_, _, __param, _): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_23903.Ctx(_, _, __param, _): __param; }).scaleX = pixelScale;
        (switch (arg0) { case __ClosureCtx_23903.Ctx(_, _, __param, _): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_23903.Ctx(_, _, __param, _): __param; }).scaleY = pixelScale;
        var var18: Bool = (switch (arg0) { case __ClosureCtx_23903.Ctx(__param, _, _, _): __param; }).cg.cgData.itemIsLocked((switch (arg0) { case __ClosureCtx_23903.Ctx(_, _, _, __param): __param; }).id) && !(switch (arg0) { case __ClosureCtx_23903.Ctx(_, __param, _, _): __param; });
        (switch (arg0) { case __ClosureCtx_23903.Ctx(_, _, __param, _): __param; }).alpha = (var18 ? 0.2 : 1.0);
    }
}
