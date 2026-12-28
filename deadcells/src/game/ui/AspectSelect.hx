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
    public var selection: h2d.TileGroup.ScaleGrid;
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
        this.fbMain.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "Title", null), null, this.fbMain, null);
        this.title.set_text(Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null));
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var fbMain2: FlowBox = this.fbMain;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite");
        if (fbMain2 != null) {
            fbMain2.addChild(hSprite);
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
        this.line = hSprite;
        this.line.alpha = 0.2;
        var var50: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var50[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        var50[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var50));
        this.aspectMask = new h2d.Mask(0, 0, this.fbMain);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.aspectMask.addChild(this.boxScroller);
        var var66: Null<Float> = 0.5;
        var var67: Null<Float> = 0.5;
        var aspectMask2: h2d.Mask = this.aspectMask;
        if (var67 == null) {
            var67 = 0.0;
        }
        if (var66 == null) {
            var66 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "sliderButtonOff");
        if (aspectMask2 != null) {
            aspectMask2.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var66, Float);
        pivot3.centerFactorY = cast(var67, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite3;
        this.aspectInter = new h2d.Interactive(0.0, 0.0, this.aspectMask, null);
        var var120: (Void -> Float);
        this.aspectInter.onWheel = function(e: hxd.Event) {
        var hSprite: Bool;
        var var14: HSprite;
        var var52: Float;
        var var53: UIBox;
        var var18: Float;
        var var66: Float;
        var var73: h2d.Flow;
        var var77: Float;
        var var81: Float;
        var var85: h2d.Flow;
        var var89: Float;
        var var93: Float;
        var var96: Float;
        var pivot5: h2d.Flow;
        var var102: Float;
        var var110: h2d.Flow;
        var var111: Int;
        var var114: Int;
        var var24: Tweenie;
        var var119: Float;
        var var120: UIBox;
        var var121: Int;
        var var126: Float;
        var var26: (Void -> Dynamic);
        var var127: (Void -> Float);
        var var27: ((Dynamic) -> Void);
        var var28: ((Float) -> Void);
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
        if (e.wheelDelta > 0.0) {
            var aspectFlowY: Float = this.aspectFlow.y;
            if (!(-this.aspectFlow.get_outerHeight() + this.aspectMask.height < aspectFlowY)) {
                if (e.wheelDelta < 1.0 && this.aspectFlow.y < 0.0) {
                    var14 = this.sliderScroller;
                    var52 = this.boxScroller.y;
                    var53 = this.boxScroller;
                    var18 = var53.hei + Std.int(var53.padV * var53.get_pixelScale()) * 2;
                    var66 = this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height);
                    var14.posChanged = true;
                    var14.y = var52 + var18 * -var66;
                    if (e.wheelDelta > 0.0) {
                        var73 = this.aspectFlow;
                        var77 = this.get_pixelScale() * 20.0;
                        var81 = var73.y - Std.int(var77);
                        var73.posChanged = true;
                        var73.y = var81;
                    } else {
                        if (e.wheelDelta < 1.0) {
                            var85 = this.aspectFlow;
                            var89 = this.get_pixelScale() * 20.0;
                            var93 = var85.y + Std.int(var89);
                            var85.posChanged = true;
                            var85.y = var93;
                        }
                    }
                    var96 = this.aspectFlow.y;
                    if (var96 > 0.0) {
                        pivot5 = this.aspectFlow;
                        pivot5.posChanged = true;
                        pivot5.y = 0.0;
                    }
                    var102 = this.aspectFlow.y;
                    if (var102 < -this.aspectFlow.get_outerHeight() + this.aspectMask.height) {
                        var110 = this.aspectFlow;
                        var111 = this.aspectFlow.get_outerHeight();
                        var114 = this.aspectMask.height;
                        var110.posChanged = true;
                        var110.y = -var111 + var114;
                    }
                    var24 = this.tw;
                    var119 = this.boxScroller.y;
                    var120 = this.boxScroller;
                    var121 = var120.hei;
                    var126 = var120.padV * var120.get_pixelScale();
                    var26 = () -> this.sliderScroller.y;
                    if (var26 == null) {
                        var127 = null;
                    } else {
                        var127 = (__anon_6276).bind(var26);
                    }
                    var27 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
                    var28 = var27;
                    _tween = Tweenie.inlineL357(var24, var127, var28, null, var119 + (var121 + Std.int(var126) * 2) * -(this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), 200.0);
                }
            } else {
                var14 = this.sliderScroller;
                var52 = this.boxScroller.y;
                var53 = this.boxScroller;
                var18 = var53.hei + Std.int(var53.padV * var53.get_pixelScale()) * 2;
                var66 = this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height);
                var14.posChanged = true;
                var14.y = var52 + var18 * -var66;
                if (e.wheelDelta > 0.0) {
                    var73 = this.aspectFlow;
                    var77 = this.get_pixelScale() * 20.0;
                    var81 = var73.y - Std.int(var77);
                    var73.posChanged = true;
                    var73.y = var81;
                } else {
                    if (e.wheelDelta < 1.0) {
                        var85 = this.aspectFlow;
                        var89 = this.get_pixelScale() * 20.0;
                        var93 = var85.y + Std.int(var89);
                        var85.posChanged = true;
                        var85.y = var93;
                    }
                }
                var96 = this.aspectFlow.y;
                if (var96 > 0.0) {
                    pivot5 = this.aspectFlow;
                    pivot5.posChanged = true;
                    pivot5.y = 0.0;
                }
                var102 = this.aspectFlow.y;
                if (var102 < -this.aspectFlow.get_outerHeight() + this.aspectMask.height) {
                    var110 = this.aspectFlow;
                    var111 = this.aspectFlow.get_outerHeight();
                    var114 = this.aspectMask.height;
                    var110.posChanged = true;
                    var110.y = -var111 + var114;
                }
                var24 = this.tw;
                var119 = this.boxScroller.y;
                var120 = this.boxScroller;
                var121 = var120.hei;
                var126 = var120.padV * var120.get_pixelScale();
                var26 = () -> this.sliderScroller.y;
                if (var26 == null) {
                    var127 = null;
                } else {
                    var127 = (__anon_6276).bind(var26);
                }
                var27 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
                var28 = var27;
                _tween = Tweenie.inlineL357(var24, var127, var28, null, var119 + (var121 + Std.int(var126) * 2) * -(this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), 200.0);
            }
        } else {
            if (e.wheelDelta < 1.0 && this.aspectFlow.y < 0.0) {
                var14 = this.sliderScroller;
                var52 = this.boxScroller.y;
                var53 = this.boxScroller;
                var18 = var53.hei + Std.int(var53.padV * var53.get_pixelScale()) * 2;
                var66 = this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height);
                var14.posChanged = true;
                var14.y = var52 + var18 * -var66;
                if (e.wheelDelta > 0.0) {
                    var73 = this.aspectFlow;
                    var77 = this.get_pixelScale() * 20.0;
                    var81 = var73.y - Std.int(var77);
                    var73.posChanged = true;
                    var73.y = var81;
                } else {
                    if (e.wheelDelta < 1.0) {
                        var85 = this.aspectFlow;
                        var89 = this.get_pixelScale() * 20.0;
                        var93 = var85.y + Std.int(var89);
                        var85.posChanged = true;
                        var85.y = var93;
                    }
                }
                var96 = this.aspectFlow.y;
                if (var96 > 0.0) {
                    pivot5 = this.aspectFlow;
                    pivot5.posChanged = true;
                    pivot5.y = 0.0;
                }
                var102 = this.aspectFlow.y;
                if (var102 < -this.aspectFlow.get_outerHeight() + this.aspectMask.height) {
                    var110 = this.aspectFlow;
                    var111 = this.aspectFlow.get_outerHeight();
                    var114 = this.aspectMask.height;
                    var110.posChanged = true;
                    var110.y = -var111 + var114;
                }
                var24 = this.tw;
                var119 = this.boxScroller.y;
                var120 = this.boxScroller;
                var121 = var120.hei;
                var126 = var120.padV * var120.get_pixelScale();
                var26 = () -> this.sliderScroller.y;
                if (var26 == null) {
                    var127 = null;
                } else {
                    var127 = () -> cast(var26(), Float);
                }
                var27 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
                var28 = var27;
                _tween = Tweenie.inlineL357(var24, var127, var28, null, var119 + (var121 + Std.int(var126) * 2) * -(this.aspectFlow.y / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), 200.0);
            }
        }
    };
        this.aspectFlow = new h2d.Flow(this.aspectMask);
        this.aspectFlow.set_isVertical(true);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.aspectFlow);
        this.aspectFlow.getProperties(this.selection).set_isAbsolute(true);
        var var210: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        for (var87 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)) {
            if (var87.group == 15 && pr.Game.ME.user.itemMeta.hasUnlockedItem(var87.id)) {
                var210.push(var87);
            }
        }
        var aspectItems: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = var210;
        var var91: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null))) == null ? null : (a, b) -> Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null)));
        aspectItems.sort(var91);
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
        var var228: Null<Int> = 0;
        var var230: Null<Float> = cast 0;
        var var94: Null<Float> = cast 0;
        if (var94 == null) {
            var94 = 0.0;
        }
        if (var230 == null) {
            var230 = 0.0;
        }
        if (var228 == null) {
            var228 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", var228);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var230, Float);
        pivot4.centerFactorY = cast(var94, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.gt = hSprite2;
        var gt2: HSprite = this.gt;
        gt2.posChanged = true;
        gt2.rotation = Math.PI / 2.0;
        var gtColor: h3d.Vector = this.gt.color;
        var var252: Null<Float> = 1.0;
        if (var252 == null) {
            var252 = 1.0;
        }
        var var57: Int = Std.int(cast(var252, Float) * 255.0) << 24 | 1383997;
        gtColor.x = (var57 >> 16 & 255) / 255.0;
        gtColor.y = (var57 >> 8 & 255) / 255.0;
        gtColor.z = (var57 & 255) / 255.0;
        gtColor.w = (var57 >>> 24) / 255.0;
        var var282: Null<Int> = 0;
        var var284: Null<Float> = cast 0;
        var var286: Null<Float> = cast 0;
        if (var286 == null) {
            var286 = 0.0;
        }
        if (var284 == null) {
            var284 = 0.0;
        }
        if (var282 == null) {
            var282 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "gradientTop", var282);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var284, Float);
        pivot5.centerFactorY = cast(var286, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.gb = hSprite4;
        var gb2: HSprite = this.gb;
        gb2.posChanged = true;
        gb2.rotation = -Math.PI / 2.0;
        var gbColor: h3d.Vector = this.gb.color;
        var var310: Null<Float> = 1.0;
        if (var310 == null) {
            var310 = 1.0;
        }
        var var319: Int = Std.int(cast(var310, Float) * 255.0) << 24 | 1383997;
        gbColor.x = (var319 >> 16 & 255) / 255.0;
        gbColor.y = (var319 >> 8 & 255) / 255.0;
        gbColor.z = (var319 & 255) / 255.0;
        gbColor.w = (var319 >>> 24) / 255.0;
        this.warning = Assets.makeText(GetText.inlineL113(Lang.t, "U34_ASPECT_WARNING || Aspect warning", null), 16711680, true, this.fbMain);
        this.curAspectId = 0;
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        var var361: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fbMain3.posChanged = true;
        fbMain3.y -= var361;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var119: (Void -> Dynamic) = () -> this.fbMain.y;
        if (var119 == null) {
            var120 = null;
        } else {
            var120 = () -> cast(var119(), Float);
        }
        var var121: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0FbMain: FlowBox = this.fbMain;
        arg0FbMain.posChanged = true;
        arg0FbMain.y = cast(_setV, Float);
    };
        var var122: ((Float) -> Void);
        var122 = var121;
        var fbMainY: Float = this.fbMain.y;
        var var375: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var _tween: Tween = tw2.create_(var120, var122, null, fbMainY + var375, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function addaspect(ii: tool.InventItem): Void {
        var var22: String;
        var langT: GetText;
        var iiKind2: tool.InventItemKind;
        var onlyName: String;
        var var231: String;
        var var37: String;
        var onlyName2: String;
        var var239: String;
        var onlyName3: String;
        var var248: String;
        var onlyName4: String;
        var var257: String;
        var onlyName5: String;
        var var267: String;
        var onlyName6: String;
        var var276: String;
        var onlyName7: String;
        var var285: String;
        var onlyName8: String;
        var var294: String;
        var onlyName9: String;
        var var303: String;
        var onlyName10: String;
        var var312: String;
        var onlyName11: String;
        var var321: String;
        var onlyName12: String;
        var var330: String;
        var langT2: GetText;
        var iiKind3: tool.InventItemKind;
        var onlyName13: String;
        var var348: String;
        var var38: String;
        var onlyName14: String;
        var var356: String;
        var onlyName15: String;
        var var365: String;
        var onlyName16: String;
        var var374: String;
        var onlyName17: String;
        var var384: String;
        var onlyName18: String;
        var var393: String;
        var onlyName19: String;
        var var402: String;
        var onlyName20: String;
        var var411: String;
        var onlyName21: String;
        var var420: String;
        var onlyName22: String;
        var var429: String;
        var onlyName23: String;
        var var438: String;
        var onlyName24: String;
        var var447: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var var71: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind5: tool.InventItemKind;
        var tier12: String;
        var langT3: GetText;
        var iiKind6: tool.InventItemKind;
        var onlyName25: String;
        var var504: String;
        var var39: String;
        var onlyName26: String;
        var var512: String;
        var onlyName27: String;
        var var521: String;
        var onlyName28: String;
        var var530: String;
        var onlyName29: String;
        var var540: String;
        var onlyName30: String;
        var var549: String;
        var onlyName31: String;
        var var558: String;
        var onlyName32: String;
        var var567: String;
        var onlyName33: String;
        var var576: String;
        var onlyName34: String;
        var var585: String;
        var onlyName35: String;
        var var594: String;
        var onlyName36: String;
        var var603: String;
        var langT4: GetText;
        var iiKind7: tool.InventItemKind;
        var onlyName37: String;
        var var621: String;
        var onlyName38: String;
        var var630: String;
        var onlyName39: String;
        var var639: String;
        var onlyName40: String;
        var var648: String;
        var onlyName41: String;
        var var658: String;
        var onlyName42: String;
        var var667: String;
        var onlyName43: String;
        var var676: String;
        var onlyName44: String;
        var var685: String;
        var onlyName45: String;
        var var694: String;
        var onlyName46: String;
        var var703: String;
        var onlyName47: String;
        var var712: String;
        var onlyName48: String;
        var var721: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind8: tool.InventItemKind;
        var var98: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind9: tool.InventItemKind;
        var langT5: GetText;
        var iiKind10: tool.InventItemKind;
        var onlyName49: String;
        var var785: String;
        var onlyName50: String;
        var var794: String;
        var onlyName51: String;
        var var803: String;
        var onlyName52: String;
        var var812: String;
        var onlyName53: String;
        var var822: String;
        var onlyName54: String;
        var var831: String;
        var onlyName55: String;
        var var840: String;
        var onlyName56: String;
        var var849: String;
        var onlyName57: String;
        var var858: String;
        var onlyName58: String;
        var var867: String;
        var onlyName59: String;
        var var876: String;
        var onlyName60: String;
        var var885: String;
        var langT6: GetText;
        var iiKind11: tool.InventItemKind;
        var onlyName61: String;
        var var903: String;
        var onlyName62: String;
        var var912: String;
        var onlyName63: String;
        var var921: String;
        var onlyName64: String;
        var var930: String;
        var onlyName65: String;
        var var940: String;
        var onlyName66: String;
        var var949: String;
        var onlyName67: String;
        var var958: String;
        var onlyName68: String;
        var var967: String;
        var onlyName69: String;
        var var976: String;
        var onlyName70: String;
        var var985: String;
        var onlyName71: String;
        var var994: String;
        var onlyName72: String;
        var var1003: String;
        var langT7: GetText;
        var iiKind12: tool.InventItemKind;
        var onlyName73: String;
        var var1021: String;
        var onlyName74: String;
        var var1030: String;
        var onlyName75: String;
        var var1039: String;
        var onlyName76: String;
        var var1048: String;
        var onlyName77: String;
        var var1058: String;
        var onlyName78: String;
        var var1067: String;
        var onlyName79: String;
        var var1076: String;
        var onlyName80: String;
        var var1085: String;
        var onlyName81: String;
        var var1094: String;
        var onlyName82: String;
        var var1103: String;
        var onlyName83: String;
        var var1112: String;
        var onlyName84: String;
        var var1121: String;
        var iiKind13: tool.InventItemKind;
        var onlyName85: String;
        var var1136: String;
        var onlyName86: String;
        var var1145: String;
        var onlyName87: String;
        var var1154: String;
        var onlyName88: String;
        var var1163: String;
        var onlyName89: String;
        var var1173: String;
        var onlyName90: String;
        var var1182: String;
        var onlyName91: String;
        var var1191: String;
        var onlyName92: String;
        var var1200: String;
        var onlyName93: String;
        var var1209: String;
        var onlyName94: String;
        var var1218: String;
        var onlyName95: String;
        var var1227: String;
        var onlyName96: String;
        var var1236: String;
        var langT8: GetText;
        var iiKind14: tool.InventItemKind;
        var onlyName97: String;
        var var1249: String;
        var onlyName98: String;
        var var1258: String;
        var onlyName99: String;
        var var1267: String;
        var onlyName100: String;
        var var1276: String;
        var onlyName101: String;
        var var1286: String;
        var onlyName102: String;
        var var1295: String;
        var onlyName103: String;
        var var1304: String;
        var onlyName104: String;
        var var1313: String;
        var onlyName105: String;
        var var1322: String;
        var onlyName106: String;
        var var1331: String;
        var onlyName107: String;
        var var1340: String;
        var onlyName108: String;
        var var1349: String;
        var langT9: GetText;
        var iiKind15: tool.InventItemKind;
        var onlyName109: String;
        var var1367: String;
        var onlyName110: String;
        var var1376: String;
        var onlyName111: String;
        var var1385: String;
        var onlyName112: String;
        var var1394: String;
        var onlyName113: String;
        var var1404: String;
        var onlyName114: String;
        var var1413: String;
        var onlyName115: String;
        var var1422: String;
        var onlyName116: String;
        var var1431: String;
        var onlyName117: String;
        var var1440: String;
        var onlyName118: String;
        var var1449: String;
        var onlyName119: String;
        var var1458: String;
        var onlyName120: String;
        var var1467: String;
        var langT10: GetText;
        var iiKind16: tool.InventItemKind;
        var onlyName121: String;
        var var1485: String;
        var onlyName122: String;
        var var1494: String;
        var onlyName123: String;
        var var1503: String;
        var onlyName124: String;
        var var1512: String;
        var onlyName125: String;
        var var1522: String;
        var onlyName126: String;
        var var1531: String;
        var onlyName127: String;
        var var1540: String;
        var onlyName128: String;
        var var1549: String;
        var onlyName129: String;
        var var1558: String;
        var onlyName130: String;
        var var1567: String;
        var onlyName131: String;
        var var1576: String;
        var onlyName132: String;
        var var1585: String;
        var iiKind17: tool.InventItemKind;
        var onlyName133: String;
        var var1600: String;
        var onlyName134: String;
        var var1609: String;
        var onlyName135: String;
        var var1618: String;
        var onlyName136: String;
        var var1627: String;
        var onlyName137: String;
        var var1637: String;
        var onlyName138: String;
        var var1646: String;
        var onlyName139: String;
        var var1655: String;
        var onlyName140: String;
        var var1664: String;
        var onlyName141: String;
        var var1673: String;
        var onlyName142: String;
        var var1682: String;
        var onlyName143: String;
        var var1691: String;
        var onlyName144: String;
        var var1700: String;
        var fbAspect: FlowBox = FlowBox.createBoxMain(this.aspectFlow, (ii != null ? 5 : 10), 5, 0);
        fbAspect.set_verticalAlign(h2d.FlowAlign.Middle);
        fbAspect.box.alpha = 0.2;
        fbAspect.set_enableInteractive(true);
        fbAspect.interactive.set_cursor(hxd.Cursor.Button);
        fbAspect.interactive.propagateEvents = true;
        var aspect: { var fb: FlowBox; var ii: tool.InventItem; } = { fb: fbAspect, ii: ii };
        this.aspects.push(aspect);
        fbAspect.interactive.onMove = (this_) -> {
        var indexOf2: Int = this.aspects.indexOf(aspect, null);
        this.select(indexOf2, false, false);
        return;
    };
        fbAspect.interactive.onClick = (this_) -> {
        var indexOf2: Int = this.aspects.indexOf(aspect, null);
        this.select(indexOf2, false, false);
        this.onValidate();
        return;
    };
        if (ii != null) {
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(enumParam1718):
                    var22 = enumParam1718;
                case Active(enumParam1719):
                    var22 = enumParam1719;
                case Talisman(enumParam1720):
                    var22 = enumParam1720;
                case BagItem(enumParam1721):
                    var22 = enumParam1721;
                case __D_Passive:
                    var22 = null;
                case Consumable(enumParam1722):
                    var22 = enumParam1722;
                case PreciousLoot(enumParam1723):
                    var22 = enumParam1723;
                case Meta(enumParam1724):
                    var22 = enumParam1724;
                case Perk(enumParam1725):
                    var22 = enumParam1725;
                case Skin(enumParam1726):
                    var22 = enumParam1726;
                case Head(enumParam1727):
                    var22 = enumParam1727;
                case Aspect(enumParam1728):
                    var22 = enumParam1728;
                case BossRushStatueUnlock(enumParam1729):
                    var22 = enumParam1729;
            }
            var icon: Icon = Icon.createItemIcon(var22, fbAspect);
            var tName: Text = new Text(fbAspect, true, null);
            var var23: String;
            var rtTier:String = null;
            var rtBatchNames = false;
            if (ii.hasAffix("Legendary")) {
                var langT = Lang.t;
                var iiKind2 = ii.kind;
                var var37:String;
                switch (iiKind2) {
                    case Weapon(rtValue):
                        var onlyName = ii.getOnlyName(rtBatchNames);
                        var var231: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var231 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var231 = rtSuffix;
                        }
                        var37 = (onlyName : LocaleString).add(var231);
                    case Active(rtValue):
                        var onlyName2 = ii.getOnlyName(rtBatchNames);
                        var var239: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var239 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var239 = rtSuffix;
                        }
                        var37 = (onlyName2 : LocaleString).add(var239);
                    case Talisman(rtValue):
                        var onlyName3 = ii.getOnlyName(rtBatchNames);
                        var var248: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var248 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var248 = rtSuffix;
                        }
                        var37 = (onlyName3 : LocaleString).add(var248);
                    case BagItem(rtValue):
                        var onlyName4 = ii.getOnlyName(rtBatchNames);
                        var var257: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var257 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var257 = rtSuffix;
                        }
                        var37 = (onlyName4 : LocaleString).add(var257);
                    case __D_Passive:
                        var37 = "";
                    case Consumable(rtValue):
                        var onlyName5 = ii.getOnlyName(rtBatchNames);
                        var var267: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var267 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var267 = rtSuffix;
                        }
                        var37 = (onlyName5 : LocaleString).add(var267);
                    case PreciousLoot(rtValue):
                        var onlyName6 = ii.getOnlyName(rtBatchNames);
                        var var276: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var276 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var276 = rtSuffix;
                        }
                        var37 = (onlyName6 : LocaleString).add(var276);
                    case Meta(rtValue):
                        var onlyName7 = ii.getOnlyName(rtBatchNames);
                        var var285: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var285 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var285 = rtSuffix;
                        }
                        var37 = (onlyName7 : LocaleString).add(var285);
                    case Perk(rtValue):
                        var onlyName8 = ii.getOnlyName(rtBatchNames);
                        var var294: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var294 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var294 = rtSuffix;
                        }
                        var37 = (onlyName8 : LocaleString).add(var294);
                    case Skin(rtValue):
                        var onlyName9 = ii.getOnlyName(rtBatchNames);
                        var var303: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var303 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var303 = rtSuffix;
                        }
                        var37 = (onlyName9 : LocaleString).add(var303);
                    case Head(rtValue):
                        var onlyName10 = ii.getOnlyName(rtBatchNames);
                        var var312: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var312 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var312 = rtSuffix;
                        }
                        var37 = (onlyName10 : LocaleString).add(var312);
                    case Aspect(rtValue):
                        var onlyName11 = ii.getOnlyName(rtBatchNames);
                        var var321: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var321 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var321 = rtSuffix;
                        }
                        var37 = (onlyName11 : LocaleString).add(var321);
                    case BossRushStatueUnlock(rtValue):
                        var onlyName12 = ii.getOnlyName(rtBatchNames);
                        var var330: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var330 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var330 = rtSuffix;
                        }
                        var37 = (onlyName12 : LocaleString).add(var330);
                }
                var23 = langT.untranslated("{" + var37 + "@LE}");
            } else {
                if (ii.hasAffix("Colorless")) {
                    var langT2 = Lang.t;
                    var iiKind3 = ii.kind;
                    var var38:String;
                    switch (iiKind3) {
                        case Weapon(rtValue):
                            var onlyName13 = ii.getOnlyName(rtBatchNames);
                            var var348: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var348 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var348 = rtSuffix;
                            }
                            var38 = (onlyName13 : LocaleString).add(var348);
                        case Active(rtValue):
                            var onlyName14 = ii.getOnlyName(rtBatchNames);
                            var var356: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var356 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var356 = rtSuffix;
                            }
                            var38 = (onlyName14 : LocaleString).add(var356);
                        case Talisman(rtValue):
                            var onlyName15 = ii.getOnlyName(rtBatchNames);
                            var var365: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var365 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var365 = rtSuffix;
                            }
                            var38 = (onlyName15 : LocaleString).add(var365);
                        case BagItem(rtValue):
                            var onlyName16 = ii.getOnlyName(rtBatchNames);
                            var var374: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var374 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var374 = rtSuffix;
                            }
                            var38 = (onlyName16 : LocaleString).add(var374);
                        case __D_Passive:
                            var38 = "";
                        case Consumable(rtValue):
                            var onlyName17 = ii.getOnlyName(rtBatchNames);
                            var var384: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var384 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var384 = rtSuffix;
                            }
                            var38 = (onlyName17 : LocaleString).add(var384);
                        case PreciousLoot(rtValue):
                            var onlyName18 = ii.getOnlyName(rtBatchNames);
                            var var393: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var393 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var393 = rtSuffix;
                            }
                            var38 = (onlyName18 : LocaleString).add(var393);
                        case Meta(rtValue):
                            var onlyName19 = ii.getOnlyName(rtBatchNames);
                            var var402: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var402 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var402 = rtSuffix;
                            }
                            var38 = (onlyName19 : LocaleString).add(var402);
                        case Perk(rtValue):
                            var onlyName20 = ii.getOnlyName(rtBatchNames);
                            var var411: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var411 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var411 = rtSuffix;
                            }
                            var38 = (onlyName20 : LocaleString).add(var411);
                        case Skin(rtValue):
                            var onlyName21 = ii.getOnlyName(rtBatchNames);
                            var var420: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var420 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var420 = rtSuffix;
                            }
                            var38 = (onlyName21 : LocaleString).add(var420);
                        case Head(rtValue):
                            var onlyName22 = ii.getOnlyName(rtBatchNames);
                            var var429: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var429 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var429 = rtSuffix;
                            }
                            var38 = (onlyName22 : LocaleString).add(var429);
                        case Aspect(rtValue):
                            var onlyName23 = ii.getOnlyName(rtBatchNames);
                            var var438: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var438 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var438 = rtSuffix;
                            }
                            var38 = (onlyName23 : LocaleString).add(var438);
                        case BossRushStatueUnlock(rtValue):
                            var onlyName24 = ii.getOnlyName(rtBatchNames);
                            var var447: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var447 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var447 = rtSuffix;
                            }
                            var38 = (onlyName24 : LocaleString).add(var447);
                    }
                    var23 = langT2.untranslated("{" + var38 + "@CL}");
                } else {
                    var var71:Bool;
                    if (rtTier == null) {
                        if (ii._itemData == null) {
                            var dataItem = Data.item;
                            var iiKind4 = ii.kind;
                            var var37:String;
                            switch (iiKind4) {
                                case Weapon(var456):
                                    var37 = var456;
                                case Active(var457):
                                    var37 = var457;
                                case Talisman(var458):
                                    var37 = var458;
                                case BagItem(var459):
                                    var37 = var459;
                                case __D_Passive:
                                    var37 = null;
                                case Consumable(var461):
                                    var37 = var461;
                                case PreciousLoot(var462):
                                    var37 = var462;
                                case Meta(var463):
                                    var37 = var463;
                                case Perk(var464):
                                    var37 = var464;
                                case Skin(var465):
                                    var37 = var465;
                                case Head(var466):
                                    var37 = var466;
                                case Aspect(var467):
                                    var37 = var467;
                                case BossRushStatueUnlock(var468):
                                    var37 = var468;
                            }
                            ii._itemData = dataItem.byId.get(var37);
                        }
                        var71 = ii._itemData.tier1 != null;
                    } else {
                        var71 = false;
                    }
                    if (var71) {
                        if (ii._itemData == null) {
                            var dataItem2 = Data.item;
                            var iiKind5 = ii.kind;
                            var var37:String;
                            switch (iiKind5) {
                                case Weapon(var476):
                                    var37 = var476;
                                case Active(var477):
                                    var37 = var477;
                                case Talisman(var478):
                                    var37 = var478;
                                case BagItem(var479):
                                    var37 = var479;
                                case __D_Passive:
                                    var37 = null;
                                case Consumable(var481):
                                    var37 = var481;
                                case PreciousLoot(var482):
                                    var37 = var482;
                                case Meta(var483):
                                    var37 = var483;
                                case Perk(var484):
                                    var37 = var484;
                                case Skin(var485):
                                    var37 = var485;
                                case Head(var486):
                                    var37 = var486;
                                case Aspect(var487):
                                    var37 = var487;
                                case BossRushStatueUnlock(var488):
                                    var37 = var488;
                            }
                            ii._itemData = dataItem2.byId.get(var37);
                        }
                        var tier12 = ii._itemData.tier1;
                        var rtInner = false;
                        if (ii.hasAffix("Legendary")) {
                            var langT3 = Lang.t;
                            var iiKind6 = ii.kind;
                            var var39:String;
                            switch (iiKind6) {
                                case Weapon(rtValue):
                                    var onlyName25 = ii.getOnlyName(rtInner);
                                    var var504: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var504 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var504 = rtSuffix;
                                    }
                                    var39 = (onlyName25 : LocaleString).add(var504);
                                case Active(rtValue):
                                    var onlyName26 = ii.getOnlyName(rtInner);
                                    var var512: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var512 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var512 = rtSuffix;
                                    }
                                    var39 = (onlyName26 : LocaleString).add(var512);
                                case Talisman(rtValue):
                                    var onlyName27 = ii.getOnlyName(rtInner);
                                    var var521: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var521 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var521 = rtSuffix;
                                    }
                                    var39 = (onlyName27 : LocaleString).add(var521);
                                case BagItem(rtValue):
                                    var onlyName28 = ii.getOnlyName(rtInner);
                                    var var530: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var530 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var530 = rtSuffix;
                                    }
                                    var39 = (onlyName28 : LocaleString).add(var530);
                                case __D_Passive:
                                    var39 = "";
                                case Consumable(rtValue):
                                    var onlyName29 = ii.getOnlyName(rtInner);
                                    var var540: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var540 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var540 = rtSuffix;
                                    }
                                    var39 = (onlyName29 : LocaleString).add(var540);
                                case PreciousLoot(rtValue):
                                    var onlyName30 = ii.getOnlyName(rtInner);
                                    var var549: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var549 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var549 = rtSuffix;
                                    }
                                    var39 = (onlyName30 : LocaleString).add(var549);
                                case Meta(rtValue):
                                    var onlyName31 = ii.getOnlyName(rtInner);
                                    var var558: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var558 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var558 = rtSuffix;
                                    }
                                    var39 = (onlyName31 : LocaleString).add(var558);
                                case Perk(rtValue):
                                    var onlyName32 = ii.getOnlyName(rtInner);
                                    var var567: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var567 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var567 = rtSuffix;
                                    }
                                    var39 = (onlyName32 : LocaleString).add(var567);
                                case Skin(rtValue):
                                    var onlyName33 = ii.getOnlyName(rtInner);
                                    var var576: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var576 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var576 = rtSuffix;
                                    }
                                    var39 = (onlyName33 : LocaleString).add(var576);
                                case Head(rtValue):
                                    var onlyName34 = ii.getOnlyName(rtInner);
                                    var var585: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var585 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var585 = rtSuffix;
                                    }
                                    var39 = (onlyName34 : LocaleString).add(var585);
                                case Aspect(rtValue):
                                    var onlyName35 = ii.getOnlyName(rtInner);
                                    var var594: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var594 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var594 = rtSuffix;
                                    }
                                    var39 = (onlyName35 : LocaleString).add(var594);
                                case BossRushStatueUnlock(rtValue):
                                    var onlyName36 = ii.getOnlyName(rtInner);
                                    var var603: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var603 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var603 = rtSuffix;
                                    }
                                    var39 = (onlyName36 : LocaleString).add(var603);
                            }
                            var23 = langT3.untranslated("{" + var39 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                var langT4 = Lang.t;
                                var iiKind7 = ii.kind;
                                var var39:String;
                                switch (iiKind7) {
                                    case Weapon(rtValue):
                                        var onlyName37 = ii.getOnlyName(rtInner);
                                        var var621: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var621 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var621 = rtSuffix;
                                        }
                                        var39 = (onlyName37 : LocaleString).add(var621);
                                    case Active(rtValue):
                                        var onlyName38 = ii.getOnlyName(rtInner);
                                        var var630: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var630 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var630 = rtSuffix;
                                        }
                                        var39 = (onlyName38 : LocaleString).add(var630);
                                    case Talisman(rtValue):
                                        var onlyName39 = ii.getOnlyName(rtInner);
                                        var var639: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var639 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var639 = rtSuffix;
                                        }
                                        var39 = (onlyName39 : LocaleString).add(var639);
                                    case BagItem(rtValue):
                                        var onlyName40 = ii.getOnlyName(rtInner);
                                        var var648: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var648 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var648 = rtSuffix;
                                        }
                                        var39 = (onlyName40 : LocaleString).add(var648);
                                    case __D_Passive:
                                        var39 = "";
                                    case Consumable(rtValue):
                                        var onlyName41 = ii.getOnlyName(rtInner);
                                        var var658: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var658 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var658 = rtSuffix;
                                        }
                                        var39 = (onlyName41 : LocaleString).add(var658);
                                    case PreciousLoot(rtValue):
                                        var onlyName42 = ii.getOnlyName(rtInner);
                                        var var667: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var667 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var667 = rtSuffix;
                                        }
                                        var39 = (onlyName42 : LocaleString).add(var667);
                                    case Meta(rtValue):
                                        var onlyName43 = ii.getOnlyName(rtInner);
                                        var var676: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var676 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var676 = rtSuffix;
                                        }
                                        var39 = (onlyName43 : LocaleString).add(var676);
                                    case Perk(rtValue):
                                        var onlyName44 = ii.getOnlyName(rtInner);
                                        var var685: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var685 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var685 = rtSuffix;
                                        }
                                        var39 = (onlyName44 : LocaleString).add(var685);
                                    case Skin(rtValue):
                                        var onlyName45 = ii.getOnlyName(rtInner);
                                        var var694: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var694 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var694 = rtSuffix;
                                        }
                                        var39 = (onlyName45 : LocaleString).add(var694);
                                    case Head(rtValue):
                                        var onlyName46 = ii.getOnlyName(rtInner);
                                        var var703: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var703 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var703 = rtSuffix;
                                        }
                                        var39 = (onlyName46 : LocaleString).add(var703);
                                    case Aspect(rtValue):
                                        var onlyName47 = ii.getOnlyName(rtInner);
                                        var var712: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var712 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var712 = rtSuffix;
                                        }
                                        var39 = (onlyName47 : LocaleString).add(var712);
                                    case BossRushStatueUnlock(rtValue):
                                        var onlyName48 = ii.getOnlyName(rtInner);
                                        var var721: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var721 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var721 = rtSuffix;
                                        }
                                        var39 = (onlyName48 : LocaleString).add(var721);
                                }
                                var23 = langT4.untranslated("{" + var39 + "@CL}");
                            } else {
                                var var98:Bool;
                                if (tier12 == null) {
                                    if (ii._itemData == null) {
                                        var dataItem3 = Data.item;
                                        var iiKind8 = ii.kind;
                                        var var38:String;
                                        switch (iiKind8) {
                                            case Weapon(var733):
                                                var38 = var733;
                                            case Active(var734):
                                                var38 = var734;
                                            case Talisman(var735):
                                                var38 = var735;
                                            case BagItem(var736):
                                                var38 = var736;
                                            case __D_Passive:
                                                var38 = null;
                                            case Consumable(var738):
                                                var38 = var738;
                                            case PreciousLoot(var739):
                                                var38 = var739;
                                            case Meta(var740):
                                                var38 = var740;
                                            case Perk(var741):
                                                var38 = var741;
                                            case Skin(var742):
                                                var38 = var742;
                                            case Head(var743):
                                                var38 = var743;
                                            case Aspect(var744):
                                                var38 = var744;
                                            case BossRushStatueUnlock(var745):
                                                var38 = var745;
                                        }
                                        ii._itemData = dataItem3.byId.get(var38);
                                    }
                                    var98 = ii._itemData.tier1 != null;
                                } else {
                                    var98 = false;
                                }
                                if (var98) {
                                    if (ii._itemData == null) {
                                        var dataItem4 = Data.item;
                                        var iiKind9 = ii.kind;
                                        var var38:String;
                                        switch (iiKind9) {
                                            case Weapon(enumParam1730):
                                                var38 = enumParam1730;
                                            case Active(enumParam1731):
                                                var38 = enumParam1731;
                                            case Talisman(enumParam1732):
                                                var38 = enumParam1732;
                                            case BagItem(enumParam1733):
                                                var38 = enumParam1733;
                                            case __D_Passive:
                                                var38 = null;
                                            case Consumable(enumParam1734):
                                                var38 = enumParam1734;
                                            case PreciousLoot(enumParam1735):
                                                var38 = enumParam1735;
                                            case Meta(enumParam1736):
                                                var38 = enumParam1736;
                                            case Perk(enumParam1737):
                                                var38 = enumParam1737;
                                            case Skin(enumParam1738):
                                                var38 = enumParam1738;
                                            case Head(enumParam1739):
                                                var38 = enumParam1739;
                                            case Aspect(enumParam1740):
                                                var38 = enumParam1740;
                                            case BossRushStatueUnlock(enumParam1741):
                                                var38 = enumParam1741;
                                        }
                                        ii._itemData = dataItem4.byId.get(var38);
                                    }
                                    var23 = ii.getHtmlName(ii._itemData.tier1);
                                } else {
                                    if (tier12 == "Brutality") {
                                        var langT5 = Lang.t;
                                        var iiKind10 = ii.kind;
                                        var var39:String;
                                        switch (iiKind10) {
                                            case Weapon(rtValue):
                                                var onlyName49 = ii.getOnlyName(rtInner);
                                                var var785: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var785 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var785 = rtSuffix;
                                                }
                                                var39 = (onlyName49 : LocaleString).add(var785);
                                            case Active(rtValue):
                                                var onlyName50 = ii.getOnlyName(rtInner);
                                                var var794: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var794 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var794 = rtSuffix;
                                                }
                                                var39 = (onlyName50 : LocaleString).add(var794);
                                            case Talisman(rtValue):
                                                var onlyName51 = ii.getOnlyName(rtInner);
                                                var var803: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var803 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var803 = rtSuffix;
                                                }
                                                var39 = (onlyName51 : LocaleString).add(var803);
                                            case BagItem(rtValue):
                                                var onlyName52 = ii.getOnlyName(rtInner);
                                                var var812: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var812 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var812 = rtSuffix;
                                                }
                                                var39 = (onlyName52 : LocaleString).add(var812);
                                            case __D_Passive:
                                                var39 = "";
                                            case Consumable(rtValue):
                                                var onlyName53 = ii.getOnlyName(rtInner);
                                                var var822: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var822 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var822 = rtSuffix;
                                                }
                                                var39 = (onlyName53 : LocaleString).add(var822);
                                            case PreciousLoot(rtValue):
                                                var onlyName54 = ii.getOnlyName(rtInner);
                                                var var831: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var831 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var831 = rtSuffix;
                                                }
                                                var39 = (onlyName54 : LocaleString).add(var831);
                                            case Meta(rtValue):
                                                var onlyName55 = ii.getOnlyName(rtInner);
                                                var var840: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var840 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var840 = rtSuffix;
                                                }
                                                var39 = (onlyName55 : LocaleString).add(var840);
                                            case Perk(rtValue):
                                                var onlyName56 = ii.getOnlyName(rtInner);
                                                var var849: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var849 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var849 = rtSuffix;
                                                }
                                                var39 = (onlyName56 : LocaleString).add(var849);
                                            case Skin(rtValue):
                                                var onlyName57 = ii.getOnlyName(rtInner);
                                                var var858: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var858 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var858 = rtSuffix;
                                                }
                                                var39 = (onlyName57 : LocaleString).add(var858);
                                            case Head(rtValue):
                                                var onlyName58 = ii.getOnlyName(rtInner);
                                                var var867: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var867 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var867 = rtSuffix;
                                                }
                                                var39 = (onlyName58 : LocaleString).add(var867);
                                            case Aspect(rtValue):
                                                var onlyName59 = ii.getOnlyName(rtInner);
                                                var var876: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var876 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var876 = rtSuffix;
                                                }
                                                var39 = (onlyName59 : LocaleString).add(var876);
                                            case BossRushStatueUnlock(rtValue):
                                                var onlyName60 = ii.getOnlyName(rtInner);
                                                var var885: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var885 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var885 = rtSuffix;
                                                }
                                                var39 = (onlyName60 : LocaleString).add(var885);
                                        }
                                        var23 = langT5.untranslated("{" + var39 + "@BR}");
                                    } else {
                                        if (tier12 == "Tactic") {
                                            var langT6 = Lang.t;
                                            var iiKind11 = ii.kind;
                                            var var39:String;
                                            switch (iiKind11) {
                                                case Weapon(rtValue):
                                                    var onlyName61 = ii.getOnlyName(rtInner);
                                                    var var903: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var903 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var903 = rtSuffix;
                                                    }
                                                    var39 = (onlyName61 : LocaleString).add(var903);
                                                case Active(rtValue):
                                                    var onlyName62 = ii.getOnlyName(rtInner);
                                                    var var912: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var912 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var912 = rtSuffix;
                                                    }
                                                    var39 = (onlyName62 : LocaleString).add(var912);
                                                case Talisman(rtValue):
                                                    var onlyName63 = ii.getOnlyName(rtInner);
                                                    var var921: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var921 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var921 = rtSuffix;
                                                    }
                                                    var39 = (onlyName63 : LocaleString).add(var921);
                                                case BagItem(rtValue):
                                                    var onlyName64 = ii.getOnlyName(rtInner);
                                                    var var930: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var930 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var930 = rtSuffix;
                                                    }
                                                    var39 = (onlyName64 : LocaleString).add(var930);
                                                case __D_Passive:
                                                    var39 = "";
                                                case Consumable(rtValue):
                                                    var onlyName65 = ii.getOnlyName(rtInner);
                                                    var var940: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var940 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var940 = rtSuffix;
                                                    }
                                                    var39 = (onlyName65 : LocaleString).add(var940);
                                                case PreciousLoot(rtValue):
                                                    var onlyName66 = ii.getOnlyName(rtInner);
                                                    var var949: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var949 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var949 = rtSuffix;
                                                    }
                                                    var39 = (onlyName66 : LocaleString).add(var949);
                                                case Meta(rtValue):
                                                    var onlyName67 = ii.getOnlyName(rtInner);
                                                    var var958: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var958 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var958 = rtSuffix;
                                                    }
                                                    var39 = (onlyName67 : LocaleString).add(var958);
                                                case Perk(rtValue):
                                                    var onlyName68 = ii.getOnlyName(rtInner);
                                                    var var967: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var967 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var967 = rtSuffix;
                                                    }
                                                    var39 = (onlyName68 : LocaleString).add(var967);
                                                case Skin(rtValue):
                                                    var onlyName69 = ii.getOnlyName(rtInner);
                                                    var var976: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var976 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var976 = rtSuffix;
                                                    }
                                                    var39 = (onlyName69 : LocaleString).add(var976);
                                                case Head(rtValue):
                                                    var onlyName70 = ii.getOnlyName(rtInner);
                                                    var var985: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var985 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var985 = rtSuffix;
                                                    }
                                                    var39 = (onlyName70 : LocaleString).add(var985);
                                                case Aspect(rtValue):
                                                    var onlyName71 = ii.getOnlyName(rtInner);
                                                    var var994: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var994 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var994 = rtSuffix;
                                                    }
                                                    var39 = (onlyName71 : LocaleString).add(var994);
                                                case BossRushStatueUnlock(rtValue):
                                                    var onlyName72 = ii.getOnlyName(rtInner);
                                                    var var1003: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var1003 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var1003 = rtSuffix;
                                                    }
                                                    var39 = (onlyName72 : LocaleString).add(var1003);
                                            }
                                            var23 = langT6.untranslated("{" + var39 + "@TA}");
                                        } else {
                                            if (tier12 == "Survival") {
                                                var langT7 = Lang.t;
                                                var iiKind12 = ii.kind;
                                                var var39:String;
                                                switch (iiKind12) {
                                                    case Weapon(rtValue):
                                                        var onlyName73 = ii.getOnlyName(rtInner);
                                                        var var1021: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1021 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1021 = rtSuffix;
                                                        }
                                                        var39 = (onlyName73 : LocaleString).add(var1021);
                                                    case Active(rtValue):
                                                        var onlyName74 = ii.getOnlyName(rtInner);
                                                        var var1030: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1030 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1030 = rtSuffix;
                                                        }
                                                        var39 = (onlyName74 : LocaleString).add(var1030);
                                                    case Talisman(rtValue):
                                                        var onlyName75 = ii.getOnlyName(rtInner);
                                                        var var1039: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1039 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1039 = rtSuffix;
                                                        }
                                                        var39 = (onlyName75 : LocaleString).add(var1039);
                                                    case BagItem(rtValue):
                                                        var onlyName76 = ii.getOnlyName(rtInner);
                                                        var var1048: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1048 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1048 = rtSuffix;
                                                        }
                                                        var39 = (onlyName76 : LocaleString).add(var1048);
                                                    case __D_Passive:
                                                        var39 = "";
                                                    case Consumable(rtValue):
                                                        var onlyName77 = ii.getOnlyName(rtInner);
                                                        var var1058: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1058 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1058 = rtSuffix;
                                                        }
                                                        var39 = (onlyName77 : LocaleString).add(var1058);
                                                    case PreciousLoot(rtValue):
                                                        var onlyName78 = ii.getOnlyName(rtInner);
                                                        var var1067: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1067 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1067 = rtSuffix;
                                                        }
                                                        var39 = (onlyName78 : LocaleString).add(var1067);
                                                    case Meta(rtValue):
                                                        var onlyName79 = ii.getOnlyName(rtInner);
                                                        var var1076: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1076 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1076 = rtSuffix;
                                                        }
                                                        var39 = (onlyName79 : LocaleString).add(var1076);
                                                    case Perk(rtValue):
                                                        var onlyName80 = ii.getOnlyName(rtInner);
                                                        var var1085: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1085 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1085 = rtSuffix;
                                                        }
                                                        var39 = (onlyName80 : LocaleString).add(var1085);
                                                    case Skin(rtValue):
                                                        var onlyName81 = ii.getOnlyName(rtInner);
                                                        var var1094: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1094 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1094 = rtSuffix;
                                                        }
                                                        var39 = (onlyName81 : LocaleString).add(var1094);
                                                    case Head(rtValue):
                                                        var onlyName82 = ii.getOnlyName(rtInner);
                                                        var var1103: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1103 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1103 = rtSuffix;
                                                        }
                                                        var39 = (onlyName82 : LocaleString).add(var1103);
                                                    case Aspect(rtValue):
                                                        var onlyName83 = ii.getOnlyName(rtInner);
                                                        var var1112: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1112 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1112 = rtSuffix;
                                                        }
                                                        var39 = (onlyName83 : LocaleString).add(var1112);
                                                    case BossRushStatueUnlock(rtValue):
                                                        var onlyName84 = ii.getOnlyName(rtInner);
                                                        var var1121: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1121 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1121 = rtSuffix;
                                                        }
                                                        var39 = (onlyName84 : LocaleString).add(var1121);
                                                }
                                                var23 = langT7.untranslated("{" + var39 + "@SU}");
                                            } else {
                                                var iiKind13 = ii.kind;
                                                switch (iiKind13) {
                                                    case Weapon(rtValue):
                                                        var onlyName85 = ii.getOnlyName(rtInner);
                                                        var var1136: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1136 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1136 = rtSuffix;
                                                        }
                                                        var23 = (onlyName85 : LocaleString).add(var1136);
                                                    case Active(rtValue):
                                                        var onlyName86 = ii.getOnlyName(rtInner);
                                                        var var1145: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1145 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1145 = rtSuffix;
                                                        }
                                                        var23 = (onlyName86 : LocaleString).add(var1145);
                                                    case Talisman(rtValue):
                                                        var onlyName87 = ii.getOnlyName(rtInner);
                                                        var var1154: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1154 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1154 = rtSuffix;
                                                        }
                                                        var23 = (onlyName87 : LocaleString).add(var1154);
                                                    case BagItem(rtValue):
                                                        var onlyName88 = ii.getOnlyName(rtInner);
                                                        var var1163: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1163 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1163 = rtSuffix;
                                                        }
                                                        var23 = (onlyName88 : LocaleString).add(var1163);
                                                    case __D_Passive:
                                                        var23 = "";
                                                    case Consumable(rtValue):
                                                        var onlyName89 = ii.getOnlyName(rtInner);
                                                        var var1173: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1173 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1173 = rtSuffix;
                                                        }
                                                        var23 = (onlyName89 : LocaleString).add(var1173);
                                                    case PreciousLoot(rtValue):
                                                        var onlyName90 = ii.getOnlyName(rtInner);
                                                        var var1182: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1182 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1182 = rtSuffix;
                                                        }
                                                        var23 = (onlyName90 : LocaleString).add(var1182);
                                                    case Meta(rtValue):
                                                        var onlyName91 = ii.getOnlyName(rtInner);
                                                        var var1191: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1191 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1191 = rtSuffix;
                                                        }
                                                        var23 = (onlyName91 : LocaleString).add(var1191);
                                                    case Perk(rtValue):
                                                        var onlyName92 = ii.getOnlyName(rtInner);
                                                        var var1200: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1200 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1200 = rtSuffix;
                                                        }
                                                        var23 = (onlyName92 : LocaleString).add(var1200);
                                                    case Skin(rtValue):
                                                        var onlyName93 = ii.getOnlyName(rtInner);
                                                        var var1209: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1209 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1209 = rtSuffix;
                                                        }
                                                        var23 = (onlyName93 : LocaleString).add(var1209);
                                                    case Head(rtValue):
                                                        var onlyName94 = ii.getOnlyName(rtInner);
                                                        var var1218: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1218 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1218 = rtSuffix;
                                                        }
                                                        var23 = (onlyName94 : LocaleString).add(var1218);
                                                    case Aspect(rtValue):
                                                        var onlyName95 = ii.getOnlyName(rtInner);
                                                        var var1227: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1227 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1227 = rtSuffix;
                                                        }
                                                        var23 = (onlyName95 : LocaleString).add(var1227);
                                                    case BossRushStatueUnlock(rtValue):
                                                        var onlyName96 = ii.getOnlyName(rtInner);
                                                        var var1236: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1236 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1236 = rtSuffix;
                                                        }
                                                        var23 = (onlyName96 : LocaleString).add(var1236);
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
                            var var38:String;
                            switch (iiKind14) {
                                case Weapon(rtValue):
                                    var onlyName97 = ii.getOnlyName(rtBatchNames);
                                    var var1249: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1249 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1249 = rtSuffix;
                                    }
                                    var38 = (onlyName97 : LocaleString).add(var1249);
                                case Active(rtValue):
                                    var onlyName98 = ii.getOnlyName(rtBatchNames);
                                    var var1258: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1258 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1258 = rtSuffix;
                                    }
                                    var38 = (onlyName98 : LocaleString).add(var1258);
                                case Talisman(rtValue):
                                    var onlyName99 = ii.getOnlyName(rtBatchNames);
                                    var var1267: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1267 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1267 = rtSuffix;
                                    }
                                    var38 = (onlyName99 : LocaleString).add(var1267);
                                case BagItem(rtValue):
                                    var onlyName100 = ii.getOnlyName(rtBatchNames);
                                    var var1276: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1276 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1276 = rtSuffix;
                                    }
                                    var38 = (onlyName100 : LocaleString).add(var1276);
                                case __D_Passive:
                                    var38 = "";
                                case Consumable(rtValue):
                                    var onlyName101 = ii.getOnlyName(rtBatchNames);
                                    var var1286: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1286 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1286 = rtSuffix;
                                    }
                                    var38 = (onlyName101 : LocaleString).add(var1286);
                                case PreciousLoot(rtValue):
                                    var onlyName102 = ii.getOnlyName(rtBatchNames);
                                    var var1295: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1295 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1295 = rtSuffix;
                                    }
                                    var38 = (onlyName102 : LocaleString).add(var1295);
                                case Meta(rtValue):
                                    var onlyName103 = ii.getOnlyName(rtBatchNames);
                                    var var1304: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1304 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1304 = rtSuffix;
                                    }
                                    var38 = (onlyName103 : LocaleString).add(var1304);
                                case Perk(rtValue):
                                    var onlyName104 = ii.getOnlyName(rtBatchNames);
                                    var var1313: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1313 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1313 = rtSuffix;
                                    }
                                    var38 = (onlyName104 : LocaleString).add(var1313);
                                case Skin(rtValue):
                                    var onlyName105 = ii.getOnlyName(rtBatchNames);
                                    var var1322: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1322 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1322 = rtSuffix;
                                    }
                                    var38 = (onlyName105 : LocaleString).add(var1322);
                                case Head(rtValue):
                                    var onlyName106 = ii.getOnlyName(rtBatchNames);
                                    var var1331: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1331 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1331 = rtSuffix;
                                    }
                                    var38 = (onlyName106 : LocaleString).add(var1331);
                                case Aspect(rtValue):
                                    var onlyName107 = ii.getOnlyName(rtBatchNames);
                                    var var1340: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1340 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1340 = rtSuffix;
                                    }
                                    var38 = (onlyName107 : LocaleString).add(var1340);
                                case BossRushStatueUnlock(rtValue):
                                    var onlyName108 = ii.getOnlyName(rtBatchNames);
                                    var var1349: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1349 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1349 = rtSuffix;
                                    }
                                    var38 = (onlyName108 : LocaleString).add(var1349);
                            }
                            var23 = langT8.untranslated("{" + var38 + "@BR}");
                        } else {
                            if (rtTier == "Tactic") {
                                var langT9 = Lang.t;
                                var iiKind15 = ii.kind;
                                var var38:String;
                                switch (iiKind15) {
                                    case Weapon(rtValue):
                                        var onlyName109 = ii.getOnlyName(rtBatchNames);
                                        var var1367: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1367 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1367 = rtSuffix;
                                        }
                                        var38 = (onlyName109 : LocaleString).add(var1367);
                                    case Active(rtValue):
                                        var onlyName110 = ii.getOnlyName(rtBatchNames);
                                        var var1376: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1376 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1376 = rtSuffix;
                                        }
                                        var38 = (onlyName110 : LocaleString).add(var1376);
                                    case Talisman(rtValue):
                                        var onlyName111 = ii.getOnlyName(rtBatchNames);
                                        var var1385: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1385 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1385 = rtSuffix;
                                        }
                                        var38 = (onlyName111 : LocaleString).add(var1385);
                                    case BagItem(rtValue):
                                        var onlyName112 = ii.getOnlyName(rtBatchNames);
                                        var var1394: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1394 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1394 = rtSuffix;
                                        }
                                        var38 = (onlyName112 : LocaleString).add(var1394);
                                    case __D_Passive:
                                        var38 = "";
                                    case Consumable(rtValue):
                                        var onlyName113 = ii.getOnlyName(rtBatchNames);
                                        var var1404: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1404 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1404 = rtSuffix;
                                        }
                                        var38 = (onlyName113 : LocaleString).add(var1404);
                                    case PreciousLoot(rtValue):
                                        var onlyName114 = ii.getOnlyName(rtBatchNames);
                                        var var1413: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1413 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1413 = rtSuffix;
                                        }
                                        var38 = (onlyName114 : LocaleString).add(var1413);
                                    case Meta(rtValue):
                                        var onlyName115 = ii.getOnlyName(rtBatchNames);
                                        var var1422: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1422 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1422 = rtSuffix;
                                        }
                                        var38 = (onlyName115 : LocaleString).add(var1422);
                                    case Perk(rtValue):
                                        var onlyName116 = ii.getOnlyName(rtBatchNames);
                                        var var1431: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1431 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1431 = rtSuffix;
                                        }
                                        var38 = (onlyName116 : LocaleString).add(var1431);
                                    case Skin(rtValue):
                                        var onlyName117 = ii.getOnlyName(rtBatchNames);
                                        var var1440: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1440 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1440 = rtSuffix;
                                        }
                                        var38 = (onlyName117 : LocaleString).add(var1440);
                                    case Head(rtValue):
                                        var onlyName118 = ii.getOnlyName(rtBatchNames);
                                        var var1449: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1449 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1449 = rtSuffix;
                                        }
                                        var38 = (onlyName118 : LocaleString).add(var1449);
                                    case Aspect(rtValue):
                                        var onlyName119 = ii.getOnlyName(rtBatchNames);
                                        var var1458: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1458 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1458 = rtSuffix;
                                        }
                                        var38 = (onlyName119 : LocaleString).add(var1458);
                                    case BossRushStatueUnlock(rtValue):
                                        var onlyName120 = ii.getOnlyName(rtBatchNames);
                                        var var1467: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1467 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1467 = rtSuffix;
                                        }
                                        var38 = (onlyName120 : LocaleString).add(var1467);
                                }
                                var23 = langT9.untranslated("{" + var38 + "@TA}");
                            } else {
                                if (rtTier == "Survival") {
                                    var langT10 = Lang.t;
                                    var iiKind16 = ii.kind;
                                    var var38:String;
                                    switch (iiKind16) {
                                        case Weapon(rtValue):
                                            var onlyName121 = ii.getOnlyName(rtBatchNames);
                                            var var1485: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1485 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1485 = rtSuffix;
                                            }
                                            var38 = (onlyName121 : LocaleString).add(var1485);
                                        case Active(rtValue):
                                            var onlyName122 = ii.getOnlyName(rtBatchNames);
                                            var var1494: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1494 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1494 = rtSuffix;
                                            }
                                            var38 = (onlyName122 : LocaleString).add(var1494);
                                        case Talisman(rtValue):
                                            var onlyName123 = ii.getOnlyName(rtBatchNames);
                                            var var1503: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1503 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1503 = rtSuffix;
                                            }
                                            var38 = (onlyName123 : LocaleString).add(var1503);
                                        case BagItem(rtValue):
                                            var onlyName124 = ii.getOnlyName(rtBatchNames);
                                            var var1512: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1512 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1512 = rtSuffix;
                                            }
                                            var38 = (onlyName124 : LocaleString).add(var1512);
                                        case __D_Passive:
                                            var38 = "";
                                        case Consumable(rtValue):
                                            var onlyName125 = ii.getOnlyName(rtBatchNames);
                                            var var1522: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1522 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1522 = rtSuffix;
                                            }
                                            var38 = (onlyName125 : LocaleString).add(var1522);
                                        case PreciousLoot(rtValue):
                                            var onlyName126 = ii.getOnlyName(rtBatchNames);
                                            var var1531: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1531 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1531 = rtSuffix;
                                            }
                                            var38 = (onlyName126 : LocaleString).add(var1531);
                                        case Meta(rtValue):
                                            var onlyName127 = ii.getOnlyName(rtBatchNames);
                                            var var1540: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1540 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1540 = rtSuffix;
                                            }
                                            var38 = (onlyName127 : LocaleString).add(var1540);
                                        case Perk(rtValue):
                                            var onlyName128 = ii.getOnlyName(rtBatchNames);
                                            var var1549: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1549 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1549 = rtSuffix;
                                            }
                                            var38 = (onlyName128 : LocaleString).add(var1549);
                                        case Skin(rtValue):
                                            var onlyName129 = ii.getOnlyName(rtBatchNames);
                                            var var1558: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1558 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1558 = rtSuffix;
                                            }
                                            var38 = (onlyName129 : LocaleString).add(var1558);
                                        case Head(rtValue):
                                            var onlyName130 = ii.getOnlyName(rtBatchNames);
                                            var var1567: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1567 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1567 = rtSuffix;
                                            }
                                            var38 = (onlyName130 : LocaleString).add(var1567);
                                        case Aspect(rtValue):
                                            var onlyName131 = ii.getOnlyName(rtBatchNames);
                                            var var1576: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1576 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1576 = rtSuffix;
                                            }
                                            var38 = (onlyName131 : LocaleString).add(var1576);
                                        case BossRushStatueUnlock(rtValue):
                                            var onlyName132 = ii.getOnlyName(rtBatchNames);
                                            var var1585: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1585 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1585 = rtSuffix;
                                            }
                                            var38 = (onlyName132 : LocaleString).add(var1585);
                                    }
                                    var23 = langT10.untranslated("{" + var38 + "@SU}");
                                } else {
                                    var iiKind17 = ii.kind;
                                    switch (iiKind17) {
                                        case Weapon(rtValue):
                                            var onlyName133 = ii.getOnlyName(rtBatchNames);
                                            var var1600: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1600 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1600 = rtSuffix;
                                            }
                                            var23 = (onlyName133 : LocaleString).add(var1600);
                                        case Active(rtValue):
                                            var onlyName134 = ii.getOnlyName(rtBatchNames);
                                            var var1609: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1609 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1609 = rtSuffix;
                                            }
                                            var23 = (onlyName134 : LocaleString).add(var1609);
                                        case Talisman(rtValue):
                                            var onlyName135 = ii.getOnlyName(rtBatchNames);
                                            var var1618: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1618 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1618 = rtSuffix;
                                            }
                                            var23 = (onlyName135 : LocaleString).add(var1618);
                                        case BagItem(rtValue):
                                            var onlyName136 = ii.getOnlyName(rtBatchNames);
                                            var var1627: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1627 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1627 = rtSuffix;
                                            }
                                            var23 = (onlyName136 : LocaleString).add(var1627);
                                        case __D_Passive:
                                            var23 = "";
                                        case Consumable(rtValue):
                                            var onlyName137 = ii.getOnlyName(rtBatchNames);
                                            var var1637: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1637 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1637 = rtSuffix;
                                            }
                                            var23 = (onlyName137 : LocaleString).add(var1637);
                                        case PreciousLoot(rtValue):
                                            var onlyName138 = ii.getOnlyName(rtBatchNames);
                                            var var1646: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1646 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1646 = rtSuffix;
                                            }
                                            var23 = (onlyName138 : LocaleString).add(var1646);
                                        case Meta(rtValue):
                                            var onlyName139 = ii.getOnlyName(rtBatchNames);
                                            var var1655: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1655 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1655 = rtSuffix;
                                            }
                                            var23 = (onlyName139 : LocaleString).add(var1655);
                                        case Perk(rtValue):
                                            var onlyName140 = ii.getOnlyName(rtBatchNames);
                                            var var1664: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1664 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1664 = rtSuffix;
                                            }
                                            var23 = (onlyName140 : LocaleString).add(var1664);
                                        case Skin(rtValue):
                                            var onlyName141 = ii.getOnlyName(rtBatchNames);
                                            var var1673: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1673 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1673 = rtSuffix;
                                            }
                                            var23 = (onlyName141 : LocaleString).add(var1673);
                                        case Head(rtValue):
                                            var onlyName142 = ii.getOnlyName(rtBatchNames);
                                            var var1682: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1682 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1682 = rtSuffix;
                                            }
                                            var23 = (onlyName142 : LocaleString).add(var1682);
                                        case Aspect(rtValue):
                                            var onlyName143 = ii.getOnlyName(rtBatchNames);
                                            var var1691: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1691 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1691 = rtSuffix;
                                            }
                                            var23 = (onlyName143 : LocaleString).add(var1691);
                                        case BossRushStatueUnlock(rtValue):
                                            var onlyName144 = ii.getOnlyName(rtBatchNames);
                                            var var1700: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1700 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1700 = rtSuffix;
                                            }
                                            var23 = (onlyName144 : LocaleString).add(var1700);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            tName.set_text(var23);
            var tDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, true, fbAspect);
            var zzSmooth4: Null<Bool> = null;
            var zzParent2: h2d.Object<Dynamic> = null;
            var subIcon: HSprite = new HSprite(Assets.ui, "unlocked", 0, null);
            if (zzParent2 != null) {
                zzParent2.addChild(subIcon);
            }
            var subIconPivot: SpritePivot = subIcon.pivot;
            subIconPivot.centerFactorX = 0.0;
            subIconPivot.centerFactorY = 0.0;
            subIconPivot.usingFactor = true;
            subIconPivot.isUndefined = false;
            if (zzSmooth4 != null) {
                subIcon.smooth = zzSmooth4;
            }
            fbAspect.addChild(subIcon);
            fbAspect.getProperties(subIcon).set_isAbsolute(true);
            fbAspect.onBeforeReflow = () -> {
        var var26: String;
        var pivot2: SpritePivot;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var36: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var39: LibGroup;
        var var158: HSprite;
        var var42: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var pixelScale: Float = this.get_pixelScale();
        subIcon.posChanged = true;
        subIcon.scaleX = pixelScale;
        subIcon.posChanged = true;
        subIcon.scaleY = pixelScale;
        var pixelScale2: Float = this.get_pixelScale();
        icon.posChanged = true;
        icon.scaleX = pixelScale2;
        icon.posChanged = true;
        icon.scaleY = pixelScale2;
        tName.onResize();
        var var10: Int = Std.int(this.get_pixelScale() * 3.0);
        fbAspect.set_horizontalSpacing(var10);
        var var74: Int = Std.int(this.aspectMask.width - this.aspectFlow.x);
        var maxWidth: Null<Int> = fbAspect.set_maxWidth(var74);
        fbAspect.set_minWidth(maxWidth);
        var var82: Int = Std.int(0.3 * cast(fbAspect.minWidth, Int));
        fbAspect.getProperties(tName).minWidth = var82;
        var var90: Int = Std.int(0.62 * cast(fbAspect.minWidth, Int));
        tDesc.maxWidthWanted = var90;
        tDesc.onResize();
        tDesc.onResize();
        var kind2: tool.InventItemKind = ii.kind;
        switch (kind2) {
            case Weapon(enumParam223):
                var26 = enumParam223;
            case Active(enumParam224):
                var26 = enumParam224;
            case Talisman(enumParam225):
                var26 = enumParam225;
            case BagItem(enumParam226):
                var26 = enumParam226;
            case __D_Passive:
                var26 = null;
            case Consumable(enumParam227):
                var26 = enumParam227;
            case PreciousLoot(enumParam228):
                var26 = enumParam228;
            case Meta(enumParam229):
                var26 = enumParam229;
            case Perk(enumParam230):
                var26 = enumParam230;
            case Skin(enumParam231):
                var26 = enumParam231;
            case Head(enumParam232):
                var26 = enumParam232;
            case Aspect(enumParam233):
                var26 = enumParam233;
            case BossRushStatueUnlock(enumParam234):
                var26 = enumParam234;
        }
        if (this.isEquipped(var26)) {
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
                                    var var54: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                                    subIcon.group = var54;
                                    var lib2: SpriteLib = subIcon.lib;
                                    var groupName3: String = subIcon.groupName;
                                    var var56: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                                    subIcon.frameData = (var56 == null ? null : var56.frames[rtFrame]);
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
        var selection3: h2d.TileGroup.ScaleGrid = this.selection;
        var var88: Float = this.aspects[this.curAspectId].fb.x - Std.int(this.get_pixelScale() * 2.0);
        var var100: Float = this.aspects[this.curAspectId].fb.y - Std.int(this.get_pixelScale() * 2.0);
        selection3.posChanged = true;
        selection3.x = var88;
        selection3.posChanged = true;
        selection3.y = var100;
        var selection4: h2d.TileGroup.ScaleGrid = this.selection;
        var fbBox: UIBox = this.aspects[this.curAspectId].fb.box;
        var var117: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2;
        var var122: Int = Std.int(this.get_pixelScale() * 4.0);
        var rtSpanpixelScale:Float = (var117 + var122);
        var pixelScale:Float = this.get_pixelScale();
        selection4.set_width(Std.int(rtSpanpixelScale / pixelScale));
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.aspects[this.curAspectId].fb.box;
        var var144: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2;
        var var149: Int = Std.int(this.get_pixelScale() * 5.0);
        var rtSpanpixelScale2:Float = (var144 + var149);
        var pixelScale2:Float = this.get_pixelScale();
        selection2.set_height(Std.int(rtSpanpixelScale2 / pixelScale2));
        var newY: Float = this.aspectFlow.y;
        var _tween: Tween;
        if (scroll) {
            var var51: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox3: UIBox = this.aspects[this.curAspectId].fb.box;
            var var178: Float = var51 + (fbBox3.hei + Std.int(fbBox3.padV * fbBox3.get_pixelScale()) * 2);
            if (this.aspectMask.height * 0.75 < var178 && -(this.aspectFlow.get_outerHeight() - this.aspectMask.height) < newY) {
                var fbY: Float;
                fbY = this.aspects[this.curAspectId].fb.y;
                var fbBox4: UIBox;
                fbBox4 = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY + (fbBox4.hei + Std.int(fbBox4.padV * fbBox4.get_pixelScale()) * 2) - this.aspectMask.height * 0.75);
            } else {
                var var228: Float;
                var228 = newY + this.aspects[this.curAspectId].fb.y;
                if (var228 < this.aspectMask.height * 0.15 && newY < 0.0) {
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
                var aspectFlow2: h2d.Flow;
                aspectFlow2 = this.aspectFlow;
                aspectFlow2.posChanged = true;
                aspectFlow2.y = newY;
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
        arg0AspectFlow.posChanged = true;
        arg0AspectFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
            var tw3: Tweenie = this.tw;
            var var287: Null<Float>;
            if (instant) {
                var v03: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }
                var287 = v03;
            } else {
                var287 = cast 0;
            }





            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.gt.alpha; }, function(_setV: Dynamic): Void { this.gt.alpha = cast(_setV, Float); }, null, (newY < 0.0 ? 1.0 : 0.0), cast(var287, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var var307: Float = newY + this.aspectFlow.get_outerHeight();
            var var311: Float = (this.aspectMask.height < var307 ? 1.0 : 0.0);
            var var321: Null<Float>;
            if (instant) {
                var v04: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v04 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v04 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }
                var321 = v04;
            } else {
                var321 = cast 0;
            }





            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.gb.alpha; }, function(_setV: Dynamic): Void { this.gb.alpha = cast(_setV, Float); }, null, var311, cast(var321, Float) * 1000.0);
        } else {
            var var343: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox5: UIBox = this.aspects[this.curAspectId].fb.box;
            var var363: Float = var343 + (fbBox5.hei + Std.int(fbBox5.padV * fbBox5.get_pixelScale()) * 2);
            if (this.aspectMask.height < var363 && -(this.aspectFlow.get_outerHeight() - this.aspectMask.height) < newY) {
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
        arg0AspectFlow.posChanged = true;
        arg0AspectFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v05, Float) * 1000.0);
            } else {
                var var435: Float;
                var435 = newY + this.aspects[this.curAspectId].fb.y;
                if (var435 < 0.0 && newY < 0.0) {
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
        arg0AspectFlow.posChanged = true;
        arg0AspectFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v06, Float) * 1000.0);
                }
            }
        }
        var tw7: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var hei2: Int = boxScroller2.hei;
        var var476: Float = boxScroller2.padV * boxScroller2.get_pixelScale();





        _tween = Tweenie.inlineL357(tw7, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei2 + Std.int(var476) * 2) * -(newY / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), 200.0);
    }

    public function onValidate(): Void {
        if (this.selectedAspectId == this.curAspectId) {
            this.resetAspects();
        } else {
            this.onChoose();
        }
    }

    public function resetAspects(): Void {
        var var24: String;
        var kind3: tool.InventItemKind;
        for (i in this.hero.inventory.items.copy()) {
            if (i.isGroup(15)) {
                this.hero.inventory.remove(i);
            }
        }
        this.selectedAspectId = -1;
        this.hero.onEquipedItemsChange(true);
        this.aspectFlow.reflow();
        var var16: HUD = HUD.ME;
        var16.aspectStock.removeChildren();
        for (var8 in var16.game.hero.inventory.items) {
            if (var8._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = var8.kind;
                switch (kind2) {
                    case Weapon(enumParam86):
                        var24 = enumParam86;
                    case Active(enumParam87):
                        var24 = enumParam87;
                    case Talisman(enumParam88):
                        var24 = enumParam88;
                    case BagItem(enumParam89):
                        var24 = enumParam89;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam90):
                        var24 = enumParam90;
                    case PreciousLoot(enumParam91):
                        var24 = enumParam91;
                    case Meta(enumParam92):
                        var24 = enumParam92;
                    case Perk(enumParam93):
                        var24 = enumParam93;
                    case Skin(enumParam94):
                        var24 = enumParam94;
                    case Head(enumParam95):
                        var24 = enumParam95;
                    case Aspect(enumParam96):
                        var24 = enumParam96;
                    case BossRushStatueUnlock(enumParam97):
                        var24 = enumParam97;
                }
                var8._itemData = dataItem.byId.get(var24);
            }
            if (var8._itemData.group == 15) {
                kind3 = var8.kind;
                switch (kind3) {
                    case Weapon(enumParam98):
                        var24 = enumParam98;
                    case Active(enumParam99):
                        var24 = enumParam99;
                    case Talisman(enumParam100):
                        var24 = enumParam100;
                    case BagItem(enumParam101):
                        var24 = enumParam101;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam102):
                        var24 = enumParam102;
                    case PreciousLoot(enumParam103):
                        var24 = enumParam103;
                    case Meta(enumParam104):
                        var24 = enumParam104;
                    case Perk(enumParam105):
                        var24 = enumParam105;
                    case Skin(enumParam106):
                        var24 = enumParam106;
                    case Head(enumParam107):
                        var24 = enumParam107;
                    case Aspect(enumParam108):
                        var24 = enumParam108;
                    case BossRushStatueUnlock(enumParam109):
                        var24 = enumParam109;
                }
                Icon.createItemIcon(var24, var16.aspectStock);
            }
        }
        var16.updateLifeSize(null);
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
        var var67: Int;
        if (libs.Process.CUSTOM_STAGE_WIDTH > 0) {
            var67 = libs.Process.CUSTOM_STAGE_WIDTH;
        } else {
            var67 = hxd.Window.getInstance().get_width();
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        this.aspectMask.width = Std.int(var67 * (cast(v02, Float) * 0.01));
        var var18: Int = Std.int(this.get_pixelScale() * 180.0);
        this.aspectMask.height = var18;
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.aspectMask.height * 0.9);
        var boxScroller2: ui.UIBox = this.boxScroller;
        var boxScroller3: ui.UIBox = this.boxScroller;
        var var92: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
        boxScroller2.posChanged = true;
        boxScroller2.x = var92;
        boxScroller2.posChanged = true;
        boxScroller2.y = this.aspectMask.height * 0.05;
        var sliderScroller2: libs.heaps.slib.HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: libs.heaps.slib.HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: ui.UIBox = this.boxScroller;
        var var116: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var116;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        var aspectMaskWidth: Int = this.aspectMask.width;
        this.aspectInter.width = aspectMaskWidth;
        var aspectMaskHeight: Int = this.aspectMask.height;
        this.aspectInter.height = aspectMaskHeight;
        var aspectFlow2: h2d.Flow = this.aspectFlow;
        var boxScroller5: ui.UIBox = this.boxScroller;
        var var146: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
        aspectFlow2.posChanged = true;
        aspectFlow2.x = var146;
        this.aspectFlow.reflow();
        this.fbMain.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var158: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = var158;
        this.title.onResize();
        this.warning.onResize();
        var line3: libs.heaps.slib.HSprite = this.line;
        var var169: Int = this.aspectMask.width - Std.int(this.get_pixelScale() * 12.0);
        var line2: libs.heaps.slib.HSprite = this.line;
        var var47: h2d.col.IPoint;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: libs.heaps.slib.SpriteLib.FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var47 = new h2d.col.IPoint();
            var pivot2: libs.heaps.slib.SpritePivot = line2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                var47.x = -Std.int(line2.pivot.coordX + realX2);
                var47.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                var pivot3: libs.heaps.slib.SpritePivot;
                pivot3 = line2.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    var47.x = -Std.int(realWid2 * line2.pivot.centerFactorX + realX2);
                    var47.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            var47 = new h2d.col.IPoint();
            var pivot4: libs.heaps.slib.SpritePivot = line2.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                var47.x = -Std.int(line2.pivot.coordX);
                var47.y = -Std.int(line2.pivot.coordY);
            } else {
                var pivot5: libs.heaps.slib.SpritePivot;
                pivot5 = line2.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    var47.x = -Std.int(rawTileWidth * line2.pivot.centerFactorX);
                    var47.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = var47.x;
        line2.rawTile.dy = var47.y;
        line3.posChanged = true;
        line3.scaleX = var169 / line2.rawTile.width;
        var line4: libs.heaps.slib.HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain2: ui.FlowBox = this.fbMain;
        var var246: Int;
        if (libs.Process.CUSTOM_STAGE_WIDTH > 0) {
            var246 = libs.Process.CUSTOM_STAGE_WIDTH;
        } else {
            var246 = hxd.Window.getInstance().get_width();
        }
        var fbMainBox: ui.UIBox = this.fbMain.box;
        var var262: Float = Std.int(var246 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.get_pixelScale()) * 2)) >> 1;
        var var273: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.get_outerHeight()) * 0.5;
        fbMain2.posChanged = true;
        fbMain2.x = var262;
        fbMain2.posChanged = true;
        fbMain2.y = var273;
        var gb2: libs.heaps.slib.HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.get_pixelScale());
        gb2.posChanged = true;
        gb2.x = pixelScale3;
        var gb3: libs.heaps.slib.HSprite = this.gb;
        gb3.posChanged = true;
        gb3.y = this.aspectMask.height;
        var gb4: libs.heaps.slib.HSprite = this.gb;
        var aspectMaskWidth2: Int = this.aspectMask.width;
        var gb5: libs.heaps.slib.HSprite = this.gb;
        var var305: h2d.col.IPoint;
        if (!gb5.destroyed && gb5.lib != null && gb5.groupName != null && gb5.frameData != null) {
            var frameData3: libs.heaps.slib.SpriteLib.FrameData = gb5.frameData;
            gb5.rawTile.setPosition(frameData3.x, frameData3.y);
            gb5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var305 = new h2d.col.IPoint();
            var pivot6: libs.heaps.slib.SpritePivot = gb5.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                var305.x = -Std.int(gb5.pivot.coordX + realX3);
                var305.y = -Std.int(gb5.pivot.coordY + realY3);
            } else {
                var pivot7: libs.heaps.slib.SpritePivot;
                pivot7 = gb5.pivot;
                if (!pivot7.isUndefined && pivot7.usingFactor) {
                    var305.x = -Std.int(realWid3 * gb5.pivot.centerFactorX + realX3);
                    var305.y = -Std.int(realHei3 * gb5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gb5.rawTile.width;
            var rawTileHeight2: Float = gb5.rawTile.height;
            var305 = new h2d.col.IPoint();
            var pivot8: libs.heaps.slib.SpritePivot = gb5.pivot;
            if (!pivot8.isUndefined && !pivot8.usingFactor) {
                var305.x = -Std.int(gb5.pivot.coordX);
                var305.y = -Std.int(gb5.pivot.coordY);
            } else {
                var pivot9: libs.heaps.slib.SpritePivot;
                pivot9 = gb5.pivot;
                if (!pivot9.isUndefined && pivot9.usingFactor) {
                    var305.x = -Std.int(rawTileWidth2 * gb5.pivot.centerFactorX);
                    var305.y = -Std.int(rawTileHeight2 * gb5.pivot.centerFactorY);
                }
            }
        }
        gb5.rawTile.dx = var305.x;
        gb5.rawTile.dy = var305.y;
        gb4.posChanged = true;
        gb4.scaleY = aspectMaskWidth2 / gb5.rawTile.height;
        var gb6: libs.heaps.slib.HSprite = this.gb;
        var var373: Float = this.get_pixelScale() * 0.15;
        gb6.posChanged = true;
        gb6.scaleX = var373;
        var gt2: libs.heaps.slib.HSprite = this.gt;
        var var378: Float = this.get_pixelScale() * 0.15;
        gt2.posChanged = true;
        gt2.scaleX = var378;
        var gt3: libs.heaps.slib.HSprite = this.gt;
        var aspectMaskWidth3: Int = this.aspectMask.width;
        var gt4: libs.heaps.slib.HSprite = this.gt;
        var var401: h2d.col.IPoint;
        if (!gt4.destroyed && gt4.lib != null && gt4.groupName != null && gt4.frameData != null) {
            var frameData4: libs.heaps.slib.SpriteLib.FrameData = gt4.frameData;
            gt4.rawTile.setPosition(frameData4.x, frameData4.y);
            gt4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var401 = new h2d.col.IPoint();
            var pivot10: libs.heaps.slib.SpritePivot = gt4.pivot;
            if (!pivot10.isUndefined && !pivot10.usingFactor) {
                var401.x = -Std.int(gt4.pivot.coordX + realX4);
                var401.y = -Std.int(gt4.pivot.coordY + realY4);
            } else {
                var pivot11: libs.heaps.slib.SpritePivot;
                pivot11 = gt4.pivot;
                if (!pivot11.isUndefined && pivot11.usingFactor) {
                    var401.x = -Std.int(realWid4 * gt4.pivot.centerFactorX + realX4);
                    var401.y = -Std.int(realHei4 * gt4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = gt4.rawTile.width;
            var rawTileHeight3: Float = gt4.rawTile.height;
            var401 = new h2d.col.IPoint();
            var pivot12: libs.heaps.slib.SpritePivot = gt4.pivot;
            if (!pivot12.isUndefined && !pivot12.usingFactor) {
                var401.x = -Std.int(gt4.pivot.coordX);
                var401.y = -Std.int(gt4.pivot.coordY);
            } else {
                var pivot13: libs.heaps.slib.SpritePivot;
                pivot13 = gt4.pivot;
                if (!pivot13.isUndefined && pivot13.usingFactor) {
                    var401.x = -Std.int(rawTileWidth3 * gt4.pivot.centerFactorX);
                    var401.y = -Std.int(rawTileHeight3 * gt4.pivot.centerFactorY);
                }
            }
        }
        gt4.rawTile.dx = var401.x;
        gt4.rawTile.dy = var401.y;
        gt3.posChanged = true;
        gt3.scaleY = aspectMaskWidth3 / gt4.rawTile.height;
        var gt5: libs.heaps.slib.HSprite = this.gt;
        gt5.posChanged = true;
        gt5.x = this.aspectMask.width;
        var gt6: libs.heaps.slib.HSprite = this.gt;
        var pixelScale4: Int = Std.int(this.get_pixelScale());
        gt6.posChanged = true;
        gt6.y = -pixelScale4;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale5: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale5;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale5;
        this.select(this.curAspectId, true);
    }

    public override function update(): Void {
        if (this.controller != null) {
            var var165: Bool;
            if (this.curAspectId < this.aspects.length - 1) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var var160: Bool;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent2: tool.Controller;
                    parent2 = controller4.parent;
                    var var140: Bool;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[12]) && !parent2.padIsDown(parent2.get_bindings().padB[12]) && !parent2.padIsDown(parent2.get_bindings().padC[12])) {
                        var var106: Int;
                        var106 = parent2.get_bindings().primary[12];
                        var var114: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var106 >= 0 ? hxd.Key.isDown(var106) : false);
                        var var19: Bool;
                        if (!var114) {
                            var var118: Int;
                            var118 = parent2.get_bindings().secondary[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var118 >= 0) {
                                var19 = hxd.Key.isDown(var118);
                            } else {
                                var19 = false;
                            }
                        } else {
                            var19 = true;
                        }
                        if (!var19) {
                            var var130: Int;
                            var130 = parent2.get_bindings().third[12];
                            var var21: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var130 >= 0 ? hxd.Key.isDown(var130) : false);
                            var140 = var21;
                        } else {
                            var140 = true;
                        }
                    } else {
                        var140 = true;
                    }
                    var160 = var140 || parent2.padIsDown(parent2.defaultInputsForDir(12)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(12)[1]);
                } else {
                    var160 = false;
                }
                var165 = var160 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller5.parent;
                    var var245: Bool;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[12]) && !parent3.padIsPressed(parent3.get_bindings().padB[12]) && !parent3.padIsPressed(parent3.get_bindings().padC[12])) {
                        var var207: Int;
                        var207 = parent3.get_bindings().primary[12];
                        var var217: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0 ? hxd.Key.isPressed(var207) : false);
                        var var231: Bool;
                        if (!var217) {
                            var var221: Int;
                            var221 = parent3.get_bindings().secondary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var221 >= 0) {
                                var231 = hxd.Key.isPressed(var221);
                            } else {
                                var231 = false;
                            }
                        } else {
                            var231 = true;
                        }
                        if (!var231) {
                            var var235: Int;
                            var235 = parent3.get_bindings().third[12];
                            var var24: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var235 >= 0 ? hxd.Key.isPressed(var235) : false);
                            var245 = var24;
                        } else {
                            var245 = true;
                        }
                    } else {
                        var245 = true;
                    }
                    var165 = var245 || parent3.padIsPressed(parent3.defaultInputsForDir(12)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(12)[1]);
                } else {
                    var165 = false;
                }
            }
            if (var165) {
                var var267: Bool;
                var267 = Math.isNaN(this.cpBaseX);
                if (!var267) {
                    var fb2: FlowBox;
                    fb2 = this.aspects[this.curAspectId].fb;
                    fb2.posChanged = true;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId + 1);
                var cd2: Cooldown;
                cd2 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, false, null);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var var482: Bool;
            if (this.curAspectId > 0) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var475: Bool;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller6.parent;
                    var var455: Bool;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                        var var416: Int;
                        var416 = parent4.get_bindings().primary[10];
                        var var426: Bool = (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var416 >= 0 ? hxd.Key.isDown(var416) : false);
                        var var440: Bool;
                        if (!var426) {
                            var var430: Int;
                            var430 = parent4.get_bindings().secondary[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var430 >= 0) {
                                var440 = hxd.Key.isDown(var430);
                            } else {
                                var440 = false;
                            }
                        } else {
                            var440 = true;
                        }
                        if (!var440) {
                            var var444: Int;
                            var444 = parent4.get_bindings().third[10];
                            var var454: Bool = (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var444 >= 0 ? hxd.Key.isDown(var444) : false);
                            var455 = var454;
                        } else {
                            var455 = true;
                        }
                    } else {
                        var455 = true;
                    }
                    var475 = var455 || parent4.padIsDown(parent4.defaultInputsForDir(10)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(10)[1]);
                } else {
                    var475 = false;
                }
                var482 = var475 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller7.parent;
                    var var562: Bool;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                        var var524: Int;
                        var524 = parent5.get_bindings().primary[10];
                        var var534: Bool = (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var524 >= 0 ? hxd.Key.isPressed(var524) : false);
                        var var548: Bool;
                        if (!var534) {
                            var var538: Int;
                            var538 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var538 >= 0) {
                                var548 = hxd.Key.isPressed(var538);
                            } else {
                                var548 = false;
                            }
                        } else {
                            var548 = true;
                        }
                        if (!var548) {
                            var var552: Int;
                            var552 = parent5.get_bindings().third[10];
                            var var40: Bool = (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var552 >= 0 ? hxd.Key.isPressed(var552) : false);
                            var562 = var40;
                        } else {
                            var562 = true;
                        }
                    } else {
                        var562 = true;
                    }
                    var482 = var562 || parent5.padIsPressed(parent5.defaultInputsForDir(10)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var482 = false;
                }
            }
            if (var482) {
                var var584: Bool;
                var584 = Math.isNaN(this.cpBaseX);
                if (!var584) {
                    var fb3: FlowBox;
                    fb3 = this.aspects[this.curAspectId].fb;
                    fb3.posChanged = true;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId - 1);
                var cd4: Cooldown;
                cd4 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, false, null);
                var cd5: Cooldown;
                cd5 = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var var805: Bool;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller8.parent;
                var var785: Bool;
                if (!parent6.padIsDown(parent6.get_bindings().padA[12]) && !parent6.padIsDown(parent6.get_bindings().padB[12]) && !parent6.padIsDown(parent6.get_bindings().padC[12])) {
                    var var746: Int;
                    var746 = parent6.get_bindings().primary[12];
                    var var756: Bool = (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var746 >= 0 ? hxd.Key.isDown(var746) : false);
                    var var770: Bool;
                    if (!var756) {
                        var var760: Int;
                        var760 = parent6.get_bindings().secondary[12];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var760 >= 0) {
                            var770 = hxd.Key.isDown(var760);
                        } else {
                            var770 = false;
                        }
                    } else {
                        var770 = true;
                    }
                    if (!var770) {
                        var var774: Int;
                        var774 = parent6.get_bindings().third[12];
                        var var784: Bool = (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var774 >= 0 ? hxd.Key.isDown(var774) : false);
                        var785 = var784;
                    } else {
                        var785 = true;
                    }
                } else {
                    var785 = true;
                }
                var805 = var785 || parent6.padIsDown(parent6.defaultInputsForDir(12)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(12)[1]);
            } else {
                var805 = false;
            }
            var var907: Bool;
            if (!var805) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var904: Bool;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent7: tool.Controller;
                    parent7 = controller2.parent;
                    var var884: Bool;
                    if (!parent7.padIsDown(parent7.get_bindings().padA[10]) && !parent7.padIsDown(parent7.get_bindings().padB[10]) && !parent7.padIsDown(parent7.get_bindings().padC[10])) {
                        var var847: Int;
                        var847 = parent7.get_bindings().primary[10];
                        var var857: Bool = (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var847 >= 0 ? hxd.Key.isDown(var847) : false);
                        var var870: Bool;
                        if (!var857) {
                            var var861: Int;
                            var861 = parent7.get_bindings().secondary[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var861 >= 0) {
                                var870 = hxd.Key.isDown(var861);
                            } else {
                                var870 = false;
                            }
                        } else {
                            var870 = true;
                        }
                        if (!var870) {
                            var var874: Int;
                            var874 = parent7.get_bindings().third[10];
                            var var43: Bool = (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var874 >= 0 ? hxd.Key.isDown(var874) : false);
                            var884 = var43;
                        } else {
                            var884 = true;
                        }
                    } else {
                        var884 = true;
                    }
                    var904 = var884 || parent7.padIsDown(parent7.defaultInputsForDir(10)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(10)[1]);
                } else {
                    var904 = false;
                }
                var907 = !var904;
            } else {
                var907 = false;
            }
            if (var907) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (var914 in cd6.cdList) {
                    if (var914.k == 218103808) {
                        var cdList2: Array<CdInst>;
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var914);
                        var914.frames = 0.0;
                        var914.cb = null;
                        var k2: Int;
                        k2 = var914.k;
                        cd6.fastCheck.remove(var914.k);
                        break;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var1004: Bool;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                var parent8: tool.Controller;
                parent8 = controller9.parent;
                if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                    var var966: Int;
                    var966 = parent8.get_bindings().primary[14];
                    var var976: Bool = (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var966 >= 0 ? hxd.Key.isPressed(var966) : false);
                    var var990: Bool;
                    if (!var976) {
                        var var980: Int;
                        var980 = parent8.get_bindings().secondary[14];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var980 >= 0) {
                            var990 = hxd.Key.isPressed(var980);
                        } else {
                            var990 = false;
                        }
                    } else {
                        var990 = true;
                    }
                    if (!var990) {
                        var var994: Int;
                        var994 = parent8.get_bindings().third[14];
                        var var45: Bool = (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var994 >= 0 ? hxd.Key.isPressed(var994) : false);
                        var1004 = var45;
                    } else {
                        var1004 = true;
                    }
                } else {
                    var1004 = true;
                }
            } else {
                var1004 = false;
            }
            if (var1004) {
                this.onValidate();
            } else {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var var1085: Bool;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent9: tool.Controller;
                    parent9 = controller3.parent;
                    if (!parent9.padIsPressed(parent9.get_bindings().padA[16]) && !parent9.padIsPressed(parent9.get_bindings().padB[16]) && !parent9.padIsPressed(parent9.get_bindings().padC[16])) {
                        var var1048: Int;
                        var1048 = parent9.get_bindings().primary[16];
                        var var1058: Bool = (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1048 >= 0 ? hxd.Key.isPressed(var1048) : false);
                        var var1071: Bool;
                        if (!var1058) {
                            var var1062: Int;
                            var1062 = parent9.get_bindings().secondary[16];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1062 >= 0) {
                                var1071 = hxd.Key.isPressed(var1062);
                            } else {
                                var1071 = false;
                            }
                        } else {
                            var1071 = true;
                        }
                        if (!var1071) {
                            var var1075: Int;
                            var1075 = parent9.get_bindings().third[16];
                            var var48: Bool = (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1075 >= 0 ? hxd.Key.isPressed(var1075) : false);
                            var1085 = var48;
                        } else {
                            var1085 = true;
                        }
                    } else {
                        var1085 = true;
                    }
                } else {
                    var1085 = false;
                }
                if (var1085) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    if (Std.is(this.source, en.inter.npc.AspectMaster)) {
                        (cast this.source : en.inter.npc.AspectMaster).selectedAspectId = this.selectedAspectId;
                    }
                    var tw2: Tweenie;
                    tw2 = this.tw;
                    

                    
                    

                    

                    tw2.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                    var tw3: Tweenie;
                    tw3 = this.tw;
                    

                    
                    

                    

                    var fbMainY: Float;
                    fbMainY = this.fbMain.y;
                    var var1108: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                    tw3.create_(function(): Dynamic { return this.fbMain.y; }, function(var1: Dynamic) {
        var arg0FbMain: FlowBox = this.fbMain;
        arg0FbMain.posChanged = true;
        arg0FbMain.y = cast(var1, Float);
    }, null, fbMainY - var1108, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
        var var15: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var19: Float = 0.2 * Math.cos(var15 * cast(v02, Float));
        this.selection.alpha = 0.8 + var19;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }
}
