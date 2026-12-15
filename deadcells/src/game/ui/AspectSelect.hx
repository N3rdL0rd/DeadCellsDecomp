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
        var var91: ((Dynamic, Dynamic) -> Int);
        var var361: Int;
        var var120: (Void -> Float);
        var var122: ((Float) -> Void);
        var var375: Int;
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
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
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
        var50[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var50[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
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
        var hSprite3: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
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
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, this.aspectFlow);
        this.aspectFlow.getProperties(this.selection).set_isAbsolute(true);
        var var210: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (var87 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
            if (var87.group == 15 && pr.Game.ME.user.itemMeta.hasUnlockedItem(var87.id)) {
                var210.push(var87);
            }
        }
        var aspectItems: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = var210;
        if (((a, b) -> Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null))) == null) {
            var91 = null;
        } else {
            var91 = (a, b) -> Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null));
        }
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
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", var228, null);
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
        var hSprite4: HSprite = new HSprite(Assets.ui, "gradientTop", var282, null);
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var361 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var361 = hxd.Window.getInstance().get_height();
        }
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
        var122 = var121;
        var fbMainY: Float = this.fbMain.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var375 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var375 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var120, var122, null, fbMainY + var375, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
    };
    }

    public function addaspect(ii: tool.InventItem): Void {
        var var22: String = "";
        var langT: GetText;
        var iiKind2: tool.InventItemKind;
        var onlyName: String;
        var var231: String;
        var var37: String = "";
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
        var var38: String = "";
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
        var var39: String = "";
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
            var var23: String = "Legendary";
            if (ii.hasAffix("Legendary")) {
                langT = Lang.t;
                iiKind2 = ii.kind;
                switch (iiKind2) {
                    case Weapon(_):
                        onlyName = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var231 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var231 = "";
                        }
                        var37 = (onlyName : LocaleString).add(var231);
                    case Active(_):
                        onlyName2 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var239 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var239 = "";
                        }
                        var37 = (onlyName2 : LocaleString).add(var239);
                    case Talisman(_):
                        onlyName3 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var248 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var248 = "";
                        }
                        var37 = (onlyName3 : LocaleString).add(var248);
                    case BagItem(_):
                        onlyName4 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var257 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var257 = "";
                        }
                        var37 = (onlyName4 : LocaleString).add(var257);
                    case __D_Passive:
                        var37 = "";
                    case Consumable(_):
                        onlyName5 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var267 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var267 = "";
                        }
                        var37 = (onlyName5 : LocaleString).add(var267);
                    case PreciousLoot(_):
                        onlyName6 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var276 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var276 = "";
                        }
                        var37 = (onlyName6 : LocaleString).add(var276);
                    case Meta(_):
                        onlyName7 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var285 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var285 = "";
                        }
                        var37 = (onlyName7 : LocaleString).add(var285);
                    case Perk(_):
                        onlyName8 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var294 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var294 = "";
                        }
                        var37 = (onlyName8 : LocaleString).add(var294);
                    case Skin(_):
                        onlyName9 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var303 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var303 = "";
                        }
                        var37 = (onlyName9 : LocaleString).add(var303);
                    case Head(_):
                        onlyName10 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var312 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var312 = "";
                        }
                        var37 = (onlyName10 : LocaleString).add(var312);
                    case Aspect(_):
                        onlyName11 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var321 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var321 = "";
                        }
                        var37 = (onlyName11 : LocaleString).add(var321);
                    case BossRushStatueUnlock(_):
                        onlyName12 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var330 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var330 = "";
                        }
                        var37 = (onlyName12 : LocaleString).add(var330);
                }
                var23 = langT.untranslated("{" + var37 + "@LE}");
            } else {
                if (ii.hasAffix("Colorless")) {
                    langT2 = Lang.t;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(_):
                            onlyName13 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var348 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var348 = "";
                            }
                            var38 = (onlyName13 : LocaleString).add(var348);
                        case Active(_):
                            onlyName14 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var356 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var356 = "";
                            }
                            var38 = (onlyName14 : LocaleString).add(var356);
                        case Talisman(_):
                            onlyName15 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var365 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var365 = "";
                            }
                            var38 = (onlyName15 : LocaleString).add(var365);
                        case BagItem(_):
                            onlyName16 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var374 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var374 = "";
                            }
                            var38 = (onlyName16 : LocaleString).add(var374);
                        case __D_Passive:
                            var38 = "";
                        case Consumable(_):
                            onlyName17 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var384 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var384 = "";
                            }
                            var38 = (onlyName17 : LocaleString).add(var384);
                        case PreciousLoot(_):
                            onlyName18 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var393 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var393 = "";
                            }
                            var38 = (onlyName18 : LocaleString).add(var393);
                        case Meta(_):
                            onlyName19 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var402 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var402 = "";
                            }
                            var38 = (onlyName19 : LocaleString).add(var402);
                        case Perk(_):
                            onlyName20 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var411 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var411 = "";
                            }
                            var38 = (onlyName20 : LocaleString).add(var411);
                        case Skin(_):
                            onlyName21 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var420 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var420 = "";
                            }
                            var38 = (onlyName21 : LocaleString).add(var420);
                        case Head(_):
                            onlyName22 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var429 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var429 = "";
                            }
                            var38 = (onlyName22 : LocaleString).add(var429);
                        case Aspect(_):
                            onlyName23 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var438 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var438 = "";
                            }
                            var38 = (onlyName23 : LocaleString).add(var438);
                        case BossRushStatueUnlock(_):
                            onlyName24 = ii.getOnlyName(false);
                            if (ii.hasLevels()) {
                                var447 = (" " : LocaleString).add(ii.getNameSuffix());
                            } else {
                                var447 = "";
                            }
                            var38 = (onlyName24 : LocaleString).add(var447);
                    }
                    var23 = langT2.untranslated("{" + var38 + "@CL}");
                } else {
                    if (null == null) {
                        if (ii._itemData == null) {
                            dataItem = Data.item;
                            iiKind4 = ii.kind;
                            switch (iiKind4) {
                                case Weapon(var456):
                                    var38 = var456;
                                    var37 = var456;
                                case Active(var457):
                                    var38 = var457;
                                    var37 = var457;
                                case Talisman(var458):
                                    var38 = var458;
                                    var37 = var458;
                                case BagItem(var459):
                                    var38 = var459;
                                    var37 = var459;
                                case __D_Passive:
                                    var37 = null;
                                case Consumable(var461):
                                    var38 = var461;
                                    var37 = var461;
                                case PreciousLoot(var462):
                                    var38 = var462;
                                    var37 = var462;
                                case Meta(var463):
                                    var38 = var463;
                                    var37 = var463;
                                case Perk(var464):
                                    var38 = var464;
                                    var37 = var464;
                                case Skin(var465):
                                    var38 = var465;
                                    var37 = var465;
                                case Head(var466):
                                    var38 = var466;
                                    var37 = var466;
                                case Aspect(var467):
                                    var38 = var467;
                                    var37 = var467;
                                case BossRushStatueUnlock(var468):
                                    var38 = var468;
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
                            dataItem2 = Data.item;
                            iiKind5 = ii.kind;
                            switch (iiKind5) {
                                case Weapon(var476):
                                    var38 = var476;
                                    var37 = var476;
                                case Active(var477):
                                    var38 = var477;
                                    var37 = var477;
                                case Talisman(var478):
                                    var38 = var478;
                                    var37 = var478;
                                case BagItem(var479):
                                    var38 = var479;
                                    var37 = var479;
                                case __D_Passive:
                                    var37 = null;
                                case Consumable(var481):
                                    var38 = var481;
                                    var37 = var481;
                                case PreciousLoot(var482):
                                    var38 = var482;
                                    var37 = var482;
                                case Meta(var483):
                                    var38 = var483;
                                    var37 = var483;
                                case Perk(var484):
                                    var38 = var484;
                                    var37 = var484;
                                case Skin(var485):
                                    var38 = var485;
                                    var37 = var485;
                                case Head(var486):
                                    var38 = var486;
                                    var37 = var486;
                                case Aspect(var487):
                                    var38 = var487;
                                    var37 = var487;
                                case BossRushStatueUnlock(var488):
                                    var38 = var488;
                                    var37 = var488;
                            }
                            ii._itemData = dataItem2.byId.get(var37);
                        }
                        tier12 = ii._itemData.tier1;
                        if (ii.hasAffix("Legendary")) {
                            langT3 = Lang.t;
                            iiKind6 = ii.kind;
                            switch (iiKind6) {
                                case Weapon(_):
                                    onlyName25 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var504 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var504 = "";
                                    }
                                    var39 = (onlyName25 : LocaleString).add(var504);
                                case Active(_):
                                    onlyName26 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var512 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var512 = "";
                                    }
                                    var39 = (onlyName26 : LocaleString).add(var512);
                                case Talisman(_):
                                    onlyName27 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var521 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var521 = "";
                                    }
                                    var39 = (onlyName27 : LocaleString).add(var521);
                                case BagItem(_):
                                    onlyName28 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var530 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var530 = "";
                                    }
                                    var39 = (onlyName28 : LocaleString).add(var530);
                                case __D_Passive:
                                    var39 = "";
                                case Consumable(_):
                                    onlyName29 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var540 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var540 = "";
                                    }
                                    var39 = (onlyName29 : LocaleString).add(var540);
                                case PreciousLoot(_):
                                    onlyName30 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var549 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var549 = "";
                                    }
                                    var39 = (onlyName30 : LocaleString).add(var549);
                                case Meta(_):
                                    onlyName31 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var558 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var558 = "";
                                    }
                                    var39 = (onlyName31 : LocaleString).add(var558);
                                case Perk(_):
                                    onlyName32 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var567 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var567 = "";
                                    }
                                    var39 = (onlyName32 : LocaleString).add(var567);
                                case Skin(_):
                                    onlyName33 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var576 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var576 = "";
                                    }
                                    var39 = (onlyName33 : LocaleString).add(var576);
                                case Head(_):
                                    onlyName34 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var585 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var585 = "";
                                    }
                                    var39 = (onlyName34 : LocaleString).add(var585);
                                case Aspect(_):
                                    onlyName35 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var594 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var594 = "";
                                    }
                                    var39 = (onlyName35 : LocaleString).add(var594);
                                case BossRushStatueUnlock(_):
                                    onlyName36 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var603 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var603 = "";
                                    }
                                    var39 = (onlyName36 : LocaleString).add(var603);
                            }
                            var23 = langT3.untranslated("{" + var39 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                langT4 = Lang.t;
                                iiKind7 = ii.kind;
                                switch (iiKind7) {
                                    case Weapon(_):
                                        onlyName37 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var621 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var621 = "";
                                        }
                                        var39 = (onlyName37 : LocaleString).add(var621);
                                    case Active(_):
                                        onlyName38 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var630 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var630 = "";
                                        }
                                        var39 = (onlyName38 : LocaleString).add(var630);
                                    case Talisman(_):
                                        onlyName39 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var639 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var639 = "";
                                        }
                                        var39 = (onlyName39 : LocaleString).add(var639);
                                    case BagItem(_):
                                        onlyName40 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var648 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var648 = "";
                                        }
                                        var39 = (onlyName40 : LocaleString).add(var648);
                                    case __D_Passive:
                                        var39 = "";
                                    case Consumable(_):
                                        onlyName41 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var658 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var658 = "";
                                        }
                                        var39 = (onlyName41 : LocaleString).add(var658);
                                    case PreciousLoot(_):
                                        onlyName42 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var667 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var667 = "";
                                        }
                                        var39 = (onlyName42 : LocaleString).add(var667);
                                    case Meta(_):
                                        onlyName43 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var676 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var676 = "";
                                        }
                                        var39 = (onlyName43 : LocaleString).add(var676);
                                    case Perk(_):
                                        onlyName44 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var685 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var685 = "";
                                        }
                                        var39 = (onlyName44 : LocaleString).add(var685);
                                    case Skin(_):
                                        onlyName45 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var694 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var694 = "";
                                        }
                                        var39 = (onlyName45 : LocaleString).add(var694);
                                    case Head(_):
                                        onlyName46 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var703 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var703 = "";
                                        }
                                        var39 = (onlyName46 : LocaleString).add(var703);
                                    case Aspect(_):
                                        onlyName47 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var712 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var712 = "";
                                        }
                                        var39 = (onlyName47 : LocaleString).add(var712);
                                    case BossRushStatueUnlock(_):
                                        onlyName48 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var721 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var721 = "";
                                        }
                                        var39 = (onlyName48 : LocaleString).add(var721);
                                }
                                var23 = langT4.untranslated("{" + var39 + "@CL}");
                            } else {
                                if (tier12 == null) {
                                    if (ii._itemData == null) {
                                        dataItem3 = Data.item;
                                        iiKind8 = ii.kind;
                                        switch (iiKind8) {
                                            case Weapon(var733):
                                                var39 = var733;
                                                var38 = var733;
                                            case Active(var734):
                                                var39 = var734;
                                                var38 = var734;
                                            case Talisman(var735):
                                                var39 = var735;
                                                var38 = var735;
                                            case BagItem(var736):
                                                var39 = var736;
                                                var38 = var736;
                                            case __D_Passive:
                                                var38 = null;
                                            case Consumable(var738):
                                                var39 = var738;
                                                var38 = var738;
                                            case PreciousLoot(var739):
                                                var39 = var739;
                                                var38 = var739;
                                            case Meta(var740):
                                                var39 = var740;
                                                var38 = var740;
                                            case Perk(var741):
                                                var39 = var741;
                                                var38 = var741;
                                            case Skin(var742):
                                                var39 = var742;
                                                var38 = var742;
                                            case Head(var743):
                                                var39 = var743;
                                                var38 = var743;
                                            case Aspect(var744):
                                                var39 = var744;
                                                var38 = var744;
                                            case BossRushStatueUnlock(var745):
                                                var39 = var745;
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
                                        dataItem4 = Data.item;
                                        iiKind9 = ii.kind;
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
                                        langT5 = Lang.t;
                                        iiKind10 = ii.kind;
                                        switch (iiKind10) {
                                            case Weapon(_):
                                                onlyName49 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var785 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var785 = "";
                                                }
                                                var39 = (onlyName49 : LocaleString).add(var785);
                                            case Active(_):
                                                onlyName50 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var794 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var794 = "";
                                                }
                                                var39 = (onlyName50 : LocaleString).add(var794);
                                            case Talisman(_):
                                                onlyName51 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var803 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var803 = "";
                                                }
                                                var39 = (onlyName51 : LocaleString).add(var803);
                                            case BagItem(_):
                                                onlyName52 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var812 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var812 = "";
                                                }
                                                var39 = (onlyName52 : LocaleString).add(var812);
                                            case __D_Passive:
                                                var39 = "";
                                            case Consumable(_):
                                                onlyName53 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var822 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var822 = "";
                                                }
                                                var39 = (onlyName53 : LocaleString).add(var822);
                                            case PreciousLoot(_):
                                                onlyName54 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var831 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var831 = "";
                                                }
                                                var39 = (onlyName54 : LocaleString).add(var831);
                                            case Meta(_):
                                                onlyName55 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var840 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var840 = "";
                                                }
                                                var39 = (onlyName55 : LocaleString).add(var840);
                                            case Perk(_):
                                                onlyName56 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var849 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var849 = "";
                                                }
                                                var39 = (onlyName56 : LocaleString).add(var849);
                                            case Skin(_):
                                                onlyName57 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var858 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var858 = "";
                                                }
                                                var39 = (onlyName57 : LocaleString).add(var858);
                                            case Head(_):
                                                onlyName58 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var867 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var867 = "";
                                                }
                                                var39 = (onlyName58 : LocaleString).add(var867);
                                            case Aspect(_):
                                                onlyName59 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var876 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var876 = "";
                                                }
                                                var39 = (onlyName59 : LocaleString).add(var876);
                                            case BossRushStatueUnlock(_):
                                                onlyName60 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var885 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var885 = "";
                                                }
                                                var39 = (onlyName60 : LocaleString).add(var885);
                                        }
                                        var23 = langT5.untranslated("{" + var39 + "@BR}");
                                    } else {
                                        if (tier12 == "Tactic") {
                                            langT6 = Lang.t;
                                            iiKind11 = ii.kind;
                                            switch (iiKind11) {
                                                case Weapon(_):
                                                    onlyName61 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var903 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var903 = "";
                                                    }
                                                    var39 = (onlyName61 : LocaleString).add(var903);
                                                case Active(_):
                                                    onlyName62 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var912 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var912 = "";
                                                    }
                                                    var39 = (onlyName62 : LocaleString).add(var912);
                                                case Talisman(_):
                                                    onlyName63 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var921 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var921 = "";
                                                    }
                                                    var39 = (onlyName63 : LocaleString).add(var921);
                                                case BagItem(_):
                                                    onlyName64 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var930 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var930 = "";
                                                    }
                                                    var39 = (onlyName64 : LocaleString).add(var930);
                                                case __D_Passive:
                                                    var39 = "";
                                                case Consumable(_):
                                                    onlyName65 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var940 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var940 = "";
                                                    }
                                                    var39 = (onlyName65 : LocaleString).add(var940);
                                                case PreciousLoot(_):
                                                    onlyName66 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var949 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var949 = "";
                                                    }
                                                    var39 = (onlyName66 : LocaleString).add(var949);
                                                case Meta(_):
                                                    onlyName67 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var958 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var958 = "";
                                                    }
                                                    var39 = (onlyName67 : LocaleString).add(var958);
                                                case Perk(_):
                                                    onlyName68 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var967 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var967 = "";
                                                    }
                                                    var39 = (onlyName68 : LocaleString).add(var967);
                                                case Skin(_):
                                                    onlyName69 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var976 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var976 = "";
                                                    }
                                                    var39 = (onlyName69 : LocaleString).add(var976);
                                                case Head(_):
                                                    onlyName70 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var985 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var985 = "";
                                                    }
                                                    var39 = (onlyName70 : LocaleString).add(var985);
                                                case Aspect(_):
                                                    onlyName71 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var994 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var994 = "";
                                                    }
                                                    var39 = (onlyName71 : LocaleString).add(var994);
                                                case BossRushStatueUnlock(_):
                                                    onlyName72 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1003 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1003 = "";
                                                    }
                                                    var39 = (onlyName72 : LocaleString).add(var1003);
                                            }
                                            var23 = langT6.untranslated("{" + var39 + "@TA}");
                                        } else {
                                            if (tier12 == "Survival") {
                                                langT7 = Lang.t;
                                                iiKind12 = ii.kind;
                                                switch (iiKind12) {
                                                    case Weapon(_):
                                                        onlyName73 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1021 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1021 = "";
                                                        }
                                                        var39 = (onlyName73 : LocaleString).add(var1021);
                                                    case Active(_):
                                                        onlyName74 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1030 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1030 = "";
                                                        }
                                                        var39 = (onlyName74 : LocaleString).add(var1030);
                                                    case Talisman(_):
                                                        onlyName75 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1039 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1039 = "";
                                                        }
                                                        var39 = (onlyName75 : LocaleString).add(var1039);
                                                    case BagItem(_):
                                                        onlyName76 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1048 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1048 = "";
                                                        }
                                                        var39 = (onlyName76 : LocaleString).add(var1048);
                                                    case __D_Passive:
                                                        var39 = "";
                                                    case Consumable(_):
                                                        onlyName77 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1058 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1058 = "";
                                                        }
                                                        var39 = (onlyName77 : LocaleString).add(var1058);
                                                    case PreciousLoot(_):
                                                        onlyName78 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1067 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1067 = "";
                                                        }
                                                        var39 = (onlyName78 : LocaleString).add(var1067);
                                                    case Meta(_):
                                                        onlyName79 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1076 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1076 = "";
                                                        }
                                                        var39 = (onlyName79 : LocaleString).add(var1076);
                                                    case Perk(_):
                                                        onlyName80 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1085 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1085 = "";
                                                        }
                                                        var39 = (onlyName80 : LocaleString).add(var1085);
                                                    case Skin(_):
                                                        onlyName81 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1094 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1094 = "";
                                                        }
                                                        var39 = (onlyName81 : LocaleString).add(var1094);
                                                    case Head(_):
                                                        onlyName82 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1103 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1103 = "";
                                                        }
                                                        var39 = (onlyName82 : LocaleString).add(var1103);
                                                    case Aspect(_):
                                                        onlyName83 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1112 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1112 = "";
                                                        }
                                                        var39 = (onlyName83 : LocaleString).add(var1112);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName84 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1121 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1121 = "";
                                                        }
                                                        var39 = (onlyName84 : LocaleString).add(var1121);
                                                }
                                                var23 = langT7.untranslated("{" + var39 + "@SU}");
                                            } else {
                                                iiKind13 = ii.kind;
                                                switch (iiKind13) {
                                                    case Weapon(_):
                                                        onlyName85 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1136 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1136 = "";
                                                        }
                                                        var23 = (onlyName85 : LocaleString).add(var1136);
                                                    case Active(_):
                                                        onlyName86 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1145 = "";
                                                        }
                                                        var23 = (onlyName86 : LocaleString).add(var1145);
                                                    case Talisman(_):
                                                        onlyName87 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1154 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1154 = "";
                                                        }
                                                        var23 = (onlyName87 : LocaleString).add(var1154);
                                                    case BagItem(_):
                                                        onlyName88 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1163 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1163 = "";
                                                        }
                                                        var23 = (onlyName88 : LocaleString).add(var1163);
                                                    case __D_Passive:
                                                        var23 = "";
                                                    case Consumable(_):
                                                        onlyName89 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1173 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1173 = "";
                                                        }
                                                        var23 = (onlyName89 : LocaleString).add(var1173);
                                                    case PreciousLoot(_):
                                                        onlyName90 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1182 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1182 = "";
                                                        }
                                                        var23 = (onlyName90 : LocaleString).add(var1182);
                                                    case Meta(_):
                                                        onlyName91 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1191 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1191 = "";
                                                        }
                                                        var23 = (onlyName91 : LocaleString).add(var1191);
                                                    case Perk(_):
                                                        onlyName92 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1200 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1200 = "";
                                                        }
                                                        var23 = (onlyName92 : LocaleString).add(var1200);
                                                    case Skin(_):
                                                        onlyName93 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1209 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1209 = "";
                                                        }
                                                        var23 = (onlyName93 : LocaleString).add(var1209);
                                                    case Head(_):
                                                        onlyName94 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1218 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1218 = "";
                                                        }
                                                        var23 = (onlyName94 : LocaleString).add(var1218);
                                                    case Aspect(_):
                                                        onlyName95 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1227 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1227 = "";
                                                        }
                                                        var23 = (onlyName95 : LocaleString).add(var1227);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName96 = ii.getOnlyName(false);
                                                        if (ii.hasLevels()) {
                                                            var1236 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        } else {
                                                            var1236 = "";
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
                        if (null == "Brutality") {
                            langT8 = Lang.t;
                            iiKind14 = ii.kind;
                            switch (iiKind14) {
                                case Weapon(_):
                                    onlyName97 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1249 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1249 = "";
                                    }
                                    var38 = (onlyName97 : LocaleString).add(var1249);
                                case Active(_):
                                    onlyName98 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1258 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1258 = "";
                                    }
                                    var38 = (onlyName98 : LocaleString).add(var1258);
                                case Talisman(_):
                                    onlyName99 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1267 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1267 = "";
                                    }
                                    var38 = (onlyName99 : LocaleString).add(var1267);
                                case BagItem(_):
                                    onlyName100 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1276 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1276 = "";
                                    }
                                    var38 = (onlyName100 : LocaleString).add(var1276);
                                case __D_Passive:
                                    var38 = "";
                                case Consumable(_):
                                    onlyName101 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1286 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1286 = "";
                                    }
                                    var38 = (onlyName101 : LocaleString).add(var1286);
                                case PreciousLoot(_):
                                    onlyName102 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1295 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1295 = "";
                                    }
                                    var38 = (onlyName102 : LocaleString).add(var1295);
                                case Meta(_):
                                    onlyName103 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1304 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1304 = "";
                                    }
                                    var38 = (onlyName103 : LocaleString).add(var1304);
                                case Perk(_):
                                    onlyName104 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1313 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1313 = "";
                                    }
                                    var38 = (onlyName104 : LocaleString).add(var1313);
                                case Skin(_):
                                    onlyName105 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1322 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1322 = "";
                                    }
                                    var38 = (onlyName105 : LocaleString).add(var1322);
                                case Head(_):
                                    onlyName106 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1331 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1331 = "";
                                    }
                                    var38 = (onlyName106 : LocaleString).add(var1331);
                                case Aspect(_):
                                    onlyName107 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1340 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1340 = "";
                                    }
                                    var38 = (onlyName107 : LocaleString).add(var1340);
                                case BossRushStatueUnlock(_):
                                    onlyName108 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1349 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1349 = "";
                                    }
                                    var38 = (onlyName108 : LocaleString).add(var1349);
                            }
                            var23 = langT8.untranslated("{" + var38 + "@BR}");
                        } else {
                            if (null == "Tactic") {
                                langT9 = Lang.t;
                                iiKind15 = ii.kind;
                                switch (iiKind15) {
                                    case Weapon(_):
                                        onlyName109 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1367 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1367 = "";
                                        }
                                        var38 = (onlyName109 : LocaleString).add(var1367);
                                    case Active(_):
                                        onlyName110 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1376 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1376 = "";
                                        }
                                        var38 = (onlyName110 : LocaleString).add(var1376);
                                    case Talisman(_):
                                        onlyName111 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1385 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1385 = "";
                                        }
                                        var38 = (onlyName111 : LocaleString).add(var1385);
                                    case BagItem(_):
                                        onlyName112 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1394 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1394 = "";
                                        }
                                        var38 = (onlyName112 : LocaleString).add(var1394);
                                    case __D_Passive:
                                        var38 = "";
                                    case Consumable(_):
                                        onlyName113 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1404 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1404 = "";
                                        }
                                        var38 = (onlyName113 : LocaleString).add(var1404);
                                    case PreciousLoot(_):
                                        onlyName114 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1413 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1413 = "";
                                        }
                                        var38 = (onlyName114 : LocaleString).add(var1413);
                                    case Meta(_):
                                        onlyName115 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1422 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1422 = "";
                                        }
                                        var38 = (onlyName115 : LocaleString).add(var1422);
                                    case Perk(_):
                                        onlyName116 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1431 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1431 = "";
                                        }
                                        var38 = (onlyName116 : LocaleString).add(var1431);
                                    case Skin(_):
                                        onlyName117 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1440 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1440 = "";
                                        }
                                        var38 = (onlyName117 : LocaleString).add(var1440);
                                    case Head(_):
                                        onlyName118 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1449 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1449 = "";
                                        }
                                        var38 = (onlyName118 : LocaleString).add(var1449);
                                    case Aspect(_):
                                        onlyName119 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1458 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1458 = "";
                                        }
                                        var38 = (onlyName119 : LocaleString).add(var1458);
                                    case BossRushStatueUnlock(_):
                                        onlyName120 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1467 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1467 = "";
                                        }
                                        var38 = (onlyName120 : LocaleString).add(var1467);
                                }
                                var23 = langT9.untranslated("{" + var38 + "@TA}");
                            } else {
                                if (null == "Survival") {
                                    langT10 = Lang.t;
                                    iiKind16 = ii.kind;
                                    switch (iiKind16) {
                                        case Weapon(_):
                                            onlyName121 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1485 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1485 = "";
                                            }
                                            var38 = (onlyName121 : LocaleString).add(var1485);
                                        case Active(_):
                                            onlyName122 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1494 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1494 = "";
                                            }
                                            var38 = (onlyName122 : LocaleString).add(var1494);
                                        case Talisman(_):
                                            onlyName123 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1503 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1503 = "";
                                            }
                                            var38 = (onlyName123 : LocaleString).add(var1503);
                                        case BagItem(_):
                                            onlyName124 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1512 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1512 = "";
                                            }
                                            var38 = (onlyName124 : LocaleString).add(var1512);
                                        case __D_Passive:
                                            var38 = "";
                                        case Consumable(_):
                                            onlyName125 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1522 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1522 = "";
                                            }
                                            var38 = (onlyName125 : LocaleString).add(var1522);
                                        case PreciousLoot(_):
                                            onlyName126 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1531 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1531 = "";
                                            }
                                            var38 = (onlyName126 : LocaleString).add(var1531);
                                        case Meta(_):
                                            onlyName127 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1540 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1540 = "";
                                            }
                                            var38 = (onlyName127 : LocaleString).add(var1540);
                                        case Perk(_):
                                            onlyName128 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1549 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1549 = "";
                                            }
                                            var38 = (onlyName128 : LocaleString).add(var1549);
                                        case Skin(_):
                                            onlyName129 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1558 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1558 = "";
                                            }
                                            var38 = (onlyName129 : LocaleString).add(var1558);
                                        case Head(_):
                                            onlyName130 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1567 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1567 = "";
                                            }
                                            var38 = (onlyName130 : LocaleString).add(var1567);
                                        case Aspect(_):
                                            onlyName131 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1576 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1576 = "";
                                            }
                                            var38 = (onlyName131 : LocaleString).add(var1576);
                                        case BossRushStatueUnlock(_):
                                            onlyName132 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1585 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1585 = "";
                                            }
                                            var38 = (onlyName132 : LocaleString).add(var1585);
                                    }
                                    var23 = langT10.untranslated("{" + var38 + "@SU}");
                                } else {
                                    iiKind17 = ii.kind;
                                    switch (iiKind17) {
                                        case Weapon(_):
                                            onlyName133 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1600 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1600 = "";
                                            }
                                            var23 = (onlyName133 : LocaleString).add(var1600);
                                        case Active(_):
                                            onlyName134 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1609 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1609 = "";
                                            }
                                            var23 = (onlyName134 : LocaleString).add(var1609);
                                        case Talisman(_):
                                            onlyName135 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1618 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1618 = "";
                                            }
                                            var23 = (onlyName135 : LocaleString).add(var1618);
                                        case BagItem(_):
                                            onlyName136 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1627 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1627 = "";
                                            }
                                            var23 = (onlyName136 : LocaleString).add(var1627);
                                        case __D_Passive:
                                            var23 = "";
                                        case Consumable(_):
                                            onlyName137 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1637 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1637 = "";
                                            }
                                            var23 = (onlyName137 : LocaleString).add(var1637);
                                        case PreciousLoot(_):
                                            onlyName138 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1646 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1646 = "";
                                            }
                                            var23 = (onlyName138 : LocaleString).add(var1646);
                                        case Meta(_):
                                            onlyName139 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1655 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1655 = "";
                                            }
                                            var23 = (onlyName139 : LocaleString).add(var1655);
                                        case Perk(_):
                                            onlyName140 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1664 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1664 = "";
                                            }
                                            var23 = (onlyName140 : LocaleString).add(var1664);
                                        case Skin(_):
                                            onlyName141 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1673 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1673 = "";
                                            }
                                            var23 = (onlyName141 : LocaleString).add(var1673);
                                        case Head(_):
                                            onlyName142 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1682 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1682 = "";
                                            }
                                            var23 = (onlyName142 : LocaleString).add(var1682);
                                        case Aspect(_):
                                            onlyName143 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1691 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1691 = "";
                                            }
                                            var23 = (onlyName143 : LocaleString).add(var1691);
                                        case BossRushStatueUnlock(_):
                                            onlyName144 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var1700 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var1700 = "";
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
            var subIcon: HSprite = new HSprite(Assets.ui, "unlocked", 0, null);
            var zzParent2: h2d.Object<Dynamic> = null;
            if (zzParent2 != null) {
                zzParent2.addChild(subIcon);
            }
            var subIconPivot: SpritePivot = subIcon.pivot;
            subIconPivot.centerFactorX = 0.0;
            subIconPivot.centerFactorY = 0.0;
            subIconPivot.usingFactor = true;
            subIconPivot.isUndefined = false;
            var zzSmooth4: Null<Bool> = null;
            if (zzSmooth4 != null) {
                subIcon.smooth = zzSmooth4;
            }
            fbAspect.addChild(subIcon);
            fbAspect.getProperties(subIcon).set_isAbsolute(true);
            fbAspect.onBeforeReflow = () -> {
        var var26: String = "";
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
            var zzLib0: Dynamic = null;
            if (zzLib0 != null) {
                if (zzLib0.pages == null || zzLib0.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (subIcon.allocated && subIcon.lib != null) {
                    subIcon.lib.removeChild(subIcon);
                }
                subIcon.lib = zzLib0;
                if (subIcon.allocated) {
                    subIcon.lib.addChild(subIcon);
                }
                pivot2 = subIcon.pivot;
                if (pivot2.isUndefined) {
                    libDefaultCenterY = subIcon.lib.defaultCenterY;
                    pivot3 = subIcon.pivot;
                    pivot3.centerFactorX = subIcon.lib.defaultCenterX;
                    pivot3.centerFactorY = libDefaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (subIcon.groupName != "unlocked") {
                subIcon.groupName = "unlocked";
            }
            if (!subIcon.destroyed) {
                if (subIcon.lib != null) {
                    if (subIcon.groupName != null) {
                        lib3 = subIcon.lib;
                        groupName2 = subIcon.groupName;
                        if (groupName2 == null) {
                            var36 = lib3.currentGroup;
                        } else {
                            var36 = lib3.groups.get(groupName2);
                        }
                        subIcon.group = var36;
                        lib2 = subIcon.lib;
                        groupName3 = subIcon.groupName;
                        if (groupName3 == null) {
                            var39 = lib2.currentGroup;
                        } else {
                            var39 = lib2.groups.get(groupName3);
                        }
                        var158 = subIcon;
                        if (var39 == null) {
                            var42 = null;
                        } else {
                            var42 = var39.frames[0];
                        }
                        var158.frameData = var42;
                        if (subIcon.frameData == null) {
                            throw 'Unknown frame: ${subIcon.groupName}(${0})';
                        }
                        if (subIcon.rawTile == null) {
                            subIcon.rawTile = subIcon.lib.pages[subIcon.frameData.page].clone();
                        } else {
                            subIcon.rawTile.setTexture(subIcon.lib.pages[subIcon.frameData.page].innerTex);
                        }
                        lastPage2 = subIcon.lastPage;
                        frameData2 = subIcon.frameData;
                        if (lastPage2 != frameData2.page && subIcon.onPageChange != null) {
                            subIcon.onPageChange();
                        }
                        subIcon.lastPage = subIcon.frameData.page;
                        subIcon.setFrame(0);
                    } else {
                        subIcon.setEmptyTexture();
                    }
                } else {
                    subIcon.setEmptyTexture();
                }
            } else {
                subIcon.setEmptyTexture();
            }
            subIcon.set_visible(true);
            var var212: Icon = icon;
            var var213: Text = tName;
            var var52: Text = tDesc;
            var212.alpha = var213.alpha = var52.alpha = 0.5;
        } else {
            var var215: Icon = icon;
            var var216: Text = tName;
            var var217: Text = tDesc;
            var215.alpha = var216.alpha = var217.alpha = 1.0;
            subIcon.set_visible(false);
        }
        return;
    };
        }
    }

    public function select(id: Int, instant: Bool = false, scroll: Bool = true): Void {
        var fbY: Float;
        var fbBox4: UIBox;
        var var228: Float;
        var aspectFlow2: h2d.Flow;
        var tw2: Tweenie;
        var v02: Null<Float>;
        var var70: (Void -> Dynamic);
        var var273: (Void -> Float);
        var var71: ((Dynamic) -> Void);
        var var72: ((Float) -> Void);
        var _tween: Tween;
        var v03: Null<Float>;
        var var287: Null<Float>;
        var var292: (Void -> Float);
        var var294: ((Float) -> Void);
        var v04: Null<Float>;
        var var321: Null<Float>;
        var var326: (Void -> Float);
        var var328: ((Float) -> Void);
        var fbY2: Float;
        var fbBox6: UIBox;
        var tw5: Tweenie;
        var v05: Null<Float>;
        var var417: (Void -> Dynamic);
        var var418: (Void -> Float);
        var var419: ((Dynamic) -> Void);
        var var420: ((Float) -> Void);
        var var435: Float;
        var tw6: Tweenie;
        var v06: Null<Float>;
        var var457: (Void -> Dynamic);
        var var458: (Void -> Float);
        var var459: ((Dynamic) -> Void);
        var var460: ((Float) -> Void);
        var var478: (Void -> Float);
        var var480: ((Float) -> Void);
        if (id == this.aspects.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.aspects.length - 1;
        }
        var prevId: Int = this.curAspectId;
        this.curAspectId = id;
        if (prevId != this.curAspectId) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        this.selection.tile = Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode));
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
        var pixelScale: Float = this.get_pixelScale();
        selection4.set_width(Std.int((var117 + var122) / pixelScale));
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.aspects[this.curAspectId].fb.box;
        var var144: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2;
        var var149: Int = Std.int(this.get_pixelScale() * 5.0);
        var pixelScale2: Float = this.get_pixelScale();
        selection2.set_height(Std.int((var144 + var149) / pixelScale2));
        var newY: Float = this.aspectFlow.y;
        if (scroll) {
            var var51: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox3: UIBox = this.aspects[this.curAspectId].fb.box;
            var var178: Float = var51 + fbBox3.hei + Std.int(fbBox3.padV * fbBox3.get_pixelScale()) * 2;
            if (this.aspectMask.height * 0.75 < var178 && -(this.aspectFlow.get_outerHeight() - this.aspectMask.height) < newY) {
                fbY = this.aspects[this.curAspectId].fb.y;
                fbBox4 = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY + fbBox4.hei + Std.int(fbBox4.padV * fbBox4.get_pixelScale()) * 2 - this.aspectMask.height * 0.75);
            } else {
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
                aspectFlow2 = this.aspectFlow;
                aspectFlow2.posChanged = true;
                aspectFlow2.y = newY;
            } else {
                tw2 = this.tw;
                v02 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var70 = () -> this.aspectFlow.y;
                if (var70 == null) {
                    var273 = null;
                } else {
                    var273 = () -> cast(var70(), Float);
                }
                var71 = function(_setV: Dynamic) {
        var arg0AspectFlow: h2d.Flow = this.aspectFlow;
        arg0AspectFlow.posChanged = true;
        arg0AspectFlow.y = cast(_setV, Float);
    };
                var72 = var71;
                _tween = tw2.create_(var273, var72, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
            var tw3: Tweenie = this.tw;
            if (instant) {
                v03 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var287 = v03;
            } else {
                var287 = cast 0;
            }
            var var291: (Void -> Dynamic) = () -> this.gt.alpha;
            if (var291 == null) {
                var292 = null;
            } else {
                var292 = () -> cast(var291(), Float);
            }
            var var293: ((Dynamic) -> Void) = (_setV) -> this.gt.alpha = cast(_setV, Float);
            var294 = var293;
            var var297: Float = (newY < 0.0 ? 1.0 : 0.0);
            _tween = Tweenie.inlineL357(tw3, var292, var294, null, var297, cast(var287, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var var307: Float = newY + this.aspectFlow.get_outerHeight();
            var var311: Float = (this.aspectMask.height < var307 ? 1.0 : 0.0);
            if (instant) {
                v04 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v04 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var321 = v04;
            } else {
                var321 = cast 0;
            }
            var var325: (Void -> Dynamic) = () -> this.gb.alpha;
            if (var325 == null) {
                var326 = null;
            } else {
                var326 = () -> cast(var325(), Float);
            }
            var var327: ((Dynamic) -> Void) = (_setV) -> this.gb.alpha = cast(_setV, Float);
            var328 = var327;
            _tween = Tweenie.inlineL357(tw4, var326, var328, null, var311, cast(var321, Float) * 1000.0);
        } else {
            var var343: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox5: UIBox = this.aspects[this.curAspectId].fb.box;
            var var363: Float = var343 + fbBox5.hei + Std.int(fbBox5.padV * fbBox5.get_pixelScale()) * 2;
            if (this.aspectMask.height < var363 && -(this.aspectFlow.get_outerHeight() - this.aspectMask.height) < newY) {
                fbY2 = this.aspects[this.curAspectId].fb.y;
                fbBox6 = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY2 + fbBox6.hei + Std.int(fbBox6.padV * fbBox6.get_pixelScale()) * 2 - this.aspectMask.height);
                tw5 = this.tw;
                v05 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v05 == null) {
                    throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                }
                var417 = () -> this.aspectFlow.y;
                if (var417 == null) {
                    var418 = null;
                } else {
                    var418 = () -> cast(var417(), Float);
                }
                var419 = function(_setV: Dynamic) {
        var arg0AspectFlow: h2d.Flow = this.aspectFlow;
        arg0AspectFlow.posChanged = true;
        arg0AspectFlow.y = cast(_setV, Float);
    };
                var420 = var419;
                _tween = tw5.create_(var418, var420, null, newY, TType.TEaseOut, cast(v05, Float) * 1000.0);
            } else {
                var435 = newY + this.aspects[this.curAspectId].fb.y;
                if (var435 < 0.0 && newY < 0.0) {
                    newY = -this.aspects[this.curAspectId].fb.y;
                    tw6 = this.tw;
                    v06 = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v06 == null) {
                        throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
                    }
                    var457 = () -> this.aspectFlow.y;
                    if (var457 == null) {
                        var458 = null;
                    } else {
                        var458 = () -> cast(var457(), Float);
                    }
                    var459 = function(_setV: Dynamic) {
        var arg0AspectFlow: h2d.Flow = this.aspectFlow;
        arg0AspectFlow.posChanged = true;
        arg0AspectFlow.y = cast(_setV, Float);
    };
                    var460 = var459;
                    _tween = tw6.create_(var458, var460, null, newY, TType.TEaseOut, cast(v06, Float) * 1000.0);
                }
            }
        }
        var tw7: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var hei2: Int = boxScroller2.hei;
        var var476: Float = boxScroller2.padV * boxScroller2.get_pixelScale();
        var var477: (Void -> Dynamic) = () -> this.sliderScroller.y;
        if (var477 == null) {
            var478 = null;
        } else {
            var478 = () -> cast(var477(), Float);
        }
        var var479: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
        var480 = var479;
        _tween = Tweenie.inlineL357(tw7, var478, var480, null, boxScrollerY + (hei2 + Std.int(var476) * 2) * -(newY / (this.aspectFlow.get_outerHeight() - this.aspectMask.height)), 200.0);
    }

    public function onValidate(): Void {
        if (this.selectedAspectId == this.curAspectId) {
            this.resetAspects();
        } else {
            this.onChoose();
        }
    }

    public function resetAspects(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var24: String = "";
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
                dataItem = Data.item;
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
        var var67: Int;
        var var47: h2d.col.IPoint;
        var var246: Int;
        var var305: h2d.col.IPoint;
        var var401: h2d.col.IPoint;
        super.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var67 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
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
        var boxScroller2: UIBox = this.boxScroller;
        var boxScroller3: UIBox = this.boxScroller;
        var var92: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
        boxScroller2.posChanged = true;
        boxScroller2.x = var92;
        boxScroller2.posChanged = true;
        boxScroller2.y = this.aspectMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var116: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var116;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        var aspectInter2: h2d.Interactive = this.aspectInter;
        var aspectMaskWidth: Int = this.aspectMask.width;
        aspectInter2.width = aspectMaskWidth;
        var aspectInter3: h2d.Interactive = this.aspectInter;
        var aspectMaskHeight: Int = this.aspectMask.height;
        aspectInter3.height = aspectMaskHeight;
        var aspectFlow2: h2d.Flow = this.aspectFlow;
        var boxScroller5: UIBox = this.boxScroller;
        var var146: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
        aspectFlow2.posChanged = true;
        aspectFlow2.x = var146;
        this.aspectFlow.reflow();
        this.fbMain.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var158: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = var158;
        this.title.onResize();
        this.warning.onResize();
        var line3: HSprite = this.line;
        var var169: Int = this.aspectMask.width - Std.int(this.get_pixelScale() * 12.0);
        var line2: HSprite = this.line;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var47 = new h2d.col.IPoint();
            var pivot2: SpritePivot = line2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                var47.x = -Std.int(line2.pivot.coordX + realX2);
                var47.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                if (!line2.pivot.isUndefined && line2.pivot.usingFactor) {
                    var47.x = -Std.int(realWid2 * line2.pivot.centerFactorX + realX2);
                    var47.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            var47 = new h2d.col.IPoint();
            var pivot3: SpritePivot = line2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var47.x = -Std.int(line2.pivot.coordX);
                var47.y = -Std.int(line2.pivot.coordY);
            } else {
                if (!line2.pivot.isUndefined && line2.pivot.usingFactor) {
                    var47.x = -Std.int(rawTileWidth * line2.pivot.centerFactorX);
                    var47.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = var47.x;
        line2.rawTile.dy = var47.y;
        line3.posChanged = true;
        line3.scaleX = var169 / line2.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain2: FlowBox = this.fbMain;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var246 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var246 = hxd.Window.getInstance().get_width();
        }
        var fbMainBox: UIBox = this.fbMain.box;
        var var262: Float = Std.int(var246 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.get_pixelScale()) * 2)) >> 1;
        var var273: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.get_outerHeight()) * 0.5;
        fbMain2.posChanged = true;
        fbMain2.x = var262;
        fbMain2.posChanged = true;
        fbMain2.y = var273;
        var gb2: HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.get_pixelScale());
        gb2.posChanged = true;
        gb2.x = pixelScale3;
        var gb3: HSprite = this.gb;
        gb3.posChanged = true;
        gb3.y = this.aspectMask.height;
        var gb4: HSprite = this.gb;
        var aspectMaskWidth2: Int = this.aspectMask.width;
        var gb5: HSprite = this.gb;
        if (!gb5.destroyed && gb5.lib != null && gb5.groupName != null && gb5.frameData != null) {
            var frameData3: FrameData = gb5.frameData;
            gb5.rawTile.setPosition(frameData3.x, frameData3.y);
            gb5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var305 = new h2d.col.IPoint();
            var pivot4: SpritePivot = gb5.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                var305.x = -Std.int(gb5.pivot.coordX + realX3);
                var305.y = -Std.int(gb5.pivot.coordY + realY3);
            } else {
                if (!gb5.pivot.isUndefined && gb5.pivot.usingFactor) {
                    var305.x = -Std.int(realWid3 * gb5.pivot.centerFactorX + realX3);
                    var305.y = -Std.int(realHei3 * gb5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gb5.rawTile.width;
            var rawTileHeight2: Float = gb5.rawTile.height;
            var305 = new h2d.col.IPoint();
            var pivot5: SpritePivot = gb5.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                var305.x = -Std.int(gb5.pivot.coordX);
                var305.y = -Std.int(gb5.pivot.coordY);
            } else {
                if (!gb5.pivot.isUndefined && gb5.pivot.usingFactor) {
                    var305.x = -Std.int(rawTileWidth2 * gb5.pivot.centerFactorX);
                    var305.y = -Std.int(rawTileHeight2 * gb5.pivot.centerFactorY);
                }
            }
        }
        gb5.rawTile.dx = var305.x;
        gb5.rawTile.dy = var305.y;
        gb4.posChanged = true;
        gb4.scaleY = aspectMaskWidth2 / gb5.rawTile.height;
        var gb6: HSprite = this.gb;
        var var373: Float = this.get_pixelScale() * 0.15;
        gb6.posChanged = true;
        gb6.scaleX = var373;
        var gt2: HSprite = this.gt;
        var var378: Float = this.get_pixelScale() * 0.15;
        gt2.posChanged = true;
        gt2.scaleX = var378;
        var gt3: HSprite = this.gt;
        var aspectMaskWidth3: Int = this.aspectMask.width;
        var gt4: HSprite = this.gt;
        if (!gt4.destroyed && gt4.lib != null && gt4.groupName != null && gt4.frameData != null) {
            var frameData4: FrameData = gt4.frameData;
            gt4.rawTile.setPosition(frameData4.x, frameData4.y);
            gt4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var401 = new h2d.col.IPoint();
            var pivot6: SpritePivot = gt4.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                var401.x = -Std.int(gt4.pivot.coordX + realX4);
                var401.y = -Std.int(gt4.pivot.coordY + realY4);
            } else {
                if (!gt4.pivot.isUndefined && gt4.pivot.usingFactor) {
                    var401.x = -Std.int(realWid4 * gt4.pivot.centerFactorX + realX4);
                    var401.y = -Std.int(realHei4 * gt4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = gt4.rawTile.width;
            var rawTileHeight3: Float = gt4.rawTile.height;
            var401 = new h2d.col.IPoint();
            var pivot7: SpritePivot = gt4.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                var401.x = -Std.int(gt4.pivot.coordX);
                var401.y = -Std.int(gt4.pivot.coordY);
            } else {
                if (!gt4.pivot.isUndefined && gt4.pivot.usingFactor) {
                    var401.x = -Std.int(rawTileWidth3 * gt4.pivot.centerFactorX);
                    var401.y = -Std.int(rawTileHeight3 * gt4.pivot.centerFactorY);
                }
            }
        }
        gt4.rawTile.dx = var401.x;
        gt4.rawTile.dy = var401.y;
        gt3.posChanged = true;
        gt3.scaleY = aspectMaskWidth3 / gt4.rawTile.height;
        var gt5: HSprite = this.gt;
        gt5.posChanged = true;
        gt5.x = this.aspectMask.width;
        var gt6: HSprite = this.gt;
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
        var controller4: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var106: Int;
        var var114: Bool;
        var var118: Int;
        var var19: Bool;
        var var130: Int;
        var var21: Bool;
        var var140: Bool;
        var var160: Bool;
        var var165: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var207: Int;
        var var217: Bool;
        var var221: Int;
        var var231: Bool;
        var var235: Int;
        var var24: Bool;
        var var245: Bool;
        var var267: Bool;
        var fb2: FlowBox;
        var cd2: Cooldown;
        var var287: Float;
        var var36: CdInst;
        var var308: CdInst;
        var cd3: Cooldown;
        var var333: Float;
        var var336: CdInst;
        var var357: CdInst;
        var controller6: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var416: Int;
        var var426: Bool;
        var var430: Int;
        var var440: Bool;
        var var444: Int;
        var var454: Bool;
        var var455: Bool;
        var var475: Bool;
        var var482: Bool;
        var controller7: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var524: Int;
        var var534: Bool;
        var var538: Int;
        var var548: Bool;
        var var552: Int;
        var var40: Bool;
        var var562: Bool;
        var var584: Bool;
        var fb3: FlowBox;
        var cd4: Cooldown;
        var var615: Float;
        var var618: CdInst;
        var var639: CdInst;
        var cd5: Cooldown;
        var var665: Float;
        var var668: CdInst;
        var var689: CdInst;
        var parent6: tool.Controller;
        var var746: Int;
        var var756: Bool;
        var var760: Int;
        var var770: Bool;
        var var774: Int;
        var var784: Bool;
        var var785: Bool;
        var var805: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent7: tool.Controller;
        var var847: Int;
        var var857: Bool;
        var var861: Int;
        var var870: Bool;
        var var874: Int;
        var var43: Bool;
        var var884: Bool;
        var var904: Bool;
        var var907: Bool;
        var cd6: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var parent8: tool.Controller;
        var var966: Int;
        var var976: Bool;
        var var980: Int;
        var var990: Bool;
        var var994: Int;
        var var45: Bool;
        var var1004: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent9: tool.Controller;
        var var1048: Int;
        var var1058: Bool;
        var var1062: Int;
        var var1071: Bool;
        var var1075: Int;
        var var48: Bool;
        var var1085: Bool;
        var tw2: Tweenie;
        var var62: (Void -> Dynamic);
        var var63: (Void -> Float);
        var var64: ((Dynamic) -> Void);
        var var65: ((Float) -> Void);
        var tw3: Tweenie;
        var var1098: (Void -> Dynamic);
        var var1099: (Void -> Float);
        var var1100: ((Dynamic) -> Void);
        var var1101: ((Float) -> Void);
        var fbMainY: Float;
        var var1108: Int;
        if (this.controller != null) {
            if (this.curAspectId < this.aspects.length - 1) {
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    parent2 = controller4.parent;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[12]) && !parent2.padIsDown(parent2.get_bindings().padB[12]) && !parent2.padIsDown(parent2.get_bindings().padC[12])) {
                        var106 = parent2.get_bindings().primary[12];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var106 >= 0) {
                            var114 = hxd.Key.isDown(var106);
                        } else {
                            var114 = false;
                        }
                        if (!var114) {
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
                            var130 = parent2.get_bindings().third[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var130 >= 0) {
                                var21 = hxd.Key.isDown(var130);
                            } else {
                                var21 = false;
                            }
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
                controller5 = this.controller;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    parent3 = controller5.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[12]) && !parent3.padIsPressed(parent3.get_bindings().padB[12]) && !parent3.padIsPressed(parent3.get_bindings().padC[12])) {
                        var207 = parent3.get_bindings().primary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0) {
                            var217 = hxd.Key.isPressed(var207);
                        } else {
                            var217 = false;
                        }
                        if (!var217) {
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
                            var235 = parent3.get_bindings().third[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var235 >= 0) {
                                var24 = hxd.Key.isPressed(var235);
                            } else {
                                var24 = false;
                            }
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
                var267 = Math.isNaN(this.cpBaseX);
                if (!var267) {
                    fb2 = this.aspects[this.curAspectId].fb;
                    fb2.posChanged = true;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId + 1);
                cd2 = this.cd;
                var287 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var36 = cd2._getCdObject(54525952);
                if (var36 == null || !(var287 < var36.frames) || !false) {
                    if (var287 <= 0.0) {
                        if (var36 != null) {
                            cd2.cdList.remove(var36);
                            var36.frames = 0.0;
                            var36.cb = null;
                            cd2.fastCheck.remove(var36.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var36 != null) {
                            var36.frames = var287;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var287));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var287 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var308 = cd2._getCdObject(54525952);
                            if (var308 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var308.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var333 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var336 = cd3._getCdObject(218103808);
                if (var336 == null || !(var333 < var336.frames) || !false) {
                    if (var333 <= 0.0) {
                        if (var336 != null) {
                            cd3.cdList.remove(var336);
                            var336.frames = 0.0;
                            var336.cb = null;
                            cd3.fastCheck.remove(var336.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var336 != null) {
                            var336.frames = var333;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var333));
                        }
                    }
                    var zzCb1: (Void -> Dynamic) = null;
                    if (zzCb1 != null) {
                        if (var333 <= 0.0) {
                            (zzCb1 : () -> Dynamic)();
                        } else {
                            var357 = cd3._getCdObject(218103808);
                            if (var357 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var357.cb = null;
                        }
                    }
                }
            }
            if (this.curAspectId > 0) {
                controller6 = this.controller;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    parent4 = controller6.parent;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                        var416 = parent4.get_bindings().primary[10];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var416 >= 0) {
                            var426 = hxd.Key.isDown(var416);
                        } else {
                            var426 = false;
                        }
                        if (!var426) {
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
                            var444 = parent4.get_bindings().third[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var444 >= 0) {
                                var454 = hxd.Key.isDown(var444);
                            } else {
                                var454 = false;
                            }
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
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent5 = controller7.parent;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                        var524 = parent5.get_bindings().primary[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var524 >= 0) {
                            var534 = hxd.Key.isPressed(var524);
                        } else {
                            var534 = false;
                        }
                        if (!var534) {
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
                            var552 = parent5.get_bindings().third[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var552 >= 0) {
                                var40 = hxd.Key.isPressed(var552);
                            } else {
                                var40 = false;
                            }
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
                var584 = Math.isNaN(this.cpBaseX);
                if (!var584) {
                    fb3 = this.aspects[this.curAspectId].fb;
                    fb3.posChanged = true;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId - 1);
                cd4 = this.cd;
                var615 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var618 = cd4._getCdObject(54525952);
                if (var618 == null || !(var615 < var618.frames) || !false) {
                    if (var615 <= 0.0) {
                        if (var618 != null) {
                            cd4.cdList.remove(var618);
                            var618.frames = 0.0;
                            var618.cb = null;
                            cd4.fastCheck.remove(var618.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var618 != null) {
                            var618.frames = var615;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var615));
                        }
                    }
                    var zzCb2: (Void -> Dynamic) = null;
                    if (zzCb2 != null) {
                        if (var615 <= 0.0) {
                            (zzCb2 : () -> Dynamic)();
                        } else {
                            var639 = cd4._getCdObject(54525952);
                            if (var639 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var639.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var665 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var668 = cd5._getCdObject(218103808);
                if (var668 == null || !(var665 < var668.frames) || !false) {
                    if (var665 <= 0.0) {
                        if (var668 != null) {
                            cd5.cdList.remove(var668);
                            var668.frames = 0.0;
                            var668.cb = null;
                            cd5.fastCheck.remove(var668.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var668 != null) {
                            var668.frames = var665;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var665));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var665 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var689 = cd5._getCdObject(218103808);
                            if (var689 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var689.cb = null;
                        }
                    }
                }
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                parent6 = controller8.parent;
                if (!parent6.padIsDown(parent6.get_bindings().padA[12]) && !parent6.padIsDown(parent6.get_bindings().padB[12]) && !parent6.padIsDown(parent6.get_bindings().padC[12])) {
                    var746 = parent6.get_bindings().primary[12];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var746 >= 0) {
                        var756 = hxd.Key.isDown(var746);
                    } else {
                        var756 = false;
                    }
                    if (!var756) {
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
                        var774 = parent6.get_bindings().third[12];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var774 >= 0) {
                            var784 = hxd.Key.isDown(var774);
                        } else {
                            var784 = false;
                        }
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
            if (!var805) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent7 = controller2.parent;
                    if (!parent7.padIsDown(parent7.get_bindings().padA[10]) && !parent7.padIsDown(parent7.get_bindings().padB[10]) && !parent7.padIsDown(parent7.get_bindings().padC[10])) {
                        var847 = parent7.get_bindings().primary[10];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var847 >= 0) {
                            var857 = hxd.Key.isDown(var847);
                        } else {
                            var857 = false;
                        }
                        if (!var857) {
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
                            var874 = parent7.get_bindings().third[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var874 >= 0) {
                                var43 = hxd.Key.isDown(var874);
                            } else {
                                var43 = false;
                            }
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
                cd6 = this.cd;
                for (var914 in cd6.cdList) {
                    if (var914.k == 218103808) {
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var914);
                        var914.frames = 0.0;
                        var914.cb = null;
                        k2 = var914.k;
                        cd6.fastCheck.remove(var914.k);
                        break;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent8 = controller9.parent;
                if (!parent8.padIsPressed(parent8.get_bindings().padA[14]) && !parent8.padIsPressed(parent8.get_bindings().padB[14]) && !parent8.padIsPressed(parent8.get_bindings().padC[14])) {
                    var966 = parent8.get_bindings().primary[14];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var966 >= 0) {
                        var976 = hxd.Key.isPressed(var966);
                    } else {
                        var976 = false;
                    }
                    if (!var976) {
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
                        var994 = parent8.get_bindings().third[14];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var994 >= 0) {
                            var45 = hxd.Key.isPressed(var994);
                        } else {
                            var45 = false;
                        }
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
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent9 = controller3.parent;
                    if (!parent9.padIsPressed(parent9.get_bindings().padA[16]) && !parent9.padIsPressed(parent9.get_bindings().padB[16]) && !parent9.padIsPressed(parent9.get_bindings().padC[16])) {
                        var1048 = parent9.get_bindings().primary[16];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1048 >= 0) {
                            var1058 = hxd.Key.isPressed(var1048);
                        } else {
                            var1058 = false;
                        }
                        if (!var1058) {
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
                            var1075 = parent9.get_bindings().third[16];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1075 >= 0) {
                                var48 = hxd.Key.isPressed(var1075);
                            } else {
                                var48 = false;
                            }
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
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    if (Std.is(this.source, en.inter.npc.AspectMaster)) {
                        (cast this.source : en.inter.npc.AspectMaster).selectedAspectId = this.selectedAspectId;
                    }
                    tw2 = this.tw;
                    var62 = () -> this.fControlLabel.alpha;
                    if (var62 == null) {
                        var63 = null;
                    } else {
                        var63 = () -> cast(var62(), Float);
                    }
                    var64 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                    var65 = var64;
                    tw2.create_(var63, var65, null, 0.0, null, 100.0);
                    tw3 = this.tw;
                    var1098 = () -> this.fbMain.y;
                    if (var1098 == null) {
                        var1099 = null;
                    } else {
                        var1099 = () -> cast(var1098(), Float);
                    }
                    var1100 = function(var1: Dynamic) {
        var arg0FbMain: FlowBox = this.fbMain;
        arg0FbMain.posChanged = true;
        arg0FbMain.y = cast(var1, Float);
    };
                    var1101 = var1100;
                    fbMainY = this.fbMain.y;
                    if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var1108 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var1108 = hxd.Window.getInstance().get_height();
                    }
                    tw3.create_(var1099, var1101, null, fbMainY - var1108, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
