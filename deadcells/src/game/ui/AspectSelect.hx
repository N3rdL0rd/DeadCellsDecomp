// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class AspectSelect extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var source: Entity;
    public var hero: en.Hero;
    public var fbMain: FlowBox;
    public var title: Text;
    public var warning: Text;
    public var line: HSprite;
    public var gt: HSprite;
    public var gb: HSprite;
    public var aspectMask: h2d.Mask;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var aspectInter: h2d.Interactive;
    public var aspectFlow: h2d.Flow;
    public var selection: h2d.ScaleGrid;
    public var aspects: Array<{ var fb: FlowBox; var ii: tool.InventItem; }>;
    public var curAspectId: Int;
    public var selectedAspectId: Int;
    public var cpBaseX: Float;
    public var onClose: (Void -> Void);

    public function new(hero: en.Hero, source: Entity, selectedAspectId: Int) {
        this.onClose = null;
        this.cpBaseX = Math.NaN;
        super(Main.ME);
        this.hero = hero;
        this.source = source;
        this.selectedAspectId = selectedAspectId;
        pr.Game.ME.modalPause(false);
        pr.Game.ME.hud.hideRight(null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("aspectSelect", true);
        this.fbMain = FlowBox.createBoxValidationWithBiomeParam(null, cast 8, cast 10);
        this.root.addChildAt(this.fbMain, 0);
        this.fbMain.set_isVertical(true);
        this.fbMain.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "Title", null), null, this.fbMain, null);
        this.title.set_text(Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null));
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var zzSmooth0: Null<Bool> = null;
        var fbMain2: h2d.Object = this.fbMain;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fbMain2 != null) {
            fbMain2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        var controls: Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = [
        cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) },
        cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }];
        super.createControlLabel(controls);
        this.aspectMask = new h2d.Mask(0, 0, this.fbMain);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.aspectMask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var aspectMask: h2d.Object = this.aspectMask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (aspectMask != null) {
            aspectMask.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite3;
        this.aspectInter = new h2d.Interactive(0.0, 0.0, this.aspectMask, null);
        var fn: (Void -> Float);
        this.aspectInter.onWheel = function(e: hxd.Event) {
            var hSprite: Bool;
            var centerFactorX: Float;
            var pivot5: h2d.Flow;
            var value: Float;
            var fn: UIBox;
            var n: Int;
            var fn2: (Void -> Dynamic);
            var fn3: (Void -> Float);
            var fn4: ((Dynamic) -> Void);
            var fn5: ((Float) -> Void);
            var _tween: Tween;
            if (this.controller != null) {
                var arg0Controller: tool.Controller.ControllerAccess = this.controller;
                hSprite = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
            } else {
                hSprite = true;
            }
            if (hSprite) {
                return;
            }
            var sprite: HSprite;
            var value2: Float;
            var box2: UIBox;
            var value3: Float;
            var flow: h2d.Flow;
            var value4: Float;
            var value5: Float;
            var flow2: h2d.Flow;
            var value6: Float;
            var value7: Float;
            var value8: Float;
            var value9: Float;
            var flow3: h2d.Flow;
            var n2: Int;
            var n3: Int;
            var tweenie: Tweenie;
            var value10: Float;
            if (e.wheelDelta > 0.0 && this.aspectFlow.y > -this.aspectFlow.get_outerHeight() + this.aspectMask.height || e.wheelDelta < 1.0 && this.aspectFlow.y < 0.0) {
                var slider = this.sliderScroller;
                var top = this.boxScroller.y;
                var box = this.boxScroller;
                var extent: Float = box.hei + Std.int(box.padV * box.get_pixelScale()) * 2;
                var position = top + extent * -(this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height));
                slider.y = position;
                if (e.wheelDelta > 0.0) {
                    var f = this.aspectFlow;
                    var step = this.get_pixelScale() * 20.0;
                    var nextY = f.y - Std.int(step);
                    f.y = nextY;
                } else if (e.wheelDelta < 1.0) {
                    var f = this.aspectFlow;
                    var step = this.get_pixelScale() * 20.0;
                    var nextY = f.y + Std.int(step);
                    f.y = nextY;
                }
                if (this.aspectFlow.y > 0.0) {
                    var f = this.aspectFlow;
                    f.y = 0.0;
                }
                if (this.aspectFlow.y < -this.aspectFlow.get_outerHeight() + this.aspectMask.height) {
                    var f = this.aspectFlow;
                    var clampY: Float = -this.aspectFlow.get_outerHeight() + this.aspectMask.height;
                    f.y = clampY;
                }
                var manager = this.tw;
                var from = this.boxScroller.y;
                var bounds = this.boxScroller;
                var base = bounds.hei;
                var padding = bounds.padV * bounds.get_pixelScale();
                var tween = manager.create_(function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
                    var marker = this.sliderScroller;
                    marker.y = cast(_setV, Float);
                }, null, from + (base + Std.int(padding) * 2) * -(this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), null, 200.0);
            }
        };
        this.aspectFlow = new h2d.Flow(this.aspectMask);
        this.aspectFlow.set_isVertical(true);
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.aspectFlow);
        this.aspectFlow.getProperties(this.selection).set_isAbsolute(true);
        var items: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (item in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
            if (item.group == 15 && pr.Game.ME.user.itemMeta.hasUnlockedItem(item.id)) {
                items.push(item);
            }
        }
        var aspectItems: Array<Rows.ItemRow2> = items;
        aspectItems.sort((a, b) -> Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null)));
        this.aspects = ([] : Array<{ var fb: FlowBox; var ii: tool.InventItem; }>);
        var lastGroup: Dynamic = null;
        for (p in aspectItems) {
            this.addaspect(tool.InventItem.fromItem(p.id, null));
        }
        this.aspectFlow.onBeforeReflow = function() {
            this.aspectFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            for (p in this.aspects) {
                p.fb.reflow();
            }
        };
        var n4: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        var centerFactorY2: Null<Float> = cast 0;
        var zzSmooth2: Null<Bool> = null;
        var zzParent0: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", n4);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.gt = hSprite2;
        var gt2: HSprite = this.gt;
        gt2.rotation = Math.PI / 2.0;
        var gtColor: h3d.Vector = this.gt.color;
        var value11: Null<Float> = 1.0;
        if (value11 == null) {
            value11 = 1.0;
        }
        var n5: Int = Std.int(cast(value11, Float) * 255.0) << 24 | 1383997;
        gtColor.x = (n5 >> 16 & 255) / 255.0;
        gtColor.y = (n5 >> 8 & 255) / 255.0;
        gtColor.z = (n5 & 255) / 255.0;
        gtColor.w = (n5 >>> 24) / 255.0;
        var n6: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY3: Null<Float> = cast 0;
        var zzSmooth3: Null<Bool> = null;
        var zzParent1: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "gradientTop", n6);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX3, Float);
        pivot5.centerFactorY = cast(centerFactorY3, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.gb = hSprite4;
        var gb2: HSprite = this.gb;
        gb2.rotation = -Math.PI / 2.0;
        var gbColor: h3d.Vector = this.gb.color;
        var value12: Null<Float> = 1.0;
        if (value12 == null) {
            value12 = 1.0;
        }
        var n7: Int = Std.int(cast(value12, Float) * 255.0) << 24 | 1383997;
        gbColor.x = (n7 >> 16 & 255) / 255.0;
        gbColor.y = (n7 >> 8 & 255) / 255.0;
        gbColor.z = (n7 & 255) / 255.0;
        gbColor.w = (n7 >>> 24) / 255.0;
        this.warning = Assets.makeText(GetText.inlineL113(Lang.t, "U34_ASPECT_WARNING || Aspect warning", null), 16711680, true, this.fbMain);
        this.curAspectId = 0;
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fbMain3.y -= customStageHeight;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fbMain.y; }, function(_setV: Dynamic) {
            var arg0FbMain: FlowBox = this.fbMain;
            arg0FbMain.y = cast(_setV, Float);
        }, null, this.fbMain.y + (((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) : Int), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
            var arg0Tw: Tweenie = this.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, null, 100.0);
        };
    }

    public function addaspect(ii: tool.InventItem): Void {
        var enumParam: String;
        var langT: GetText;
        var iiKind2: tool.InventItemKind;
        var onlyName: String;
        var rtSuffix2: String;
        var str: String;
        var onlyName2: String;
        var rtSuffix3: String;
        var onlyName3: String;
        var rtSuffix4: String;
        var onlyName4: String;
        var rtSuffix5: String;
        var onlyName5: String;
        var rtSuffix6: String;
        var onlyName6: String;
        var rtSuffix7: String;
        var onlyName7: String;
        var rtSuffix8: String;
        var onlyName8: String;
        var rtSuffix9: String;
        var onlyName9: String;
        var rtSuffix10: String;
        var onlyName10: String;
        var rtSuffix11: String;
        var onlyName11: String;
        var rtSuffix12: String;
        var onlyName12: String;
        var rtSuffix13: String;
        var langT2: GetText;
        var iiKind3: tool.InventItemKind;
        var onlyName13: String;
        var rtSuffix14: String;
        var enumParam3: String;
        var onlyName14: String;
        var rtSuffix15: String;
        var onlyName15: String;
        var rtSuffix16: String;
        var onlyName16: String;
        var rtSuffix17: String;
        var onlyName17: String;
        var rtSuffix18: String;
        var onlyName18: String;
        var rtSuffix19: String;
        var onlyName19: String;
        var rtSuffix20: String;
        var onlyName20: String;
        var rtSuffix21: String;
        var onlyName21: String;
        var rtSuffix22: String;
        var onlyName22: String;
        var rtSuffix23: String;
        var onlyName23: String;
        var rtSuffix24: String;
        var onlyName24: String;
        var rtSuffix25: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var flag: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind5: tool.InventItemKind;
        var tier: String;
        var langT3: GetText;
        var iiKind6: tool.InventItemKind;
        var onlyName25: String;
        var rtSuffix26: String;
        var str2: String;
        var onlyName26: String;
        var rtSuffix27: String;
        var onlyName27: String;
        var rtSuffix28: String;
        var onlyName28: String;
        var rtSuffix29: String;
        var onlyName29: String;
        var rtSuffix30: String;
        var onlyName30: String;
        var rtSuffix31: String;
        var onlyName31: String;
        var rtSuffix32: String;
        var onlyName32: String;
        var rtSuffix33: String;
        var onlyName33: String;
        var rtSuffix34: String;
        var onlyName34: String;
        var rtSuffix35: String;
        var onlyName35: String;
        var rtSuffix36: String;
        var onlyName36: String;
        var rtSuffix37: String;
        var langT4: GetText;
        var iiKind7: tool.InventItemKind;
        var onlyName37: String;
        var rtSuffix38: String;
        var onlyName38: String;
        var rtSuffix39: String;
        var onlyName39: String;
        var rtSuffix40: String;
        var onlyName40: String;
        var rtSuffix41: String;
        var onlyName41: String;
        var rtSuffix42: String;
        var onlyName42: String;
        var rtSuffix43: String;
        var onlyName43: String;
        var rtSuffix44: String;
        var onlyName44: String;
        var rtSuffix45: String;
        var onlyName45: String;
        var rtSuffix46: String;
        var onlyName46: String;
        var rtSuffix47: String;
        var onlyName47: String;
        var rtSuffix48: String;
        var onlyName48: String;
        var rtSuffix49: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind8: tool.InventItemKind;
        var flag2: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind9: tool.InventItemKind;
        var langT5: GetText;
        var iiKind10: tool.InventItemKind;
        var onlyName49: String;
        var rtSuffix50: String;
        var onlyName50: String;
        var rtSuffix51: String;
        var onlyName51: String;
        var rtSuffix52: String;
        var onlyName52: String;
        var rtSuffix53: String;
        var onlyName53: String;
        var rtSuffix54: String;
        var onlyName54: String;
        var rtSuffix55: String;
        var onlyName55: String;
        var rtSuffix56: String;
        var onlyName56: String;
        var rtSuffix57: String;
        var onlyName57: String;
        var rtSuffix58: String;
        var onlyName58: String;
        var rtSuffix59: String;
        var onlyName59: String;
        var rtSuffix60: String;
        var onlyName60: String;
        var rtSuffix61: String;
        var langT6: GetText;
        var iiKind11: tool.InventItemKind;
        var onlyName61: String;
        var rtSuffix62: String;
        var onlyName62: String;
        var rtSuffix63: String;
        var onlyName63: String;
        var rtSuffix64: String;
        var onlyName64: String;
        var rtSuffix65: String;
        var onlyName65: String;
        var rtSuffix66: String;
        var onlyName66: String;
        var rtSuffix67: String;
        var onlyName67: String;
        var rtSuffix68: String;
        var onlyName68: String;
        var rtSuffix69: String;
        var onlyName69: String;
        var rtSuffix70: String;
        var onlyName70: String;
        var rtSuffix71: String;
        var onlyName71: String;
        var rtSuffix72: String;
        var onlyName72: String;
        var rtSuffix73: String;
        var langT7: GetText;
        var iiKind12: tool.InventItemKind;
        var onlyName73: String;
        var rtSuffix74: String;
        var onlyName74: String;
        var rtSuffix75: String;
        var onlyName75: String;
        var rtSuffix76: String;
        var onlyName76: String;
        var rtSuffix77: String;
        var onlyName77: String;
        var rtSuffix78: String;
        var onlyName78: String;
        var rtSuffix79: String;
        var onlyName79: String;
        var rtSuffix80: String;
        var onlyName80: String;
        var rtSuffix81: String;
        var onlyName81: String;
        var rtSuffix82: String;
        var onlyName82: String;
        var rtSuffix83: String;
        var onlyName83: String;
        var rtSuffix84: String;
        var onlyName84: String;
        var rtSuffix85: String;
        var iiKind13: tool.InventItemKind;
        var onlyName85: String;
        var rtSuffix86: String;
        var onlyName86: String;
        var rtSuffix87: String;
        var onlyName87: String;
        var rtSuffix88: String;
        var onlyName88: String;
        var rtSuffix89: String;
        var onlyName89: String;
        var rtSuffix90: String;
        var onlyName90: String;
        var rtSuffix91: String;
        var onlyName91: String;
        var rtSuffix92: String;
        var onlyName92: String;
        var rtSuffix93: String;
        var onlyName93: String;
        var rtSuffix94: String;
        var onlyName94: String;
        var rtSuffix95: String;
        var onlyName95: String;
        var rtSuffix96: String;
        var onlyName96: String;
        var rtSuffix97: String;
        var langT8: GetText;
        var iiKind14: tool.InventItemKind;
        var onlyName97: String;
        var rtSuffix98: String;
        var onlyName98: String;
        var rtSuffix99: String;
        var onlyName99: String;
        var rtSuffix100: String;
        var onlyName100: String;
        var rtSuffix101: String;
        var onlyName101: String;
        var rtSuffix102: String;
        var onlyName102: String;
        var rtSuffix103: String;
        var onlyName103: String;
        var rtSuffix104: String;
        var onlyName104: String;
        var rtSuffix105: String;
        var onlyName105: String;
        var rtSuffix106: String;
        var onlyName106: String;
        var rtSuffix107: String;
        var onlyName107: String;
        var rtSuffix108: String;
        var onlyName108: String;
        var rtSuffix109: String;
        var langT9: GetText;
        var iiKind15: tool.InventItemKind;
        var onlyName109: String;
        var rtSuffix110: String;
        var onlyName110: String;
        var rtSuffix111: String;
        var onlyName111: String;
        var rtSuffix112: String;
        var onlyName112: String;
        var rtSuffix113: String;
        var onlyName113: String;
        var rtSuffix114: String;
        var onlyName114: String;
        var rtSuffix115: String;
        var onlyName115: String;
        var rtSuffix116: String;
        var onlyName116: String;
        var rtSuffix117: String;
        var onlyName117: String;
        var rtSuffix118: String;
        var onlyName118: String;
        var rtSuffix119: String;
        var onlyName119: String;
        var rtSuffix120: String;
        var onlyName120: String;
        var rtSuffix121: String;
        var langT10: GetText;
        var iiKind16: tool.InventItemKind;
        var onlyName121: String;
        var rtSuffix122: String;
        var onlyName122: String;
        var rtSuffix123: String;
        var onlyName123: String;
        var rtSuffix124: String;
        var onlyName124: String;
        var rtSuffix125: String;
        var onlyName125: String;
        var rtSuffix126: String;
        var onlyName126: String;
        var rtSuffix127: String;
        var onlyName127: String;
        var rtSuffix128: String;
        var onlyName128: String;
        var rtSuffix129: String;
        var onlyName129: String;
        var rtSuffix130: String;
        var onlyName130: String;
        var rtSuffix131: String;
        var onlyName131: String;
        var rtSuffix132: String;
        var onlyName132: String;
        var rtSuffix133: String;
        var iiKind17: tool.InventItemKind;
        var onlyName133: String;
        var rtSuffix134: String;
        var onlyName134: String;
        var rtSuffix135: String;
        var onlyName135: String;
        var rtSuffix136: String;
        var onlyName136: String;
        var rtSuffix137: String;
        var onlyName137: String;
        var rtSuffix138: String;
        var onlyName138: String;
        var rtSuffix139: String;
        var onlyName139: String;
        var rtSuffix140: String;
        var onlyName140: String;
        var rtSuffix141: String;
        var onlyName141: String;
        var rtSuffix142: String;
        var onlyName142: String;
        var rtSuffix143: String;
        var onlyName143: String;
        var rtSuffix144: String;
        var onlyName144: String;
        var rtSuffix145: String;
        var fbAspect: FlowBox = FlowBox.createBoxMain(this.aspectFlow, (ii != null ? 5 : 10), 5, 0);
        fbAspect.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        fbAspect.box.alpha = 0.2;
        fbAspect.set_enableInteractive(true);
        fbAspect.interactive.set_cursor(hxd.Cursor.Button);
        fbAspect.interactive.propagateEvents = true;
        var aspect: { var fb: FlowBox; var ii: tool.InventItem; } = { fb: fbAspect, ii: ii };
        this.aspects.push(aspect);
        fbAspect.interactive.onMove = (this_) -> {
        var indexOf: Int = this.aspects.indexOf(aspect, null);
        this.select(indexOf, false, false);
        return;
    };
        fbAspect.interactive.onClick = (this_) -> {
        var indexOf: Int = this.aspects.indexOf(aspect, null);
        this.select(indexOf, false, false);
        this.onValidate();
        return;
    };
        if (ii != null) {
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(enumParam1718):
                    enumParam = enumParam1718;
                case Active(enumParam1719):
                    enumParam = enumParam1719;
                case Talisman(enumParam1720):
                    enumParam = enumParam1720;
                case BagItem(enumParam1721):
                    enumParam = enumParam1721;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1722):
                    enumParam = enumParam1722;
                case PreciousLoot(enumParam1723):
                    enumParam = enumParam1723;
                case Meta(enumParam1724):
                    enumParam = enumParam1724;
                case Perk(enumParam1725):
                    enumParam = enumParam1725;
                case Skin(enumParam1726):
                    enumParam = enumParam1726;
                case Head(enumParam1727):
                    enumParam = enumParam1727;
                case Aspect(enumParam1728):
                    enumParam = enumParam1728;
                case BossRushStatueUnlock(enumParam1729):
                    enumParam = enumParam1729;
            }
            var icon: Icon = Icon.createItemIcon(enumParam, fbAspect);
            var tName: Text = new Text(fbAspect, true, null);
            var untranslated: String;
            var rtTier:String = null;
            var rtBatchNames = false;
            if (ii.hasAffix("Legendary")) {
                var langT = Lang.t;
                var iiKind2 = ii.kind;
                var str:String;
                switch (iiKind2) {
                    case Weapon(rtValue):
                        var onlyName = ii.getOnlyName(rtBatchNames);
                        var rtSuffix2: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix2 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix2 = rtSuffix;
                        }
                        str = (onlyName : LocaleString).add(rtSuffix2);
                    case Active(rtValue):
                        var onlyName2 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix3: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix3 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix3 = rtSuffix;
                        }
                        str = (onlyName2 : LocaleString).add(rtSuffix3);
                    case Talisman(rtValue):
                        var onlyName3 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix4: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix4 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix4 = rtSuffix;
                        }
                        str = (onlyName3 : LocaleString).add(rtSuffix4);
                    case BagItem(rtValue):
                        var onlyName4 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix5: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix5 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix5 = rtSuffix;
                        }
                        str = (onlyName4 : LocaleString).add(rtSuffix5);
                    case __D_Passive:
                        str = "";
                    case Consumable(rtValue):
                        var onlyName5 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix6: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix6 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix6 = rtSuffix;
                        }
                        str = (onlyName5 : LocaleString).add(rtSuffix6);
                    case PreciousLoot(rtValue):
                        var onlyName6 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix7: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix7 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix7 = rtSuffix;
                        }
                        str = (onlyName6 : LocaleString).add(rtSuffix7);
                    case Meta(rtValue):
                        var onlyName7 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix8: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix8 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix8 = rtSuffix;
                        }
                        str = (onlyName7 : LocaleString).add(rtSuffix8);
                    case Perk(rtValue):
                        var onlyName8 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix9: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix9 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix9 = rtSuffix;
                        }
                        str = (onlyName8 : LocaleString).add(rtSuffix9);
                    case Skin(rtValue):
                        var onlyName9 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix10: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix10 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix10 = rtSuffix;
                        }
                        str = (onlyName9 : LocaleString).add(rtSuffix10);
                    case Head(rtValue):
                        var onlyName10 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix11: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix11 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix11 = rtSuffix;
                        }
                        str = (onlyName10 : LocaleString).add(rtSuffix11);
                    case Aspect(rtValue):
                        var onlyName11 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix12: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix12 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix12 = rtSuffix;
                        }
                        str = (onlyName11 : LocaleString).add(rtSuffix12);
                    case BossRushStatueUnlock(rtValue):
                        var onlyName12 = ii.getOnlyName(rtBatchNames);
                        var rtSuffix13: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            rtSuffix13 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            rtSuffix13 = rtSuffix;
                        }
                        str = (onlyName12 : LocaleString).add(rtSuffix13);
                }
                untranslated = langT.untranslated("{" + str + "@LE}");
            } else {
                if (ii.hasAffix("Colorless")) {
                    var langT2 = Lang.t;
                    var iiKind3 = ii.kind;
                    var enumParam3:String;
                    switch (iiKind3) {
                        case Weapon(rtValue):
                            var onlyName13 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix14: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix14 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix14 = rtSuffix;
                            }
                            enumParam3 = (onlyName13 : LocaleString).add(rtSuffix14);
                        case Active(rtValue):
                            var onlyName14 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix15: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix15 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix15 = rtSuffix;
                            }
                            enumParam3 = (onlyName14 : LocaleString).add(rtSuffix15);
                        case Talisman(rtValue):
                            var onlyName15 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix16: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix16 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix16 = rtSuffix;
                            }
                            enumParam3 = (onlyName15 : LocaleString).add(rtSuffix16);
                        case BagItem(rtValue):
                            var onlyName16 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix17: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix17 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix17 = rtSuffix;
                            }
                            enumParam3 = (onlyName16 : LocaleString).add(rtSuffix17);
                        case __D_Passive:
                            enumParam3 = "";
                        case Consumable(rtValue):
                            var onlyName17 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix18: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix18 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix18 = rtSuffix;
                            }
                            enumParam3 = (onlyName17 : LocaleString).add(rtSuffix18);
                        case PreciousLoot(rtValue):
                            var onlyName18 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix19: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix19 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix19 = rtSuffix;
                            }
                            enumParam3 = (onlyName18 : LocaleString).add(rtSuffix19);
                        case Meta(rtValue):
                            var onlyName19 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix20: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix20 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix20 = rtSuffix;
                            }
                            enumParam3 = (onlyName19 : LocaleString).add(rtSuffix20);
                        case Perk(rtValue):
                            var onlyName20 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix21: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix21 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix21 = rtSuffix;
                            }
                            enumParam3 = (onlyName20 : LocaleString).add(rtSuffix21);
                        case Skin(rtValue):
                            var onlyName21 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix22: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix22 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix22 = rtSuffix;
                            }
                            enumParam3 = (onlyName21 : LocaleString).add(rtSuffix22);
                        case Head(rtValue):
                            var onlyName22 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix23: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix23 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix23 = rtSuffix;
                            }
                            enumParam3 = (onlyName22 : LocaleString).add(rtSuffix23);
                        case Aspect(rtValue):
                            var onlyName23 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix24: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix24 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix24 = rtSuffix;
                            }
                            enumParam3 = (onlyName23 : LocaleString).add(rtSuffix24);
                        case BossRushStatueUnlock(rtValue):
                            var onlyName24 = ii.getOnlyName(rtBatchNames);
                            var rtSuffix25: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                rtSuffix25 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                rtSuffix25 = rtSuffix;
                            }
                            enumParam3 = (onlyName24 : LocaleString).add(rtSuffix25);
                    }
                    untranslated = langT2.untranslated("{" + enumParam3 + "@CL}");
                } else {
                    var flag:Bool;
                    if (rtTier == null) {
                        if (ii._itemData == null) {
                            var dataItem = Data.item;
                            var iiKind4 = ii.kind;
                            var str:String;
                            switch (iiKind4) {
                                case Weapon(var456):
                                    str = var456;
                                case Active(var457):
                                    str = var457;
                                case Talisman(var458):
                                    str = var458;
                                case BagItem(var459):
                                    str = var459;
                                case __D_Passive:
                                    str = null;
                                case Consumable(var461):
                                    str = var461;
                                case PreciousLoot(var462):
                                    str = var462;
                                case Meta(var463):
                                    str = var463;
                                case Perk(var464):
                                    str = var464;
                                case Skin(var465):
                                    str = var465;
                                case Head(var466):
                                    str = var466;
                                case Aspect(var467):
                                    str = var467;
                                case BossRushStatueUnlock(var468):
                                    str = var468;
                            }
                            ii._itemData = dataItem.byId.get(str);
                        }
                        flag = ii._itemData.tier1 != null;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        if (ii._itemData == null) {
                            var dataItem2 = Data.item;
                            var iiKind5 = ii.kind;
                            var str:String;
                            switch (iiKind5) {
                                case Weapon(var476):
                                    str = var476;
                                case Active(var477):
                                    str = var477;
                                case Talisman(var478):
                                    str = var478;
                                case BagItem(var479):
                                    str = var479;
                                case __D_Passive:
                                    str = null;
                                case Consumable(var481):
                                    str = var481;
                                case PreciousLoot(var482):
                                    str = var482;
                                case Meta(var483):
                                    str = var483;
                                case Perk(var484):
                                    str = var484;
                                case Skin(var485):
                                    str = var485;
                                case Head(var486):
                                    str = var486;
                                case Aspect(var487):
                                    str = var487;
                                case BossRushStatueUnlock(var488):
                                    str = var488;
                            }
                            ii._itemData = dataItem2.byId.get(str);
                        }
                        var tier = ii._itemData.tier1;
                        var rtInner = false;
                        if (ii.hasAffix("Legendary")) {
                            var langT3 = Lang.t;
                            var iiKind6 = ii.kind;
                            var str2:String;
                            switch (iiKind6) {
                                case Weapon(rtValue):
                                    var onlyName25 = ii.getOnlyName(rtInner);
                                    var rtSuffix26: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix26 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix26 = rtSuffix;
                                    }
                                    str2 = (onlyName25 : LocaleString).add(rtSuffix26);
                                case Active(rtValue):
                                    var onlyName26 = ii.getOnlyName(rtInner);
                                    var rtSuffix27: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix27 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix27 = rtSuffix;
                                    }
                                    str2 = (onlyName26 : LocaleString).add(rtSuffix27);
                                case Talisman(rtValue):
                                    var onlyName27 = ii.getOnlyName(rtInner);
                                    var rtSuffix28: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix28 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix28 = rtSuffix;
                                    }
                                    str2 = (onlyName27 : LocaleString).add(rtSuffix28);
                                case BagItem(rtValue):
                                    var onlyName28 = ii.getOnlyName(rtInner);
                                    var rtSuffix29: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix29 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix29 = rtSuffix;
                                    }
                                    str2 = (onlyName28 : LocaleString).add(rtSuffix29);
                                case __D_Passive:
                                    str2 = "";
                                case Consumable(rtValue):
                                    var onlyName29 = ii.getOnlyName(rtInner);
                                    var rtSuffix30: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix30 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix30 = rtSuffix;
                                    }
                                    str2 = (onlyName29 : LocaleString).add(rtSuffix30);
                                case PreciousLoot(rtValue):
                                    var onlyName30 = ii.getOnlyName(rtInner);
                                    var rtSuffix31: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix31 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix31 = rtSuffix;
                                    }
                                    str2 = (onlyName30 : LocaleString).add(rtSuffix31);
                                case Meta(rtValue):
                                    var onlyName31 = ii.getOnlyName(rtInner);
                                    var rtSuffix32: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix32 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix32 = rtSuffix;
                                    }
                                    str2 = (onlyName31 : LocaleString).add(rtSuffix32);
                                case Perk(rtValue):
                                    var onlyName32 = ii.getOnlyName(rtInner);
                                    var rtSuffix33: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix33 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix33 = rtSuffix;
                                    }
                                    str2 = (onlyName32 : LocaleString).add(rtSuffix33);
                                case Skin(rtValue):
                                    var onlyName33 = ii.getOnlyName(rtInner);
                                    var rtSuffix34: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix34 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix34 = rtSuffix;
                                    }
                                    str2 = (onlyName33 : LocaleString).add(rtSuffix34);
                                case Head(rtValue):
                                    var onlyName34 = ii.getOnlyName(rtInner);
                                    var rtSuffix35: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix35 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix35 = rtSuffix;
                                    }
                                    str2 = (onlyName34 : LocaleString).add(rtSuffix35);
                                case Aspect(rtValue):
                                    var onlyName35 = ii.getOnlyName(rtInner);
                                    var rtSuffix36: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix36 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix36 = rtSuffix;
                                    }
                                    str2 = (onlyName35 : LocaleString).add(rtSuffix36);
                                case BossRushStatueUnlock(rtValue):
                                    var onlyName36 = ii.getOnlyName(rtInner);
                                    var rtSuffix37: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix37 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix37 = rtSuffix;
                                    }
                                    str2 = (onlyName36 : LocaleString).add(rtSuffix37);
                            }
                            untranslated = langT3.untranslated("{" + str2 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                var langT4 = Lang.t;
                                var iiKind7 = ii.kind;
                                var str2:String;
                                switch (iiKind7) {
                                    case Weapon(rtValue):
                                        var onlyName37 = ii.getOnlyName(rtInner);
                                        var rtSuffix38: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix38 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix38 = rtSuffix;
                                        }
                                        str2 = (onlyName37 : LocaleString).add(rtSuffix38);
                                    case Active(rtValue):
                                        var onlyName38 = ii.getOnlyName(rtInner);
                                        var rtSuffix39: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix39 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix39 = rtSuffix;
                                        }
                                        str2 = (onlyName38 : LocaleString).add(rtSuffix39);
                                    case Talisman(rtValue):
                                        var onlyName39 = ii.getOnlyName(rtInner);
                                        var rtSuffix40: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix40 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix40 = rtSuffix;
                                        }
                                        str2 = (onlyName39 : LocaleString).add(rtSuffix40);
                                    case BagItem(rtValue):
                                        var onlyName40 = ii.getOnlyName(rtInner);
                                        var rtSuffix41: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix41 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix41 = rtSuffix;
                                        }
                                        str2 = (onlyName40 : LocaleString).add(rtSuffix41);
                                    case __D_Passive:
                                        str2 = "";
                                    case Consumable(rtValue):
                                        var onlyName41 = ii.getOnlyName(rtInner);
                                        var rtSuffix42: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix42 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix42 = rtSuffix;
                                        }
                                        str2 = (onlyName41 : LocaleString).add(rtSuffix42);
                                    case PreciousLoot(rtValue):
                                        var onlyName42 = ii.getOnlyName(rtInner);
                                        var rtSuffix43: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix43 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix43 = rtSuffix;
                                        }
                                        str2 = (onlyName42 : LocaleString).add(rtSuffix43);
                                    case Meta(rtValue):
                                        var onlyName43 = ii.getOnlyName(rtInner);
                                        var rtSuffix44: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix44 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix44 = rtSuffix;
                                        }
                                        str2 = (onlyName43 : LocaleString).add(rtSuffix44);
                                    case Perk(rtValue):
                                        var onlyName44 = ii.getOnlyName(rtInner);
                                        var rtSuffix45: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix45 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix45 = rtSuffix;
                                        }
                                        str2 = (onlyName44 : LocaleString).add(rtSuffix45);
                                    case Skin(rtValue):
                                        var onlyName45 = ii.getOnlyName(rtInner);
                                        var rtSuffix46: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix46 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix46 = rtSuffix;
                                        }
                                        str2 = (onlyName45 : LocaleString).add(rtSuffix46);
                                    case Head(rtValue):
                                        var onlyName46 = ii.getOnlyName(rtInner);
                                        var rtSuffix47: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix47 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix47 = rtSuffix;
                                        }
                                        str2 = (onlyName46 : LocaleString).add(rtSuffix47);
                                    case Aspect(rtValue):
                                        var onlyName47 = ii.getOnlyName(rtInner);
                                        var rtSuffix48: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix48 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix48 = rtSuffix;
                                        }
                                        str2 = (onlyName47 : LocaleString).add(rtSuffix48);
                                    case BossRushStatueUnlock(rtValue):
                                        var onlyName48 = ii.getOnlyName(rtInner);
                                        var rtSuffix49: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix49 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix49 = rtSuffix;
                                        }
                                        str2 = (onlyName48 : LocaleString).add(rtSuffix49);
                                }
                                untranslated = langT4.untranslated("{" + str2 + "@CL}");
                            } else {
                                var flag2:Bool;
                                if (tier == null) {
                                    if (ii._itemData == null) {
                                        var dataItem3 = Data.item;
                                        var iiKind8 = ii.kind;
                                        var enumParam3:String;
                                        switch (iiKind8) {
                                            case Weapon(var733):
                                                enumParam3 = var733;
                                            case Active(var734):
                                                enumParam3 = var734;
                                            case Talisman(var735):
                                                enumParam3 = var735;
                                            case BagItem(var736):
                                                enumParam3 = var736;
                                            case __D_Passive:
                                                enumParam3 = null;
                                            case Consumable(var738):
                                                enumParam3 = var738;
                                            case PreciousLoot(var739):
                                                enumParam3 = var739;
                                            case Meta(var740):
                                                enumParam3 = var740;
                                            case Perk(var741):
                                                enumParam3 = var741;
                                            case Skin(var742):
                                                enumParam3 = var742;
                                            case Head(var743):
                                                enumParam3 = var743;
                                            case Aspect(var744):
                                                enumParam3 = var744;
                                            case BossRushStatueUnlock(var745):
                                                enumParam3 = var745;
                                        }
                                        ii._itemData = dataItem3.byId.get(enumParam3);
                                    }
                                    flag2 = ii._itemData.tier1 != null;
                                } else {
                                    flag2 = false;
                                }
                                if (flag2) {
                                    if (ii._itemData == null) {
                                        var dataItem4 = Data.item;
                                        var iiKind9 = ii.kind;
                                        var enumParam3:String;
                                        switch (iiKind9) {
                                            case Weapon(enumParam1730):
                                                enumParam3 = enumParam1730;
                                            case Active(enumParam1731):
                                                enumParam3 = enumParam1731;
                                            case Talisman(enumParam1732):
                                                enumParam3 = enumParam1732;
                                            case BagItem(enumParam1733):
                                                enumParam3 = enumParam1733;
                                            case __D_Passive:
                                                enumParam3 = null;
                                            case Consumable(enumParam1734):
                                                enumParam3 = enumParam1734;
                                            case PreciousLoot(enumParam1735):
                                                enumParam3 = enumParam1735;
                                            case Meta(enumParam1736):
                                                enumParam3 = enumParam1736;
                                            case Perk(enumParam1737):
                                                enumParam3 = enumParam1737;
                                            case Skin(enumParam1738):
                                                enumParam3 = enumParam1738;
                                            case Head(enumParam1739):
                                                enumParam3 = enumParam1739;
                                            case Aspect(enumParam1740):
                                                enumParam3 = enumParam1740;
                                            case BossRushStatueUnlock(enumParam1741):
                                                enumParam3 = enumParam1741;
                                        }
                                        ii._itemData = dataItem4.byId.get(enumParam3);
                                    }
                                    untranslated = ii.getHtmlName(ii._itemData.tier1);
                                } else {
                                    if (tier == "Brutality") {
                                        var langT5 = Lang.t;
                                        var iiKind10 = ii.kind;
                                        var str2:String;
                                        switch (iiKind10) {
                                            case Weapon(rtValue):
                                                var onlyName49 = ii.getOnlyName(rtInner);
                                                var rtSuffix50: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix50 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix50 = rtSuffix;
                                                }
                                                str2 = (onlyName49 : LocaleString).add(rtSuffix50);
                                            case Active(rtValue):
                                                var onlyName50 = ii.getOnlyName(rtInner);
                                                var rtSuffix51: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix51 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix51 = rtSuffix;
                                                }
                                                str2 = (onlyName50 : LocaleString).add(rtSuffix51);
                                            case Talisman(rtValue):
                                                var onlyName51 = ii.getOnlyName(rtInner);
                                                var rtSuffix52: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix52 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix52 = rtSuffix;
                                                }
                                                str2 = (onlyName51 : LocaleString).add(rtSuffix52);
                                            case BagItem(rtValue):
                                                var onlyName52 = ii.getOnlyName(rtInner);
                                                var rtSuffix53: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix53 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix53 = rtSuffix;
                                                }
                                                str2 = (onlyName52 : LocaleString).add(rtSuffix53);
                                            case __D_Passive:
                                                str2 = "";
                                            case Consumable(rtValue):
                                                var onlyName53 = ii.getOnlyName(rtInner);
                                                var rtSuffix54: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix54 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix54 = rtSuffix;
                                                }
                                                str2 = (onlyName53 : LocaleString).add(rtSuffix54);
                                            case PreciousLoot(rtValue):
                                                var onlyName54 = ii.getOnlyName(rtInner);
                                                var rtSuffix55: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix55 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix55 = rtSuffix;
                                                }
                                                str2 = (onlyName54 : LocaleString).add(rtSuffix55);
                                            case Meta(rtValue):
                                                var onlyName55 = ii.getOnlyName(rtInner);
                                                var rtSuffix56: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix56 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix56 = rtSuffix;
                                                }
                                                str2 = (onlyName55 : LocaleString).add(rtSuffix56);
                                            case Perk(rtValue):
                                                var onlyName56 = ii.getOnlyName(rtInner);
                                                var rtSuffix57: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix57 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix57 = rtSuffix;
                                                }
                                                str2 = (onlyName56 : LocaleString).add(rtSuffix57);
                                            case Skin(rtValue):
                                                var onlyName57 = ii.getOnlyName(rtInner);
                                                var rtSuffix58: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix58 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix58 = rtSuffix;
                                                }
                                                str2 = (onlyName57 : LocaleString).add(rtSuffix58);
                                            case Head(rtValue):
                                                var onlyName58 = ii.getOnlyName(rtInner);
                                                var rtSuffix59: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix59 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix59 = rtSuffix;
                                                }
                                                str2 = (onlyName58 : LocaleString).add(rtSuffix59);
                                            case Aspect(rtValue):
                                                var onlyName59 = ii.getOnlyName(rtInner);
                                                var rtSuffix60: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix60 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix60 = rtSuffix;
                                                }
                                                str2 = (onlyName59 : LocaleString).add(rtSuffix60);
                                            case BossRushStatueUnlock(rtValue):
                                                var onlyName60 = ii.getOnlyName(rtInner);
                                                var rtSuffix61: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    rtSuffix61 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    rtSuffix61 = rtSuffix;
                                                }
                                                str2 = (onlyName60 : LocaleString).add(rtSuffix61);
                                        }
                                        untranslated = langT5.untranslated("{" + str2 + "@BR}");
                                    } else {
                                        if (tier == "Tactic") {
                                            var langT6 = Lang.t;
                                            var iiKind11 = ii.kind;
                                            var str2:String;
                                            switch (iiKind11) {
                                                case Weapon(rtValue):
                                                    var onlyName61 = ii.getOnlyName(rtInner);
                                                    var rtSuffix62: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix62 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix62 = rtSuffix;
                                                    }
                                                    str2 = (onlyName61 : LocaleString).add(rtSuffix62);
                                                case Active(rtValue):
                                                    var onlyName62 = ii.getOnlyName(rtInner);
                                                    var rtSuffix63: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix63 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix63 = rtSuffix;
                                                    }
                                                    str2 = (onlyName62 : LocaleString).add(rtSuffix63);
                                                case Talisman(rtValue):
                                                    var onlyName63 = ii.getOnlyName(rtInner);
                                                    var rtSuffix64: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix64 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix64 = rtSuffix;
                                                    }
                                                    str2 = (onlyName63 : LocaleString).add(rtSuffix64);
                                                case BagItem(rtValue):
                                                    var onlyName64 = ii.getOnlyName(rtInner);
                                                    var rtSuffix65: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix65 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix65 = rtSuffix;
                                                    }
                                                    str2 = (onlyName64 : LocaleString).add(rtSuffix65);
                                                case __D_Passive:
                                                    str2 = "";
                                                case Consumable(rtValue):
                                                    var onlyName65 = ii.getOnlyName(rtInner);
                                                    var rtSuffix66: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix66 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix66 = rtSuffix;
                                                    }
                                                    str2 = (onlyName65 : LocaleString).add(rtSuffix66);
                                                case PreciousLoot(rtValue):
                                                    var onlyName66 = ii.getOnlyName(rtInner);
                                                    var rtSuffix67: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix67 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix67 = rtSuffix;
                                                    }
                                                    str2 = (onlyName66 : LocaleString).add(rtSuffix67);
                                                case Meta(rtValue):
                                                    var onlyName67 = ii.getOnlyName(rtInner);
                                                    var rtSuffix68: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix68 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix68 = rtSuffix;
                                                    }
                                                    str2 = (onlyName67 : LocaleString).add(rtSuffix68);
                                                case Perk(rtValue):
                                                    var onlyName68 = ii.getOnlyName(rtInner);
                                                    var rtSuffix69: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix69 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix69 = rtSuffix;
                                                    }
                                                    str2 = (onlyName68 : LocaleString).add(rtSuffix69);
                                                case Skin(rtValue):
                                                    var onlyName69 = ii.getOnlyName(rtInner);
                                                    var rtSuffix70: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix70 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix70 = rtSuffix;
                                                    }
                                                    str2 = (onlyName69 : LocaleString).add(rtSuffix70);
                                                case Head(rtValue):
                                                    var onlyName70 = ii.getOnlyName(rtInner);
                                                    var rtSuffix71: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix71 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix71 = rtSuffix;
                                                    }
                                                    str2 = (onlyName70 : LocaleString).add(rtSuffix71);
                                                case Aspect(rtValue):
                                                    var onlyName71 = ii.getOnlyName(rtInner);
                                                    var rtSuffix72: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix72 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix72 = rtSuffix;
                                                    }
                                                    str2 = (onlyName71 : LocaleString).add(rtSuffix72);
                                                case BossRushStatueUnlock(rtValue):
                                                    var onlyName72 = ii.getOnlyName(rtInner);
                                                    var rtSuffix73: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        rtSuffix73 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        rtSuffix73 = rtSuffix;
                                                    }
                                                    str2 = (onlyName72 : LocaleString).add(rtSuffix73);
                                            }
                                            untranslated = langT6.untranslated("{" + str2 + "@TA}");
                                        } else {
                                            if (tier == "Survival") {
                                                var langT7 = Lang.t;
                                                var iiKind12 = ii.kind;
                                                var str2:String;
                                                switch (iiKind12) {
                                                    case Weapon(rtValue):
                                                        var onlyName73 = ii.getOnlyName(rtInner);
                                                        var rtSuffix74: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix74 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix74 = rtSuffix;
                                                        }
                                                        str2 = (onlyName73 : LocaleString).add(rtSuffix74);
                                                    case Active(rtValue):
                                                        var onlyName74 = ii.getOnlyName(rtInner);
                                                        var rtSuffix75: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix75 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix75 = rtSuffix;
                                                        }
                                                        str2 = (onlyName74 : LocaleString).add(rtSuffix75);
                                                    case Talisman(rtValue):
                                                        var onlyName75 = ii.getOnlyName(rtInner);
                                                        var rtSuffix76: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix76 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix76 = rtSuffix;
                                                        }
                                                        str2 = (onlyName75 : LocaleString).add(rtSuffix76);
                                                    case BagItem(rtValue):
                                                        var onlyName76 = ii.getOnlyName(rtInner);
                                                        var rtSuffix77: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix77 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix77 = rtSuffix;
                                                        }
                                                        str2 = (onlyName76 : LocaleString).add(rtSuffix77);
                                                    case __D_Passive:
                                                        str2 = "";
                                                    case Consumable(rtValue):
                                                        var onlyName77 = ii.getOnlyName(rtInner);
                                                        var rtSuffix78: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix78 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix78 = rtSuffix;
                                                        }
                                                        str2 = (onlyName77 : LocaleString).add(rtSuffix78);
                                                    case PreciousLoot(rtValue):
                                                        var onlyName78 = ii.getOnlyName(rtInner);
                                                        var rtSuffix79: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix79 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix79 = rtSuffix;
                                                        }
                                                        str2 = (onlyName78 : LocaleString).add(rtSuffix79);
                                                    case Meta(rtValue):
                                                        var onlyName79 = ii.getOnlyName(rtInner);
                                                        var rtSuffix80: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix80 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix80 = rtSuffix;
                                                        }
                                                        str2 = (onlyName79 : LocaleString).add(rtSuffix80);
                                                    case Perk(rtValue):
                                                        var onlyName80 = ii.getOnlyName(rtInner);
                                                        var rtSuffix81: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix81 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix81 = rtSuffix;
                                                        }
                                                        str2 = (onlyName80 : LocaleString).add(rtSuffix81);
                                                    case Skin(rtValue):
                                                        var onlyName81 = ii.getOnlyName(rtInner);
                                                        var rtSuffix82: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix82 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix82 = rtSuffix;
                                                        }
                                                        str2 = (onlyName81 : LocaleString).add(rtSuffix82);
                                                    case Head(rtValue):
                                                        var onlyName82 = ii.getOnlyName(rtInner);
                                                        var rtSuffix83: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix83 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix83 = rtSuffix;
                                                        }
                                                        str2 = (onlyName82 : LocaleString).add(rtSuffix83);
                                                    case Aspect(rtValue):
                                                        var onlyName83 = ii.getOnlyName(rtInner);
                                                        var rtSuffix84: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix84 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix84 = rtSuffix;
                                                        }
                                                        str2 = (onlyName83 : LocaleString).add(rtSuffix84);
                                                    case BossRushStatueUnlock(rtValue):
                                                        var onlyName84 = ii.getOnlyName(rtInner);
                                                        var rtSuffix85: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix85 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix85 = rtSuffix;
                                                        }
                                                        str2 = (onlyName84 : LocaleString).add(rtSuffix85);
                                                }
                                                untranslated = langT7.untranslated("{" + str2 + "@SU}");
                                            } else {
                                                var iiKind13 = ii.kind;
                                                switch (iiKind13) {
                                                    case Weapon(rtValue):
                                                        var onlyName85 = ii.getOnlyName(rtInner);
                                                        var rtSuffix86: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix86 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix86 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName85 : LocaleString).add(rtSuffix86);
                                                    case Active(rtValue):
                                                        var onlyName86 = ii.getOnlyName(rtInner);
                                                        var rtSuffix87: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix87 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix87 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName86 : LocaleString).add(rtSuffix87);
                                                    case Talisman(rtValue):
                                                        var onlyName87 = ii.getOnlyName(rtInner);
                                                        var rtSuffix88: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix88 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix88 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName87 : LocaleString).add(rtSuffix88);
                                                    case BagItem(rtValue):
                                                        var onlyName88 = ii.getOnlyName(rtInner);
                                                        var rtSuffix89: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix89 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix89 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName88 : LocaleString).add(rtSuffix89);
                                                    case __D_Passive:
                                                        untranslated = "";
                                                    case Consumable(rtValue):
                                                        var onlyName89 = ii.getOnlyName(rtInner);
                                                        var rtSuffix90: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix90 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix90 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName89 : LocaleString).add(rtSuffix90);
                                                    case PreciousLoot(rtValue):
                                                        var onlyName90 = ii.getOnlyName(rtInner);
                                                        var rtSuffix91: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix91 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix91 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName90 : LocaleString).add(rtSuffix91);
                                                    case Meta(rtValue):
                                                        var onlyName91 = ii.getOnlyName(rtInner);
                                                        var rtSuffix92: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix92 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix92 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName91 : LocaleString).add(rtSuffix92);
                                                    case Perk(rtValue):
                                                        var onlyName92 = ii.getOnlyName(rtInner);
                                                        var rtSuffix93: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix93 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix93 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName92 : LocaleString).add(rtSuffix93);
                                                    case Skin(rtValue):
                                                        var onlyName93 = ii.getOnlyName(rtInner);
                                                        var rtSuffix94: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix94 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix94 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName93 : LocaleString).add(rtSuffix94);
                                                    case Head(rtValue):
                                                        var onlyName94 = ii.getOnlyName(rtInner);
                                                        var rtSuffix95: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix95 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix95 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName94 : LocaleString).add(rtSuffix95);
                                                    case Aspect(rtValue):
                                                        var onlyName95 = ii.getOnlyName(rtInner);
                                                        var rtSuffix96: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix96 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix96 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName95 : LocaleString).add(rtSuffix96);
                                                    case BossRushStatueUnlock(rtValue):
                                                        var onlyName96 = ii.getOnlyName(rtInner);
                                                        var rtSuffix97: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            rtSuffix97 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            rtSuffix97 = rtSuffix;
                                                        }
                                                        untranslated = (onlyName96 : LocaleString).add(rtSuffix97);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (rtTier == "Brutality") {
                            var langT8 = Lang.t;
                            var iiKind14 = ii.kind;
                            var enumParam3:String;
                            switch (iiKind14) {
                                case Weapon(rtValue):
                                    var onlyName97 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix98: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix98 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix98 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName97 : LocaleString).add(rtSuffix98);
                                case Active(rtValue):
                                    var onlyName98 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix99: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix99 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix99 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName98 : LocaleString).add(rtSuffix99);
                                case Talisman(rtValue):
                                    var onlyName99 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix100: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix100 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix100 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName99 : LocaleString).add(rtSuffix100);
                                case BagItem(rtValue):
                                    var onlyName100 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix101: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix101 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix101 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName100 : LocaleString).add(rtSuffix101);
                                case __D_Passive:
                                    enumParam3 = "";
                                case Consumable(rtValue):
                                    var onlyName101 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix102: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix102 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix102 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName101 : LocaleString).add(rtSuffix102);
                                case PreciousLoot(rtValue):
                                    var onlyName102 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix103: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix103 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix103 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName102 : LocaleString).add(rtSuffix103);
                                case Meta(rtValue):
                                    var onlyName103 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix104: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix104 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix104 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName103 : LocaleString).add(rtSuffix104);
                                case Perk(rtValue):
                                    var onlyName104 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix105: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix105 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix105 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName104 : LocaleString).add(rtSuffix105);
                                case Skin(rtValue):
                                    var onlyName105 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix106: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix106 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix106 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName105 : LocaleString).add(rtSuffix106);
                                case Head(rtValue):
                                    var onlyName106 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix107: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix107 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix107 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName106 : LocaleString).add(rtSuffix107);
                                case Aspect(rtValue):
                                    var onlyName107 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix108: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix108 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix108 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName107 : LocaleString).add(rtSuffix108);
                                case BossRushStatueUnlock(rtValue):
                                    var onlyName108 = ii.getOnlyName(rtBatchNames);
                                    var rtSuffix109: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        rtSuffix109 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        rtSuffix109 = rtSuffix;
                                    }
                                    enumParam3 = (onlyName108 : LocaleString).add(rtSuffix109);
                            }
                            untranslated = langT8.untranslated("{" + enumParam3 + "@BR}");
                        } else {
                            if (rtTier == "Tactic") {
                                var langT9 = Lang.t;
                                var iiKind15 = ii.kind;
                                var enumParam3:String;
                                switch (iiKind15) {
                                    case Weapon(rtValue):
                                        var onlyName109 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix110: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix110 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix110 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName109 : LocaleString).add(rtSuffix110);
                                    case Active(rtValue):
                                        var onlyName110 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix111: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix111 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix111 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName110 : LocaleString).add(rtSuffix111);
                                    case Talisman(rtValue):
                                        var onlyName111 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix112: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix112 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix112 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName111 : LocaleString).add(rtSuffix112);
                                    case BagItem(rtValue):
                                        var onlyName112 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix113: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix113 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix113 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName112 : LocaleString).add(rtSuffix113);
                                    case __D_Passive:
                                        enumParam3 = "";
                                    case Consumable(rtValue):
                                        var onlyName113 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix114: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix114 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix114 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName113 : LocaleString).add(rtSuffix114);
                                    case PreciousLoot(rtValue):
                                        var onlyName114 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix115: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix115 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix115 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName114 : LocaleString).add(rtSuffix115);
                                    case Meta(rtValue):
                                        var onlyName115 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix116: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix116 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix116 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName115 : LocaleString).add(rtSuffix116);
                                    case Perk(rtValue):
                                        var onlyName116 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix117: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix117 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix117 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName116 : LocaleString).add(rtSuffix117);
                                    case Skin(rtValue):
                                        var onlyName117 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix118: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix118 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix118 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName117 : LocaleString).add(rtSuffix118);
                                    case Head(rtValue):
                                        var onlyName118 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix119: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix119 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix119 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName118 : LocaleString).add(rtSuffix119);
                                    case Aspect(rtValue):
                                        var onlyName119 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix120: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix120 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix120 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName119 : LocaleString).add(rtSuffix120);
                                    case BossRushStatueUnlock(rtValue):
                                        var onlyName120 = ii.getOnlyName(rtBatchNames);
                                        var rtSuffix121: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            rtSuffix121 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            rtSuffix121 = rtSuffix;
                                        }
                                        enumParam3 = (onlyName120 : LocaleString).add(rtSuffix121);
                                }
                                untranslated = langT9.untranslated("{" + enumParam3 + "@TA}");
                            } else {
                                if (rtTier == "Survival") {
                                    var langT10 = Lang.t;
                                    var iiKind16 = ii.kind;
                                    var enumParam3:String;
                                    switch (iiKind16) {
                                        case Weapon(rtValue):
                                            var onlyName121 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix122: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix122 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix122 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName121 : LocaleString).add(rtSuffix122);
                                        case Active(rtValue):
                                            var onlyName122 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix123: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix123 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix123 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName122 : LocaleString).add(rtSuffix123);
                                        case Talisman(rtValue):
                                            var onlyName123 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix124: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix124 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix124 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName123 : LocaleString).add(rtSuffix124);
                                        case BagItem(rtValue):
                                            var onlyName124 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix125: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix125 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix125 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName124 : LocaleString).add(rtSuffix125);
                                        case __D_Passive:
                                            enumParam3 = "";
                                        case Consumable(rtValue):
                                            var onlyName125 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix126: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix126 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix126 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName125 : LocaleString).add(rtSuffix126);
                                        case PreciousLoot(rtValue):
                                            var onlyName126 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix127: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix127 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix127 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName126 : LocaleString).add(rtSuffix127);
                                        case Meta(rtValue):
                                            var onlyName127 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix128: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix128 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix128 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName127 : LocaleString).add(rtSuffix128);
                                        case Perk(rtValue):
                                            var onlyName128 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix129: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix129 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix129 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName128 : LocaleString).add(rtSuffix129);
                                        case Skin(rtValue):
                                            var onlyName129 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix130: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix130 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix130 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName129 : LocaleString).add(rtSuffix130);
                                        case Head(rtValue):
                                            var onlyName130 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix131: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix131 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix131 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName130 : LocaleString).add(rtSuffix131);
                                        case Aspect(rtValue):
                                            var onlyName131 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix132: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix132 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix132 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName131 : LocaleString).add(rtSuffix132);
                                        case BossRushStatueUnlock(rtValue):
                                            var onlyName132 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix133: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix133 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix133 = rtSuffix;
                                            }
                                            enumParam3 = (onlyName132 : LocaleString).add(rtSuffix133);
                                    }
                                    untranslated = langT10.untranslated("{" + enumParam3 + "@SU}");
                                } else {
                                    var iiKind17 = ii.kind;
                                    switch (iiKind17) {
                                        case Weapon(rtValue):
                                            var onlyName133 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix134: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix134 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix134 = rtSuffix;
                                            }
                                            untranslated = (onlyName133 : LocaleString).add(rtSuffix134);
                                        case Active(rtValue):
                                            var onlyName134 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix135: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix135 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix135 = rtSuffix;
                                            }
                                            untranslated = (onlyName134 : LocaleString).add(rtSuffix135);
                                        case Talisman(rtValue):
                                            var onlyName135 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix136: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix136 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix136 = rtSuffix;
                                            }
                                            untranslated = (onlyName135 : LocaleString).add(rtSuffix136);
                                        case BagItem(rtValue):
                                            var onlyName136 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix137: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix137 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix137 = rtSuffix;
                                            }
                                            untranslated = (onlyName136 : LocaleString).add(rtSuffix137);
                                        case __D_Passive:
                                            untranslated = "";
                                        case Consumable(rtValue):
                                            var onlyName137 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix138: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix138 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix138 = rtSuffix;
                                            }
                                            untranslated = (onlyName137 : LocaleString).add(rtSuffix138);
                                        case PreciousLoot(rtValue):
                                            var onlyName138 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix139: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix139 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix139 = rtSuffix;
                                            }
                                            untranslated = (onlyName138 : LocaleString).add(rtSuffix139);
                                        case Meta(rtValue):
                                            var onlyName139 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix140: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix140 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix140 = rtSuffix;
                                            }
                                            untranslated = (onlyName139 : LocaleString).add(rtSuffix140);
                                        case Perk(rtValue):
                                            var onlyName140 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix141: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix141 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix141 = rtSuffix;
                                            }
                                            untranslated = (onlyName140 : LocaleString).add(rtSuffix141);
                                        case Skin(rtValue):
                                            var onlyName141 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix142: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix142 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix142 = rtSuffix;
                                            }
                                            untranslated = (onlyName141 : LocaleString).add(rtSuffix142);
                                        case Head(rtValue):
                                            var onlyName142 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix143: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix143 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix143 = rtSuffix;
                                            }
                                            untranslated = (onlyName142 : LocaleString).add(rtSuffix143);
                                        case Aspect(rtValue):
                                            var onlyName143 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix144: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix144 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix144 = rtSuffix;
                                            }
                                            untranslated = (onlyName143 : LocaleString).add(rtSuffix144);
                                        case BossRushStatueUnlock(rtValue):
                                            var onlyName144 = ii.getOnlyName(rtBatchNames);
                                            var rtSuffix145: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                rtSuffix145 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                rtSuffix145 = rtSuffix;
                                            }
                                            untranslated = (onlyName144 : LocaleString).add(rtSuffix145);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            tName.set_text(untranslated);
            var tDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, true, fbAspect);
            var zzSmooth: Null<Bool> = null;
            var zzParent: h2d.Object = null;
            var subIcon: HSprite = new HSprite(Assets.ui, "unlocked", 0, null);
            if (zzParent != null) {
                zzParent.addChild(subIcon);
            }
            var subIconPivot: SpritePivot = subIcon.pivot;
            subIconPivot.centerFactorX = 0.0;
            subIconPivot.centerFactorY = 0.0;
            subIconPivot.usingFactor = true;
            subIconPivot.isUndefined = false;
            if (zzSmooth != null) {
                subIcon.smooth = zzSmooth;
            }
            fbAspect.addChild(subIcon);
            fbAspect.getProperties(subIcon).set_isAbsolute(true);
            fbAspect.onBeforeReflow = () -> {
        var enumParam2: String;
        var pivot2: SpritePivot;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var str2: LibGroup;
        var sprite: HSprite;
        var frameData3: FrameData;
        var lastPage: Int;
        var frameData: FrameData;
        var pixelScale: Float = this.get_pixelScale();
        subIcon.scaleX = pixelScale;
        subIcon.scaleY = pixelScale;
        var pixelScale2: Float = this.get_pixelScale();
        icon.scaleX = pixelScale2;
        icon.scaleY = pixelScale2;
        tName.onResize();
        var n: Int = Std.int(this.get_pixelScale() * 3.0);
        fbAspect.set_horizontalSpacing(n);
        var n2: Int = Std.int(this.aspectMask.width - this.aspectFlow.x);
        var maxWidth: Null<Int> = fbAspect.set_maxWidth(n2);
        fbAspect.set_minWidth(maxWidth);
        var minWidth: Int = Std.int(0.3 * cast(fbAspect.minWidth, Int));
        fbAspect.getProperties(tName).minWidth = minWidth;
        var maxWidthWanted: Int = Std.int(0.62 * cast(fbAspect.minWidth, Int));
        tDesc.maxWidthWanted = maxWidthWanted;
        tDesc.onResize();
        tDesc.onResize();
        var kind: tool.InventItemKind = ii.kind;
        switch (kind) {
            case Weapon(enumParam223):
                enumParam2 = enumParam223;
            case Active(enumParam224):
                enumParam2 = enumParam224;
            case Talisman(enumParam225):
                enumParam2 = enumParam225;
            case BagItem(enumParam226):
                enumParam2 = enumParam226;
            case __D_Passive:
                enumParam2 = null;
            case Consumable(enumParam227):
                enumParam2 = enumParam227;
            case PreciousLoot(enumParam228):
                enumParam2 = enumParam228;
            case Meta(enumParam229):
                enumParam2 = enumParam229;
            case Perk(enumParam230):
                enumParam2 = enumParam230;
            case Skin(enumParam231):
                enumParam2 = enumParam231;
            case Head(enumParam232):
                enumParam2 = enumParam232;
            case Aspect(enumParam233):
                enumParam2 = enumParam233;
            case BossRushStatueUnlock(enumParam234):
                enumParam2 = enumParam234;
        }
        if (this.isEquipped(enumParam2)) {
                        {
                                var rtSheet:SpriteLib = null;
                                var rtFrame = 0;
                                if (rtSheet != null) {
                                    if (rtSheet.pages == null || rtSheet.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (subIcon.allocated && subIcon.lib != null) {
                                        subIcon.lib.removeChild(subIcon);
                                    }
                                    subIcon.lib = rtSheet;
                                    if (subIcon.allocated) {
                                        subIcon.lib.addChild(subIcon);
                                    }
                                    if (subIcon.pivot.isUndefined) {
                                        var rtY = subIcon.lib.defaultCenterY;
                                        var pivot2: SpritePivot;
                                        pivot2 = subIcon.pivot;
                                        pivot2.centerFactorX = subIcon.lib.defaultCenterX;
                                        pivot2.centerFactorY = rtY;
                                        pivot2.usingFactor = true;
                                        pivot2.isUndefined = false;
                                    }
                                }
                                if ("unlocked" != subIcon.groupName) {
                                    subIcon.groupName = "unlocked";
                                }
                                if (!subIcon.destroyed && subIcon.lib != null && subIcon.groupName != null) {
                                    var lib3: SpriteLib = subIcon.lib;
                                    var groupName2: String = subIcon.groupName;
                                    var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                                    subIcon.group = currentGroup;
                                    var lib2: SpriteLib = subIcon.lib;
                                    var groupName3: String = subIcon.groupName;
                                    var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                                    subIcon.frameData = (currentGroup2 == null ? null : currentGroup2.frames[rtFrame]);
                                    if (subIcon.frameData == null) {
                                        throw 'Unknown frame: ${subIcon.groupName}($rtFrame)';
                                    }
                                    if (subIcon.rawTile == null) {
                                        subIcon.rawTile = subIcon.lib.pages[subIcon.frameData.page].clone();
                                    } else {
                                        subIcon.rawTile.setTexture(subIcon.lib.pages[subIcon.frameData.page].innerTex);
                                    }
                                    if (subIcon.lastPage != subIcon.frameData.page && subIcon.onPageChange != null) {
                                        subIcon.onPageChange();
                                    }
                                    subIcon.lastPage = subIcon.frameData.page;
                                    subIcon.setFrame(rtFrame);
                                } else {
                                    subIcon.setEmptyTexture();
                                }
                            }
            subIcon.set_visible(true);
            icon.alpha = tName.alpha = tDesc.alpha = 0.5;
        } else {
            icon.alpha = tName.alpha = tDesc.alpha = 1.0;
            subIcon.set_visible(false);
        }
        return;
    };
        }
    }

    public function select(id: Int, instant: Bool = false, scroll: Bool = true): Void {
        if (id == this.aspects.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.aspects.length - 1;
        }
        var prevId: Int = this.curAspectId;
        this.curAspectId = id;
        if (prevId != this.curAspectId) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        this.selection.tile = Assets.ui.getTile("boxSelect");
        var selection3: h2d.ScaleGrid = this.selection;
        var x: Float = this.aspects[this.curAspectId].fb.x - Std.int(this.get_pixelScale() * 2.0);
        var y: Float = this.aspects[this.curAspectId].fb.y - Std.int(this.get_pixelScale() * 2.0);
        selection3.x = x;
        selection3.y = y;
        var selection4: h2d.ScaleGrid = this.selection;
        var fbBox: UIBox = this.aspects[this.curAspectId].fb.box;
        var n: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2;
        var n2: Int = Std.int(this.get_pixelScale() * 4.0);
        var rtSpanpixelScale:Float = (n + n2);
        var pixelScale:Float = this.get_pixelScale();
        selection4.set_width(Std.int(rtSpanpixelScale / pixelScale));
        var selection2: h2d.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.aspects[this.curAspectId].fb.box;
        var n3: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2;
        var n4: Int = Std.int(this.get_pixelScale() * 5.0);
        var rtSpanpixelScale2:Float = (n3 + n4);
        var pixelScale2:Float = this.get_pixelScale();
        selection2.set_height(Std.int(rtSpanpixelScale2 / pixelScale2));
        var newY: Float = this.aspectFlow.y;
        var _tween: Tween;
        if (scroll) {
            var value: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox3: UIBox = this.aspects[this.curAspectId].fb.box;
            var value2: Float = value + (fbBox3.hei + Std.int(fbBox3.padV * fbBox3.get_pixelScale()) * 2);
            if (this.aspectMask.height * 0.75 < value2 && -(this.aspectFlow.get_outerHeight() - this.aspectMask.height) < newY) {
                var fbY: Float;
                fbY = this.aspects[this.curAspectId].fb.y;
                var fbBox4: UIBox;
                fbBox4 = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY + (fbBox4.hei + Std.int(fbBox4.padV * fbBox4.get_pixelScale()) * 2) - this.aspectMask.height * 0.75);
            } else {
                var value3: Float;
                value3 = newY + this.aspects[this.curAspectId].fb.y;
                if (value3 < this.aspectMask.height * 0.15 && newY < 0.0) {
                    newY = -(this.aspects[this.curAspectId].fb.y - this.aspectMask.height * 0.15);
                }
            }
            if (newY < -(this.aspectFlow.get_outerHeight() - this.aspectMask.height)) {
                newY = -(this.aspectFlow.get_outerHeight() - this.aspectMask.height);
            }
            if (newY > 0.0) {
                newY = 0.0;
            }
            if (instant) {
                var aspectFlow: h2d.Flow;
                aspectFlow = this.aspectFlow;
                aspectFlow.y = newY;
            } else {
                var tw2: Tweenie;
                tw2 = this.tw;
                var v02: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v02 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }

                _tween = tw2.create_(function(): Dynamic { return this.aspectFlow.y; }, function(_setV: Dynamic) {
        var arg0AspectFlow: h2d.Flow = this.aspectFlow;
        arg0AspectFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
            var tw3: Tweenie = this.tw;
            var v03_2: Null<Float>;
            if (instant) {
                var v03: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }
                v03_2 = v03;
            } else {
                v03_2 = cast 0;
            }

            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.gt.alpha; }, function(_setV: Dynamic): Void { this.gt.alpha = cast(_setV, Float); }, null, (newY < 0.0 ? 1.0 : 0.0), cast(v03_2, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var value4: Float = newY + this.aspectFlow.get_outerHeight();
            var value5: Float = (this.aspectMask.height < value4 ? 1.0 : 0.0);
            var v04_2: Null<Float>;
            if (instant) {
                var v04: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v04 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v04 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }
                v04_2 = v04;
            } else {
                v04_2 = cast 0;
            }

            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.gb.alpha; }, function(_setV: Dynamic): Void { this.gb.alpha = cast(_setV, Float); }, null, value5, cast(v04_2, Float) * 1000.0);
        } else {
            var value6: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox5: UIBox = this.aspects[this.curAspectId].fb.box;
            var value7: Float = value6 + (fbBox5.hei + Std.int(fbBox5.padV * fbBox5.get_pixelScale()) * 2);
            if (this.aspectMask.height < value7 && -(this.aspectFlow.get_outerHeight() - this.aspectMask.height) < newY) {
                var fbY2: Float;
                fbY2 = this.aspects[this.curAspectId].fb.y;
                var fbBox6: UIBox;
                fbBox6 = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY2 + (fbBox6.hei + Std.int(fbBox6.padV * fbBox6.get_pixelScale()) * 2) - this.aspectMask.height);
                var tw5: Tweenie;
                tw5 = this.tw;
                var v05: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v05 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v05 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }

                _tween = tw5.create_(function(): Dynamic { return this.aspectFlow.y; }, function(_setV: Dynamic) {
        var arg0AspectFlow: h2d.Flow = this.aspectFlow;
        arg0AspectFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v05, Float) * 1000.0);
            } else {
                var value8: Float;
                value8 = newY + this.aspects[this.curAspectId].fb.y;
                if (value8 < 0.0 && newY < 0.0) {
                    newY = -this.aspects[this.curAspectId].fb.y;
                    var tw6: Tweenie;
                    tw6 = this.tw;
                    var v06: Null<Float>;
                    var rtGuits_speedCursor = "ts_speedCursor";
                    v06 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v06 == null) {
                        throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                    }

                    _tween = tw6.create_(function(): Dynamic { return this.aspectFlow.y; }, function(_setV: Dynamic) {
        var arg0AspectFlow: h2d.Flow = this.aspectFlow;
        arg0AspectFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v06, Float) * 1000.0);
                }
            }
        }
        var tw7: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller: UIBox = this.boxScroller;
        var hei: Int = boxScroller.hei;
        var value9: Float = boxScroller.padV * boxScroller.get_pixelScale();

        _tween = Tweenie.inlineL357(tw7, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei + Std.int(value9) * 2) * -(newY / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), 200.0);
    }

    public function onValidate(): Void {
        if (this.selectedAspectId == this.curAspectId) {
            this.resetAspects();
        } else {
            this.onChoose();
        }
    }

    public function resetAspects(): Void {
        var enumParam: String;
        var kind3: tool.InventItemKind;
        for (i in this.hero.inventory.items.copy()) {
            if (i.isGroup(15)) {
                this.hero.inventory.remove(i);
            }
        }
        this.selectedAspectId = -1;
        this.hero.onEquipedItemsChange(true);
        this.aspectFlow.reflow();
        var me: HUD = HUD.ME;
        me.aspectStock.removeChildren();
        for (item in me.game.hero.inventory.items) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item.kind;
                switch (kind2) {
                    case Weapon(enumParam86):
                        enumParam = enumParam86;
                    case Active(enumParam87):
                        enumParam = enumParam87;
                    case Talisman(enumParam88):
                        enumParam = enumParam88;
                    case BagItem(enumParam89):
                        enumParam = enumParam89;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam90):
                        enumParam = enumParam90;
                    case PreciousLoot(enumParam91):
                        enumParam = enumParam91;
                    case Meta(enumParam92):
                        enumParam = enumParam92;
                    case Perk(enumParam93):
                        enumParam = enumParam93;
                    case Skin(enumParam94):
                        enumParam = enumParam94;
                    case Head(enumParam95):
                        enumParam = enumParam95;
                    case Aspect(enumParam96):
                        enumParam = enumParam96;
                    case BossRushStatueUnlock(enumParam97):
                        enumParam = enumParam97;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            if (item._itemData.group == 15) {
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam98):
                        enumParam = enumParam98;
                    case Active(enumParam99):
                        enumParam = enumParam99;
                    case Talisman(enumParam100):
                        enumParam = enumParam100;
                    case BagItem(enumParam101):
                        enumParam = enumParam101;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam102):
                        enumParam = enumParam102;
                    case PreciousLoot(enumParam103):
                        enumParam = enumParam103;
                    case Meta(enumParam104):
                        enumParam = enumParam104;
                    case Perk(enumParam105):
                        enumParam = enumParam105;
                    case Skin(enumParam106):
                        enumParam = enumParam106;
                    case Head(enumParam107):
                        enumParam = enumParam107;
                    case Aspect(enumParam108):
                        enumParam = enumParam108;
                    case BossRushStatueUnlock(enumParam109):
                        enumParam = enumParam109;
                }
                Icon.createItemIcon(enumParam, me.aspectStock);
            }
        }
        me.updateLifeSize(null);
        this.title.set_text(Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null));
    }

    public function onChoose(): Void {
        this.hero.inventory.removeAllAspects();
        this.hero.onEquipedItemsChange(true);
        this.hero.applyItemPickEffect(this.source, this.aspects[this.curAspectId].ii);
        this.selectedAspectId = this.curAspectId;
        var pt: h2d.col.Point = this.aspects[this.curAspectId].fb.localToGlobal(null);
        HUD.ME.onItemPick(this.aspects[this.curAspectId].ii, pt.x + Std.int(this.get_pixelScale() * 12.0), pt.y + Std.int(this.get_pixelScale() * 12.0));
        this.hero.updateLifeBar();
        this.aspectFlow.reflow();
        this.select(this.curAspectId);
        this.title.set_text(Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null));
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.25): Void {
        super.blur(sigma, gain);
        this.fControlLabel.set_visible(false);
        pr.Game.ME.hud.blur();
    }

    public override function unblur(): Void {
        super.unblur();
        this.fControlLabel.set_visible(true);
        pr.Game.ME.hud.unblur();
    }

    public function isEquipped(k: String): Bool {
        return this.hero.inventory.hasItem(k);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.showRight(null);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var customStageWidth: Int;
        if (libs.Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = libs.Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        this.aspectMask.width = Std.int(customStageWidth * (cast(v02, Float) * 0.01));
        var height: Int = Std.int(this.get_pixelScale() * 180.0);
        this.aspectMask.height = height;
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.aspectMask.height * 0.9);
        var boxScroller2: ui.UIBox = this.boxScroller;
        var boxScroller3: ui.UIBox = this.boxScroller;
        var x: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
        boxScroller2.x = x;
        boxScroller2.y = this.aspectMask.height * 0.05;
        var sliderScroller2: libs.heaps.slib.HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: libs.heaps.slib.HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: ui.UIBox = this.boxScroller;
        var x2: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x2;
        sliderScroller3.y = this.boxScroller.y;
        var aspectMaskWidth: Int = this.aspectMask.width;
        this.aspectInter.width = aspectMaskWidth;
        var aspectMaskHeight: Int = this.aspectMask.height;
        this.aspectInter.height = aspectMaskHeight;
        var aspectFlow: h2d.Flow = this.aspectFlow;
        var boxScroller5: ui.UIBox = this.boxScroller;
        var x3: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
        aspectFlow.x = x3;
        this.aspectFlow.reflow();
        this.fbMain.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        this.warning.onResize();
        var line3: libs.heaps.slib.HSprite = this.line;
        var n: Int = this.aspectMask.width - Std.int(this.get_pixelScale() * 12.0);
        var line2: libs.heaps.slib.HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: libs.heaps.slib.SpriteLib.FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot2: libs.heaps.slib.SpritePivot = line2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                iPoint.x = -Std.int(line2.pivot.coordX + realX2);
                iPoint.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                var pivot3: libs.heaps.slib.SpritePivot;
                pivot3 = line2.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * line2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot4: libs.heaps.slib.SpritePivot = line2.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                iPoint.x = -Std.int(line2.pivot.coordX);
                iPoint.y = -Std.int(line2.pivot.coordY);
            } else {
                var pivot5: libs.heaps.slib.SpritePivot;
                pivot5 = line2.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * line2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = iPoint.x;
        line2.rawTile.dy = iPoint.y;
        line3.scaleX = n / line2.rawTile.width;
        var line4: libs.heaps.slib.HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain: ui.FlowBox = this.fbMain;
        var customStageWidth2: Int;
        if (libs.Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = libs.Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var fbMainBox: ui.UIBox = this.fbMain.box;
        var x4: Float = Std.int(customStageWidth2 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.get_pixelScale()) * 2)) >> 1;
        var y: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.get_outerHeight()) * 0.5;
        fbMain.x = x4;
        fbMain.y = y;
        var gb2: libs.heaps.slib.HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.get_pixelScale());
        gb2.x = pixelScale3;
        var gb3: libs.heaps.slib.HSprite = this.gb;
        gb3.y = this.aspectMask.height;
        var gb4: libs.heaps.slib.HSprite = this.gb;
        var aspectMaskWidth2: Int = this.aspectMask.width;
        var gb5: libs.heaps.slib.HSprite = this.gb;
        var iPoint2: h2d.col.IPoint;
        if (!gb5.destroyed && gb5.lib != null && gb5.groupName != null && gb5.frameData != null) {
            var frameData3: libs.heaps.slib.SpriteLib.FrameData = gb5.frameData;
            gb5.rawTile.setPosition(frameData3.x, frameData3.y);
            gb5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var pivot6: libs.heaps.slib.SpritePivot = gb5.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                iPoint2.x = -Std.int(gb5.pivot.coordX + realX3);
                iPoint2.y = -Std.int(gb5.pivot.coordY + realY3);
            } else {
                var pivot7: libs.heaps.slib.SpritePivot;
                pivot7 = gb5.pivot;
                if (!pivot7.isUndefined && pivot7.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * gb5.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * gb5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gb5.rawTile.width;
            var rawTileHeight2: Float = gb5.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivot8: libs.heaps.slib.SpritePivot = gb5.pivot;
            if (!pivot8.isUndefined && !pivot8.usingFactor) {
                iPoint2.x = -Std.int(gb5.pivot.coordX);
                iPoint2.y = -Std.int(gb5.pivot.coordY);
            } else {
                var pivot9: libs.heaps.slib.SpritePivot;
                pivot9 = gb5.pivot;
                if (!pivot9.isUndefined && pivot9.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * gb5.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * gb5.pivot.centerFactorY);
                }
            }
        }
        gb5.rawTile.dx = iPoint2.x;
        gb5.rawTile.dy = iPoint2.y;
        gb4.scaleY = aspectMaskWidth2 / gb5.rawTile.height;
        var gb6: libs.heaps.slib.HSprite = this.gb;
        var scaleX: Float = this.get_pixelScale() * 0.15;
        gb6.scaleX = scaleX;
        var gt2: libs.heaps.slib.HSprite = this.gt;
        var scaleX2: Float = this.get_pixelScale() * 0.15;
        gt2.scaleX = scaleX2;
        var gt3: libs.heaps.slib.HSprite = this.gt;
        var aspectMaskWidth3: Int = this.aspectMask.width;
        var gt4: libs.heaps.slib.HSprite = this.gt;
        var iPoint3: h2d.col.IPoint;
        if (!gt4.destroyed && gt4.lib != null && gt4.groupName != null && gt4.frameData != null) {
            var frameData4: libs.heaps.slib.SpriteLib.FrameData = gt4.frameData;
            gt4.rawTile.setPosition(frameData4.x, frameData4.y);
            gt4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var pivot10: libs.heaps.slib.SpritePivot = gt4.pivot;
            if (!pivot10.isUndefined && !pivot10.usingFactor) {
                iPoint3.x = -Std.int(gt4.pivot.coordX + realX4);
                iPoint3.y = -Std.int(gt4.pivot.coordY + realY4);
            } else {
                var pivot11: libs.heaps.slib.SpritePivot;
                pivot11 = gt4.pivot;
                if (!pivot11.isUndefined && pivot11.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * gt4.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * gt4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = gt4.rawTile.width;
            var rawTileHeight3: Float = gt4.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var pivot12: libs.heaps.slib.SpritePivot = gt4.pivot;
            if (!pivot12.isUndefined && !pivot12.usingFactor) {
                iPoint3.x = -Std.int(gt4.pivot.coordX);
                iPoint3.y = -Std.int(gt4.pivot.coordY);
            } else {
                var pivot13: libs.heaps.slib.SpritePivot;
                pivot13 = gt4.pivot;
                if (!pivot13.isUndefined && pivot13.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * gt4.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * gt4.pivot.centerFactorY);
                }
            }
        }
        gt4.rawTile.dx = iPoint3.x;
        gt4.rawTile.dy = iPoint3.y;
        gt3.scaleY = aspectMaskWidth3 / gt4.rawTile.height;
        var gt5: libs.heaps.slib.HSprite = this.gt;
        gt5.x = this.aspectMask.width;
        var gt6: libs.heaps.slib.HSprite = this.gt;
        var pixelScale4: Int = Std.int(this.get_pixelScale());
        gt6.y = -pixelScale4;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale5: Float = this.get_pixelScale();
        selection.scaleX = pixelScale5;
        selection.scaleY = pixelScale5;
        this.select(this.curAspectId, true);
    }

    public override function update(): Void {
        if (this.controller != null) {
            var isPressedDir: Bool;
            if (this.curAspectId < this.aspects.length - 1) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var isDownDir: Bool = controller4.isDownDir(12);
                isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                isPressedDir = controller5.isPressedDir(12);
            }
            if (isPressedDir) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var fb2: FlowBox;
                    fb2 = this.aspects[this.curAspectId].fb;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId + 1);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.curAspectId > 0) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var isDownDir2: Bool = controller6.isDownDir(10);
                isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                isPressedDir2 = controller7.isPressedDir(10);
            }
            if (isPressedDir2) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var fb3: FlowBox;
                    fb3 = this.aspects[this.curAspectId].fb;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId - 1);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller8.isDownDir(12);
            var flag: Bool;
            if (!isDownDir3) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var isDownDir4: Bool = controller2.isDownDir(10);
                flag = !isDownDir4;
            } else {
                flag = false;
            }
            if (flag) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (item in cd6.cdList) {
                    if (item.k == 218103808) {
                        cd6.cdList.remove(item);
                        item.frames = 0.0;
                        item.cb = null;
                        cd6.fastCheck.remove(item.k);
                        break;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller9.isPressed(14);
            if (isPressed) {
                this.onValidate();
            } else {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var isPressed2: Bool = controller3.isPressed(16);
                if (isPressed2) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    if (Std.is(this.source, en.inter.npc.AspectMaster)) {
                        (cast this.source : en.inter.npc.AspectMaster).selectedAspectId = this.selectedAspectId;
                    }

                    this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

                    this.tw.create_(function(): Dynamic { return this.fbMain.y; }, function(alpha: Dynamic) {
        var arg0FbMain: FlowBox = this.fbMain;
        arg0FbMain.y = cast(alpha, Float);
    }, null, this.fbMain.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
                    if (pr.Game.ME != null) {
                        pr.Game.ME.resume();
                    }
                    if (this.controller != null) {
                        this.controller.dispose();
                    }
                    this.controller = null;
                    if (this.onClose != null) {
                        this.onClose();
                    }
                }
            }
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
        this.selection.alpha = 0.8 + value2;
    }
}
