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
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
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
        var title2: Text = this.title;
        var var96: String;
        if (group != null) {
            var96 = Lang.getGroupName(cast(group, Int), true);
        } else {
            var96 = Lang.getGroupName(9);
        }
        title2.set_text(var96);
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5, false, null);
        this.fbItems.set_verticalAlign(h2d.FlowAlign.Middle);
        this.fbItems.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.fbItems, 1);
        this.selectionSG = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        this.root.addChildAt(this.selectionSG, 2);
        var var49: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(4);
        var49[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: () -> group != null };
        var49[1] = cast { acts: [21], label: Lang.t.get("Défaut", null), cond: null };
        var49[2] = cast { acts: [20], label: Lang.t.get("Sélectionner/Désélectionner tout", null), cond: null };
        var49[3] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var49));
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
        var mask2: h2d.Mask = this.mask;
        if (var193 == null) {
            var193 = 0.0;
        }
        if (var191 == null) {
            var191 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (mask2 != null) {
            mask2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var191, Float);
        pivot3.centerFactorY = cast(var193, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite2;
        this.metaItems = metaItems;
        this.showGroup();
        this.itemDesc = new NewItemDesc(this, null, -1.0, null);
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
                    statusIcon = new HSprite(Assets.ui, "locked", 0, null);
                    if (f != null) {
                        f.addChild(statusIcon);
                    }
                    statusIconPivot = statusIcon.pivot;
                    statusIconPivot.centerFactorX = 0.0;
                    statusIconPivot.centerFactorY = 0.0;
                    statusIconPivot.usingFactor = true;
                    statusIconPivot.isUndefined = false;
                    var zzSmooth2: Null<Bool> = null;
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
        var var22: ((Dynamic, Dynamic) -> Int);
        var cgUser: User;
        var itemMeta2: tool.ItemMetaManager;
        var hasUnlockedItem2: Bool;
        var isLocked: Bool;
        var f: h2d.Flow;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var bmp: h2d.Drawable;
        var item: { var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; };
        var var41: __ClosureCtx_23903;
        var var40: (Void -> Void);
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
                for (s in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
                    if (s.group == this.group && s.droppable && !tool.DLC.itemIsPressHidden(s.id)) {
                        all.push(s.id);
                    }
                }
            }
        }
        var var21: ((String, String) -> Int) = (a, b) -> (this.cg.user.itemMeta.hasUnlockedItem(a) && !this.cg.user.itemMeta.hasUnlockedItem(b) ? -1 : 1);
        if (var21 == null) {
            var22 = null;
        } else {
            var22 = (__anon_6724).bind(var21, _, _);
        }
        all.sort(var22);
        for (id in all) {
            this.hei = cy + 1;
            cgUser = this.cg.user;
            itemMeta2 = cgUser.itemMeta;
            hasUnlockedItem2 = cgUser.itemMeta.hasUnlockedItem(id);
            isLocked = !hasUnlockedItem2;
            f = new h2d.Flow(this.wrapperItem);
            if (isLocked) {
                hSprite = new HSprite(Assets.ui, "locked", 0, null);
                if (f != null) {
                    f.addChild(hSprite);
                }
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                var zzSmooth3: Null<Bool> = null;
                if (zzSmooth3 != null) {
                    hSprite.smooth = zzSmooth3;
                }
                bmp = hSprite;
            } else {
                bmp = Icon.createItemIcon(id, f);
            }
            item = { f: f, id: id, cx: cx, cy: cy, isLocked: isLocked };
            this.items.push(item);
            var41 = __ClosureCtx_23903.Ctx(this, isLocked, bmp, item);
            var40 = (__anon_36770).bind(var41);
            f.onBeforeReflow = var40;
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
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var outerWidth: Int = this.getItemAt(this.curX, this.curY).f.get_outerWidth();
        var var10: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.set_width(Std.int((outerWidth + var10) / pixelScale));
        var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var outerHeight: Int = this.getItemAt(this.curX, this.curY).f.get_outerHeight();
        var var14: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale2: Float = this.get_pixelScale();
        selectionSG3.set_height(Std.int((outerHeight + var14) / pixelScale2));
        var pos: h2d.col.Point = Main.ME.localToGlobal(this.getItemAt(this.curX, this.curY).f, cast 0, cast 0);
        var selectionSG4: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var66: Float = pos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG4.posChanged = true;
        selectionSG4.x = var66;
        var selectionSG5: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var75: Float = pos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG5.posChanged = true;
        selectionSG5.y = var75;
        var itemDesc2: NewItemDesc = this.itemDesc;
        var var29: tool.InventItem;
        if (this.getItemAt(this.curX, this.curY).isLocked) {
            var29 = null;
        } else {
            var29 = tool.InventItem.fromItem(this.getItemAt(this.curX, this.curY).id, null);
        }
        itemDesc2.setItem(var29);
        var itemDesc3: NewItemDesc = this.itemDesc;
        var var88: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var88 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var88 = hxd.Window.getInstance().get_width();
        }
        var var92: Float = this.get_pixelScale() * 20.0;
        var var99: Int = Std.int(var88 * 0.5 + Std.int(var92));
        itemDesc3.posChanged = true;
        itemDesc3.x = var99;
        var itemDesc4: NewItemDesc = this.itemDesc;
        var var107: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var107 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var107 = hxd.Window.getInstance().get_height();
        }
        var var111: Float = var107 - this.itemDesc.hei;
        var var114: Int = Std.int(var111) >> 1;
        itemDesc4.posChanged = true;
        itemDesc4.y = var114;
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
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), null);
            return;
        }
        var isUnavailable: Bool = this.cg.cgData.itemIsLocked(this.getItemAt(this.curX, this.curY).id);
        for (i in this.items) {
            var userItemMeta: tool.ItemMetaManager;
            userItemMeta = this.cg.user.itemMeta;
            var itemAt: { var cx: Int; var cy: Int; var f: h2d.Flow; var id: String; var isLocked: Bool; };
            itemAt = this.getItemAt(this.curX, this.curY);
            var id2: String;
            id2 = itemAt.id;
            if (!userItemMeta.hasUnlockedItem(id2)) {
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
        var var82: Int;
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
        var var237: Bool;
        var var281: Int;
        var var291: Bool;
        var var295: Int;
        var var304: Bool;
        var var308: Int;
        var var26: Bool;
        var var318: Bool;
        var var338: Bool;
        var var382: Int;
        var var392: Bool;
        var var396: Int;
        var var405: Bool;
        var var409: Int;
        var var29: Bool;
        var var419: Bool;
        var var439: Bool;
        var var483: Int;
        var var493: Bool;
        var var497: Int;
        var var506: Bool;
        var var510: Int;
        var var32: Bool;
        var var520: Bool;
        var var564: Int;
        var var574: Bool;
        var var578: Int;
        var var587: Bool;
        var var591: Int;
        var var35: Bool;
        var var601: Bool;
        var var645: Int;
        var var655: Bool;
        var var659: Int;
        var var668: Bool;
        var var672: Int;
        var var38: Bool;
        var var682: Bool;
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
        var var945: Bool;
        super.update();
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[13]) && !parent2.padIsPressed(parent2.get_bindings().padB[13]) && !parent2.padIsPressed(parent2.get_bindings().padC[13])) {
                var82 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var82 >= 0) {
                    var90 = hxd.Key.isPressed(var82);
                } else {
                    var90 = false;
                }
                if (!var90) {
                    var94 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var94 >= 0) {
                        var18 = hxd.Key.isPressed(var94);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var106 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var106 >= 0) {
                        var20 = hxd.Key.isPressed(var106);
                    } else {
                        var20 = false;
                    }
                    var116 = var20;
                } else {
                    var116 = true;
                }
            } else {
                var116 = true;
            }
            var136 = var116 || parent2.padIsPressed(parent2.defaultInputsForDir(13)[0]) || parent2.padIsPressed(parent2.defaultInputsForDir(13)[1]);
        } else {
            var136 = false;
        }
        if (var136) {
            this.selectItem(1, 0);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent3: tool.Controller = controller3.parent;
            if (!parent3.padIsPressed(parent3.get_bindings().padA[11]) && !parent3.padIsPressed(parent3.get_bindings().padB[11]) && !parent3.padIsPressed(parent3.get_bindings().padC[11])) {
                var180 = parent3.get_bindings().primary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var180 >= 0) {
                    var190 = hxd.Key.isPressed(var180);
                } else {
                    var190 = false;
                }
                if (!var190) {
                    var194 = parent3.get_bindings().secondary[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var194 >= 0) {
                        var203 = hxd.Key.isPressed(var194);
                    } else {
                        var203 = false;
                    }
                } else {
                    var203 = true;
                }
                if (!var203) {
                    var207 = parent3.get_bindings().third[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0) {
                        var23 = hxd.Key.isPressed(var207);
                    } else {
                        var23 = false;
                    }
                    var217 = var23;
                } else {
                    var217 = true;
                }
            } else {
                var217 = true;
            }
            var237 = var217 || parent3.padIsPressed(parent3.defaultInputsForDir(11)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(11)[1]);
        } else {
            var237 = false;
        }
        if (var237) {
            this.selectItem(-1, 0);
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[10]) && !parent4.padIsPressed(parent4.get_bindings().padB[10]) && !parent4.padIsPressed(parent4.get_bindings().padC[10])) {
                var281 = parent4.get_bindings().primary[10];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var281 >= 0) {
                    var291 = hxd.Key.isPressed(var281);
                } else {
                    var291 = false;
                }
                if (!var291) {
                    var295 = parent4.get_bindings().secondary[10];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var295 >= 0) {
                        var304 = hxd.Key.isPressed(var295);
                    } else {
                        var304 = false;
                    }
                } else {
                    var304 = true;
                }
                if (!var304) {
                    var308 = parent4.get_bindings().third[10];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var308 >= 0) {
                        var26 = hxd.Key.isPressed(var308);
                    } else {
                        var26 = false;
                    }
                    var318 = var26;
                } else {
                    var318 = true;
                }
            } else {
                var318 = true;
            }
            var338 = var318 || parent4.padIsPressed(parent4.defaultInputsForDir(10)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(10)[1]);
        } else {
            var338 = false;
        }
        if (var338) {
            this.selectItem(0, -1);
        }
        var controller5: tool.Controller.ControllerAccess = this.controller;
        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
            var parent5: tool.Controller = controller5.parent;
            if (!parent5.padIsPressed(parent5.get_bindings().padA[12]) && !parent5.padIsPressed(parent5.get_bindings().padB[12]) && !parent5.padIsPressed(parent5.get_bindings().padC[12])) {
                var382 = parent5.get_bindings().primary[12];
                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var382 >= 0) {
                    var392 = hxd.Key.isPressed(var382);
                } else {
                    var392 = false;
                }
                if (!var392) {
                    var396 = parent5.get_bindings().secondary[12];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var396 >= 0) {
                        var405 = hxd.Key.isPressed(var396);
                    } else {
                        var405 = false;
                    }
                } else {
                    var405 = true;
                }
                if (!var405) {
                    var409 = parent5.get_bindings().third[12];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var409 >= 0) {
                        var29 = hxd.Key.isPressed(var409);
                    } else {
                        var29 = false;
                    }
                    var419 = var29;
                } else {
                    var419 = true;
                }
            } else {
                var419 = true;
            }
            var439 = var419 || parent5.padIsPressed(parent5.defaultInputsForDir(12)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(12)[1]);
        } else {
            var439 = false;
        }
        if (var439) {
            this.selectItem(0, 1);
        }
        var controller6: tool.Controller.ControllerAccess = this.controller;
        if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
            var parent6: tool.Controller = controller6.parent;
            if (!parent6.padIsPressed(parent6.get_bindings().padA[14]) && !parent6.padIsPressed(parent6.get_bindings().padB[14]) && !parent6.padIsPressed(parent6.get_bindings().padC[14])) {
                var483 = parent6.get_bindings().primary[14];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var483 >= 0) {
                    var493 = hxd.Key.isPressed(var483);
                } else {
                    var493 = false;
                }
                if (!var493) {
                    var497 = parent6.get_bindings().secondary[14];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var497 >= 0) {
                        var506 = hxd.Key.isPressed(var497);
                    } else {
                        var506 = false;
                    }
                } else {
                    var506 = true;
                }
                if (!var506) {
                    var510 = parent6.get_bindings().third[14];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var510 >= 0) {
                        var32 = hxd.Key.isPressed(var510);
                    } else {
                        var32 = false;
                    }
                    var520 = var32;
                } else {
                    var520 = true;
                }
            } else {
                var520 = true;
            }
        } else {
            var520 = false;
        }
        if (var520) {
            this.onValidate();
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
            var parent7: tool.Controller = controller7.parent;
            if (!parent7.padIsPressed(parent7.get_bindings().padA[20]) && !parent7.padIsPressed(parent7.get_bindings().padB[20]) && !parent7.padIsPressed(parent7.get_bindings().padC[20])) {
                var564 = parent7.get_bindings().primary[20];
                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var564 >= 0) {
                    var574 = hxd.Key.isPressed(var564);
                } else {
                    var574 = false;
                }
                if (!var574) {
                    var578 = parent7.get_bindings().secondary[20];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var578 >= 0) {
                        var587 = hxd.Key.isPressed(var578);
                    } else {
                        var587 = false;
                    }
                } else {
                    var587 = true;
                }
                if (!var587) {
                    var591 = parent7.get_bindings().third[20];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var591 >= 0) {
                        var35 = hxd.Key.isPressed(var591);
                    } else {
                        var35 = false;
                    }
                    var601 = var35;
                } else {
                    var601 = true;
                }
            } else {
                var601 = true;
            }
        } else {
            var601 = false;
        }
        if (var601) {
            this.toggleAll();
        }
        var controller8: tool.Controller.ControllerAccess = this.controller;
        if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
            var parent8: tool.Controller = controller8.parent;
            if (!parent8.padIsPressed(parent8.get_bindings().padA[21]) && !parent8.padIsPressed(parent8.get_bindings().padB[21]) && !parent8.padIsPressed(parent8.get_bindings().padC[21])) {
                var645 = parent8.get_bindings().primary[21];
                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var645 >= 0) {
                    var655 = hxd.Key.isPressed(var645);
                } else {
                    var655 = false;
                }
                if (!var655) {
                    var659 = parent8.get_bindings().secondary[21];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var659 >= 0) {
                        var668 = hxd.Key.isPressed(var659);
                    } else {
                        var668 = false;
                    }
                } else {
                    var668 = true;
                }
                if (!var668) {
                    var672 = parent8.get_bindings().third[21];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var672 >= 0) {
                        var38 = hxd.Key.isPressed(var672);
                    } else {
                        var38 = false;
                    }
                    var682 = var38;
                } else {
                    var682 = true;
                }
            } else {
                var682 = true;
            }
        } else {
            var682 = false;
        }
        if (var682) {
            this.defaultAll();
        }
        if (this.group != null) {
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent9 = controller9.parent;
                if (!parent9.padIsPressed(parent9.get_bindings().padA[22]) && !parent9.padIsPressed(parent9.get_bindings().padB[22]) && !parent9.padIsPressed(parent9.get_bindings().padC[22])) {
                    var726 = parent9.get_bindings().primary[22];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var726 >= 0) {
                        var736 = hxd.Key.isPressed(var726);
                    } else {
                        var736 = false;
                    }
                    if (!var736) {
                        var740 = parent9.get_bindings().secondary[22];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var740 >= 0) {
                            var749 = hxd.Key.isPressed(var740);
                        } else {
                            var749 = false;
                        }
                    } else {
                        var749 = true;
                    }
                    if (!var749) {
                        var753 = parent9.get_bindings().third[22];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var753 >= 0) {
                            var42 = hxd.Key.isPressed(var753);
                        } else {
                            var42 = false;
                        }
                        var763 = var42;
                    } else {
                        var763 = true;
                    }
                } else {
                    var763 = true;
                }
            } else {
                var763 = false;
            }
            if (var763) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                this.destroyed = true;
                this.cg.openPrevGroup(cast(this.group, Int));
            } else {
                controller10 = this.controller;
                if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                    parent10 = controller10.parent;
                    if (!parent10.padIsPressed(parent10.get_bindings().padA[23]) && !parent10.padIsPressed(parent10.get_bindings().padB[23]) && !parent10.padIsPressed(parent10.get_bindings().padC[23])) {
                        var811 = parent10.get_bindings().primary[23];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var811 >= 0) {
                            var821 = hxd.Key.isPressed(var811);
                        } else {
                            var821 = false;
                        }
                        if (!var821) {
                            var825 = parent10.get_bindings().secondary[23];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var825 >= 0) {
                                var834 = hxd.Key.isPressed(var825);
                            } else {
                                var834 = false;
                            }
                        } else {
                            var834 = true;
                        }
                        if (!var834) {
                            var838 = parent10.get_bindings().third[23];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var838 >= 0) {
                                var53 = hxd.Key.isPressed(var838);
                            } else {
                                var53 = false;
                            }
                            var848 = var53;
                        } else {
                            var848 = true;
                        }
                    } else {
                        var848 = true;
                    }
                } else {
                    var848 = false;
                }
                if (var848) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    this.destroyed = true;
                    this.cg.openNextGroup(cast(this.group, Int));
                }
            }
        }
        var controller11: tool.Controller.ControllerAccess = this.controller;
        if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
            var parent11: tool.Controller = controller11.parent;
            if (!parent11.padIsPressed(parent11.get_bindings().padA[16]) && !parent11.padIsPressed(parent11.get_bindings().padB[16]) && !parent11.padIsPressed(parent11.get_bindings().padC[16])) {
                var906 = parent11.get_bindings().primary[16];
                if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var906 >= 0) {
                    var916 = hxd.Key.isPressed(var906);
                } else {
                    var916 = false;
                }
                if (!var916) {
                    var920 = parent11.get_bindings().secondary[16];
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var920 >= 0) {
                        var930 = hxd.Key.isPressed(var920);
                    } else {
                        var930 = false;
                    }
                } else {
                    var930 = true;
                }
                if (!var930) {
                    var934 = parent11.get_bindings().third[16];
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var934 >= 0) {
                        var944 = hxd.Key.isPressed(var934);
                    } else {
                        var944 = false;
                    }
                    var945 = var944;
                } else {
                    var945 = true;
                }
            } else {
                var945 = true;
            }
        } else {
            var945 = false;
        }
        if (var945) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
        var var3: String;
        if (var1 == null) {
            var3 = null;
        } else {
            var3 = Std.string(var1);
        }
        var var4: String;
        if (var2 == null) {
            var4 = null;
        } else {
            var4 = Std.string(var2);
        }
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
